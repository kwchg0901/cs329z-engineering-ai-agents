# -*- coding: utf-8 -*-
"""从 cs329z.stanford.edu 抓取课程资料，重建 docs/ 下的 Markdown。

用法：
    python scripts/sync.py                # 仅重建 Markdown
    python scripts/sync.py --feishu       # 重建后回写飞书同名文档（需已登录 lark-cli）

新增讲义/视频后重跑一次即可，飞书文档 URL 保持不变。
"""
import argparse
import html as H
import json
import os
import re
import subprocess
import sys
import urllib.request

SITE = "https://cs329z.stanford.edu/"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(ROOT, "docs")
WEEKS = os.path.join(DOCS, "weeks")
GH = "https://github.com/kwchg0901/cs329z-engineering-ai-agents"
GT = "https://gitee.com/chg0901/cs329z-engineering-ai-agents"

# 下载后的讲义/论文/视频统一归档在飞书 Drive，仓库只保留链接索引
ATTACH = os.environ.get("CS329_ATTACH_DIR", r"D:\Proj\CS329-attachments")
MANIFEST = os.path.join(ATTACH, "upload_manifest.json")
FOLDERS = {
    "slides": ("01 Slides 讲义", "MJ56fiLAHlaIbsdt1NqcW96Gnyc"),
    "readings": ("02 Readings 论文与博客", "Kd8kfotVjlgzYJduUe6ciZObnyc"),
    "videos": ("03 Videos 课程视频", "Fxy8fUzFIlxAzUddOPecHakqnOc"),
}
FOLDER_URL = "https://my.feishu.cn/drive/folder/{}"

CN_TITLE = {
    "Introduction — What Are Agentic Systems?": "导论：什么是 Agentic（智能体）系统",
    "LLMs for Builders": "面向构建者的 LLM 内部机制",
    "Retrieval-Augmented Generation (RAG)": "检索增强生成（RAG）",
    "Tool Use & Function Calling": "工具使用与函数调用",
    "Frameworks & Orchestration": "框架与编排",
    "Agent Design Patterns & Scaffolds": "Agent 设计模式与脚手架",
    "Agent Memory Architectures": "Agent 记忆架构",
    "Multi-Agent Systems": "多智能体系统",
    "Optimization": "优化",
    "📺 Guest Lecture: Terminal-Bench": "客座讲座：Terminal-Bench",
    "What Data Do Agents Need?": "Agent 需要什么样的数据",
    "Data Selection & Quality": "数据选择与质量",
    "Evaluation Fundamentals & Benchmark Design": "评测基础与基准设计",
    "📺 Fireside Chat with Andrew Ng": "炉边对话：吴恩达",
    "LLM-as-Judge & Evaluation Infrastructure": "LLM-as-Judge 与评测基础设施",
    "📺 Guest Lecture: SWE-bench": "客座讲座：SWE-bench",
    "Agent Safety & Guardrails": "Agent 安全与护栏",
    "Coding & Software Agents": "编码与软件 Agent",
    "Proactive Agents": "主动式 Agent（个人助理方向）",
    "Final Project Demo Day": "期末项目 Demo Day",
}

GIST = {
    "Introduction — What Are Agentic Systems?": "课程导论。从单体 LLM 转向复合 AI 系统：拆解 agent 的解剖结构（LLM 内核、推理、记忆、工具、环境），区分 workflow 与 agent，并点出可靠性、训练、安全与评测四大挑战。",
    "LLMs for Builders": "站在“造系统”而不是“训模型”的视角看 LLM：解码策略、注意力（含线性与混合注意力）、上下文长度、预训练到后训练的流水线、推理与测试时扩展、结构化输出与约束解码、上下文工程。",
    "Retrieval-Augmented Generation (RAG)": "RAG 全链路：索引（切分、上下文检索、RAPTOR、HNSW）、检索器（BM25、DPR 到混合检索）、重排序、ColBERT、Agentic RAG（Self-RAG、Search-R1），以及常见失效模式。",
    "Tool Use & Function Calling": "为什么需要工具、模型怎样学会用工具：Toolformer、Gorilla 与 ToolLLM 的规模化 API 调用、从 REST 到 function calling 到 MCP 的接口标准、BFCL / ToolBench / τ-bench 评测，以及典型失败模式。",
    "Frameworks & Orchestration": "Agent 工程的三大支柱（数据、系统、评测），现场演示 DSPy（签名、模块、优化器）与 LangGraph（状态、节点、边），并巡览开源 agent harness（mini-SWE-agent、OpenHands、Pi）、Temporal 持久编排与可观测性工具。",
    "Agent Design Patterns & Scaffolds": "workflow 与 agent 各自的设计模式：五种可组合的 workflow 模式、ReAct / Reflexion / CodeAct / ReWOO 的推理-行动模式、上下文管理模式（事件日志、压缩、观察遮蔽、上下文隔离），并以 Pi harness 作案例。",
    "Agent Memory Architectures": "为什么 agent 需要记忆、四类记忆（工作、情景、语义、程序性），以及四种架构范式：技能库、MemGPT 式分层、反思式巩固、记忆维护；同时讨论记忆基准与遗忘、隐私、过度个性化等开放问题。",
    "Multi-Agent Systems": "何时该用单 agent、何时该上多 agent：编排模式（编排者、蜂群、混合）、交接与消息板、A2A 协议，以及任务账本、共享记忆、worktree 隔离等协作基础设施；重点分析多 agent 为什么会失败。",
    "Optimization": "优化在什么场景下值得做：上下文优化（bootstrapped few-shot、MIPROv2、OPRO、TextGrad、GEPA）、权重优化（agent rollout 上的 SFT、PPO / GRPO 强化学习、on-policy 蒸馏）、agent 作为优化器（Darwin Gödel Machine、autoresearch），以及何时调 prompt、何时调权重。",
    "📺 Guest Lecture: Terminal-Bench": "Terminal-Bench 两位联合创作者 Ryan Marten 与 Alex Shaw（Laude Institute）讲解：如何在终端环境里对 agent 完成真实任务的能力做基准测试。",
    "What Data Do Agents Need?": "Agent 需要的数据：轨迹（traces）、示范与反馈；面向优化与面向评测的数据之别；数据飞轮、合成数据生成，以及从人机交互中采集数据。",
    "Data Selection & Quality": "如何找到信息量最大的数据：过滤与选择策略、小而准的基准、标注实践、质量评估，以及从 agent 轨迹中构建数据集。",
    "Evaluation Fundamentals & Benchmark Design": "评测为何困难、四元组框架（请求、环境、停止条件、评分器）、每个组件如何设计、好基准应具备的性质、贴近真实的脚手架，以及可靠性维度。",
    "📺 Fireside Chat with Andrew Ng": "吴恩达与 Diyi Yang 的炉边对话。吴恩达是 DeepLearning.AI 创始人、Coursera 联合创始人、Google Brain 创始负责人、斯坦福计算机系兼任教授。",
    "LLM-as-Judge & Evaluation Infrastructure": "三类评分器、judge prompt 的设计、已知偏差、成对与单点评测、非确定性指标（pass@k 与 pass^k）、harness 设计，以及 Anthropic 的八步路线图。",
    "📺 Guest Lecture: SWE-bench": "SWE-bench 两位创作者 Carlos Jimenez 与 Alexander Wettig（Anthropic）讲解编码能力评测的演进与未来。",
    "Agent Safety & Guardrails": "工具访问带来的隐私风险、prompt injection（含间接注入）、红队测试、沙箱与权限模型、输出护栏、责任归属、负责任部署，以及 human-in-the-loop 模式。",
    "Coding & Software Agents": "编码 agent 端到端如何工作：SWE-agent、Claude Code、OpenHands 三种架构，脚手架本身就是设计决策，SWE-bench 与四元组框架的实战，以及 agent 参与软件开发的未来。",
    "Proactive Agents": "从被动响应到主动介入的个人 agent：General User Models（GUM）、Next Action Prediction、开源主动式个人 agent，隐私与信任问题，以及 agent 何时该主动、何时该等待（混合主动性）。",
    "Final Project Demo Day": "期末项目展示，安排在考试周（12月9日 15:30–18:30），地点待定；最终报告 12月11日截止。",
}

WEEK_META = {
    "1": ("W01", "foundations-and-landscape", "第1周 · 基础与全景：什么是 Agentic 系统"),
    "2": ("W02", "llm-builders-and-rag", "第2周 · LLM 构建基础与 RAG"),
    "3": ("W03", "tools-and-frameworks", "第3周 · 工具调用与框架编排"),
    "4": ("W04", "patterns-and-memory", "第4周 · 设计模式与记忆架构"),
    "5": ("W05", "multi-agent-and-optimization", "第5周 · 多智能体与优化"),
    "6": ("W06", "terminal-bench-and-data", "第6周 · Terminal-Bench 客座与 Agent 数据"),
    "7": ("W07", "data-selection-and-eval", "第7周 · 数据选择与评测基础"),
    "8": ("W08", "andrew-ng-and-judge", "第8周 · 吴恩达对话与 LLM-as-Judge"),
    "9": ("W09", "swebench-and-safety", "第9周 · SWE-bench 客座与 Agent 安全"),
    "10": ("W10", "thanksgiving-recess", "第10周 · 感恩节停课"),
    "11": ("W11", "coding-and-proactive-agents", "第11周 · 编码 Agent 与主动式 Agent"),
    "—": ("W12", "final-demo-day", "期末 · Demo Day 与最终交付"),
}


def clean(s):
    return re.sub(r"\s+", " ", H.unescape(re.sub(r"<[^>]+>", "", s))).strip()


def fetch():
    req = urllib.request.Request(SITE, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read().decode("utf-8", "ignore")


def parse(src):
    body = src.split("<tbody>")[1].split("</tbody>")[0]
    schedule = []
    for r in body.split("<tr")[1:]:
        if "<td>" not in r:
            continue
        tds = [t.split("</td>")[0] for t in re.split(r"<td[^>]*>", r)[1:]]
        if len(tds) < 4:
            continue
        lec = tds[2]
        theme = clean(re.search(r'<span class="theme-tag">(.*?)</span>', lec, re.S).group(1)) if "theme-tag" in lec else ""
        title = clean(re.search(r'<span class="lec-title">(.*?)</span>', lec, re.S).group(1)) if "lec-title" in lec else ""
        desc = clean(re.search(r'<span class="lec-desc">(.*?)</span>', lec, re.S).group(1)) if "lec-desc" in lec else ""
        links = [{"label": clean(m.group(2)), "href": H.unescape(m.group(1))}
                 for m in re.finditer(r'<a(?: class="video-link")? href="([^"]+)"[^>]*>(.*?)</a>', lec, re.S)]
        mat = tds[3]
        main_part = mat.split("<details")[0]
        readings = [{"label": clean(b), "href": H.unescape(a)}
                    for a, b in re.findall(r'<li><a href="([^"]+)"[^>]*>(.*?)</a></li>', main_part, re.S)]
        more = []
        if "<details" in mat:
            more = [{"label": clean(b), "href": H.unescape(a)}
                    for a, b in re.findall(r'<li><a href="([^"]+)"[^>]*>(.*?)</a></li>', mat.split("<details")[1], re.S)]
        schedule.append({"week": clean(tds[0]), "date": clean(tds[1]), "theme": theme, "title": title,
                         "desc": desc, "links": links, "readings": readings, "more": more})

    dl_section = src.split(">Deadlines<")[1].split("<h2")[0]
    deadlines = []
    for r in dl_section.split("<tr")[1:]:
        if "<td>" not in r:
            continue
        tds = [t.split("</td>")[0] for t in re.split(r"<td[^>]*>", r)[1:]]
        if len(tds) < 4:
            continue
        m = re.search(r'<a href="([^"]+)"[^>]*>(.*?)</a>', tds[1], re.S)
        deadlines.append({"week": clean(tds[0]), "deadline": clean(tds[1]),
                          "link": {"label": clean(m.group(2)), "href": H.unescape(m.group(1))} if m else None,
                          "date": clean(tds[2]), "time": clean(tds[3])})
    return schedule, deadlines


def load_attachments():
    """读取上传清单，按周次归集飞书 Drive 中的文件链接。"""
    if not os.path.exists(MANIFEST):
        return {}
    m = json.load(open(MANIFEST, encoding="utf-8"))
    result = {}
    for key, info in m.items():
        if not info.get("ok"):
            continue
        stage, name = key.split("/", 1)
        code = name[:3]
        if not re.match(r"W\d\d", code):
            continue
        result.setdefault(code, {}).setdefault(stage, []).append(
            {"name": name, "url": info.get("url", "")}
        )
    for wk in result.values():
        for stage in wk:
            wk[stage].sort(key=lambda x: x["name"])
    return result


def build_attach_section(code, attach):
    """生成本周资料在飞书 Drive 的存档索引。"""
    folders = " ｜ ".join(
        f"[{label}]({FOLDER_URL.format(token)})" for label, token in
        [(FOLDERS['slides'][0], FOLDERS['slides'][1]), (FOLDERS['readings'][0], FOLDERS['readings'][1]),
         (FOLDERS['videos'][0], FOLDERS['videos'][1])]
    )
    cur = attach.get(code, {})
    slides = cur.get("slides", [])
    readings = cur.get("readings", [])
    out = ["## 本周资料（飞书云空间存档）\n",
           "讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。\n",
           f"**资料目录**：{folders}\n"]
    if slides:
        out += [f"**讲义（{len(slides)}）**\n"]
        out += [f"{i}. [{s['name']}]({s['url']})" for i, s in enumerate(slides, 1)] + [""]
    else:
        out += ["**讲义**：官网未发布本讲讲义。\n"]
    if readings:
        out += [f"**阅读材料（{len(readings)}）**\n"]
        out += [f"{i}. [{r['name']}]({r['url']})" for i, r in enumerate(readings, 1)] + [""]
    if cur.get("videos"):
        out += [f"**课程视频（{len(cur['videos'])}）**\n"]
        out += [f"{i}. [{v['name']}]({v['url']})" for i, v in enumerate(cur["videos"], 1)] + [""]
    return out


def build_week(week, schedule, deadlines, attach):
    lecs = [s for s in schedule if s["week"] == week]
    code, slug, title = WEEK_META[week]
    dates = " – ".join(l["date"] for l in lecs)
    out = [f"# {code} {title}\n",
           "> Stanford CS329Z: Engineering AI Agents（Fall 2026）\n",
           f"> 覆盖日期：{dates}｜资料取自课程官网 {SITE}\n",
           "英文标题、讲义与阅读条目保留官网原文，中文为导读说明。\n",
           "## 本周概览\n", "| 日期 | 讲次 | 讲义 | 视频 |", "| --- | --- | --- | --- |"]
    for i, l in enumerate(lecs, 1):
        if l["title"].startswith("No Class"):
            out.append(f"| {l['date']} | 停课 | — | — |")
            continue
        slides = next((x for x in l["links"] if x["label"] == "Slides"), None)
        video = next((x for x in l["links"] if x["label"] == "Video"), None)
        out.append(f"| {l['date']} | 第{i}讲 {CN_TITLE.get(l['title'], l['title'])} | "
                   f"{('[讲义](' + slides['href'] + ')') if slides else '—'} | "
                   f"{('[视频](' + video['href'] + ')') if video else '—'} |")
    out.append("")
    out += build_attach_section(code, attach)

    for i, l in enumerate(lecs, 1):
        if l["title"].startswith("No Class"):
            out += [f"## 第{i}讲｜{l['date']} 停课\n",
                    "本周为感恩节假期，无课程安排。官网未发布讲义与阅读材料。",
                    "建议利用这段时间补齐前九周的阅读、推进期末项目，并关注 HW2 提交节点。\n"]
            continue
        out += [f"## 第{i}讲｜{CN_TITLE.get(l['title'], l['title'])}（{l['date']}）\n",
                f"**English title**：{l['title']}\n"]
        if l["theme"]:
            out.append(f"**Theme**：{l['theme']}\n")
        if GIST.get(l["title"]):
            out.append(f"**导读**：{GIST[l['title']]}\n")
        if l["desc"]:
            out.append(f"**官网摘要（原文）**：{l['desc']}\n")
        mats = [x for x in l["links"] if x["label"] in ("Slides", "Video", "Code")]
        people = [x for x in l["links"] if x["label"] not in ("Slides", "Video", "Code")]
        out.append("")
        if people:
            out += ["**讲者**\n"] + [f"- {x['label']}：{x['href']}" for x in people] + [""]
        out.append("**课程材料**\n")
        if mats:
            out += [f"- {x['label']}：{x['href']}" for x in mats]
        else:
            out.append("- 官网暂未发布讲义或视频")
        out.append("")
        if l["readings"]:
            out += ["**必读 Readings**\n"] + [f"{j}. [{r['label']}]({r['href']})"
                                              for j, r in enumerate(l["readings"], 1)] + [""]
        if l["more"]:
            out += ["**补充阅读 Additional readings**\n"] + [f"{j}. [{r['label']}]({r['href']})"
                                                             for j, r in enumerate(l["more"], 1)] + [""]

    dl = [d for d in deadlines if str(d["week"]) == str(week)]
    out.append("## 本周节点\n")
    if dl:
        out += ["| 事项 | 日期 | 时间（太平洋时间） |", "| --- | --- | --- |"]
        for d in dl:
            name = f"[{d['link']['label']}]({d['link']['href']})" if d["link"] else d["deadline"]
            out.append(f"| {name} | {d['date']} | {d['time']} |")
    else:
        out.append("本周无提交节点。")
    out += ["", "---", f"资料索引：官网 {SITE} ｜ 课程日历见官网 Logistics 与 Google Calendar。"]
    return "\n".join(out) + "\n"


def build_whitepaper(schedule, deadlines, docs, attach):
    wp = docs["__whitepaper__"]["url"]
    out = ["# CS329 白皮书\n",
            "> 课程：**CS 329Z: Engineering AI Agents**｜Stanford University, Fall 2026\n",
            f"> 官网：{SITE} ｜ 授课时间：每周一、周三 13:30–14:50（太平洋时间），Skilling Auditorium\n",
            f"> 代码仓库：[GitHub]({GH}) ｜ [Gitee]({GT})\n",
            "## 一、课程定位\n",
            "CS329Z 讨论的是 AI 应用构建方式的一次结构性变化：从单体大模型，转向由 LLM、检索器、工具与优化器共同组成的**复合 AI 系统**。课程覆盖从简单 LLM 流水线，到复合系统，再到自主 agent 的完整谱系。\n",
            "学生要掌握的不只是“调模型”，而是选问题、拆问题、选组件、收集与整理数据、搭评测，并在真实工程约束下权衡设计取舍。课程路径是先用 **from scratch** 的方式亲手实现核心组件（RAG、工具调用、agent loop），再学习 DSPy 这类框架如何把这些模式抽象掉；全过程由两次应用型作业和一个贯穿全季的项目支撑。\n",
            "官方原文（Welcome）：\n",
            "> The shift from monolithic language models to **compound AI systems** — systems with multiple interacting components including LLMs, retrievers, tools, and optimizers — represents a fundamental change in how AI applications are built for people. This course teaches students how to engineer agentic systems: the full spectrum from simple LLM pipelines to compound AI systems to autonomous agents. Students will learn to pick what types of problems to focus on, decompose problems, select appropriate components, collect and curate data, build evaluations, and reason about the design tradeoffs that arise when building these systems in practice.\n",
            "> Students first build core components (RAG, tool use, agent loops) from scratch, then learn how frameworks like DSPy abstract these patterns. Through two fully applied homework assignments and a quarter-long project, students gain hands-on experience building, optimizing, and evaluating agentic systems.\n",
            "## 二、授课团队\n",
            "| 角色 | 姓名 |", "| --- | --- |",
            "| Instructor | Diyi Yang, Michael Ryan, John Yang |",
            "| TA | Owen Queen, Anusheh Chaudry, Shreyas Sharma, Houjun Liu |", "",
            "课程作业、答疑与后勤信息见官网 Logistics 页，课程日期可在 Google Calendar 订阅。\n",
            "## 三、课程地图\n",
            "整季内容可以按四条线来读，每周文档里都能对回具体讲义与论文：\n",
            "| 线索 | 覆盖周次 | 要解决的问题 |", "| --- | --- | --- |",
            "| 组件与基座 | W1–W3 | Agent 由什么组成；LLM 内部机制、RAG、工具调用如何从零实现 |",
            "| 系统与设计 | W4–W5 | 设计模式、记忆架构、多智能体协作，以及什么该优化 |",
            "| 数据与评测 | W6–W9 | 数据从哪来、怎么选、怎么评；judge 与 harness；安全与护栏 |",
            "| 应用与前沿 | W11–W12 | 编码 agent、主动式个人 agent，以及期末系统交付 |", "",
            "## 四、全学期课表\n",
            "| 周 | 日期 | 讲次 | 材料 | 本周文档 |", "| --- | --- | --- | --- | --- |"]
    seen = set()
    for s in schedule:
        wk = s["week"]
        doc = ""
        if wk not in seen and WEEK_META.get(wk, ("",))[0] in docs:
            code = WEEK_META[wk][0]
            doc = f"[{code}]({docs[code]['url']})"
            seen.add(wk)
        mats = [f"[{x['label']}]({x['href']})" for x in s["links"] if x["label"] in ("Slides", "Video", "Code")]
        if s["title"].startswith("No Class"):
            topic = "停课（感恩节）"
        else:
            topic = CN_TITLE.get(s["title"], s["title"]) + (f"（{s['theme']}）" if s["theme"] else "")
        out.append(f"| {wk} | {s['date']} | {topic} | {' / '.join(mats) if mats else '—'} | {doc} |")
    out += ["", "课表为官网标注的 tentative 版本，会随课程推进增补讲义与视频。\n",
            "## 五、关键节点\n", "| 周 | 事项 | 日期 | 时间（太平洋时间） |", "| --- | --- | --- | --- |"]
    for d in deadlines:
        name = f"[{d['link']['label']}]({d['link']['href']})" if d["link"] else d["deadline"]
        out.append(f"| {d['week']} | {name} | {d['date']} | {d['time']} |")
    out += ["", "两项作业的初始代码仓库：[HW1 harness](https://github.com/cs329z/assignment1-harness) ｜ [HW2 harness](https://github.com/cs329z/assignment2-harness)。\n",
            "## 六、每周文档索引\n",
            "每个文档汇总该周两讲的讲义、视频、代码、必读与补充阅读，以及落在该周的提交节点。\n"]
    for wk in list(WEEK_META):
        code = WEEK_META[wk][0]
        if code in docs:
            out.append(f"- [{docs[code]['title']}]({docs[code]['url']})")
    out += ["", "## 七、仓库与同步约定\n",
            f"- GitHub：[{GH}]({GH})（公开 public）\n",
            f"- Gitee：[{GT}]({GT})（公开 public）\n",
            "- 目录结构：`docs/00-whitepaper.md` 对应本文档，`docs/weeks/W01…W12` 与飞书每周文档一一对应。\n",
            "- 同步方向：以 Markdown 为唯一源，先在仓库改，再回写飞书同名文档；讲义 PDF、论文与视频归档在飞书 Drive，仓库只保留链接索引，不托管文件本体。\n",
            "- 一键回写：`python scripts/sync.py --feishu`（抓官网重建 Markdown，并按上传清单重建资料索引）。\n",
            "## 八、资料存档（飞书 Drive）\n",
            "下载后的讲义、论文、博客与课程视频统一放在飞书云空间，按类别分子目录；仓库保持轻量，只放 Markdown 与索引。\n",
            "| 目录 | 内容 | 数量 | 链接 |", "| --- | --- | --- | --- |"]
    for stage, desc in (("slides", "讲义 PDF（官网未提供 pptx）"), ("readings", "论文与博客（PDF）"),
                        ("videos", "课程视频（高清 MP4）")):
        label, token = FOLDERS[stage]
        cnt = sum(len(v.get(stage, [])) for v in attach.values())
        out.append(f"| {label} | {desc} | {cnt} | [{label}]({FOLDER_URL.format(token)}) |")
    out += ["", "| 周次 | 讲义 | 阅读 | 本周文档 |", "| --- | --- | --- | --- |"]
    for wk in list(WEEK_META):
        code = WEEK_META[wk][0]
        cur = attach.get(code, {})
        doc = f"[{code}]({docs[code]['url']})" if code in docs else "—"
        out.append(f"| {code} | {len(cur.get('slides', []))} | {len(cur.get('readings', []))} | {doc} |")
    out += ["", "## 九、赞助方\n",
            "Google ｜ Thinking Machines。\n"]
    return "\n".join(out) + "\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--feishu", action="store_true", help="重建后回写飞书文档")
    args = ap.parse_args()

    docs = json.load(open(os.path.join(DOCS, "feishu-map.json"), encoding="utf-8"))
    schedule, deadlines = parse(fetch())
    attach = load_attachments()

    os.makedirs(WEEKS, exist_ok=True)
    written = []
    for week, (code, slug, _) in WEEK_META.items():
        md = build_week(week, schedule, deadlines, attach)
        path = os.path.join(WEEKS, f"{code}-{slug}.md")
        open(path, "w", encoding="utf-8").write(md)
        written.append((code, path))
    wp_path = os.path.join(DOCS, "00-whitepaper.md")
    open(wp_path, "w", encoding="utf-8").write(build_whitepaper(schedule, deadlines, docs, attach))
    print(f"updated {len(written)} week docs + 00-whitepaper.md")

    if not args.feishu:
        return
    for code, path in written:
        if code not in docs:
            print("skip (no feishu token):", code)
            continue
        r = subprocess.run(["lark-cli", "docs", "+update", "--doc", docs[code]["url"],
                            "--command", "overwrite", "--doc-format", "markdown",
                            "--content", "@" + path], capture_output=True, text=True, encoding="utf-8")
        print(code, "push", "ok" if r.returncode == 0 else "FAIL", r.stderr[:200])
    r = subprocess.run(["lark-cli", "docs", "+update", "--doc", docs["__whitepaper__"]["url"],
                        "--command", "overwrite", "--doc-format", "markdown",
                        "--content", "@" + wp_path], capture_output=True, text=True, encoding="utf-8")
    print("whitepaper push", "ok" if r.returncode == 0 else "FAIL", r.stderr[:200])


if __name__ == "__main__":
    main()

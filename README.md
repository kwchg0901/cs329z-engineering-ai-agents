# CS329Z · Engineering AI Agents 学习库

Stanford **CS 329Z: Engineering AI Agents**（Fall 2026）的个人学习仓库，按周整理官网公开的讲义、视频、代码与论文，并与飞书文档一一对应。

- 课程官网：https://cs329z.stanford.edu/
- 飞书白皮书：[CS329 白皮书](https://my.feishu.cn/docx/GFDFdx7TLoZ3Krxoj7FcTfGenkf)（课程定位、全季课表、关键节点、文档索引）
- 仓库：[GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents)（public） ｜ [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents)（public）

## 资料存档（飞书 Drive）

讲义、论文、博客与视频下载后统一放飞书云空间，仓库不托管文件本体，只在 md 里保留链接索引：

| 目录 | 内容 | 链接 |
| --- | --- | --- |
| 01 Slides 讲义 | 官网讲义 PDF 17 份（官网未提供 pptx） | https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc |
| 02 Readings 论文与博客 | reading list 去重后 57 篇（PDF） | https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc |
| 03 Videos 课程视频 | 官网 18 个 YouTube 视频的高清 MP4 | https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc |

## 目录结构

```
docs/
  00-whitepaper.md          课程总览，对应飞书「CS329 白皮书」
  weeks/
    W01-foundations-and-landscape.md
    W02-llm-builders-and-rag.md
    W03-tools-and-frameworks.md
    W04-patterns-and-memory.md
    W05-multi-agent-and-optimization.md
    W06-terminal-bench-and-data.md
    W07-data-selection-and-eval.md
    W08-andrew-ng-and-judge.md
    W09-swebench-and-safety.md
    W10-thanksgiving-recess.md
    W11-coding-and-proactive-agents.md
    W12-final-demo-day.md
```

每个周文档的结构固定为：本周概览表 → 本周资料（飞书存档链接）→ 逐讲（中文导读 / 官方英文摘要 / 讲义与视频 / 必读 / 补充阅读）→ 本周节点。讲义 PDF、论文与视频本体放在飞书 Drive，仓库只留索引。

## 每周文档（飞书）

| 周 | 主题 | 飞书文档 |
| --- | --- | --- |
| W01 | 第1周 · 基础与全景：什么是 Agentic 系统 | [飞书](https://my.feishu.cn/docx/BxqGdgY9Uosl6wxxrQBck7lMnsd) ｜ [md](docs/weeks/W01-foundations-and-landscape.md) |
| W02 | 第2周 · LLM 构建基础与 RAG | [飞书](https://my.feishu.cn/docx/SI33dFfecoZAeBxgtH1cZkMLnhe) ｜ [md](docs/weeks/W02-llm-builders-and-rag.md) |
| W03 | 第3周 · 工具调用与框架编排 | [飞书](https://my.feishu.cn/docx/CJXJdlrTEoXUGcxP7UwcSOEJn2f) ｜ [md](docs/weeks/W03-tools-and-frameworks.md) |
| W04 | 第4周 · 设计模式与记忆架构 | [飞书](https://my.feishu.cn/docx/Rvfedqw5YoeODYxTXQGcTBWnnxb) ｜ [md](docs/weeks/W04-patterns-and-memory.md) |
| W05 | 第5周 · 多智能体与优化 | [飞书](https://my.feishu.cn/docx/TT12dWeAvoXaMMxmKLTcCLLfnGd) ｜ [md](docs/weeks/W05-multi-agent-and-optimization.md) |
| W06 | 第6周 · Terminal-Bench 客座与 Agent 数据 | [飞书](https://my.feishu.cn/docx/MRywdXqBHo5dV4x5mIWcduXInJd) ｜ [md](docs/weeks/W06-terminal-bench-and-data.md) |
| W07 | 第7周 · 数据选择与评测基础 | [飞书](https://my.feishu.cn/docx/H5MxdsAkooPeB7x9p4scWlCAn7g) ｜ [md](docs/weeks/W07-data-selection-and-eval.md) |
| W08 | 第8周 · 吴恩达对话与 LLM-as-Judge | [飞书](https://my.feishu.cn/docx/N0vWdRGUJo6GANxY4kucR9S8nuh) ｜ [md](docs/weeks/W08-andrew-ng-and-judge.md) |
| W09 | 第9周 · SWE-bench 客座与 Agent 安全 | [飞书](https://my.feishu.cn/docx/XDhldSm4XoAWQHx1Eurcd5c6ndg) ｜ [md](docs/weeks/W09-swebench-and-safety.md) |
| W10 | 第10周 · 感恩节停课 | [飞书](https://my.feishu.cn/docx/VceYdkuJUo6DD9xU73kc8pHfnXb) ｜ [md](docs/weeks/W10-thanksgiving-recess.md) |
| W11 | 第11周 · 编码 Agent 与主动式 Agent | [飞书](https://my.feishu.cn/docx/TI8AdyWwfozsOCxguL9c951LnMh) ｜ [md](docs/weeks/W11-coding-and-proactive-agents.md) |
| W12 | 期末 · Demo Day 与最终交付 | [飞书](https://my.feishu.cn/docx/I2Sodg6uzoUe60xU5NJcNmD1nDf) ｜ [md](docs/weeks/W12-final-demo-day.md) |

## 同步脚本

```bash
python scripts/sync.py            # 重新抓取官网，重建 docs/ 下的 Markdown
python scripts/sync.py --feishu   # 重建后按 docs/feishu-map.json 回写飞书同名文档
```

脚本按官网当前课表重建每周文档，飞书文档 URL 不变；新增讲义、视频或截止日期后跑一次即可。`docs/feishu-map.json` 保存每篇文档的标题、URL 与 document_id。

资料索引部分读取 `D:\Proj\CS329-attachments\upload_manifest.json`（上传清单），把飞书 file_token 与链接自动写进每周文档；换机器可用环境变量 `CS329_ATTACH_DIR` 指到清单所在目录。

## 使用约定

- Markdown 是唯一内容源：先在 `docs/` 修改，再回写对应的飞书文档，避免两边各改一半。
- 课程材料以官网为准，官网会持续增补讲义与视频；发现官网更新时，先更新周文档的「课程材料」块。
- 本仓库为 public，可自由阅读；讲义与论文版权归原作者及 Stanford 所有，正文只放导读与链接，不搬运受版权保护的文件本体。

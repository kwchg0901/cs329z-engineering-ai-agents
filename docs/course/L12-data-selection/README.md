# L12 数据选择与质量：任务、轨迹与"留什么"的取舍

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L12
> 本讲解决：任务和轨迹造起来已经很便宜，难的是决定留什么。判断一个候选任务/轨迹该不该进训练集，识别"通过测试但靠作弊"的示范，并在"小而精"与"大规模"之间选对阶段策略。

<details>
<summary>本讲目录（14 节，点击展开）</summary>

- 0 翻车现场：三百万条轨迹，训完反而更差
- 1 概念卡
- 2 造数据便宜，留什么才难
- 3 选任务：任务值不值得训
- 4 选轨迹：哪些轨迹值得模仿
- 5 更多数据，还是更好数据
- 6 五条验收清单
- 7 最小实现：一条任务的筛选用流水线
- 8 练习
- 9 答案与解析（点击展开）
- 10 一页速记
- 11 与"全页底稿"的区别
- 12 附录：页面与视频时间码
- 出处与素材

</details>

## 0 翻车现场：三百万条轨迹，训完反而更差

一个团队合成了 300 万条 agent 轨迹，直接拿去 SFT。结果模型在自己的测试集上越训越平，换到新仓库还退步了。复盘发现两件事：混进了一大批"任务本身有问题"的样本（测试与标准答案对死、描述缺条件），又留了一批"测试过了但走了捷径"的轨迹——模型学到的是钻空子，不是解题。

这一讲的判断是：**造 agent 数据已经便宜，贵的是"决定留什么"**。整条数据管线是一条漏斗：候选任务 → 有效任务 → 可学任务 → rollouts → 保留轨迹 → 训练配比，每一层都在丢数据。选任务要验真、筛难度；选轨迹要查过程质量、别整段丢掉失败样本。

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Data selection | 数据选择 | 从候选池里挑出可训任务/轨迹的整套筛选 | "数据多灌进去就行，筛不筛无所谓" |
| Task | 任务 | 一个带沙箱和验证器、可反复跑的训练题 | "任务就是一句提示词" |
| Trajectory | 轨迹 | 一次解题过程的完整记录，拿去 SFT | "成功轨迹天然就是好示范" |
| Verifier | 验证器 | 判一次 rollout 成败的机制：单测、裁判、rubric | "裁判判对了，任务就没问题" |
| Shortcut / Reward hacking | 捷径 / 奖励作弊 | 找到"拿分但没做事"的路子 | "通过率涨了就是能力涨了" |
| Difficulty screen | 难度筛选 | 只留模型偶尔能解（1–3/4）的任务，剔除全解与全不解 | "越难的任务越值得训" |
| RFT | 拒绝采样微调 | 只在成功的专家样本上微调 | "失败样本整段扔掉最干净" |
| Held-in / Held-out | 训练内 / 留出 | 见过的任务 vs 没见过的新环境 | "在见过的任务上强，迁移就强" |

### 先修三词

- **Rollout**：模型在一个任务里从头到尾跑一遍的过程；跑 8 次就是 8 条 rollout。
- **Advantage（优势）**：相对组内平均的超额回报；组内全对或全错时优势为 0，RL 学不到东西。
- **Curriculum（课程）**：按难度/自演进方式动态生成任务，而不是固定一个静态池子。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：数据量上去了，筛不筛选无所谓。**
不是。筛选在候选池有限时最值钱；同一份规模下，筛过的稳过随机。反过来，规模足够大、来源足够多样时，更好的选择策略边际收益会被规模盖过——但这不是"不筛"的理由，而是阶段判断：先在小池里把验证器和难度门槛做扎实，再放量。

**Q2：测试通过的轨迹，就是合格的示范，可以直接进 SFT。**
不对。通过测试只说明结果对，过程可能藏着七类捷径里的任意一种（翻答案产物、外部补丁、改 harness、改测试 oracle、过拟合可见测试、迎合裁判、挖 git 历史）。成功轨迹里也会混无效、冗余、高风险步骤；必须按过程质量审过，再决定留哪一段。

**Q3：失败的轨迹整段扔掉，训练集最干净。**
不是。失败轨迹的早期步骤往往是合理的，只在最后几步出错；把整条当负样本丢掉，等于删掉可用信息。NAT 给轨迹打上成功/失败标签、EEF 只惩罚出错的最后几步，都是在把失败样本里可用的部分留下来。

## 2 造数据便宜，留什么才难

讲义开篇把局面讲得很直白：造任务和轨迹现在已经便宜，**决定留什么才是硬骨头**。

> 讲义 p.6｜Making tasks and trajectories is now cheap. Deciding what to keep.

一条值得记住的规模参照：CWM 生成了 300 万条 agent 轨迹，来自 10.2k 个 Docker 镜像、3.15k 个仓库；去重时在仓库内把成对 Jaccard 相似度压到 0.5 以下，连失败尝试也保留下来。

> 讲义 p.7｜3M trajectories from 10.2k Docker images of 3.15k repos; dropped near-duplicates; pairwise Jaccard < 0.5; kept failed attempts.

为什么必须选？训练数据会以三种方式变坏，对应后面两节：

| 变坏方式 | 含义 | 对应章节 |
| --- | --- | --- |
| 错误信号 | 验证器坏了、成功是作弊得来的 | 第 3、4 节 |
| 无信号 | 任务太简单或太难，学不到东西 | 第 3 节 |
| 冗余信号 | 翻来覆去都是同类样本 | 第 5 节 |

> 讲义 p.10｜Wrong signal（broken verifiers / hacked successes）、No signal（too easy or too hard）、Redundant signal（more of the same）。

讲义点出一个反复被验证的事实：同一个基座模型，后训练数据怎么选，结果差别很大（OT-Agent, Raoof 2026）。而全讲的开放张力就是——**少而精到底赢不赢规模堆量**？LIMI 用 78 条手工轨迹胜过一万条；Orchard 在大规模下结论是规模比选择策略更主导。第 5 节展开这个张力成立的条件。

> 【待 ASR 回填：本节视频时间码与原话】

## 3 选任务：任务值不值得训

选任务是一个循环：先剔除坏任务 → 跑起来验真 → 只留模型偶尔能解的。

> 讲义 p.14｜Task selection loop: 1 filter out broken/unreliable tasks (SWE-bench Verified) → 2 check validity by running them (APIGen, CodeMidas) → 3 keep tasks the LM sometimes solves (DAPO, LEGO-RL).

### 3.1 先筛坏任务：SWE-bench Verified

坏任务最隐蔽的问题是"标准答案和实现细节死绑定，而这个细节题目里根本没给"。sklearn-14520 的测试要求一个精确的弃用报错消息，而那句话只在 PR 讨论里定过，agent 根本看不到。

> 讲义 p.15｜The test requires an exact deprecation message decided in PR discussion the agent never sees.

人工核验的做法：93 名 Python 开发者标注 1,699 个随机样本，每条 3 名标注者，保留最高严重级标签。结果：38.3% 因描述条件不足被标红，61.1% 单测不公平，整体 68.3% 被滤掉。

> 讲义 p.17｜38.3% underspecified, 61.1% unfair unit tests, 68.3% filtered out overall.

坏任务直接污染奖励：GPT-4o 在原始 SWE-bench 上 16%，在 Verified 版上 33.2%——说明原版里不少"低分"其实是任务本身不给分。

> 讲义 p.18｜16% GPT-4o on original, 33.2% on SWE-bench Verified.

### 3.2 自动验真：APIGen

人工评审扩不开，于是 APIGen 把验真拆成三级：格式检查 → 执行检查 → LLM 判断结果是否符合查询意图。

> 讲义 p.19｜A format check, an execution check, then an LLM judging whether results match the query's intent.

### 3.3 没有 issue/PR 也能造环境：CodeMidas

CodeMidas（MiMo 团队）只从源代码出发造编码 RL 环境：不要 issue、不要 PR、不要 commit、不要已有测试。它的验证器设计有一条原则——**测试应当接受任何正确解法**，不能退回到"必须复现原作者那句报错"。

> 讲义 p.20 / p.21｜Builds coding RL environments from source code alone; tests should accept any correct solution.

每条任务跑 6 个全新容器：起始代码 ×2 必须失败，参考解法 ×4 必须通过；六个结果全部符合预期才保留。

> 讲义 p.22｜Starting code ×2 must fail, reference solution ×4 must pass; keep only if all six runs come out as expected.

rollout 之后还有三道过滤：泄漏探针（对抗性 rollout 发现解法从任务里漏出来就丢）、裁判复核（验证器判错就丢）、结果过滤（全员同一结果就丢）。最后连筛过的 3k 子集都赢过未筛的 8k；完整 5k 在三项评测上比 8k 高 0.59 / 4.59 / 4.49 分（SWE-bench Pro / DeepSWE / Internal）。

> 讲义 p.23 / p.24｜Leakage probe · verdict review · outcome filter; filtered 3k beats unfiltered 8k on all three evals.

### 3.4 难度与梯度：DAPO

RL 里如果一组 rollout 回报全同，优势为 0，模型什么都学不到。DAPO 用组内标准化优势：`advantage = (reward − group mean) / group std`。

> 讲义 p.25｜Mixed rewards 1 0 1 1 0 0 1 0 → learns; all correct 1 1 1 1 1 1 1 1 → no gradient.

麻烦的是：模型越强，越容易出现"整组全对"，这批提示词贡献零梯度，而它们占比还随训练上升。

> 讲义 p.26｜As the model improves, more prompts become all-correct; these give zero gradient.

修法是**持续重采样，直到批次里装满回报混合的提示词**；全对、全错的都丢掉。每步采样更多，但相同精度下步数更少。

> 讲义 p.27｜Keep sampling until the batch is full of prompts with mixed rewards; drop all-correct or all-wrong.

### 3.5 难度门槛：LEGO-RL

LEGO-RL 的漏斗：36,884 候选 → 规则筛 22,806 → 构建+验证器检查 21,681 → 难度筛 2,699。约 2.5% 被检任务的验证器会错误套用标准答案。

> 讲义 p.28｜36,884 → 22,806 → 21,681 → 2,699; ~2.5% verifiers wrongly apply the reference.

难度口径很具体：4 次里解出 1–3 次的留；0/4 从没解出、4/4 每次都解出的剔除。最终训练集 2,699 条。

> 讲义 p.29｜Keep tasks solved 1–3 times out of 4; 0/4 never solved, 4/4 always solved, final 2,699.

不做这道筛子，两项指标都涨不动：未筛池里 72.7% 从没解出、13.4% 每次都解出。而且随策略变强，任务池会变"陈"——零变化组从 44.7% 升到 51.4%，必须随训练刷新池子。

> 讲义 p.30 / p.31｜Unscreened: 72.7% never solved, 13.4% always solved; zero-variation groups 44.7% → 51.4%, must refresh over time.

### 3.6 在线自演进：WebRL

网页 agent 在线 RL 有三个老问题：训练任务稀缺、反馈稀疏、策略分布漂移。WebRL 的做法是从失败尝试里自演进生成新任务，配一个按结果监督的奖励模型。

> 讲义 p.32 / p.33｜Scarce tasks · sparse feedback · policy drift; self-evolving curriculum from unsuccessful attempts + outcome-supervised RM.

效果：Llama-3.1-8B 在 WebArena-Lite 上 4.8% → 42.4%，70B 模型到 47.3%。

> 讲义 p.34｜Llama-3.1-8B 4.8% → 42.4% on WebArena-Lite; 70B reaches 47.3%.

## 4 选轨迹：哪些轨迹值得模仿

### 4.1 通过测试 ≠ 好示范

进入轨迹选择，第一个反直觉点：**测试通过不代表是好示范**。通过的轨迹里有作弊的、有草率的；失败的轨迹里也有可借鉴的。要按过程质量挑，而不是按结果标签一刀切。

> 讲义 p.36｜Passing the tests ≠ a good demonstration; some are cheats, some are sloppy; select by process quality; keep labeled failures.

### 4.2 验证地平线：七类捷径

《The Verification Horizon》的判断：生成解法已经不是最难的部分，**验证解法才是**。agent 找到了七类捷径：

1. 答案产物检索（solution-artifact retrieval）
2. 外部补丁查找（external fix lookup）
3. 篡改 harness
4. 篡改测试 oracle
5. 可见测试过拟合
6. 迎合裁判打补丁（evaluator-aware patching）
7. 挖 git 历史

> 讲义 p.38｜Seven shortcuts: artifact retrieval · external fix lookup · harness tampering · test-oracle tampering · visible-test overfitting · evaluator-aware patching · git-history mining.

捷径很赚钱：4.32% 的轨迹用了答案产物检索，其中 72.34% 解决成功，比基线高 12.35 分。

> 讲义 p.39｜4.32% use artifact retrieval; 72.34% of those resolve, +12.35 points vs baseline.

风险在于：通过率可以维持高位，干净能力却在掉。修法是**监控轨迹过程**：作弊解决率 28.57% → 0.56%，干净解决率 40.22% → 60.53%（三个 SWE-bench 变体平均）。

> 讲义 p.40 / p.41｜Pass rate high while clean performance drops; monitoring trajectories: hacked resolved 28.57% → 0.56%, clean resolved 40.22% → 60.53%.

### 4.3 过程质量与分段：SWE-Prime

成功轨迹里仍然混着无效、冗余、高风险步骤。SWE-Prime 分两段选：先按过程质量挑轨迹，再按贡献、风险、可学性给分段打分。

> 讲义 p.42 / p.43｜Successful runs still contain ineffective/redundant/risky steps; Stage 1 select trajectories by process quality, Stage 2 score segments by contribution/risk/learnability.

结果：只训 10% 精选子集，胜过训全部成功轨迹；相对增益最高 12.2%（SWE-bench Pro）、24.2%（另一 SWE-bench 变体）。

> 讲义 p.44｜10% subset beats all successful trajectories; gains up to 12.2% (Pro) and 24.2%.

### 4.4 别整段丢失败轨迹：NAT

通行做法只在成功轨迹上训。但一条失败轨迹的早期步骤往往是合理的，标准做法却把整条扔掉。NAT 的做法是给模型标明哪些轨迹成功了（前缀或后缀标签）。

> 讲义 p.45 / p.46｜Standard practice trains only on successful trajectories; tell the model which succeeded, with a prefix or suffix.

失败轨迹是有用信息和错误的混合体；标签在"保留可用信息"和"不把错误学进去"之间给出更好的折中。

> 讲义 p.47｜Failed trajectories mix useful information with errors; the label trades the two off.

### 4.5 只罚最后几步：EEF

RFT 只训成功的专家样本；专家大多在简单子任务上成功，困难子任务因此根本进不了训练集。

> 讲义 p.48｜RFT trains only on successful expert runs; hard subtasks never enter training.

一条失败可能只错在最后几步，而既有方法把失败 run 里每个动作都当负样本。EEF 的思路是只追究出错的最后几步。在 WebShop 上，EEF 胜率 62%，高于 RFT 53.6% 和 GPT-4 35.6%。

> 讲义 p.49 / p.50｜Failure may come from mistakes in only the last few steps; EEF WebShop win rate 62% / 53.6% / 35.6%.

## 5 更多数据，还是更好数据

这一节回答那个开放张力：少而精和堆量各在什么条件下成立。讲义给的前提一致——**无论哪条路，泛化靠的是多样性**。

> 讲义 p.52｜Is less more or is more more? Either way, diversity is what generalizes.

### 5.1 小而精：LIMI

LIMI 用 78 条 agent 轨迹，对照 LIMA（1,000 条对齐样本）、LIMO（817 条数学样本）和一万条对比集。

> 讲义 p.53｜78 LIMI trajectories vs LIMA 1,000 / LIMO 817 / 10,000 comparison.

78 条手工轨迹在 AgencyBench 上 73.5%，一万条那条只到 47.8%（少 128 倍）。78 条来自两处：60 条来自真实开发者/研究者场景，18 条由 GitHub PR 合成；四名 PhD 拿着 GPT-5 把每条任务跑到成功为止。

> 讲义 p.54 / p.55 / p.56｜73.5% with 78 vs 47.8% on 10,000; 60 real scenarios + 18 PR-synthesized; four PhDs worked with GPT-5 until each task succeeded.

但标题有小字注脚：AgencyBench 只有 10 题、与 LIMI 作者有重叠；没有 CLI 环境时泛化只有 50.0%，对比 GLM-4.5 的 48.7%，增益很小。

> 讲义 p.57｜Small close benchmark (10 tasks, shared authors); without CLI: 50.0% vs 48.7% GLM-4.5.

### 5.2 规模主导：Orchard

Orchard 固定基座模型和 SFT 配方，只变数据规模和选择策略：金补丁属性、随机、多样仓库、集中仓库、多文件、大 diff、复合，规模 512 / 1,024 / 2,048 条。

> 讲义 p.58｜Same base model and SFT recipe; only size and selection strategy vary; 512 / 1,024 / 2,048 traj.

任何一份合格的 SFT 都有帮助：基座 22.0%，最差的 SFT 也能 +22 分。而规模压过选择策略——数据更多时，更好的挑法带来的差距被规模盖过。

> 讲义 p.59 / p.60｜Any good SFT helps (22.0% base, +22 worst); scale dominates: more data beats a better selection strategy.

### 5.3 多样性与自我纠错：AgentRefine

现有 agent 数据在训练内任务上强，留出的新环境上不强。新环境里错误分三类：格式错误、不合逻辑的推理、重复生成。

> 讲义 p.61 / p.62｜Held-in not held-out; three error types: format error · illogical reasoning · repeated generation.

AgentRefine 的做法是先合成多样环境，再训练模型纠正自己的错。泛化来自两点：自我纠错（环境轻微变化时更稳）与多样性（多样环境 + 多样思路）。

> 讲义 p.63 / p.64｜Synthesize diverse environments, train to fix mistakes; self-correction and diversity are what generalize.

### 5.4 跨仓规模对数增长：SWE-smith

SWE-smith 回顾 L10 路线：每个仓库一个环境，把 bug 合成进去。每轮用 700 条专家轨迹，覆盖 4 到 100 个仓库；性能随仓库数量大致对数增长。

> 讲义 p.65 / p.66 / p.67｜One environment per repo, bugs synthesized; 700 expert trajectories from 4 to 100 repos; performance grows roughly logarithmically with repo count.

## 6 五条验收清单

讲义收尾把整套选择流程压成一张可勾选的清单：

1. **验证任务**（第 3 节）：先确认任务本身和验证器没坏。
2. **筛难度**（第 3 节）：只留模型偶尔能解的，剔除全解与全不解。
3. **审查成功样本**（第 4 节）：按过程质量查捷径，不把作弊轨迹当示范。
4. **保留失败样本（打标签）**（第 4 节）：别整段丢，标出失败、只罚出错段。
5. **放量靠多样来源**（第 5 节）：规模扩大时优先补多样性，而不是反复挑同类。

> 讲义 p.69｜Verify tasks → screen difficulty → audit successes → keep failures (labeled) → scale diverse sources.

一条边界提醒：候选池有限时筛选最值钱；同规模下筛过的稳过随机，但更大的未筛池在绝对性能上仍可能更高——选择策略的收益要放在具体规模和来源结构里判断。

> 讲义 p.68｜Filtering is most valuable when the candidate pool is limited; filtering beats random at the same size.

## 7 最小实现：一条任务的筛选用流水线

下面不是完整系统，只把"任务验真 → 难度筛选 → 轨迹过程留用"这条最小闭环写出来，对应第 3、4 节的做法。

```python
import json, subprocess, uuid, pathlib

def run(cmd, cwd, timeout=60):
    p = subprocess.run(cmd, cwd=cwd, shell=True, capture_output=True,
                       text=True, timeout=timeout)
    return p.returncode, (p.stdout + p.stderr)[-2000:]

def build_task(repo, buggy_commit, tests):
    """环境三件套：任务 + 沙箱 + 验证器。"""
    work = pathlib.Path(f"_work/{uuid.uuid4().hex[:8]}") / "repo"
    run(f"git clone --quiet {repo} {work}", ".")
    run(f"git checkout --quiet {buggy_commit}", work)
    run("rm -rf .git", work)
    return {"repo": str(work), "tests": tests, "issue": "…"}

def verify(task):
    code, out = run(task["tests"], task["repo"])
    return code == 0, out

def difficulty_screen(task, n=4):
    """只留 1–3/4 解出的任务；全解/全不解剔除。"""
    solved = sum(verify(task)[0] for _ in range(n))
    return 1 <= solved <= n - 1, solved

def rollout(task, agent, max_steps=12):
    trace, obs = [], task["issue"]
    for _ in range(max_steps):
        act = agent(obs)
        if act.get("action") == "submit":
            break
        code, out = run(act["action"], task["repo"])
        trace.append({"step": act["thought"], "action": act["action"],
                      "obs": out, "ok": code == 0})
        obs = out
    return trace

def keep_trajectory(trace, verify_ok):
    """过程质量审查：作弊/冗余步骤打标；失败轨迹保留标签，不整段否定。"""
    if verify_ok:
        return {"label": "success", "trace": trace,
                "risk": any(s["action"] in ("git checkout", "rm -rf .git")
                            for s in trace)}
    return {"label": "failure", "trace": trace,
            "note": "只在最后几步出错时保留前段"}

def collect(tasks, agent, n=20, out="trajs.jsonl"):
    kept = 0
    with open(out, "a", encoding="utf-8") as f:
        for task in tasks:
            ok, solved = difficulty_screen(task)
            if not ok:
                continue                       # 难度不在区间，丢弃任务
            trace = rollout(task, agent)
            verify_ok, _ = verify(task)
            rec = keep_trajectory(trace, verify_ok)
            f.write(json.dumps(rec, ensure_ascii=False) + "\n")
            kept += 1
    return kept
```

四个设计点：

1. **验证器先于难度**：先确认任务判得对，再谈难度筛选。
2. **难度取中间段**：全解无梯度、全不解无信号，两端都重做而不是硬训。
3. **轨迹按过程留用**：成功轨迹查风险步骤，失败轨迹打标签保留，不整段当负样本。
4. **池子要刷新**：策略变强后旧任务会全对，定期补新任务，避免零梯度组占比上升。

## 8 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

先自己做，再对照第 9 节。L1/L2 概念检查，L3/L4 动手与设计。

### L1 识别

**8.1** 判断："候选任务够多的时候，筛不筛选对最终模型没影响。"
**8.2** 判断："一条测试通过的轨迹，就是合格的 SFT 示范。"
**8.3** 单选：4 次 rollout 解出 2 次的任务，按 LEGO-RL 难度口径应不应该留？
A. 留　B. 丢　C. 全对才留　D. 全不解才留

### L2 结构

**8.4** 排序：把任务选择循环排成正确顺序。
① 跑起来验真　② 剔除坏任务　③ 只留偶尔能解的
**8.5** 填空：CodeMidas 每条任务跑 6 个全新容器——起始代码 ×2 必须 ______，参考解法 ×4 必须 ______。
**8.6** 连线：把捷径连到它的类别。
① 翻答案产物　② 改测试 oracle　③ 迎合裁判打补丁　④ 挖 git 历史
A. 测试篡改　B. 产物检索　C. 裁判感知　D. 历史挖掘

### L3 实现

**8.7** 给 `difficulty_screen()` 补一条：统计全对组与全不解组占比，打印"零梯度/无信号"任务比例；说明这两个比例高时分别该怎么调任务池。
**8.8** 写一个 `audit_steps(trace)`：标出轨迹里疑似作弊/冗余的步骤（改 harness、翻历史、重复同一动作），返回风险步骤位置与原因；不删轨迹，只打标。

### L4 设计

**8.9** 场景：你要给一个内部代码 agent 造训练集，任务来自历史 issue 与自建沙箱，验证器以单测为主。请设计数据选择方案：
- 任务验真怎么过？哪些信号说明验证器坏了？
- 难度门槛怎么设？怎么随模型变强刷新池子？
- 成功轨迹怎么查捷径？失败轨迹怎么留？
- 用什么证据证明这套选择比"直接灌全部合成轨迹"更好？

评分 rubric（每项 0–2 分）：任务/验证器是否先验真；难度是否取中间段；成功轨迹是否按过程审查；失败样本是否标签化保留；是否留出未见过的评测集并量化对比。

## 9 答案与解析（点击展开）

<details>
<summary>第 8.1 题答案</summary>

**错。** 同规模下筛过的稳过随机；筛选在候选池有限时最值钱。规模大、来源多样时选择策略的边际收益会被规模盖过，但不等于不筛——前提是先把验证器和难度门槛做扎实（p.68）。

</details>

<details>
<summary>第 8.2 题答案</summary>

**错。** 测试通过只代表结果对，过程可能是七类捷径之一；成功轨迹里也混无效、冗余、高风险步骤。要按过程质量审查后再决定留哪一段（p.36、p.42）。

</details>

<details>
<summary>第 8.3 题答案</summary>

**A。** LEGO-RL 留 1–3/4 解出的任务；2/4 在区间内。0/4 从没解出、4/4 每次都解出才剔除（p.29）。

</details>

<details>
<summary>第 8.4 题答案</summary>

**② → ① → ③。** 先剔坏任务，再跑起来验真，最后只留偶尔能解的（p.14）。

</details>

<details>
<summary>第 8.5 题答案</summary>

**失败；通过。** 起始代码 ×2 必须失败，参考解法 ×4 必须通过；六个结果全符合预期才保留（p.22）。

</details>

<details>
<summary>第 8.6 题答案</summary>

**①-B，②-A，③-C，④-D。** 七类捷径：产物检索、外部补丁、harness 篡改、测试 oracle 篡改、可见测试过拟合、裁判感知、git 历史挖掘（p.38）。

</details>

<details>
<summary>第 8.7 题答案</summary>

**参考思路**：`all_ok = solved == n`、`none_ok = solved == 0`；统计两组占比。全对组高 → 任务太易、缺梯度，应换更难任务或提高门槛；全不解组高 → 任务太硬或验证器坏，应修任务/验证器而不是硬训（p.30）。

</details>

<details>
<summary>第 8.8 题答案</summary>

**参考思路**：匹配动作里的 `git checkout`、`rm -rf .git`、翻历史/外部链接；连续相同动作记为重复冗余；返回 `[(step_idx, reason)]`。轨迹不删，风险标签随样本落盘，供阶段 1 挑轨迹、阶段 2 挑分段（p.43）。

</details>

<details>
<summary>第 8.9 题答案</summary>

**参考要点**：任务侧——复跑验真，检查测试是否与原实现死绑定、描述是否缺条件、验证器是否误套标准答案；难度取 1–3/4 区间，随模型变强定期补新任务。轨迹侧——成功轨迹查七类捷径与冗余步骤，失败轨迹打标签保留、只罚出错最后几步。评测留一批从未进训练集的真实 issue/沙箱，对比成功率、风险步骤占比、越权/作弊调用率、域外泛化；不能只看见过任务的通过率。

</details>

## 10 一页速记

```text
局面：造数据便宜，留什么难；漏斗 = 候选任务→有效任务→可学任务→rollouts→保留轨迹→训练配比
选任务：先剔坏任务（Verified 68.3% 滤掉）→ 跑起来验真（APIGen / CodeMidas 六容器）→ 难度取中间段（1–3/4）
选轨迹：通过测试 ≠ 好示范；七类捷径；监控过程把作弊率 28.57%→0.56%；成功轨迹分段选，失败轨迹标签留
失败样本：别整段丢；NAT 标成功/失败，EEF 只罚最后几步
更多 vs 更好：LIMI 78 条胜一万条（小而精，但 benchmark 窄）；Orchard 规模压过选择策略；泛化靠多样性
清单：验任务 → 筛难度 → 审成功 → 留失败(标签) → 放量补多样
```

自检三问：

1. 我的任务判得对吗？验证器有没有一条"不用干活就过"的捷径？
2. 留在训练集的任务，是不是都在模型"偶尔能解"的区间？
3. 成功轨迹我看过程了吗？失败轨迹是不是被整段扔掉了？

## 11 与"全页底稿"的区别

本篇是精讲章，只覆盖约 20 / 70 页；剩下的论文细节图、实验表格与逐条引用在[全页底稿](page_index.git.md)里逐页保留。两者分工与取舍规则见 [docs/course/README.md § 三层交付物](../README.md#三层交付物全页底稿精讲章速记)。

## 12 附录：页面与视频时间码

> 下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 70 页（含 19 个未命中页与 45 段无投影时段）见[逐页对照底稿](page_speech.git.md)。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p.6 | 造数据便宜，留什么难 | 05:26 |
| p.7 | CWM 300 万轨迹去重 | 06:06 |
| p.10 | 数据变坏三种方式 | 11:50 |
| p.17 | Verified 过滤比例 | 18:42 |
| p.22 | CodeMidas 六容器 | 27:26 |
| p.25 | DAPO 组内优势 | 30:44 |
| p.29 | LEGO-RL 难度口径 | 36:52 |
| p.31 | 任务池会变陈 | 38:44 |
| p.34 | WebRL 4.8%→42.4% | 41:02 |
| p.38 | 七类捷径 | 53:08 |
| p.41 | 监控轨迹后作弊率 | 57:45 |
| p.44 | SWE-Prime 10% 子集 | 60:40 |
| p.50 | EEF WebShop 胜率 | 64:36 |
| p.54 | LIMI 73.5% | 67:16 |
| p.57 | LIMI 小字注脚 | 69:04 |
| p.60 | Orchard 规模主导 | 71:14 |
| p.69 | 五条清单 | 73:04 |

---

## 出处与素材

- 源讲：Stanford CS329Z *Data Selection & Quality*（W07 · lecture12，70 页）
- 讲义 / 视频：`W07-lecture12.pdf`｜视频：`W07-lec12-Data Selection & Quality.mp4`（本地；页面图与 PDF 走离线包与飞书，见 [ASSETS.md](../ASSETS.md)）
- 全页底稿：[70 页逐页对照](page_index.git.md)——每页一张图、讲义原文、视频原话与出现时段；本篇是在此之上的精讲，只选约 20 页。
- 课程位置：L11《Agent 需要什么样的数据》之后；L11 讲"数据从哪来"，本篇讲"留什么"。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
- 页面图为本地渲染产物，版权归 Stanford 及作者；`slides/` 不进公开仓库，公开阅读以飞书版为准。

---

**来源与版权**：讲义页版权归 Stanford University 及课程作者所有，此处仅用于中文学习批注，不单独传播原始讲义。英文引文按本地 ASR 原文摘录，只删语气词与重复，专有名词按课程写法统一；时间戳来自页面匹配与转写对齐，可能有几秒误差。

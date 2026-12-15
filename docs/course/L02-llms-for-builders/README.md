# L02 给工程师的 LLM 基础（LLMs for Builders）

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L02
> 本讲解决：站在 LLM 栈最高层，看懂现代大模型的核心设计取舍——概率建模、解码策略、架构、训练三段式、推理瓶颈，以及这些取舍如何反过来约束 agent 的用法。这是一讲先修综述，重在"知道边界在哪"，不展开公式推导。

<details>
<summary>本讲目录（13 节，点击展开）</summary>

- 0 翻车现场：把模型当"会说话的数据库"
- 1 概念卡
- 2 什么是语言模型
- 3 采样与解码
- 4 架构：从 N-gram 到 decoder-only Transformer
- 5 训练：预训练、中间训练、后训练
- 6 推理：Prefill / Decode 与测试时扩展
- 7 面向 Agent 的用法：结构化 I/O 与上下文工程
- 8 练习
- 9 答案与解析（点击展开）
- 10 一页速记
- 11 附录：页面与视频时间码
- 出处与素材

</details>

## 0 翻车现场：把模型当"会说话的数据库"

同样一个模型，有人拿来查事实，发现它一本正经地编；有人拿来写代码，发现复杂任务一长就崩。复盘下来：前者忽略了模型是概率采样器、不是查询表；后者忽略了任务复杂度上升时零样本准确率会掉。这一讲先把模型"能做什么、不能做什么、为什么这样"讲清楚，后面 RAG、工具、框架都建立在这些边界上。

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Language Model | 语言模型 | 给一段 token 序列算概率的模型 | "LM 只预测单词" |
| Generative Model | 生成模型 | 学习数据分布、可从中采样 | "生成模型就是判别模型的别名" |
| Decoding | 解码/采样 | 从概率分布里选下一个 token 的策略 | "总是选概率最大的最好" |
| Transformer | Transformer | 以自注意力为核心的模型架构 | "Transformer 只有解码器一种" |
| Attention | 注意力 | 用 Q/K/V 加权汇聚相关信息 | "注意力是记忆单元" |
| Pretraining | 预训练 | 在大规模语料上做下一 token 预测 | "预训练后模型就已对齐" |
| Post-training | 后训练 | SFT、偏好学习等让模型适配任务 | "后训练就是再喂一遍语料" |
| Prefill / Decode | 预填充 / 解码 | 推理两阶段：算提示；逐 token 出字 | "推理两阶段瓶颈相同" |
| Context Engineering | 上下文工程 | 决定往 agent 上下文里放什么、放多少 | "上下文越长越好" |

### 先修三词

- **Token**：模型处理的最小单位，可能是子词、字符或符号。
- **Loss（损失）**：训练目标，通常是交叉熵，衡量预测下一 token 的差距。
- **Fine-tuning（微调）**：在预训练权重上用任务/偏好数据继续训练。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：语言模型是判别式模型，只是在分类。**
不是。建模整个 token 序列概率的 LM 是生成式的，因此可以从中采样；判别模型只学区分类别（如逻辑回归、SVM）。记号容易让人看错，但 LM 本质是生成模型。

**Q2：解码永远选概率最高的 token 最稳。**
不一定。贪心/最高概率在数学、代码这类需要确定输出的任务上合适；创意写作更需要多样性。温度、top-p/top-k、beam search 各有取舍，要按任务选。

**Q3：把所有相关信息都塞进上下文，效果最好。**
相反。上下文会"腐烂"：塞得越臃肿，模型越抓不住重点。上下文工程要主动取舍、去冗余，并靠压缩/总结保留关键信息，而不是全量堆叠。

## 2 什么是语言模型

语言模型给一个 token 序列算概率：从第一个 token 到最后一个，连乘"当前 token 在前面 token 条件下的概率"。讲义用 "The class was about…" 一串条件概率演示，每一步都在给定前文后算下一个词。

> 讲义 p.006–009｜Probability of a sequence = product of token probability given previous tokens.

生成 vs 判别：生成模型学数据分布（朴素贝叶斯、扩散模型这类），判别模型学区分类别（逻辑回归、SVM）。LM 建模序列分布，属于生成式，所以能采样。

> 讲义 p.010–013｜Generative: learn distribution; Discriminative: learn classes; LMs are generative, we can sample from them.

## 3 采样与解码

给定前文，下一个 token 是一个分布（about 0.3171、to 0.0491……），不必总选概率最大的。常见策略：

- **Greedy**：每步取最高概率。
- **Nucleus / Top-p / Top-k**：限制候选集合，提升多样性。
- **Temperature（温度）**：把概率除以温度 T 再归一化，T 低更集中、T 高更平。
- **Beam Search**：保留多条候选序列，按整体概率择优。

> 讲义 p.014–021｜Sampling: greedy, nucleus, top-p/top-k; temperature divides probabilities and renormalizes; beam search.

取舍要点：温度与 top-p/top-k 调节多样性；数学/代码更可预测（偏低温度），创意写作可偏高。

> 讲义 p.022｜Math/Code more predictable (lower temperature); creative writing may benefit from higher.

## 4 架构：从 N-gram 到 decoder-only Transformer

简史：N-gram（2010 前）→ 第一代神经 LM（2003）→ RNN LM（2010）→ LSTM（1997 发明、2014 流行于 LM）→ Transformer（2017）。

> 讲义 p.025｜N-gram → neural LM 2003 → RNN 2010 → LSTM → Transformer 2017.

Transformer《Attention Is All You Need》(2017)。当前主流是 **decoder-only**：嵌入 + 位置嵌入，堆叠 N 个 Transformer block，每个 block 含多头因果自注意力 + 前馈网络，最后经 LM head 与 softmax 出词表概率。

> 讲义 p.026–031、p.049–059｜Decoder-only: embedding + positional embedding; block × N; multi-head causal self-attention + FFN; LM head; softmax.

注意力内部：输入经 W_Q/W_K/W_V 投影出 Q/K/V，因果掩码禁止看未来，除以 √d_k 后 softmax，再经 W_O 投影回模型维度，带残差与层归一化。多头就是多组权重矩阵分别算注意力、拼接再投影。

> 讲义 p.035–048｜Q/K/V; causal mask; √d_k; softmax; W_O; residual; layer norm; multi-head.

对比 RNN：注意力的顺序操作是 O(1)，对 GPU 并行训练是巨大利好；但注意力复杂度随序列长度 O(n²)，长上下文变贵。于是出现线性注意力：更快、显存更省，但长上下文表现更吃力。实践中常把全局注意力与线性注意力混合使用。

> 讲义 p.061–089｜Attention vs Recurrence: O(1) sequential, O(n²) sequence length; linear attention faster/cheaper but struggles on long context; mix global and linear.

> 注：上下文长度不是越长越好，超出有效注意力范围后利用率会下降（p.085）。

## 5 训练：预训练、中间训练、后训练

### 5.1 损失与预训练

训练目标是下一 token 的交叉熵损失。预训练在大规模多样化语料上做下一 token 预测：HTML、网页、论坛（如 AnimeSuki Forum）、Pile（800GB 多样化数据集）等；还要做数据混合配比。

> 讲义 p.093–107｜Cross-entropy loss; pretraining data: HTML, web, forums, Pile 800GB; data mixing.

### 5.2 中间训练（Midtraining）

介于预训练与后训练之间：把数据配比调得更聚焦；留意"微调者谬误"——什么时候该调数据、什么时候该直接上后训练；它是预训练与后训练之间的桥。

> 讲义 p.108–111｜Midtraining: change data mix; finetuner's fallacy; bridges pretraining and posttraining.

### 5.3 后训练（Posttraining）

- **指令微调 SFT**：按指令格式教模型完成任务。
- **从人类偏好学习**：RLHF/DPO 一类，对齐到人类偏好。
- **人类反馈的问题**：成本、偏差、覆盖有限。
- **RLVR（可验证奖励的强化学习）**：用可自动验证的结果作奖励。
- **Agent 专项训练**：如 SWE-smith 一类面向 agent 场景的数据与训练。

> 讲义 p.112–118｜Instruction finetuning; human preferences; problems with human feedback; RLVR; agent-specific training (SWE-smith).

## 6 推理：Prefill / Decode 与测试时扩展

### 6.1 推理两阶段与硬件

- **Prefill**：一次性把提示算完，产出 KV cache。
- **Decode**：逐 token 生成，每步依赖前一步。
- **GPU 与 Roofline 模型**：区分算力受限与带宽受限，两阶段瓶颈不同。

> 讲义 p.119–134｜Prefill and decode; GPUs; roofline performance model.

工程指标包括吞吐、延迟等；**投机解码**用小模型先草拟、大模型校验，换取解码提速。

> 讲义 p.135–137｜Metrics; speculative decoding.

### 6.2 测试时扩展（Test-time Scaling）

推理时投入更多计算：思维链（CoT）、推理型模型、可设推理档位。没有验证器时，用 **Self-Consistency** 重复采样、聚合一票。

> 讲义 p.138–148｜Inference/test-time scaling; chain of thought; reasoning LLM; set reasoning level; repeated sampling; self-consistency without verifier.

## 7 面向 Agent 的用法：结构化 I/O 与上下文工程

### 7.1 结构化 I/O 与约束解码

Agent 要把输出接给程序，需要可解析的结构化输入输出：约束解码保证输出落在合法格式/类别内；DSPy Signature 把输入/输出契约显式写下来；分类器、System One 模型也用于约束模型；工具调用就是典型的结构化输出场景。

> 讲义 p.151–159｜Structured I/O; constrained decoding; DSPy signatures; classifiers; System One models; tool calling example.

### 7.2 上下文工程

agent 上下文里放什么：任务、历史、工具、记忆、观察。但不能什么都往里塞——会出现 **Context Rot（上下文腐烂）**：内容越臃肿，有效信息越难被注意。

> 讲义 p.160–165｜What goes in the context; context rot; no one universal way to build context.

要点：避免臃肿，用经验/评测判断上下文取舍；**Compaction（压缩）** 把长历史总结成紧凑表示；递归 LM（RLM）一类结构用递归方式处理长历史。

> 讲义 p.166–173｜Avoid bloat; evaluate context choices empirically; compaction; recursive LMs (RLMs).

## 8 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

### L1 识别

**8.1** 判断："建模整个 token 序列概率的语言模型是判别式模型。"
**8.2** 判断："解码时每步都取概率最大的 token，对所有任务都最优。"
**8.3** 单选：decoder-only Transformer block 里不包含哪一项？
A. 多头因果自注意力　B. 前馈网络　C. 全局词表嵌入层（重复在每个 block）　D. 残差连接

### L2 概念

**8.4** 填空：训练三段式：______、______、______。
**8.5** 配对：把推理两阶段与特征配对。
① Prefill　② Decode
A. 逐 token 生成、依赖前一步　B. 一次性算完提示、产出 KV cache
**8.6** 简答：为什么上下文不是越长越好？给出两个信号。

### L3 实现

**8.7** 为一个工具调用写一份结构化输出契约（字段名、类型、必填），说明约束解码在哪个环节保证合法。
**8.8** 写一个上下文组装思路：给定任务、历史对话、工具清单、近期观察，说明哪些进入上下文、哪些先压缩、哪些只留索引。

### L4 设计

**8.9** 场景：做一个代码修复 agent。请结合本讲边界设计：
- 解码档位/温度怎么选？为什么？
- 训练上 SFT、偏好学习、RLVR 各能解决什么？哪些可自动验证？
- 上下文怎么防腐烂？历史长了怎么压缩？
- 用哪些推理指标（吞吐/延迟/成本）和任务指标对比不同策略？

评分 rubric（每项 0–2）：解码选择与任务匹配；训练方式与可验证性判断；上下文防臃肿设计；指标区分推理性能与任务效果。

## 9 答案与解析（点击展开）

<details>
<summary>第 8.1 题答案</summary>

**错。** LM 建模序列概率、可采样，是生成式；判别模型只学分界（p.010–013）。

</details>

<details>
<summary>第 8.2 题答案</summary>

**错。** 最高概率适合数学/代码等确定输出；创意任务需要多样性，策略按任务选（p.021–022）。

</details>

<details>
<summary>第 8.3 题答案</summary>

**C。** block 内是多头因果自注意力 + 前馈 + 残差；词表嵌入只在输入端做一次（p.049–059）。

</details>

<details>
<summary>第 8.4 题答案</summary>

**预训练、中间训练、后训练。**（p.101–112）

</details>

<details>
<summary>第 8.5 题答案</summary>

**①-B，②-A。** Prefill 一次性算提示；Decode 逐 token 出字（p.120、p.123）。

</details>

<details>
<summary>第 8.6 题答案</summary>

**参考要点**：上下文臃肿会导致 context rot，注意力抓不住重点；信号：长历史后任务准确率下降、关键信息被淹没、上下文长度超过有效利用范围（p.085、p.163–164）。

</details>

<details>
<summary>第 8.7 题答案</summary>

**参考思路**：契约含工具名、参数字段（类型/必填）、返回格式；约束解码在生成阶段把合法词表/语法限制住，避免模型吐出不可解析文本（p.151–154、p.159）。

</details>

<details>
<summary>第 8.8 题答案</summary>

**参考思路**：任务与系统提示常驻；工具清单按相关性检索；近期观察保留原文，远期历史压缩成摘要；只留索引的部分（长文档、旧事件）用时再取（p.160–171）。

</details>

<details>
<summary>第 8.9 题答案</summary>

**参考要点**：代码修复选低温度/确定性解码；SFT 教修复流程，偏好学习打磨风格与取舍，RLVR 用"测试通过"这类可验证奖励；上下文定期压缩、只留报错与改动摘要；推理指标看吞吐/延迟/成本，任务指标看修复成功率、平均轮次、测试通过率。

</details>

## 10 一页速记

```text
LM = 序列概率连乘；生成式，可采样
解码：greedy / nucleus(top-p,k) / 温度 / beam；确定性任务低温，创意任务提多样
架构：N-gram → RNN/LSTM → Transformer；decoder-only：多头因果注意力 + FFN ×N；注意力 O(n²)，线性注意力快但长上下文弱，可混合
训练：预训练（下一 token）→ 中间训练（聚焦数据）→ 后训练（SFT / 偏好 / RLVR / agent 专项）
推理：Prefill 算提示出 KV，Decode 逐字出；roofline 分算力/带宽瓶颈；投机解码提速；测试时扩展靠 CoT 与重复采样
Agent 用法：结构化 I/O + 约束解码；上下文工程防 context rot，靠压缩与经验取舍
```

自检三问：

1. 这个任务需要确定性还是多样性？解码档位对不对？
2. 输出能不能被程序直接解析？契约写清了吗？
3. 上下文里哪些是噪声？历史多长时该压缩？

## 11 附录：页面与视频时间码

> 下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 176 页（含 63 个未命中页与 30 段无投影时段）见[逐页对照底稿](page_speech.git.md)。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p.006–013 | 概率模型与生成/判别 | 04:04–06:45 |
| p.014–022 | 采样与温度/beam | 07:48–11:08 |
| p.026–048 | 注意力与多头 | 17:06–26:54 |
| p.061–089 | 注意力 vs 循环 / 线性注意力 | 28:40–34:28 |
| p.093–107 | 损失与预训练数据 | 36:26–42:16 |
| p.108–118 | 中间训练与后训练 | 42:36–48:30 |
| p.119–137 | Prefill/Decode、roofline、投机解码 | 53:26–59:06 |
| p.138–148 | 测试时扩展与 SC | 60:20–64:50 |
| p.151–159 | 结构化 I/O 与约束解码 | 65:28–69:38 |
| p.160–173 | 上下文工程与压缩 | 70:48–77:12 |

---

## 出处与素材

- 源讲：Stanford CS329Z *LLMs for Builders*（W02 · lecture02，176 页；本讲为综述速通，不展开 Transformer 推导）
- 讲义 / 视频：`W02-lecture02.pdf`｜视频：`W02-lecture02-LLMs for Builders.mp4`（本地；页面图与 PDF 走离线包与飞书）
- 全页底稿：[176 页逐页对照](page_index.git.md)；本篇是在此之上的精讲。
- 课程位置：承接 L01 导论，为 L03 RAG、L04 工具调用打基础。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。

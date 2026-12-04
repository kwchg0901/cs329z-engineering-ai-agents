# L13 评测基础与基准设计：把一个 Agent 系统“量”出来 · 习题

> 单独成册，方便打印或开卷练习；答案在精讲章 [README.md](README.md) 的「答案与解析」里，GitHub 上点开即可折叠查看。
> 题目分四层：L1 识别（读没读懂）→ L2 结构（能不能拆）→ L3 实现（能不能写）→ L4 设计（能不能迁移）。

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。


### L1 识别

下面四句话，各踩了七条性质里的哪一条？

1. “我们的基准有 3000 道题，全部从公开教材里选。”
2. “跑之前请先装 Postgres、导入 dump、再改三处配置文件。”
3. “我们只报告总分。”
4. “任务是我们自己编的数学题，比 AIME 难很多。”

### L2 结构

把 SWE-bench（P42）和 Tau-bench（P44）各拆成 task formulation 三要素 + protocol 六个旋钮。哪些项目在两个基准之间**必然不同**？为什么？

### L3 实现

用第 9 节的骨架，给你手上任意一个 agent 跑 10 条任务：`k=1` 和 `k=3` 各一次，比较 `pass@1` 与 `pass@k`、以及 `stderr` 的变化。把结果按 P67 的要求写成一份五行报告。

### L4 设计

为“客服 Agent 处理退款”设计一个基准，要求同时满足 Challenging、Natural、Discriminative、Easy to Run、Easy to Verify 五条。写出：problem statement 一句话、环境里放什么、verifier 怎么判、protocol 的六个旋钮怎么定。**然后再指出你这个设计牺牲了七条里的哪一条**（一定会有牺牲）。

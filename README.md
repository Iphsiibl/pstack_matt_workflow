# pstack × Matt Pocock 选路图

**你手里有什么，下一步想得到什么？** 点第一列看怎么选，点技能名查使用条件。

[第一次用](#start)　·　[看两位作者怎么配合](docs/workflows.md)　·　[查技能名](docs/catalog.md)　·　[查旧名](docs/catalog.md#aliases)　·　[旧版选路图（Mermaid）](https://github.com/Iphsiibl/pstack_matt_workflow/blob/f92bc166b3a19993350689e965a0b3268d2c8408/README.md#看图)

**小改动能当场核对？** 直接改，检查完就收工。

<a id="pick"></a>

| 我现在想做什么 | 先用哪个 | 拿到什么就够了 |
|---|---|---|
| [确认助手听懂了我的需求](skill-router.md#b1) | pstack · [`in-your-own-words`](docs/catalog.md#pstack-in-your-own-words) | 一句我认可的目标 |
| [弄明白当初为什么这么写](skill-router.md#b2) | pstack · [`why`](docs/catalog.md#pstack-why) | 设计依据，或明确的证据缺口 |
| [把定好的方案拆成工单](skill-router.md#b3) | Matt · [`to-tickets`](docs/catalog.md#matt-to-tickets) | 确认过的工单和依赖关系 |
| [只实现手里这一张工单](skill-router.md#b4) | Matt · [`implement`](docs/catalog.md#matt-implement) | 验收结果和当前分支上的提交 |
| [查改动会不会影响别处](skill-router.md#b5) | pstack · [`blast-radius`](docs/catalog.md#pstack-blast-radius) | 关键场景的实测结果 |
| [交给下一个会话继续做](skill-router.md#b6) | Matt · [`handoff`](docs/catalog.md#matt-handoff) | 能交给新会话的文件路径 |
| [找出为什么总犯同一个错](skill-router.md#b7) | Matt · [`retro`](docs/catalog.md#matt-retro) | 能改善下一次工作的具体建议 |
| [确认「提速三成」能不能写进报告](skill-router.md#b8) | pstack · [`benchmark-checklist`](docs/catalog.md#pstack-benchmark-checklist) | 数据能支持的结论 |

**还可以直接去**　[看代码怎么跑](docs/catalog.md#pstack-how) · [审一份设计](docs/catalog.md#pstack-interrogate) · [写 README](docs/catalog.md#pstack-technical-writing) · [恢复进度](skill-router.md#b6) · [委托整段任务](docs/catalog.md#pstack-poteto-mode)

<a id="start"></a>

## 第一次用，试试这张工单

假设工单 `#42` 要求给 SQLite 查询加 3 秒超时。**有工单就做实现，已有改动就直接查风险。**

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/01-main.svg">
  <img src="assets/01-main.svg" alt="Matt 的 implement 负责实现一张工单，验收通过即可停。若担心连带影响，再将提交交给 pstack 的 blast-radius。">
</picture>

**先选技能。** 这里提供导航，技能需要另行安装。按需查看 [Matt 的安装说明](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/README.md#installation-30-second-setup) 或 [pstack 的安装说明](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/README.md#install)。打开编程助手的技能菜单，按来源和名称选择，插件前缀以菜单显示为准。

**有工单，想完成它。** 选 Matt 的 `implement`。它会提交到当前分支，先确认分支，再把下面的例子换成你的工单。

```text
只做 #42。SQLite 执行超过 3 秒时中止查询，返回超时提示。
请在同一连接上执行 SELECT 1，确认还能得到 1。给出提交和测试结果。
```

**有改动，担心影响下一位用户。** 如果上一步已满足验收要求，到这里就能停。还想检查连接池，就把提交交给 pstack 的 `blast-radius`。例如按这个版本的 Claude Code 插件写法，可以这样调用。

```text
/pstack:blast-radius 检查当前分支上 #42 的改动。
让请求 A 超时并归还连接，再让请求 B 复用它。给出复现命令和实际结果。
```

没有对应的运行环境？先记下复现步骤，把结果标成「未验证」。[查看其他限制和替代办法](docs/catalog.md#requirements)

## 两套技能怎么配合

这些组合由你决定何时继续。每一步都可以单独用，已经拿到的结果可以直接交给下一步。

| 这次需要 | 从哪一步开始 | 什么时候换下一步 |
|---|---|---|
| [把需求说清楚](docs/workflows.md#plan) | pstack · `in-your-own-words` | 仍有取舍要问，还要写下决定，选 Matt · `grill-with-docs` |
| [检查一张票的连带影响](docs/workflows.md#build) | Matt · `implement` | 拿到提交，仍有一处风险要实测，选 pstack · `blast-radius` |
| [重构难维护的模块](docs/workflows.md#design) | Matt · `improve-codebase-architecture` | 从报告中选定模块，接口还没定，选 pstack · `architect` |
| [换人或换会话](docs/workflows.md#handoff) | pstack · `ketchup` | 待决事项已确认，准备交接，选 Matt · `handoff` |
| [避免同一个错误再次出现](docs/workflows.md#retro) | Matt · `retro` | 找到重复犯错的证据，想在仓库拦住它，选 pstack · `correct` |

**同名要看来源。** 想弄懂眼前的代码，选 pstack 的 [`teach`](docs/catalog.md#pstack-teach)。想分几次系统地学，选 Matt 的 [`teach`](docs/catalog.md#matt-teach)，它会在当前目录写学习记录。只想问各自的技能用法，选 [`ask-matt`](docs/catalog.md#matt-ask-matt) 或 [`poteto-help`](docs/catalog.md#pstack-poteto-help)。

## 收录范围

按来源和技能名统计，本版覆盖 **82 项手动技能**。Matt Pocock 的 [skills · d653911](https://github.com/mattpocock/skills/tree/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills) 有 24 项，Lauren Tan 的 [pstack · v0.15.48](https://github.com/cursor/plugins/tree/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack) 有 58 项。只统计技能说明中标记 `disable-model-invocation: true` 的条目，24 条原则在索引中合并展示。具体使用条件以所装版本为准。

技能和原始说明归各自作者。这里的跨来源搭配是本项目的建议。

[完整选路图](skill-router.md) · [缺少运行条件怎么办](docs/catalog.md#requirements) · [术语表](GLOSSARY.md) · [维护与核验](docs/maintenance.md) · [设计决策](docs/adr)

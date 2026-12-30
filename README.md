# pstack × Matt Pocock 选路图

把你手里的任务交给哪个技能？**点任务看怎么选，点技能名查使用条件。** 一处小改动能当场核对，直接改完就可以停。

[第一次用](#start) · [看全部选路图](skill-router.md) · [组合示例](docs/workflows.md) · [查技能名](docs/catalog.md) · [旧版选路图（Mermaid）](https://github.com/Iphsiibl/pstack_matt_workflow/blob/f92bc166b3a19993350689e965a0b3268d2c8408/README.md#看图)

<a id="pick"></a>

## 我现在想做什么？

- **[确认助手听懂了需求](docs/routes/b1.md)** → pstack · [`in-your-own-words`](docs/catalog.md#pstack-in-your-own-words)
- **[弄懂代码为什么这样写](docs/routes/b2.md)** → pstack · [`why`](docs/catalog.md#pstack-why)
- **[把定好的方案拆成工单](docs/routes/b3.md)** → Matt · [`to-tickets`](docs/catalog.md#matt-to-tickets)
- **[只实现一张工单](docs/routes/b4.md)** → Matt · [`implement`](docs/catalog.md#matt-implement)（会提交）
- **[检查改动会不会影响别处](docs/routes/b5.md)** → pstack · [`blast-radius`](docs/catalog.md#pstack-blast-radius)
- **[交给下一个会话继续做](docs/routes/b6.md)** → Matt · [`handoff`](docs/catalog.md#matt-handoff)
- **[复盘反复出现的错误](docs/routes/b7.md)** → Matt · [`retro`](docs/catalog.md#matt-retro)
- **[核实「提速三成」](docs/routes/b8.md)** → pstack · [`benchmark-checklist`](docs/catalog.md#pstack-benchmark-checklist)

**其他常见任务**　[看代码怎么跑](docs/catalog.md#pstack-how) · [审一份设计](docs/catalog.md#pstack-interrogate) · [写 README](docs/catalog.md#pstack-technical-writing) · [恢复进度](docs/routes/b6.md) · [委托整段任务](docs/catalog.md#pstack-poteto-mode)

<a id="start"></a>

## 第一次用，先试一段对话

这里提供选路和示例。请在自己的编程助手里**先选技能，再复制下方文字**。这个例子只讨论需求，不需要项目、工单或提交代码。只装了一套也可以单独试其中一步。

<details>
<summary>还没安装？展开查看 Claude Code 的两套安装步骤</summary>

安装 Matt 的插件，在终端运行以下命令。

```sh
claude plugin install mattpocock-skills@claude-plugins-official
```

安装 pstack，在 Claude Code 对话框里逐条输入。

```text
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

用 `/` 搜索技能名。比如 Claude Code 中 pstack 的第一步是 `/pstack:in-your-own-words`。安装命令来自下方两份说明，实际插件版本和前缀以菜单为准。

</details>

其他环境或查安装细节，见 [Matt 的安装说明](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/README.md#installation-30-second-setup) 和 [pstack 的安装说明](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/README.md#install)。

**1. 选 pstack 的 [`in-your-own-words`](docs/catalog.md#pstack-in-your-own-words)，核对目标。**

```text
搜索要等很久。用户想随时取消等待。
请用自己的话复述用户想解决的问题。
先别写代码。
```

如果回答只提到「让搜索变快」，就纠正它。听到「让用户能主动结束等待」时，目标已经对齐，可以停。

**2. 还没决定取消后怎么办？选 Matt 的 [`grill-me`](docs/catalog.md#matt-grill-me)。**

```text
用户要能主动取消搜索。
取消时是否也中止后台查询，还没定。
请先问我需要做的决定，给出建议和理由。
只讨论，不修改文件。
```

把你认可的答案记成验收条件，例如「取消后恢复输入，迟到的结果不能覆盖下一次搜索」。[想把决定写进项目文档](docs/workflows.md#plan) · [已经有计划，直接拆工单](docs/workflows.md#tickets)

## 两套技能怎么配合？

以给 SQLite 查询加超时保护为例。图中的 `#42` 是示例工单。**手里有改动就从右侧开始，手机上看下半张图。**

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/01-main.svg">
  <img src="assets/01-main.svg" alt="只有工单，用 Matt 的 implement 实现并验收。已有改动，仍担心复用连接出错，把提交交给 pstack 的 blast-radius 验证。">
</picture>

- **[只有工单](docs/workflows.md#build)**　先确认当前分支，再用 Matt 的 `implement` 实现并提交。验收通过且没有待查风险，就可以停。
- **[已经有改动，直接查影响](docs/workflows.md#risk)**　把改动和担心的场景交给 pstack 的 `blast-radius`。检查下一次请求能否复用连接，没跑到的部分标明「未验证」。
- **[重构难维护的模块](docs/workflows.md#design)**　从 Matt 的架构报告里挑出一个模块。接口还没定，再用 pstack 的 `architect` 比较方案。
- **[换人或换会话](docs/workflows.md#handoff)**　用 pstack 的 `ketchup` 核对进度。确认待办后，让 Matt 的 `handoff` 留下交接文件。
- **[避免同一个错误再次出现](docs/workflows.md#retro)**　用 Matt 的 `retro` 找到反复出错的原因。需要仓库自动拦截，再考虑会修改并提交代码的 pstack `correct`。

## 找不到技能，或有两个同名项？

讲解眼前的代码，选 [pstack 的 `teach`](docs/catalog.md#pstack-teach)。分几次系统地学，选 [Matt 的 `teach`](docs/catalog.md#matt-teach)，会在当前目录写学习记录。还可以[查旧名](docs/catalog.md#aliases)或[检查运行条件](docs/catalog.md#requirements)。

本版按来源和名称收录 **82 项手动技能**。Matt Pocock 的 [skills · d653911](https://github.com/mattpocock/skills/tree/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills) 有 24 项，其中 [8 项开发中技能](docs/catalog.md#index) 未随该版插件打包。Lauren Tan 的 [pstack · v0.15.48](https://github.com/cursor/plugins/tree/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack) 有 58 项，含合并展示的 [24 条原则](docs/catalog.md#pstack-principles)。

只统计标记为 `disable-model-invocation: true` 的技能。技能和原始说明归各自作者，跨来源搭配是本项目的建议。

[术语表](GLOSSARY.md) · [维护与核验](docs/maintenance.md) · [设计决策](docs/adr)

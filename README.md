# pstack × Matt Pocock 选路图

**从你手里的任务开始。** 在图里选最符合的一行，到编程助手里选中对应作者的技能，再复制图下的示例。改动很小、当场就能核对，直接做就好。

[第一次用](#start) · [安装说明](#install) · [查技能名](docs/catalog.md) · [旧版选路图（Mermaid）](https://github.com/Iphsiibl/pstack_matt_workflow/blob/f92bc166b3a19993350689e965a0b3268d2c8408/README.md#看图)

<a id="pick"></a>

## 我现在想做什么？

- [B1 说清需求](#b1)　·　[B2 读懂代码](#b2)
- [B3 拆工单](#b3)　·　[B4 做实现](#b4)
- [B5 查改动风险](#b5)　·　[B6 恢复进度](#b6)
- [B7 复盘问题](#b7)　·　[B8 核对数据](#b8)

## 两套技能怎么配合？

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/01-main.svg" width="380" height="384">
  <img src="assets/01-main.svg" width="840" height="284" alt="只有工单，用 Matt 的 implement 实现并验收。已有改动，仍担心复用连接出错，把提交交给 pstack 的 blast-radius 验证。">
</picture>

以给 SQLite 查询加超时保护为例。图中的 `#42` 是示例工单。

- **只有工单**　用 Matt 的 [`implement`](docs/catalog.md#matt-implement) 实现并提交。验收通过、没有其他疑虑就可以停。
- **已有改动**　如果担心超时影响下一位用户，把提交和复用连接的场景交给 pstack 的 [`blast-radius`](docs/catalog.md#pstack-blast-radius) 验证。

下面八张图可以独立用。**已有改动就从 [B5](#b5) 开始，换会话直接看 [B6](#b6)。**

<a id="start"></a>
<a id="b1"></a>

## B1 · 把需求说清楚

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/02-b1.svg" width="380" height="308">
  <img src="assets/02-b1.svg" width="840" height="212" alt="核对目标选 pstack 的 in-your-own-words，只讨论取舍选 Matt 的 grill-me，需保留决策记录选 Matt 的 grill-with-docs。">
</picture>

**第一次用，先试一段对话。** 选 pstack 的 `in-your-own-words`。这一步不用项目或工单。

```text
搜索很慢，用户想随时取消。
请用自己的话复述用户的目标。
先别写代码。
```

如果回答只提到「让搜索变快」，就纠正它。听到「让用户能主动结束等待」时可以停。

**取消后，后台查询也要停吗？** 还没决定就选 Matt 的 `grill-me`。要同时在仓库记录决策，改选 `grill-with-docs`。

```text
用户要能主动取消搜索。
后台查询要不要停，还没定。
请列出需要我决定的问题。
逐项给出建议和理由。
只讨论，不修改文件。
```

把答案写成验收条件，例如「取消后恢复输入，迟到的结果不能覆盖下一次搜索」。

[B1 详解](docs/routes/b1.md) · [把决定写进文档](docs/workflows.md#plan) · [回目录](#pick)

<a id="b2"></a>

## B2 · 读懂现有代码

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/03-b2.svg" width="380" height="308">
  <img src="assets/03-b2.svg" width="840" height="212" alt="查运行路径选 how，追设计缘由选 why，要把两者讲清选 pstack 的 teach。">
</picture>

**想追溯一个决定，选 pstack 的 `why`。** 附上你关心的文件或函数。能找到历史依据，或者知道还缺哪份证据，就可以停。

```text
当初为何从这里开始计时？
请列出相关提交或讨论。
缺少证据时，请标出推断。
```

只查执行路径用 `how`。要把机制和理由一起讲清，选 [pstack 的 `teach`](docs/catalog.md#pstack-teach)。想分几次系统地学，选 [Matt 的 `teach`](docs/catalog.md#matt-teach)，它会在当前目录写学习记录。

[B2 详解](docs/routes/b2.md) · [回目录](#pick)

<a id="b3"></a>

## B3 · 从方案到工单

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/04-b3.svg" width="380" height="308">
  <img src="assets/04-b3.svg" width="840" height="212" alt="跨会话且方向未明选 wayfinder，发布正式规格选 to-spec，已定计划要拆票选 to-tickets。三者均来自 Matt。">
</picture>

**计划已定，直接用 Matt 的 `to-tickets`。** 附上计划，先确认跟踪器和标签已配置，工单会保存到本地还是发布到远端。

```text
请按已定方案拆工单。
每张都要能独立验收。
只列真正会阻塞其他工单的依赖。
先展示划分，等我确认再写入。
```

工单能分别验收、依赖已确认，就可以结束规划。已有一张能做的工单，直接看 [B4](#b4)。

[B3 详解](docs/routes/b3.md) · [完整拆票示例](docs/workflows.md#tickets) · [回目录](#pick)

<a id="b4"></a>

## B4 · 实现工单或规格

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/05-b4.svg" width="380" height="308">
  <img src="assets/05-b4.svg" width="840" height="212" alt="单项工作选 Matt 的 implement，整套规格和关联工单选 implement-spec，接口形状尚未定时选 pstack 的 architect。">
</picture>

**只做一张工单，选 Matt 的 `implement`。它会提交到当前分支。** 确认分支，附上工单号或文件路径，再输入示例。

```text
只做这张工单。
SQLite 查询超时后，
在同一连接执行 SELECT 1。
结果仍应为 1。
请给出测试结果和提交。
```

接口没定时，先请 pstack 的 `architect` 比较签名与职责。要交付整套规格，备齐关联工单和跟踪器配置，再用 `implement-spec`。

[B4 详解](docs/routes/b4.md) · [实现示例](docs/workflows.md#build) · [回目录](#pick)

<a id="b5"></a>

## B5 · 检查设计或改动

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/06-b5.svg" width="380" height="308">
  <img src="assets/06-b5.svg" width="840" height="212" alt="担心影响其他调用方选 blast-radius，需要多模型实证评审选 interrogate，整个仓库难以改动选 improve-codebase-architecture。">
</picture>

**担心改动影响其他调用方，选 pstack 的 `blast-radius`。** 带上已有的代码差异或提交，先验证最担心的一件事。

```text
这次改动会影响连接复用吗？
让请求 A 超时并归还连接，
再让请求 B 借到同一连接。
给出复现命令和实测结果。
列出还未验证的部分。
```

环境跑不起来就标明「未验证」。如果还在选重构对象，先看 Matt 的架构报告。选出一个模块后，接口仍不清楚再交给 pstack 的 `architect`。

[B5 详解](docs/routes/b5.md) · [查影响](docs/workflows.md#risk) · [选重构点](docs/workflows.md#design) · [回目录](#pick)

<a id="b6"></a>

## B6 · 恢复进度与交接

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/07-b6.svg" width="380" height="308">
  <img src="assets/07-b6.svg" width="840" height="212" alt="在原会话追进度选 ketchup，准备交接选 handoff，已换会话且缺文档时才考虑 recall。">
</picture>

**已经换会话且有交接文件？** 直接让助手读文件，确认下一步。还在原会话，可以用 pstack 的 `ketchup` 核对进度。准备交接再选 Matt 的 `handoff`。

```text
下次只查超时后的连接复用。
请记录实测结果和缺失的证据。
附相关提交和首条复现命令。
告诉我交接文件的路径。
```

记下临时文件路径，带到新会话。没有交接文件时，`recall` 需要可读的 Cursor 转录。只想写 README，选 pstack 的 `technical-writing`。

[B6 详解](docs/routes/b6.md) · [交接示例](docs/workflows.md#handoff) · [回目录](#pick)

<a id="b7"></a>

## B7 · 复盘与改进

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/08-b7.svg" width="380" height="308">
  <img src="assets/08-b7.svg" width="840" height="212" alt="先复盘选 Matt 的 retro，修正现有技能选 pstack 的 reflect，防止仓库重犯旧错选 pstack 的 correct。">
</picture>

**同一个问题出现两次，先用 Matt 的 `retro` 找原因。** 有了可执行的改进建议就能停。

```text
两次都测了超时，
却漏测了下一次查询。
哪一步遗漏了什么检查？
请给出下次能执行的改进建议。
```

如果要改现有技能，在原会话用 pstack 的 `reflect` 看修改提案。若想让仓库自动拦截同类错误，选 `correct`，它会改仓库并提交。

[B7 详解](docs/routes/b7.md) · [复盘示例](docs/workflows.md#retro) · [回目录](#pick)

<a id="b8"></a>

## B8 · 验证数据或行为

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/09-b8.svg" width="380" height="308">
  <img src="assets/09-b8.svg" width="840" height="212" alt="单次性能结论选 benchmark-checklist，建立可重复操作选 create-verification-skill，已有验证过期选 maintain-verification-skill。">
</picture>

**只想确认「提速三成」能不能写进报告，用 pstack 的 `benchmark-checklist`。** 附上测量方法和两组原始数据。

```text
报告说平均耗时降了三成。
请核对两组样本。
两组怎样处理超时请求？
附上的数据能支持什么结论？
```

数据不足就写明限制。需要反复操作真实应用来验证行为，才考虑新建验证技能。已有验证过期，优先更新它。

[B8 详解](docs/routes/b8.md) · [回目录](#pick)

<a id="install"></a>

## 安装与查找技能

<details>
<summary>还没安装？展开查看 Claude Code 的两套安装步骤</summary>

长命令可以用右侧的复制按钮。先在终端安装 Matt 的插件。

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

想委托整段任务，先看 [`poteto-mode` 的使用条件](docs/catalog.md#pstack-poteto-mode)。找不到技能，可以[查旧名](docs/catalog.md#aliases)或[检查运行条件](docs/catalog.md#requirements)。

[回目录](#pick) · [按分支单独看图](skill-router.md) · [五个组合示例](docs/workflows.md)

## 收录范围

本版按来源和名称收录 **82 项手动技能**。Matt Pocock 的 [skills · d653911](https://github.com/mattpocock/skills/tree/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills) 有 24 项，其中 [8 项开发中技能](docs/catalog.md#index) 未随该版插件打包。Lauren Tan 的 [pstack · v0.15.48](https://github.com/cursor/plugins/tree/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack) 有 58 项，含合并展示的 [24 条原则](docs/catalog.md#pstack-principles)。

只统计标记为 `disable-model-invocation: true` 的技能。技能和原始说明归各自作者，跨来源搭配是本项目的建议。

[术语表](GLOSSARY.md) · [维护与核验](docs/maintenance.md) · [设计决策](docs/adr)

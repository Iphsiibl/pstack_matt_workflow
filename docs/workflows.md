# 两套技能怎么接着用

[首页选路](../README.md#pick) · [全部路线](../skill-router.md) · [查技能要求](catalog.md)

用户用自然语言提问，系统生成 SQL，交给本地 SQLite 执行。现在有人反馈「一查就卡住」。你可以从任何一步开始。

- 只有反馈，先[问清目标](#plan)。已有方案，直接[拆工单](#tickets)。
- 手里有票，去[做实现](#build)。已有改动，直接[查影响](#risk)。
- 代码难维护，先[选出值得重构的模块](#design)。
- 工作没做完，准备[交给下一次会话](#handoff)。
- 同样的错误出现两次，先[复盘](#retro)。

**先选技能，再复制任务说明。** 在编程助手里按来源和名字选中技能。把示例里的 `#42` 换成你的工单号或文件路径。是否继续由你决定，需要时把结论、提交或文件交给下一个技能。

想把整段任务委托给 pstack，可先核对 [`poteto-mode`](catalog.md#pstack-poteto-mode) 的宿主要求，交代任务范围、验收条件和需要你确认的操作。选择托管后，下面的手动步骤按需取用。

<a id="plan"></a>

## 问清目标再拆票

先选 pstack 的 [`in-your-own-words`](catalog.md#pstack-in-your-own-words)，核对目标。

```text
用户说一查就卡住。
请复述你理解的目标。
哪些地方还没说清？先别写代码。
```

**先确认从哪一刻开始计时。** 例如，团队决定只限制 SQLite 执行时间，生成 SQL 的时间另算。执行超过 3 秒就中止查询，提示超时，连接还能继续用。只想对齐目标，到这里就能停。

若仍有取舍要讨论，选 Matt 的 [`grill-me`](catalog.md#matt-grill-me)。要边讨论边在仓库留下术语和决策记录，改选 [`grill-with-docs`](catalog.md#matt-grill-with-docs)。[更多澄清方式](routes/b1.md)

<a id="tickets"></a>

### 已有计划，直接拆工单

先确认工单会写到本地还是发布到远端。没配置存放位置和标签，先用 Matt 的 [`setup-matt-pocock-skills`](catalog.md#matt-setup-matt-pocock-skills)。需要正式发布规格才先用 [`to-spec`](catalog.md#matt-to-spec)。

**选 Matt 的 [`to-tickets`](catalog.md#matt-to-tickets)**，附上计划或规格。下面的例子把既定方案直接写在消息里。

```text
请把以下方案拆成工单。
SQLite 查询执行超过 3 秒时，
中止查询并向用户提示超时。
生成 SQL 的时间另算。
超时后连接仍可继续使用。
每张列明验收条件和前置依赖。
等我确认再写入或发布。
```

每张工单都能单独验收，依赖顺序也确认过，就可以结束规划。已有工单时跳到[实现](#build)。[其他规划路线](routes/b3.md)

<a id="build"></a>

## 实现或检查回归

**只做一张票，选 Matt 的 [`implement`](catalog.md#matt-implement)。** 它会提交到当前分支，发送前先确认分支和工单号。

```text
只做 #42。
SQLite 查询执行超过 3 秒时，
中止查询并向用户提示超时。
在同一连接上执行 SELECT 1。
确认结果仍是 1。
给出提交和测试结果。
```

验收通过就可以停。要一次完成整套规格，备齐规格、关联工单和跟踪器配置，改用 Matt 的 [`implement-spec`](catalog.md#matt-implement-spec) 在集成分支上组织实施。两种做法都可以在读写 TypeScript 时加上 pstack 的 [`typescript-best-practices`](catalog.md#pstack-typescript-best-practices)。[其他实施路线](routes/b4.md)

<a id="risk"></a>

### 已有改动，直接查影响

**选 pstack 的 [`blast-radius`](catalog.md#pstack-blast-radius)**，附上代码差异或提交。这里担心的是前一个请求超时后，下一位用户复用连接也会失败。

```text
请在测试环境验证这份改动。
将测试连接池大小设为 1。
让请求 A 超时后归还连接。
让 B 借到同一连接执行短查询。
给出复现命令和实际结果。
说明如何确认复用了同一连接。
```

能复现问题或能证明这条路径正常，就有了判断依据。环境跑不起来时，保留复现步骤，把结论标为「未验证」。

[想找其他问题](routes/b5.md) · [想让以后也能自动复验](routes/b8.md)

<a id="design"></a>

## 选出值得重构的模块

如果每个调用方都在处理计时、取消和清理，先用 Matt 的 [`improve-codebase-architecture`](catalog.md#matt-improve-codebase-architecture) 找出哪些责任值得合并。只想比较候选方案，看到临时目录里的 HTML 报告就可以停。继续深入讨论可能更新仓库的术语表。

选定模块后，若接口仍未定，选 pstack 的 [`architect`](catalog.md#pstack-architect)，附上相关文件。

```text
我选查询执行模块。
调用方只关心结果和超时。
请比较两种接口，给出调用示例。
谁持有连接，谁负责清理计时器？
先给签名，暂不改代码。
```

当你能从签名和示例看清资源归谁管理、错误如何返回，就可以结束设计。[先读懂现有代码](routes/b2.md)

<a id="handoff"></a>

## 交给下一次会话

还在原会话，想知道哪些事等你拍板，先用 pstack 的 [`ketchup`](catalog.md#pstack-ketchup)。准备交接时，选 Matt 的 [`handoff`](catalog.md#matt-handoff) 写一份临时文件。

```text
下次只查连接复用。
请留下 #42 的提交和验证结果。
列出未测场景和第一条复现命令。
已有记录直接给路径。
```

记下系统临时目录里的交接文件路径。**换会话后先让它读这份文件。** 没有交接文件且能读 Cursor 历史转录，才考虑 pstack 的 [`recall`](catalog.md#pstack-recall)。两者都没有时，贴上最近提交、目标和未决问题也能继续。[其他交接方式](routes/b6.md)

<a id="retro"></a>

## 复盘并预防重犯

先用 Matt 的 [`retro`](catalog.md#matt-retro) 回顾原会话。只想找原因，拿到改进建议就可以停。

```text
两次都测了超时却漏了后续查询。
请查原来的测试和检查命令。
哪一步本来可以发现这个问题？
```

根据证据选一个去处。

- **仓库能自动拦住。** 把两次失误的提交交给 pstack 的 [`correct`](catalog.md#pstack-correct)。它会改仓库并提交。让新检查在真实旧错误上失败、在修复后通过。
- **要调整已有技能的判断方式。** 在原会话用 pstack 的 [`reflect`](catalog.md#pstack-reflect)，指出曾经纠正过的判断和当时用的技能。先看修改提案，确认后才改技能。

[其他工作流改进方式](routes/b7.md) · [回首页选路](../README.md#pick)

# 两套技能怎么接着用

[首页](../README.md) · [按处境选路](../skill-router.md) · [查技能要求](catalog.md)

下面用同一个例子走五条路。用户用自然语言提问，系统生成 SQL，交给本地 SQLite 执行。现在有人反馈「一查就卡住」。

**从你手里已有的材料开始。** 在宿主里按来源选中技能，附上引文里的任务说明。要继续时，由你把上一步的结论、提交或文件交给下一个技能。示例中的 `#42` 请换成自己的工单号或文件路径。

| 手里有什么 | 从这里开始 | 拿到什么就够了 |
|---|---|---|
| 一句用户反馈 | [问清目标再拆票](#plan) | 确认过的验收条件 |
| 一张工单或一份改动 | [实现或检查回归](#build) | 提交和运行证据 |
| 几处难维护的代码 | [选出值得重构的模块](#design) | 选定的模块和接口 |
| 一段没做完的对话 | [交给下一次会话](#handoff) | 新会话能读的交接文件 |
| 一再出现的失误 | [复盘并预防重犯](#retro) | 能拦住旧错误的检查，或技能修改建议 |

想把整段任务委托给 pstack，可先核对 [`poteto-mode`](catalog.md#pstack-poteto-mode) 的宿主要求，交代任务范围、验收条件和需要你确认的操作。选择托管后，下面的手动步骤按需取用。

<a id="plan"></a>

## 问清目标再拆票

先选 pstack 的 [`in-your-own-words`](catalog.md#pstack-in-your-own-words)。

> 用户说一查就卡住。请复述你理解的目标，指出我们还没说清楚的地方，先别写代码。

**先确认从哪一刻开始计时。** 例如，团队决定只限制 SQLite 执行时间，生成 SQL 的时间另算。执行超过 3 秒就中止查询，提示超时，连接还能继续用。只想对齐目标，到这里就能停。

若仍有取舍要讨论，选 Matt 的 [`grill-me`](catalog.md#matt-grill-me)。要边讨论边在仓库留下术语和决策记录，改选 [`grill-with-docs`](catalog.md#matt-grill-with-docs)。

**方案已定就从这里开始。** 尚未配置工单存放位置和标签，先用 Matt 的 [`setup-matt-pocock-skills`](catalog.md#matt-setup-matt-pocock-skills)。将确认过的计划交给 [`to-tickets`](catalog.md#matt-to-tickets)，需要发布正式规格时才先用 [`to-spec`](catalog.md#matt-to-spec)。

> 按刚才确认的超时规则拆工单。每张列出可单独验收的行为和前置依赖。等我确认，再按仓库配置写到本地或发布到远端。

<a id="build"></a>

## 实现或检查回归

**只有一张票。** Matt 的 [`implement`](catalog.md#matt-implement) 会提交到当前分支，先确认分支和工单范围。

> 只做 #42。SQLite 执行超过 3 秒时中止并返回超时提示。在同一连接上执行 `SELECT 1`，确认结果仍是 1。给出提交和测试结果。

验收通过就可以停。要一次完成整套规格，备齐规格、关联工单和跟踪器配置，改用 Matt 的 [`implement-spec`](catalog.md#matt-implement-spec) 在集成分支上组织实施。两种做法都可以在读写 TypeScript 时加上 pstack 的 [`typescript-best-practices`](catalog.md#pstack-typescript-best-practices)。

**已有改动，担心下一位用户受影响。** 把提交和具体担忧交给 pstack 的 [`blast-radius`](catalog.md#pstack-blast-radius)。

> 检查 #42 的提交。把测试连接池大小设为 1，让请求 A 超时并归还连接，再让请求 B 借到同一连接执行短查询。给出复现命令、连接复用的证据和实际结果。

能复现问题或能证明这条路径正常，就有了判断依据。环境跑不起来时，保留复现步骤，把结论标为「未验证」。

<a id="design"></a>

## 选出值得重构的模块

如果每个调用方都在处理计时、取消和清理，先用 Matt 的 [`improve-codebase-architecture`](catalog.md#matt-improve-codebase-architecture) 找出哪些责任值得合并。只想比较候选方案，看到 HTML 报告就可以停。

选定模块后，若接口仍未定，把相关文件和这条约束交给 pstack 的 [`architect`](catalog.md#pstack-architect)。

> 我选查询执行模块。调用方只关心结果和超时，计时器必须有人负责清理。请比较两种接口，说明谁持有连接、谁负责取消。先给签名和调用示例。

当你能从签名和示例看清资源归谁管理、错误如何返回，就可以结束设计。

<a id="handoff"></a>

## 交给下一次会话

还在原会话，想知道哪些事等你拍板，先用 pstack 的 [`ketchup`](catalog.md#pstack-ketchup)。已清楚进度就直接选 Matt 的 [`handoff`](catalog.md#matt-handoff)。

> 下次只查连接复用。请留下 #42 的提交、已验证的行为、还没跑的场景和第一条复现命令。已有记录直接给路径。

记下系统临时目录里的交接文件路径。**换会话后先让它读这份文件。** 没有交接文件且能读 Cursor 历史转录，才考虑 pstack 的 [`recall`](catalog.md#pstack-recall)。两者都没有时，贴上最近提交、目标和未决问题也能继续。

<a id="retro"></a>

## 复盘并预防重犯

先用 Matt 的 [`retro`](catalog.md#matt-retro) 回顾原会话。只想找原因，拿到改进建议就可以停。

> 两次改动都测了超时，却漏了下一次查询。查一下原来的测试和检查命令，哪一步本来可以发现这个问题？

根据证据选一个去处。

- **仓库能自动拦住。** 把两次失误的提交交给 pstack 的 [`correct`](catalog.md#pstack-correct)。它会改仓库并提交。让新检查在真实旧错误上失败、在修复后通过。
- **要调整已有技能的判断方式。** 在原会话用 pstack 的 [`reflect`](catalog.md#pstack-reflect)，指出曾经纠正过的判断和当时用的技能。先看修改提案，确认后才改技能。

# 按处境选技能

[返回首页](README.md) · [五个组合示例](docs/workflows.md) · [按技能名查条件](docs/catalog.md) · [查旧名](docs/catalog.md#aliases)

**手头已经有结果，就从结果开始。** 改一个错字、改完能立即核对，直接做。只想审改动、写文档或核对数字，可以直接从 B5、B6 或 B8 进入。

<a id="routes"></a>

| 手头有什么 | 想往哪里走 |
|---|---|
| 一句话或一段陌生代码 | [B1 说清需求](#b1) · [B2 看懂代码](#b2) |
| 想法、方案或工单 | [B3 做决定或拆工单](#b3) · [B4 动手实现](#b4) |
| 设计稿、提交或测量结果 | [B5 找问题](#b5) · [B8 核验证据](#b8) |
| 对话、经验或工作习惯 | [B6 写文档或交接](#b6) · [B7 改进工作流](#b7) |

每张图都给出三种常见选择，挑符合当前需要的一项即可。点正文里的技能名查看来源、依赖和会写入的内容。只想先问用法，Matt 用 [`ask-matt`](docs/catalog.md#matt-ask-matt)，pstack 用 [`poteto-help`](docs/catalog.md#pstack-poteto-help)。

<a id="b1"></a>
<a id="分支图-b1--把问题想清楚"></a>

## B1 · 把需求说清楚

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/02-b1.svg">
  <img src="assets/02-b1.svg" alt="核对目标选 pstack 的 in-your-own-words，只讨论取舍选 Matt 的 grill-me，需保留决策记录选 Matt 的 grill-with-docs。">
</picture>

> 用户说「查询卡住了」。请先复述你理解的问题，区分缩短执行时间和允许取消等待。

- **我怕它理解错了。** 用 pstack 的 [`in-your-own-words`](docs/catalog.md#pstack-in-your-own-words)，核对完一句话就可以停。有明确目标但提示词太泛，选 [`sharpen`](docs/catalog.md#pstack-sharpen)。缺领域里的准确说法，选 [`reframe`](docs/catalog.md#pstack-reframe)。
- **有计划，想把取舍问透。** 只讨论用 Matt 的 [`grill-me`](docs/catalog.md#matt-grill-me)。在项目里边聊边写术语表和决策记录，改用 [`grill-with-docs`](docs/catalog.md#matt-grill-with-docs)。关键答案在别人手里，选 [`to-questionnaire`](docs/catalog.md#matt-to-questionnaire) 生成问卷。
- **上一条回复没听懂。** 让 Matt 的 [`wait-what`](docs/catalog.md#matt-wait-what) 补背景再讲，或者用 pstack 的 [`bro`](docs/catalog.md#pstack-bro) 把术语换成白话。

[从用户反馈到验收条件](docs/workflows.md#plan) · [方案已定，去拆工单](#b3) · [回到入口](#routes)

<a id="b2"></a>
<a id="分支图-b2--找答案与事实"></a>

## B2 · 看懂代码和设计理由

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/03-b2.svg">
  <img src="assets/03-b2.svg" alt="查运行路径选 how，追设计缘由选 why，要把两者讲清选 pstack 的 teach。">
</picture>

> 这次查询从哪个函数开始计时？当初为什么把计时放在这里？请把代码事实、历史证据和推断分开。

- 想知道**怎么跑**，用 pstack 的 [`how`](docs/catalog.md#pstack-how)。需要对应的子代理能力。缺少时，直接请助手沿一个真实请求读到数据库调用处，标出文件和函数。
- 想知道**为什么这样做**，用 pstack 的 [`why`](docs/catalog.md#pstack-why)。能指出提交、讨论或证据缺口就够了。两种问题一起讲，用 [`teach`](docs/catalog.md#pstack-teach)，它会借用前两者。
- **想分几次系统地学**，选 Matt 的 [`teach`](docs/catalog.md#matt-teach)。同名但用途不同，它会在当前目录写学习记录。需要多路调研并沉淀为项目知识库，可看 Matt 的 [`chief-of-staff`](docs/catalog.md#matt-chief-of-staff)（开发中）。

[想决定先重构哪里](docs/workflows.md#design) · [回到入口](#routes)

<a id="b3"></a>
<a id="分支图-b3--大任务与一堆待办"></a>

## B3 · 解决分歧，或把方案拆成工单

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/04-b3.svg">
  <img src="assets/04-b3.svg" alt="跨会话且方向未明选 wayfinder，发布正式规格选 to-spec，已定计划要拆票选 to-tickets。三者均来自 Matt。">
</picture>

> 超时规则已经定了。请按可以单独验收的行为拆票，标明真正会阻塞其他工单的依赖，等我确认再发布。

**先看工单存到哪里。** Matt 的 [`setup-matt-pocock-skills`](docs/catalog.md#matt-setup-matt-pocock-skills) 在仓库里配置跟踪器、标签和文档位置。本地 Markdown 也可以是跟踪器。已有配置就跳过设置。

- **方向还不清楚。** 一次讨论就能解决，回 [B1](#b1)。要跨会话做一系列决定，用 Matt 的 [`wayfinder`](docs/catalog.md#matt-wayfinder)，它会先列待决问题。未提供跟踪器时它允许默认用本地 Markdown。大迁移没有现成流程可套，想先设计执行和审计方法，可用 pstack 的 [`figure-it-out`](docs/catalog.md#pstack-figure-it-out)。
- **方案已定。** 需要发布规格才用 Matt 的 [`to-spec`](docs/catalog.md#matt-to-spec) 合成已经讨论过的内容。要拆票，直接把计划、规格或现有对话交给 [`to-tickets`](docs/catalog.md#matt-to-tickets)，先配好跟踪器和标签，确认划分与依赖后再写入。已有能实施的票就去 [B4](#b4)。
- **要分拣跟踪器里的外部反馈。** 用 Matt 的 [`triage`](docs/catalog.md#matt-triage) 核实、分类并整理成能接手的工作说明。只有仓库配置接收外部 PR 作为需求时才把它们也纳入。自己刚拆好的工单不必再分拣。

**决定交给谁执行。** 想让 pstack 接管整段工作，先看 [`poteto-mode`](docs/catalog.md#pstack-poteto-mode) 选中流程的要求，再说明授权范围。拆给多路并行汇总用 [`swarm`](docs/catalog.md#pstack-swarm)，默认需要云代理。同一题想看多个候选再择优用 [`arena`](docs/catalog.md#pstack-arena)，需后台子代理和独立的输出位置，可以用工作树或临时目录。长任务要额外留决策日志时叠加 [`show-me-your-work`](docs/catalog.md#pstack-show-me-your-work)，不具备转录条件时手记决定和证据。

[看拆票示例](docs/workflows.md#plan) · [回到入口](#routes)

<a id="b4"></a>
<a id="分支图-b4--动手写代码"></a>

## B4 · 实现一项工作或整套规格

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/05-b4.svg">
  <img src="assets/05-b4.svg" alt="单项工作选 Matt 的 implement，整套规格和关联工单选 implement-spec，接口形状尚未定时选 pstack 的 architect。">
</picture>

> 只做 #42。SQLite 查询超时后，用同一连接执行 SELECT 1，给出结果和提交。

- **一项明确的工作。** 把规格片段、工单号或文件路径交给 Matt 的 [`implement`](docs/catalog.md#matt-implement)，它会提交到当前分支。开始前确认分支。若只想了解改法，去 [B2](#b2)。
- **整套一起做。** 已有规格、关联工单和跟踪器配置，才用 Matt 的 [`implement-spec`](docs/catalog.md#matt-implement-spec)。它在集成分支按阻塞关系调度实施，具体流程可能创建草稿 PR。
- **接口还没想好。** 先请 pstack 的 [`architect`](docs/catalog.md#pstack-architect) 比较签名、模块边界与状态归属。边界已清楚就跳过这一步。

读写 TS 或 TSX 时可加上 pstack 的 [`typescript-best-practices`](docs/catalog.md#pstack-typescript-best-practices)。修复有低成本复现路径的缺陷时，可用 **pstack** 的 [`tdd`](docs/catalog.md#pstack-tdd) 先写一个失败测试。要为 Grok Bot 做操作面板，另看需要 Cursor Automations 和 webhook 的 [`make-bot-ui`](docs/catalog.md#pstack-make-bot-ui)。

[从 #42 的提交检查下一位用户会不会受影响](docs/workflows.md#build) · [回到入口](#routes)

<a id="b5"></a>
<a id="分支图-b5--改完挑毛病"></a>

## B5 · 检查已有设计或改动

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/06-b5.svg">
  <img src="assets/06-b5.svg" alt="担心影响其他调用方选 blast-radius，需要多模型实证评审选 interrogate，整个仓库难以改动选 improve-codebase-architecture。">
</picture>

> 让请求 A 超时并归还连接，再让请求 B 借到同一连接。请给出复现命令和实际输出。

- **验证具体风险。** 把提交和担心的行为交给 pstack 的 [`blast-radius`](docs/catalog.md#pstack-blast-radius)。运行真实路径验证关键假设，没跑到的部分标明「未验证」。
- **想让多个模型独立找问题。** pstack 的 [`interrogate`](docs/catalog.md#pstack-interrogate) 可审设计或代码，只报告能复现的发现，不修复。需要子代理、独立工作树和能跑的验证环境。条件不足时，先对一个假设做最小实验。
- **不知道重构哪里。** Matt 的 [`improve-codebase-architecture`](docs/catalog.md#matt-improve-codebase-architecture) 先给候选模块报告。选中一个后，接口仍待定再去 [B4](#b4)。仅想清理注释时，pstack 的 [`no-comments`](docs/catalog.md#pstack-no-comments) 需要专用子代理，会修改采纳的部分。

[看如何从报告选到一个接口](docs/workflows.md#design) · [反复出现的错误](#b7) · [回到入口](#routes)

<a id="b6"></a>
<a id="分支图-b6--写文档交接与追进度"></a>

## B6 · 写文档、交接或找回进度

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/07-b6.svg">
  <img src="assets/07-b6.svg" alt="在原会话追进度选 ketchup，准备交接选 handoff，已换会话且缺文档时才考虑 recall。">
</picture>

**写给读者看。** README、使用说明和提交说明用 pstack 的 [`technical-writing`](docs/catalog.md#pstack-technical-writing)。只改生硬的措辞用 [`unslop`](docs/catalog.md#pstack-unslop)。写文章还可试 Matt 开发中的 [`writing-fragments`](docs/catalog.md#matt-writing-fragments)（找素材）、[`writing-beats`](docs/catalog.md#matt-writing-beats)（排结构）或 [`writing-shape`](docs/catalog.md#matt-writing-shape)（按段写）。

> 下次只查连接复用。请留下已验证的行为、还缺的证据、提交路径和第一条复现命令。

- **还在原会话。** 用 pstack 的 [`ketchup`](docs/catalog.md#pstack-ketchup) 看变化和待决事项。需要字幕视频且有渲染工具，改选 [`ketchup-video`](docs/catalog.md#pstack-ketchup-video)。
- **正准备换会话。** Matt 的 [`handoff`](docs/catalog.md#matt-handoff) 会在系统临时目录写交接文件，记下路径。要立刻启动后台会话，可替换为 [`claude-handoff`](docs/catalog.md#matt-claude-handoff)（开发中，需 Claude Code 命令行）。
- **已经换了会话。** 有交接文件就先读。没有文件且能读 Cursor 转录才考虑 pstack 的 [`recall`](docs/catalog.md#pstack-recall)。两者皆无时，贴最近提交、任务目标和未决问题。

[看交接示例](docs/workflows.md#handoff) · [回到入口](#routes)

<a id="b7"></a>
<a id="分支图-b7--搭自己的工作流"></a>

## B7 · 让经验改变下一次工作

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/08-b7.svg">
  <img src="assets/08-b7.svg" alt="先复盘选 Matt 的 retro，修正现有技能选 pstack 的 reflect，防止仓库重犯旧错选 pstack 的 correct。">
</picture>

> 两次都测了超时，却没测下一次查询。在哪一步加入什么检查，能拦住这类错误？

- **还在找原因。** 用 Matt 的 [`retro`](docs/catalog.md#matt-retro) 复盘，拿到改进建议就能停。
- **知道要改哪里。** 改现有技能，在原会话里用 pstack 的 [`reflect`](docs/catalog.md#pstack-reflect)，先看提案。要让项目自动拦住反复出现的错误，选 [`correct`](docs/catalog.md#pstack-correct)，它会改仓库并提交，检查应当能在过去的错误上失败。
- **固化个人习惯。** pstack 的 [`automate-me`](docs/catalog.md#pstack-automate-me) 会用工作区转录和创建技能的工具，还涉及提交与 PR。只想记录偏好时，先写一份约定即可。

探索自动工作流时，Matt 开发中的 [`loop-me`](docs/catalog.md#matt-loop-me) 用于讨论规格，[`software-factory`](docs/catalog.md#matt-software-factory) 用于统一术语。要约束 TypeScript 包的导入边界，另看 [`setup-ts-deep-modules`](docs/catalog.md#matt-setup-ts-deep-modules)（开发中）。

[看一次复盘的两种去处](docs/workflows.md#retro) · [回到入口](#routes)

<a id="b8"></a>
<a id="分支图-b8--自动验证与数字核验"></a>

## B8 · 核对数字或建立验证机制

<picture>
  <source media="(max-width: 640px)" srcset="assets/narrow/09-b8.svg">
  <img src="assets/09-b8.svg" alt="单次性能结论选 benchmark-checklist，建立可重复操作选 create-verification-skill，已有验证过期选 maintain-verification-skill。">
</picture>

> 平均耗时降了三成。两组样本是否一致？超时请求有没有被排除？请判断这些数据能支持哪一句结论。

- **只审一个数字。** 把结论、测法和原始结果交给 pstack 的 [`benchmark-checklist`](docs/catalog.md#pstack-benchmark-checklist)。证据不足就保留不确定性，不必新建验证技能。
- **希望以后能一键复验。** 没有脚本能操作真实应用时，用 [`create-verification-skill`](docs/catalog.md#pstack-create-verification-skill)。已有验证跟不上代码，换 [`maintain-verification-skill`](docs/catalog.md#pstack-maintain-verification-skill)。
- **需要检查并发、重试或状态机的不变量。** 创建用 [`create-formal-verification-skill`](docs/catalog.md#pstack-create-formal-verification-skill)，更新用 [`maintain-formal-verification-skill`](docs/catalog.md#pstack-maintain-formal-verification-skill)。已经有 TLA+ 模型，要画状态图和最短违规路径，用 [`statechart`](docs/catalog.md#pstack-statechart)，先检查工具链。

[查看 pstack 的 24 条原则](docs/catalog.md#pstack-principles) · [回到入口](#routes)

<a id="索引表"></a>
<a id="旧名对照"></a>
<a id="宿主能力要求"></a>

**资料速查**　[技能索引](docs/catalog.md) · [旧名对照](docs/catalog.md#aliases) · [缺少宿主能力怎么办](docs/catalog.md#requirements) · [术语表](GLOSSARY.md)

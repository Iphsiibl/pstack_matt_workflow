<a id="index"></a>

# 手动技能索引

[回首页](../README.md#pick) · [按任务选路](../skill-router.md) · [缺少运行条件](#requirements) · [旧名对照](#aliases)

[澄清目标](#b1) · [读懂代码](#b2) · [规划任务](#b3) · [实施](#b4) · [审查](#b5) · [写作与交接](#b6) · [工作流](#b7) · [验证](#b8)

点技能名看原文。**开发中**的 8 项在 [Matt d653911 的说明](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/README.md) 中单独列出，未随[这一版插件](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/.claude-plugin/plugin.json)打包，需要单独安装。

**先分清两个同名技能**

- `teach`　[pstack 版](#pstack-teach) 讲解眼前的代码。[Matt 版](#matt-teach) 持续教学，会在当前目录写课程与学习记录。
- `tdd`　[pstack 版](#pstack-tdd) 需要手动点名。Matt 版允许模型调用，不单列在这里。

## 只想问用法

<a id="matt-ask-matt"></a>**Matt** · [`ask-matt`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/ask-matt/SKILL.md)<br>
**不确定该用 Matt 的哪个技能**。按当前处境推荐 Matt 的技能与使用顺序。

<a id="pstack-poteto-help"></a>**pstack** · [`poteto-help`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/poteto-help/SKILL.md)<br>
**只想问 pstack 怎么用**。回答用法问题，给出示例，不启动该任务。

<a id="b1"></a>

## B1 · 核对目标与澄清问题

<a id="pstack-in-your-own-words"></a>**pstack** · [`in-your-own-words`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/in-your-own-words/SKILL.md)<br>
**我们理解的是同一个问题吗**？只复述目标和想解决的问题，方便你纠正。

<a id="pstack-sharpen"></a>**pstack** · [`sharpen`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/sharpen/SKILL.md)<br>
**任务有了，想把要求写得更到位**。在原范围内重写提示词，保留任务边界。

<a id="pstack-reframe"></a>**pstack** · [`reframe`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/reframe/SKILL.md)<br>
**不知道该用哪个专业术语**。对照可能的问题和判断依据，换用领域术语改写。

<a id="matt-grill-me"></a>**Matt** · [`grill-me`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/productivity/grill-me/SKILL.md)<br>
**把计划问透，只在对话里讨论**。连续追问取舍，不写本地文档。

<a id="matt-grill-with-docs"></a>**Matt** · [`grill-with-docs`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/grill-with-docs/SKILL.md)<br>
**边讨论边记下项目约定**。在工作目录维护术语表和架构决策记录（ADR）。

<a id="matt-to-questionnaire"></a>**Matt** · [`to-questionnaire`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/productivity/to-questionnaire/SKILL.md)<br>
**有些决定得请别人回答**。在当前目录写问卷，供你发给对方。

<a id="matt-wait-what"></a>**Matt** · [`wait-what`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/productivity/wait-what/SKILL.md)<br>
**刚才那段话缺少背景**。补上来龙去脉，用项目词汇和简明英语重讲。

<a id="pstack-bro"></a>**pstack** · [`bro`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/bro/SKILL.md)<br>
**刚才那段话术语太多**。用日常语言简短复述。

[返回 B1 选路](routes/b1.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="b2"></a>

## B2 · 读懂代码与寻找证据

<a id="pstack-how"></a>**pstack** · [`how`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/how/SKILL.md)<br>
**这段代码怎么跑，应该放在哪一层**？需要只读的 `generalPurpose` 子代理。

<a id="pstack-why"></a>**pstack** · [`why`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/why/SKILL.md)<br>
**当初为什么这么做**？查提交和评审记录，区分原始依据、推断和未知。

<a id="pstack-teach"></a>**pstack** · [`teach`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/teach/SKILL.md)<br>
**想听懂眼前的代码和设计理由**。结合 `how` 和 `why` 解释现有实现，需要对应的子代理。想建立课程，选 [Matt 的 teach](#matt-teach)。

<a id="matt-teach"></a>**Matt** · [`teach`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/productivity/teach/SKILL.md)<br>
**想分几次学会一个主题**。会在当前目录写入课程、资料和学习记录。只想听懂代码，选 [pstack 的 teach](#pstack-teach)。

<a id="matt-chief-of-staff"></a>**Matt** · [`chief-of-staff`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/chief-of-staff/SKILL.md) · 开发中（插件未打包）<br>
**分头研究，后续会话还能接着查**。需要后台子代理，持续写带日期的项目 wiki。

[返回 B2 选路](routes/b2.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="b3"></a>

## B3 · 规划任务与安排并行工作

<a id="matt-setup-matt-pocock-skills"></a>**Matt** · [`setup-matt-pocock-skills`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/setup-matt-pocock-skills/SKILL.md)<br>
**首次配置工程技能**。确认后写入工单跟踪器、分流标签和领域文档配置。

<a id="matt-wayfinder"></a>**Matt** · [`wayfinder`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/wayfinder/SKILL.md)<br>
**跨多次会话，关键决策仍未解决**。每次解决一张决策票。缺跟踪器配置时提示设置，也可默认用本地 Markdown。

<a id="matt-to-spec"></a>**Matt** · [`to-spec`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/to-spec/SKILL.md)<br>
**已经讨论清楚，要一份正式规格**。需要跟踪器和标签配置。综合讨论并发布规格，不做需求访谈。

<a id="matt-to-tickets"></a>**Matt** · [`to-tickets`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/to-tickets/SKILL.md)<br>
**把计划、规格或讨论拆成可验收的工单**。先配置跟踪器和标签。确认依赖后，按配置写本地文件或发布到远端。

<a id="matt-triage"></a>**Matt** · [`triage`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/triage/SKILL.md)<br>
**处理外部提出的需求、故障或合并请求**。需要跟踪器和标签配置。可更新状态、发布评论，已拆好的工单跳过。

<a id="pstack-figure-it-out"></a>**pstack** · [`figure-it-out`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/figure-it-out/SKILL.md)<br>
**大迁移没有现成做法**。先定执行与验证步骤，再按阶段试验。会写决策日志，可能提交日志。

<a id="pstack-arena"></a>**pstack** · [`arena`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/arena/SKILL.md)<br>
**同一任务做几版，再选优组合**。需要多个后台子代理和独立输出位置，优先使用 Git 工作树。

<a id="pstack-swarm"></a>**pstack** · [`swarm`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/swarm/SKILL.md)<br>
**多个代理分工、竞速或探索，汇总一份报告**。默认用 Cursor 云代理，需访问本机资源时可用本地代理。

<a id="pstack-show-me-your-work"></a>**pstack** · [`show-me-your-work`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/show-me-your-work/SKILL.md)<br>
**长任务要能回查每个决定**。默认本地写 TSV。核查要读取本次 Cursor 转录并用另一厂商的模型复核。

<a id="pstack-poteto-mode"></a>**pstack** · [`poteto-mode`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/poteto-mode/SKILL.md)<br>
**希望由 pstack 编排整段任务**。先说清执行范围。按选用流程可能需要子代理、云代理或其他插件。

[返回 B3 选路](routes/b3.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="b4"></a>

## B4 · 实施与测试

<a id="matt-implement"></a>**Matt** · [`implement`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/implement/SKILL.md)<br>
**只实现一项工作**。先提供规格或工单。完成测试和评审后会**提交到当前分支**。

<a id="matt-implement-spec"></a>**Matt** · [`implement-spec`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/implement-spec/SKILL.md)<br>
**按整套规格并行完成关联工单**。需要规格、关联工单、跟踪器、子代理和独立工作树。汇入集成分支，可能开 PR 或关闭工单。

<a id="pstack-architect"></a>**pstack** · [`architect`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/architect/SKILL.md)<br>
**接口、类型和模块边界还没定**。先比较两种设计。复杂或有争议的方案可改用 `arena`。

<a id="pstack-typescript-best-practices"></a>**pstack** · [`typescript-best-practices`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/typescript-best-practices/SKILL.md)<br>
**读写 TypeScript 代码时要遵循规范**。适用于 `.ts` 和 `.tsx`，可与实施任务一起使用。

<a id="pstack-tdd"></a>**pstack** · [`tdd`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/tdd/SKILL.md)<br>
**为故障补一个先失败的回归测试**。适合有清晰、低成本复现路径的情况。环境搭建代价过高时改用可行的验证方式。

<a id="pstack-make-bot-ui"></a>**pstack** · [`make-bot-ui`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/make-bot-ui/SKILL.md)<br>
**为 Grok Bot 做控制面板**。需要 Cursor 的 webhook 例程和本地服务，发送密钥只放服务端。

[返回 B4 选路](routes/b4.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="b5"></a>

## B5 · 评审与改进代码

<a id="pstack-interrogate"></a>**pstack** · [`interrogate`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/interrogate/SKILL.md)<br>
**想让多个模型找出可复现的反例**。需要 `generalPurpose` 子代理、独立工作树和可运行环境。**只报告，不修复**。

<a id="pstack-blast-radius"></a>**pstack** · [`blast-radius`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/blast-radius/SKILL.md)<br>
**担心某处小改动影响其他调用方**。需要能运行相关代码，实测关键假设，区分已排除和未验证的风险。

<a id="matt-improve-codebase-architecture"></a>**Matt** · [`improve-codebase-architecture`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/improve-codebase-architecture/SKILL.md)<br>
**系统里哪些模块最值得重构**？子代理扫描，在临时目录生成 HTML 报告。选定模块后可更新术语表和决策记录。

<a id="pstack-no-comments"></a>**pstack** · [`no-comments`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/no-comments/SKILL.md)<br>
**清理误导性注释，处理背后的问题**。依赖 `comment-sicko` 子代理，可修改范围内的注释和代码。

[返回 B5 选路](routes/b5.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="b6"></a>

## B6 · 写作、交接与恢复进度

<a id="pstack-technical-writing"></a>**pstack** · [`technical-writing`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/technical-writing/SKILL.md)<br>
**写或审面向人的技术文档、README 或提交说明**。给出读者、目标和实际命令，按使用场景组织内容。

<a id="pstack-unslop"></a>**pstack** · [`unslop`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/unslop/SKILL.md)<br>
**只想去掉文字里的套话和 AI 腔**。基于已有文本改写。

<a id="pstack-ketchup"></a>**pstack** · [`ketchup`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/ketchup/SKILL.md)<br>
**回来后想知道当前对话进展**。只读梳理自上次发言以来的变化和待你决定的事项。

<a id="pstack-ketchup-video"></a>**pstack** · [`ketchup-video`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/ketchup-video/SKILL.md)<br>
**还想用短视频看进展**。需要视频渲染工具，在仓库外生成带字幕的视频。

<a id="matt-handoff"></a>**Matt** · [`handoff`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/productivity/handoff/SKILL.md)<br>
**准备交给新会话或同事**。在系统临时目录写交接文档，记下文件路径即可转交。

<a id="matt-claude-handoff"></a>**Matt** · [`claude-handoff`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/claude-handoff/SKILL.md) · 开发中（插件未打包）<br>
**直接交给后台 Claude Code 会话**。需要 `claude --bg`。自行写交接摘要并立即启动后台任务。

<a id="pstack-recall"></a>**pstack** · [`recall`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/recall/SKILL.md)<br>
**已换会话，缺少交接材料**。读取当前项目的 Cursor 转录，结合代码和共享记录。已有交接文件时先读文件。

<a id="matt-writing-fragments"></a>**Matt** · [`writing-fragments`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/writing-fragments/SKILL.md) · 开发中（插件未打包）<br>
**文章还没成形，先挖素材**。边访谈边追加到同一个 Markdown 文件，先不定结构。

<a id="matt-writing-beats"></a>**Matt** · [`writing-beats`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/writing-beats/SKILL.md) · 开发中（插件未打包）<br>
**手里有素材，先排出叙述顺序**。读取素材文件，按读者理解顺序写出每个段落要点。

<a id="matt-writing-shape"></a>**Matt** · [`writing-shape`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/writing-shape/SKILL.md) · 开发中（插件未打包）<br>
**想把素材逐段写成文章**。读取 Markdown 素材，另写文章，保留原稿。

[返回 B6 选路](routes/b6.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="b7"></a>

## B7 · 复盘与改进工作流

<a id="matt-retro"></a>**Matt** · [`retro`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/engineering/retro/SKILL.md)<br>
**想知道怎样改进下次开发**。依据本次会话或其日志，列出工具、规则和检查方面的改进建议。

<a id="pstack-correct"></a>**pstack** · [`correct`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/correct/SKILL.md)<br>
**仓库里反复出现同类错误**。修改仓库并按错误类型分别提交。用真实旧错误验证检查规则。

<a id="pstack-automate-me"></a>**pstack** · [`automate-me`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/automate-me/SKILL.md)<br>
**把个人习惯写成长期使用的模式**。需要 Cursor 的 `create-skill`。可读取当前项目的转录，仓库流程会提交并创建 PR。

<a id="pstack-reflect"></a>**pstack** · [`reflect`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/reflect/SKILL.md)<br>
**要把本次教训写进用过的技能**。先给修改建议，确认后才改现有技能文件。

<a id="matt-loop-me"></a>**Matt** · [`loop-me`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/loop-me/SKILL.md) · 开发中（插件未打包）<br>
**把反复出现的工作问清楚、写成规格**。会维护 `NOTES.md`，并增删改 `workflows/*.md`。

<a id="matt-software-factory"></a>**Matt** · [`software-factory`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/software-factory/SKILL.md) · 开发中（插件未打包）<br>
**设计自动处理工单和合并请求的系统**。用共享词汇明确各项任务、服务与运行条件，停在设计阶段。

<a id="matt-setup-ts-deep-modules"></a>**Matt** · [`setup-ts-deep-modules`](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills/in-progress/setup-ts-deep-modules/SKILL.md) · 开发中（插件未打包）<br>
**限制 TypeScript 包的外部访问**。安装并配置 `dependency-cruiser`，约束其他包只能经公开入口访问。

[返回 B7 选路](routes/b7.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="b8"></a>

## B8 · 验证行为与核对数字

<a id="pstack-benchmark-checklist"></a>**pstack** · [`benchmark-checklist`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/benchmark-checklist/SKILL.md)<br>
**报告提速或回归之前，先核查数字**。需要原始测量和对照条件，检查是否测到了声称的工作。

<a id="pstack-create-verification-skill"></a>**pstack** · [`create-verification-skill`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/create-verification-skill/SKILL.md)<br>
**缺少按用户路径验证应用的办法**。先跑通应用，再在项目内写验证技能、操作脚本和功能清单。

<a id="pstack-maintain-verification-skill"></a>**pstack** · [`maintain-verification-skill`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/maintain-verification-skill/SKILL.md)<br>
**现有验证步骤跟不上功能变化**。需要已有验证技能、功能清单和并行子代理。实测后最多开一个修正 PR。

<a id="pstack-create-formal-verification-skill"></a>**pstack** · [`create-formal-verification-skill`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/create-formal-verification-skill/SKILL.md)<br>
**测试难以覆盖并发、重试或状态约束**。选择合适的验证工具，写入项目级验证技能，注明证明范围。

<a id="pstack-maintain-formal-verification-skill"></a>**pstack** · [`maintain-formal-verification-skill`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/maintain-formal-verification-skill/SKILL.md)<br>
**代码变了，需重新核对形式化验证**。更新模型和验证程序，区分模型过期与真实缺陷。默认不改产品代码。

<a id="pstack-statechart"></a>**pstack** · [`statechart`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/statechart/SKILL.md)<br>
**想看状态怎样一步步违反规则**。需要 TLA+ 模型、TypeScript 运行时、TLC 和 Java。给出状态图和最短违规路径。

<a id="pstack-principles"></a>**pstack** · `principle-*`<br>
**想单独应用某条工程原则**。下方列出 24 个完整名称。调用时选具体原则。

<details>
<summary>展开 24 条 pstack 工程原则</summary>

- [`principle-attack-the-premise`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-attack-the-premise/SKILL.md)<br>
  两种修法都失败时，先验证共同前提。
- [`principle-boundary-discipline`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-boundary-discipline/SKILL.md)<br>
  在系统边界集中校验输入。
- [`principle-build-the-lever`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-build-the-lever/SKILL.md)<br>
  把重复劳动做成能重跑的工具。
- [`principle-encode-lessons-in-structure`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-encode-lessons-in-structure/SKILL.md)<br>
  用结构或检查机制防止重犯。
- [`principle-exhaust-the-design-space`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-exhaust-the-design-space/SKILL.md)<br>
  没有先例时，做几版原型比较。
- [`principle-experience-first`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-experience-first/SKILL.md)<br>
  在功能范围与实现便利间优先保证体验。
- [`principle-explain-the-number`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-explain-the-number/SKILL.md)<br>
  说明指标测了什么、受什么限制。
- [`principle-fix-root-causes`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-fix-root-causes/SKILL.md)<br>
  追到最早出错的地方再修。
- [`principle-foundational-thinking`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-foundational-thinking/SKILL.md)<br>
  写逻辑前先确定数据结构。
- [`principle-guard-the-context-window`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-guard-the-context-window/SKILL.md)<br>
  大量材料单独处理，主对话只留摘要。
- [`principle-laziness-protocol`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-laziness-protocol/SKILL.md)<br>
  优先考虑删除和最小改动。
- [`principle-make-operations-idempotent`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-make-operations-idempotent/SKILL.md)<br>
  让重复执行收敛到相同结果。
- [`principle-migrate-callers-then-delete-legacy-apis`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md)<br>
  迁移调用方，同时删除旧接口。
- [`principle-minimize-reader-load`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-minimize-reader-load/SKILL.md)<br>
  减少读者必须跟踪的层次和状态。
- [`principle-model-the-domain`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-model-the-domain/SKILL.md)<br>
  把重复出现的业务规则写进模型。
- [`principle-never-block-on-the-human`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-never-block-on-the-human/SKILL.md)<br>
  可逆且已授权的工作可以继续。
- [`principle-outcome-oriented-execution`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-outcome-oriented-execution/SKILL.md)<br>
  围绕最终架构组织迁移。
- [`principle-prove-it-works`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-prove-it-works/SKILL.md)<br>
  验收时检查实际产物。
- [`principle-redesign-from-first-principles`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-redesign-from-first-principles/SKILL.md)<br>
  把新要求当作初始条件重新设计。
- [`principle-separate-before-serializing-shared-state`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-separate-before-serializing-shared-state/SKILL.md)<br>
  并发写入前先隔离各方的状态。
- [`principle-sequence-verifiable-units`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-sequence-verifiable-units/SKILL.md)<br>
  把大改动切成可逐步验证的单元。
- [`principle-subtract-before-you-add`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-subtract-before-you-add/SKILL.md)<br>
  新增前清掉重复和废弃代码。
- [`principle-test-behavior-not-implementation`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-test-behavior-not-implementation/SKILL.md)<br>
  测试使用者能观察到的行为。
- [`principle-type-system-discipline`](https://github.com/cursor/plugins/blob/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills/principle-type-system-discipline/SKILL.md)<br>
  让类型阻止无效状态。

</details>

[返回 B8 选路](routes/b8.md) · [回索引](#index) · [回首页](../README.md#pick)

<a id="requirements"></a>

## 缺少运行条件时

**仓库还没配工单跟踪器**。先选 [setup-matt-pocock-skills](#matt-setup-matt-pocock-skills)。如果不想发布到远端，可把本地 Markdown 设为跟踪器。

**缺少指定模型、子代理或独立工作树**。读代码时直接沿入口追调用链。不便并行实施时可用 [implement](#matt-implement) 逐票处理。评审可先手动复现一个风险并保留输出。

**无法使用云代理**。先手动分工，每个写代码的任务用独立工作树。想整段委托但条件不足时，可拆票后分次完成。

**无法读取当前项目的 Cursor 转录**。恢复工作时提供交接文件或贴出任务目标、最近提交与未决事项。留痕可手写决策表，标明未对照过转录。

**缺少 Cursor 的技能创建工具或 webhook 功能**。把个人习惯先写成项目约定。做面板时可先用本地测试服务验证交互，暂不连接机器人。

**没有 Claude Code 后台命令或视频渲染环境**。交接改用 [handoff](#matt-handoff)，看进度改用文字版 [ketchup](#pstack-ketchup)。

**缺少状态图工具链**。[statechart](#pstack-statechart) 首次运行需联网，通过 mise 安装 TLC 和 Java。Windows 可用 Node 22.18–22.x 或 23.6+，渲染图片还需 Pele。工具未就绪时先列出状态和规则，标明尚未验证。

[回索引](#index) · [回首页](../README.md#pick)

<a id="aliases"></a>

## 旧名对照

旧教程中的 Matt 技能可按用途查找。版本变更见 [Matt 的更新记录](https://github.com/mattpocock/skills/blob/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/CHANGELOG.md)。

- `to-prd` → [to-spec](#matt-to-spec)
- `to-issues` → [to-tickets](#matt-to-tickets)
- `decision-mapping` → [wayfinder](#matt-wayfinder)
- `request-refactor-plan` → 找改进点用 [improve-codebase-architecture](#matt-improve-codebase-architecture)，方案已定要发规格用 [to-spec](#matt-to-spec)
- `qa` → 外部反馈用 [triage](#matt-triage)，明确的计划要拆票用 [to-tickets](#matt-to-tickets)
- `writing-great-skills`、`write-a-skill`、`diagnose`、`review`、`batch-grill-me`、`design-an-interface`、`ubiquitous-language` → 对应能力已允许模型调用，可直接描述任务

## 收录范围

按每份 `SKILL.md` 文件头的 `disable-model-invocation: true` 筛选，以「来源 + 技能名」区分同名项。[Matt d653911](https://github.com/mattpocock/skills/tree/d65391149dbb5fe76478e76fa8d5122b2aa5a70e/skills) 24 项，[pstack v0.15.48](https://github.com/cursor/plugins/tree/9e278fe4d4ecd8bfe98b1b79bf4be662efb338cc/pstack/skills) 58 项，共 82 项。24 条原则合并展示后，共 58 个选路条目和 1 条帮助注解。

[回索引](#index) · [回首页](../README.md#pick)

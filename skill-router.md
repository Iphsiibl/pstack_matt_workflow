# Skill 选路图（只收需要你手动调用的 skill）

> **生成日期** 2026-11-28 · **来源版本** pstack `v0.15.48` / mattpocock/skills `d653911`
>
> **仓库** https://github.com/Iphsiibl/pstack_matt_workflow · 复核脚本 `scripts\verify-coverage.ps1`
>
> **覆盖** 56 个路线叶子 + 1 条注解 = 57 条，对应 80 个只能手动调用的 skill（55 个各占一个叶子，24 条 `principle-*` 原则合成 1 个叶子）。agent 自己会调的 33 个 skill 不在这张图里，你也不用管它们。

## 先看这里：怎么用这张图

1. 小改动（改个 typo、一次性脚本）不用往下看，直接做。
2. 从主图的「开始一个任务」出发，沿着**粗箭头**走，最多回答 3 个问题，就会走到一张分支图（`B1`–`B8`）。
3. 你的情况不符合粗箭头上写的那句话，就看细箭头：每条细箭头都以「什么时候才走它：」开头，写明什么情况才拐过去。
4. 进了分支图照样先沿粗箭头走，走到头的那个绿色或橙色节点就是你要手动调用的 skill；节点第三行写着它的来源和在本机能不能用。
5. 已经知道 skill 的名字，就直接去「索引表」按名字反查：它在哪张图、什么时候用。
6. 节点第三行写着「受限 / 需前置 / 上游开发中 / 专用」的，先看「受限与前置清单」再动手。

## 我现在要做 X，用哪个？

下面是最常见的几种情况。能对上就直接去那张分支图；对不上就从主图走起。

| 我现在想… | 去哪张图 | 先用这个 |
|---|---|---|
| 看懂 agent 刚才那句话 | `B1` | `wait-what`（原样重讲）或 `bro`（换成大白话） |
| 动手之前把计划好好拷问一遍 | `B1` | `grill-me` |
| 弄明白这段代码怎么跑的 | `B2` | `how` |
| 查清「当初为什么这么设计」 | `B2` | `why` |
| 一个功能要分好几步才做得完 | `B3` | `to-spec`，再用 `to-tickets` 切成票 |
| 直接写代码 | `B4` | `architect`（先定接口）；改 ts/tsx 用 `typescript-best-practices` |
| 改完了，想让它被挑一遍毛病 | `B5` | `interrogate` |
| 写 README、设计文档 | `B6` | `technical-writing` |
| 把这次对话交给下一个 agent | `B6` | `handoff` |
| 换了会话，想找回之前干到哪了 | `B6` | `recall` |
| 让 agent 以后按我的习惯来 | `B7` | `automate-me` |
| 配一套自动验证，或核对性能数字 | `B8` | `create-verification-skill` / `benchmark-checklist` |

## 图例

| 记号 | 意思 |
|---|---|
| **粗箭头 `==>`** | **默认路线**。拿不准就走这条，只要回答箭头上写的那一个问题 |
| 细箭头 + `什么时候才走它：…` | 不是默认的分岔。标签写明了什么情况才拐过去 |
| 绿色节点 | Matt Pocock 的 skill（24 个） |
| 橙色节点 | pstack 的 skill（31 个） |
| 黄色节点 | `principle-*` 原则合集（24 条合成 1 个叶子） |
| 浅蓝节点 | 分支图的入口，或者「接着去另一张图」的交接点 |
| 节点第三行 `来源 · 状态` | 来源后面是状态，状态的含义见下一张表 |
| 虚线框 | 不调 skill 的出口：自己直接做，或者直接收工 |
| ⚠ | 在本机可能不可用或降级，替代办法见「受限与前置清单」 |

**状态怎么看**

| 状态 | 意思 |
|---|---|
| OpenCode 可用 | 在 OpenCode 里直接调就行 |
| 上游开发中 | 上游把它标成 in-progress，行为可能还会变 |
| 需前置：… | 得先把那件事做完才能用，见「受限与前置清单」 |
| ⚠ 本机受限 | 它依赖的能力本机没有（Cursor 才有的功能，或者没装的配套 agent），可能不可用或降级 |
| Claude 专用 | 靠 Claude Code 的命令行才跑得通 |
| 需视频工具 / 需 TLA+ 工具 | 要另装工具链才能用 |

**几个绕不开的词**

- **tracker**：仓库的 issue 跟踪器，默认是 GitHub Issues，也支持本地 markdown。`to-spec`、`to-tickets` 这些 skill 把东西发到这里。
- **spec**：一份写清楚「要做什么、做成什么样」的说明。
- **票（ticket）**：一张能独立做完的工作单。
- **ADR**：架构决策记录，把「为什么这么定」写下来。
- **子代理（subagent）**：agent 另起的分身，各自干活再汇报。

## 主图：三问定分支

主图只负责把你送到一张分支图，具体的 skill 都在下面 8 张分支图里。

```mermaid
flowchart TD
  START(["开始一个任务"]) ==> J1{"第 1 问：<br/>要一个说法，<br/>还是要一个做出来的东西？"}
  START -->|什么时候才走它：小到不用技能，比如改个 typo、一次性脚本| DO["✍ 不调 skill<br/>小改动直接做 · 做完了直接收工"]
  START -->|什么时候才走它：不是来做某个任务，而是想搭自己的工作流| B7(["B7 · 搭自己的工作流<br/>默认先走 automate-me"])
  J1 ==>|一个做出来的东西| J2{"第 2 问：<br/>一步做得完吗？"}
  J2 ==>|做得完| B4(["B4 · 动手写代码<br/>默认先走 architect"])
  J2 -->|什么时候才走它：做不完，得分好几步| B3(["B3 · 大任务与一堆待办<br/>默认先走 to-spec、to-tickets"])
  B4 ==> J3{"第 3 问：做完了，<br/>接下来最想先干什么？"}
  J3 ==>|让几个模型挑一遍毛病| B5(["B5 · 改完挑毛病<br/>默认先走 interrogate"])
  J3 -->|什么时候才走它：写成文档、交接，或追上之前的进度| B6(["B6 · 写文档、交接与追进度<br/>默认先走 technical-writing"])
  J3 -->|什么时候才走它：配一套自动验证，或审一个性能数字| B8(["B8 · 自动验证与数字核验<br/>默认先走 create-verification-skill"])
  J3 -->|什么时候才走它：都不需要，直接收工| DO
  J1 -->|什么时候才走它：要的是说法或判断| J1B{"第 2 问：<br/>心里已经有方向了吗？"}
  J1B ==>|有方向，只是还缺事实| B2(["B2 · 找答案与事实<br/>默认先走 how"])
  J1B -->|什么时候才走它：没方向，问题本身还没想清楚| B1(["B1 · 把问题想清楚<br/>默认先走 in-your-own-words"])
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class J1,J1B,J2,J3 judge
  class DO exit
  class B1,B2,B3,B4,B5,B6,B7,B8 chart
```

`B3` 里切好票以后去哪里写代码，看 `B3` 分支图最下面的出口节点。

## 分支图 B1 · 把问题想清楚

**这一张管**：对方的话没接住、自己的目标还没想清、想换个说法确认、想把计划问透、想学一个技能或概念、不知道该用 Matt 的哪个技能。

> **不用你操心**：拷问计划或设计这类活，agent 自己就会做；这里列的是需要你手动点名的那些。

```mermaid
flowchart TD
  B1(["B1 · 把问题想清楚"]) ==> Q1{"是没看懂对方的话，<br/>还是自己心里还没想清楚？"}
  Q1 ==>|自己没想清楚| Q2{"先对一下目标，<br/>还是任务已经清楚、想把它问透？"}
  Q2 ==>|先对一下目标| L_in_your_own_words["in-your-own-words<br/>复述我的目标，确认我们说的是一件事<br/>pstack · OpenCode 可用"]
  Q2 -->|什么时候才走它：任务有了，想把它改得更好| L_sharpen["sharpen<br/>把任务做深而不是做大，重写提示词<br/>pstack · OpenCode 可用"]
  Q2 -->|什么时候才走它：计划有了，想被问透| Q3{"问一次就够，<br/>还是要边问边留档？"}
  Q3 ==>|问一次就够| L_grill_me["grill-me<br/>一次性高强度拷问计划或设计<br/>Matt · OpenCode 可用"]
  Q3 -->|什么时候才走它：边问边出 ADR 和术语表| L_grill_with_docs["grill-with-docs<br/>拷问的同时要产出 ADR 与术语表<br/>Matt · OpenCode 可用"]
  Q3 -->|什么时候才走它：我答不全，得请别人填| L_to_questionnaire["to-questionnaire<br/>决定答不全，做成问卷给别人填<br/>Matt · OpenCode 可用"]
  Q1 -->|什么时候才走它：没看懂对方的话| Q4{"想要它怎么重讲？"}
  Q4 ==>|原样重讲一遍| L_wait_what["wait-what<br/>上一条消息没接住，让它重讲一遍<br/>Matt · OpenCode 可用"]
  Q4 -->|什么时候才走它：换成大白话| L_bro["bro<br/>把上一条消息用大白话复述一遍<br/>pstack · OpenCode 可用"]
  B1 -->|什么时候才走它：不知道这个领域管它叫什么| L_reframe["reframe<br/>换个领域的行话重讲这件事<br/>pstack · OpenCode 可用"]
  B1 -->|什么时候才走它：想学会一个技能或概念| L_teach["teach<br/>教会我一个技能或概念<br/>Matt · OpenCode 可用"]
  B1 -->|什么时候才走它：不知道该用 Matt 的哪个技能| L_ask_matt["ask-matt<br/>不知道该用 Matt 的哪个技能<br/>Matt · OpenCode 可用"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1,Q2,Q3,Q4 judge
  class B1 chart
  class L_wait_what,L_grill_me,L_grill_with_docs,L_to_questionnaire,L_teach,L_ask_matt matt
  class L_in_your_own_words,L_reframe,L_bro,L_sharpen pstack
```

## 分支图 B2 · 找答案与事实

**这一张管**：这段代码怎么跑的、当初为什么这么选、现成路子套不上时怎么办、要不要派一批子代理分头去查。

> **不用你操心**：查外部资料、读网页这类事 agent 自己就做了，不用在这里手动点名技能。

```mermaid
flowchart TD
  B2(["B2 · 找答案与事实"]) ==> Q1{"你想弄明白的是哪一种？"}
  Q1 ==>|这段代码怎么跑的、东西该放哪| L_how["how<br/>这代码怎么跑的、放哪合适<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：想知道当初为什么这么选| L_why["why<br/>当初为什么这么选、复盘原因<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：大迁移、多段改动，要一份能事后检查的作战手册| L_figure_it_out["figure-it-out<br/>没有现成路数可套的大活：做一份能照着走、能审计的作战手册<br/>pstack · OpenCode 可用"]
  B2 -->|什么时候才走它：问题大，要派一批子代理分头去查| L_chief_of_staff["chief-of-staff<br/>派一批子代理去查并沉淀成 wiki<br/>Matt · 上游开发中"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1 judge
  class B2 chart
  class L_chief_of_staff matt
  class L_how,L_why,L_figure_it_out pstack
```

## 分支图 B3 · 大任务与一堆待办

**这一张管**：要不要写成正式 spec、怎么切成票、活儿大到一次会话装不下、跑很久没人盯着要不要留痕、要不要几路并行、要不要整段交给 pstack。

> **不用你操心**：规划完接着去 B4 动手；spec 切出来的票，实现类技能会继续接手。

```mermaid
flowchart TD
  B3(["B3 · 大任务与一堆待办"]) ==> Q1{"这件事，一次对话装得下吗？"}
  Q1 ==>|装得下，分几步就能做完| Q2{"这个仓库配过 tracker 了吗？"}
  Q2 ==>|配过了| L_to_spec["to-spec<br/>把当前对话合成 spec 发到 tracker<br/>Matt · 需前置：先配 tracker"]
  L_to_spec ==>|spec 写好了，切成票| L_to_tickets["to-tickets<br/>把 spec 切成带阻塞边的票<br/>Matt · 需前置：先配 tracker"]
  Q2 -->|什么时候才走它：还没配，这是第一次在这个仓库用| L_setup_matt_pocock_skills["setup-matt-pocock-skills<br/>仓库还没配 tracker，先配<br/>Matt · OpenCode 可用"]
  L_setup_matt_pocock_skills ==>|配好了，接着写 spec| L_to_spec
  L_to_tickets ==> HANDOFF_B4(["↪ 拿着票去 B4 · 动手写代码"])
  Q1 -->|什么时候才走它：装不下，要好几次对话才做得完| L_wayfinder["wayfinder<br/>大到一次 session 装不下，画成决策票地图<br/>Matt · 需前置：先配 tracker"]
  B3 -->|什么时候才走它：手上有一堆 issue 和外部合并请求要处理| L_triage["triage<br/>把 issue 与外部合并请求过一遍状态机<br/>Matt · 需前置：先配 tracker"]
  B3 -->|什么时候才走它：要跑很久、没人盯着，想留下决策记录| L_show_me_your_work["show-me-your-work<br/>跑很久没人看着，要留决策轨迹<br/>pstack · OpenCode 可用"]
  B3 -->|什么时候才走它：多阶段的大任务没人盯得住，想整段交出去| L_poteto_mode["poteto-mode<br/>多阶段大任务，没人盯得住时整段交出去<br/>pstack · ⚠ 本机受限"]
  B3 -->|什么时候才走它：想几路同时做| Q3{"几路各做各的，<br/>还是做同一件事？"}
  Q3 ==>|切成几片同时做，最后汇总成一份报告| L_swarm["swarm<br/>把一件事切成几片并行做，最后汇总成一份报告<br/>pstack · ⚠ 本机受限"]
  Q3 -->|什么时候才走它：同一件事做几版，挑一版再把别版的优点拼进来| L_arena["arena<br/>同一任务想看多种实现再挑<br/>pstack · ⚠ 本机受限"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1,Q2,Q3 judge
  class B3,HANDOFF_B4 chart
  class L_to_spec,L_to_tickets,L_setup_matt_pocock_skills,L_wayfinder,L_triage matt
  class L_show_me_your_work,L_poteto_mode,L_swarm,L_arena pstack
```

## 分支图 B4 · 动手写代码

**这一张管**：照着 spec 或票写实现、先把接口和模块结构定下来、改 ts/tsx、给自己的 bot 做一个网页或面板。

> **不用你操心**：测试先行、一次性原型、报数字之前的验收，这三件事 agent 自己会做，不用手动点名。

```mermaid
flowchart TD
  B4(["B4 · 动手写代码"]) ==> Q1{"写之前，要先把接口、类型<br/>和模块结构定下来吗？"}
  Q1 ==>|要，免得一上来就写歪| L_architect["architect<br/>先定接口、签名与模块结构<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：不用，只是要改 ts 或 tsx| L_typescript_best_practices["typescript-best-practices<br/>要改 ts 或 tsx<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：不用，直接写| DO["✍ 直接写，不调 skill<br/>写完回到主图的第 3 问"]
  B4 -->|什么时候才走它：手里已经有 spec 或票| Q2{"按 spec 加票一把做完，<br/>还是一次只做一张？"}
  Q2 ==>|一把做完| L_implement_spec["implement-spec<br/>按 spec 加 tickets 一把实现<br/>Matt · 需前置：先有 spec 或票"]
  Q2 -->|什么时候才走它：一次只做一张| L_implement["implement<br/>按 spec 或票实现一件工作<br/>Matt · 需前置：先有 spec 或票"]
  B4 -->|什么时候才走它：给自己的 bot 做一个网页或面板界面| L_make_bot_ui["make-bot-ui<br/>给自己的 bot 做一个网页/面板界面<br/>pstack · ⚠ 本机受限"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1,Q2 judge
  class B4 chart
  class DO exit
  class L_implement_spec,L_implement matt
  class L_architect,L_typescript_best_practices,L_make_bot_ui pstack
```

## 分支图 B5 · 改完挑毛病

**这一张管**：让几个模型挑这份改动、算清改动会连带动到哪儿、清理注释、把代码库整体改造成深模块、同一个坑别再踩。

> **不用你操心**：改动符不符合规范、要不要打回重做，agent 会自己按仓库的规范核对，不用手动点名。

```mermaid
flowchart TD
  B5(["B5 · 改完挑毛病"]) ==> Q1{"想怎么查一遍？"}
  Q1 ==>|让几个模型轮流挑刺，只报告、不动手改| L_interrogate["interrogate<br/>多模型挑刺这份 diff<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：怕连带弄坏别的地方| L_blast_radius["blast-radius<br/>这次改动会连带动到哪儿<br/>pstack · OpenCode 可用"]
  B5 -->|什么时候才走它：同一个错 agent 犯了不止一次| L_correct["correct<br/>找出这个仓库里反复踩的坑，让它不可能再犯<br/>pstack · OpenCode 可用"]
  B5 -->|什么时候才走它：注释写得烂| L_no_comments["no-comments<br/>注释写得烂<br/>pstack · ⚠ 本机受限"]
  B5 -->|什么时候才走它：想把整个代码库整理成深模块| L_improve_codebase_architecture["improve-codebase-architecture<br/>整个代码库想变深<br/>Matt · OpenCode 可用"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1 judge
  class B5 chart
  class L_improve_codebase_architecture matt
  class L_interrogate,L_blast_radius,L_correct,L_no_comments pstack
```

## 分支图 B6 · 写文档、交接与追进度

**这一张管**：写给人看的技术文档、挖素材与塑形文章、去 AI 腔、交给下一个 agent 接着干、复盘、追上之前的进度。

> **不用你操心**：写合并请求正文、写给 agent 读的文件，这两件现在由 agent 自动完成，不用手动点名。

```mermaid
flowchart TD
  B6(["B6 · 写文档、交接与追进度"]) ==> Q1{"要写的是什么？"}
  Q1 ==>|给人看的技术文档、README、commit message| L_technical_writing["technical-writing<br/>写给人看的技术文档<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：把这次对话交给下一个 agent 接着干| L_handoff["handoff<br/>把当前对话压成交接文档<br/>Matt · OpenCode 可用"]
  L_handoff -->|什么时候才走它：用的是 Claude Code，想直接丢给后台 agent| L_claude_handoff["claude-handoff<br/>直接交给一个后台新 agent 接着干<br/>Matt · Claude 专用"]
  Q1 -->|什么时候才走它：写文章| Q2{"素材有了吗？"}
  Q2 ==>|还没有，先挖素材| L_writing_fragments["writing-fragments<br/>写文章·还没头绪：先挖素材<br/>Matt · 上游开发中"]
  Q2 -->|什么时候才走它：有了，一段一段写成文章| L_writing_shape["writing-shape<br/>写文章·素材有了：一段一段写成文章<br/>Matt · 上游开发中"]
  Q2 -->|什么时候才走它：有了，先给文章搭 beat 骨架| L_writing_beats["writing-beats<br/>写文章·素材有了：先给文章搭 beat 骨架<br/>Matt · 上游开发中"]
  B6 -->|什么时候才走它：离开了一会儿或换了会话，想追上之前的进度| Q3{"还在同一段对话里，<br/>还是已经换了会话？"}
  Q3 ==>|同一段对话，看文字加小图| L_ketchup["ketchup<br/>要追上这次对话的进度<br/>pstack · OpenCode 可用"]
  Q3 -->|什么时候才走它：同一段对话，还要一段带字幕的视频| L_ketchup_video["ketchup-video<br/>追进度并且要视频<br/>pstack · 需视频工具"]
  Q3 -->|什么时候才走它：换了会话，要从聊天记录里把上下文找回来| L_recall["recall<br/>找回之前的工作上下文<br/>pstack · OpenCode 可用"]
  B6 -->|什么时候才走它：只是想去掉文字里的 AI 腔| L_unslop["unslop<br/>只是想去掉 AI 腔<br/>pstack · OpenCode 可用"]
  B6 -->|什么时候才走它：这次做完了，想复盘| L_retro["retro<br/>复盘一次编码 session<br/>Matt · OpenCode 可用"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1,Q2,Q3 judge
  class B6 chart
  class L_handoff,L_claude_handoff,L_writing_fragments,L_writing_shape,L_writing_beats,L_retro matt
  class L_technical_writing,L_ketchup,L_ketchup_video,L_unslop,L_recall pstack
```

## 分支图 B7 · 搭自己的工作流

**这一张管**：给自己搭一条自动化产线、把工作流的规格问出来、把 TS 包的依赖边界收好、把这次的教训写回某个 skill。

```mermaid
flowchart TD
  B7(["B7 · 搭自己的工作流"]) ==> Q1{"你想固化下来的是什么？"}
  Q1 ==>|我的偏好和工作习惯| L_automate_me["automate-me<br/>把我的偏好固化成 mode 技能<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：我想建的工作流，先被问清楚规格| L_loop_me["loop-me<br/>把我想建的工作流规格问出来<br/>Matt · 上游开发中"]
  Q1 -->|什么时候才走它：一整条自动化产线| L_software_factory["software-factory<br/>设计一条自动化产线<br/>Matt · 上游开发中"]
  B7 -->|什么时候才走它：TS 仓库，想让每个包变成深模块| L_setup_ts_deep_modules["setup-ts-deep-modules<br/>让 TS 包变成深模块<br/>Matt · 上游开发中"]
  B7 -->|什么时候才走它：想把这次对话里的教训写回某个 skill| L_reflect["reflect<br/>把这次的教训固化到某个技能上<br/>pstack · OpenCode 可用"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1 judge
  class B7 chart
  class L_loop_me,L_software_factory,L_setup_ts_deep_modules matt
  class L_automate_me,L_reflect pstack
```

## 分支图 B8 · 自动验证与数字核验

**这一张管**：把验证做成长期自动的事、审一个性能数字可不可信、状态流转画得对不对、顺手用上那 24 条原则。

> **不用你操心**：报错、跑不起来、变慢了这类排查，agent 自己会进诊断循环，不用手动点名。

```mermaid
flowchart TD
  B8(["B8 · 自动验证与数字核验"]) ==> Q1{"想怎么证明它是对的？"}
  Q1 ==>|写个验证技能，像用户一样把应用跑一遍| L_create_verification_skill["create-verification-skill<br/>要长期自动验证<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：要形式化地证明不变量（并发、状态机这类）| L_create_formal_verification_skill["create-formal-verification-skill<br/>要形式化不变量<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：验证技能建过了，跟不上代码了| L_maintain_verification_skill["maintain-verification-skill<br/>验证技能跟不上代码了<br/>pstack · OpenCode 可用"]
  Q1 -->|什么时候才走它：正式验证建过了，代码改了要重新对齐| L_maintain_formal_verification_skill["maintain-formal-verification-skill<br/>正式验证要重新对齐代码<br/>pstack · OpenCode 可用"]
  B8 -->|什么时候才走它：要对外报一个性能数字| Q2{"这个数字经得起别人复查吗？"}
  Q2 ==>|不确定，先审一遍| L_benchmark_checklist["benchmark-checklist<br/>这个性能数字可信吗<br/>pstack · OpenCode 可用"]
  Q2 -->|什么时候才走它：怎么测的、测了几次都有记录，直接报| DO["✍ 不调 skill<br/>把数字连同测法一起报出去"]
  B8 -->|什么时候才走它：状态流转画不对| L_statechart["statechart<br/>状态流转画不对<br/>pstack · 需 TLA+ 工具"]
  B8 -->|什么时候才走它：想翻翻那 24 条原则| L_principle_group["principle-*<br/>24 条原则的合集：多数是别的技能的前置<br/>pstack · OpenCode 可用"]
  classDef judge fill:#ffffff,stroke:#333333,stroke-width:2px,color:#111111
  classDef exit fill:#f2f2f2,stroke:#999999,stroke-dasharray:5 3,color:#333333
  classDef chart fill:#eef3ff,stroke:#3355aa,color:#111111
  classDef matt fill:#eef7ee,stroke:#2f7d32,color:#111111
  classDef pstack fill:#fff6e5,stroke:#b26a00,color:#111111
  classDef self fill:#fdeaf2,stroke:#a8326b,color:#111111
  classDef principle fill:#fff8dc,stroke:#b58900,color:#111111
  class Q1,Q2 judge
  class B8 chart
  class DO exit
  class L_principle_group principle
  class L_create_verification_skill,L_create_formal_verification_skill,L_maintain_verification_skill,L_maintain_formal_verification_skill,L_benchmark_checklist,L_statechart pstack
```

**原则合集里有什么**：`principle-*` 这一个节点代表 24 条原则，它们是 `principle-attack-the-premise`、`principle-boundary-discipline`、`principle-build-the-lever`、`principle-encode-lessons-in-structure`、`principle-exhaust-the-design-space`、`principle-experience-first`、`principle-explain-the-number`、`principle-fix-root-causes`、`principle-foundational-thinking`、`principle-guard-the-context-window`、`principle-laziness-protocol`、`principle-make-operations-idempotent`、`principle-migrate-callers-then-delete-legacy-apis`、`principle-minimize-reader-load`、`principle-model-the-domain`、`principle-never-block-on-the-human`、`principle-outcome-oriented-execution`、`principle-prove-it-works`、`principle-redesign-from-first-principles`、`principle-separate-before-serializing-shared-state`、`principle-sequence-verifiable-units`、`principle-subtract-before-you-add`、`principle-test-behavior-not-implementation`、`principle-type-system-discipline`。`typescript-best-practices` 背后就是其中的 `principle-type-system-discipline`。

**只想让 pstack 帮你挑**：输入 `/poteto-help` 加上你的问题，它会告诉你该用哪个 skill、哪套打法（playbook）或哪条原则。这是注解，不占路线。

## 索引表

按名字排序，用来反查。`形式` = 叶子（图上的路线终点）或 注解（只说明，不占路线）。`图` 是它所在的分支图。`什么时候用` 后面括号里是状态，没有括号的就是 OpenCode 可用。

| 技能 | 形式 | 图 | 什么时候用 | 来源 |
|---|---|---|---|---|
| `architect` | 叶子 | B4 | 先定接口、签名与模块结构 | pstack |
| `arena` | 叶子 | B3 | 同一任务想看多种实现再挑（⚠ 本机受限） | pstack |
| `ask-matt` | 叶子 | B1 | 不知道该用 Matt 的哪个技能 | Matt |
| `automate-me` | 叶子 | B7 | 把我的偏好固化成 mode 技能 | pstack |
| `benchmark-checklist` | 叶子 | B8 | 这个性能数字可信吗 | pstack |
| `blast-radius` | 叶子 | B5 | 这次改动会连带动到哪儿 | pstack |
| `bro` | 叶子 | B1 | 把上一条消息用大白话复述一遍 | pstack |
| `chief-of-staff` | 叶子 | B2 | 派一批子代理去查并沉淀成 wiki（上游开发中） | Matt |
| `claude-handoff` | 叶子 | B6 | 直接交给一个后台新 agent 接着干（Claude 专用） | Matt |
| `correct` | 叶子 | B5 | 找出这个仓库里反复踩的坑，让它不可能再犯 | pstack |
| `create-formal-verification-skill` | 叶子 | B8 | 要形式化不变量 | pstack |
| `create-verification-skill` | 叶子 | B8 | 要长期自动验证 | pstack |
| `figure-it-out` | 叶子 | B2 | 没有现成路数可套的大活：做一份能照着走、能审计的作战手册 | pstack |
| `grill-me` | 叶子 | B1 | 一次性高强度拷问计划或设计 | Matt |
| `grill-with-docs` | 叶子 | B1 | 拷问的同时要产出 ADR 与术语表 | Matt |
| `handoff` | 叶子 | B6 | 把当前对话压成交接文档 | Matt |
| `how` | 叶子 | B2 | 这代码怎么跑的、放哪合适 | pstack |
| `implement` | 叶子 | B4 | 按 spec 或票实现一件工作（需前置：先有 spec 或票） | Matt |
| `implement-spec` | 叶子 | B4 | 按 spec 加 tickets 一把实现（需前置：先有 spec 或票） | Matt |
| `improve-codebase-architecture` | 叶子 | B5 | 整个代码库想变深 | Matt |
| `in-your-own-words` | 叶子 | B1 | 复述我的目标，确认我们说的是一件事 | pstack |
| `interrogate` | 叶子 | B5 | 多模型挑刺这份 diff | pstack |
| `ketchup` | 叶子 | B6 | 要追上这次对话的进度 | pstack |
| `ketchup-video` | 叶子 | B6 | 追进度并且要视频（需视频工具） | pstack |
| `loop-me` | 叶子 | B7 | 把我想建的工作流规格问出来（上游开发中） | Matt |
| `maintain-formal-verification-skill` | 叶子 | B8 | 正式验证要重新对齐代码 | pstack |
| `maintain-verification-skill` | 叶子 | B8 | 验证技能跟不上代码了 | pstack |
| `make-bot-ui` | 叶子 | B4 | 给自己的 bot 做一个网页/面板界面（⚠ 本机受限） | pstack |
| `no-comments` | 叶子 | B5 | 注释写得烂（⚠ 本机受限） | pstack |
| `poteto-help` | 注解 | — | 想看 pstack 自己推荐哪套打法（playbook）或哪条原则 | pstack |
| `poteto-mode` | 叶子 | B3 | 多阶段大任务，没人盯得住时整段交出去（⚠ 本机受限） | pstack |
| `principle-*` | 叶子 | B8 | 24 条原则的合集：多数是别的技能的前置 | pstack |
| `recall` | 叶子 | B6 | 找回之前的工作上下文 | pstack |
| `reflect` | 叶子 | B7 | 把这次的教训固化到某个技能上 | pstack |
| `reframe` | 叶子 | B1 | 换个领域的行话重讲这件事 | pstack |
| `retro` | 叶子 | B6 | 复盘一次编码 session | Matt |
| `setup-matt-pocock-skills` | 叶子 | B3 | 仓库还没配 tracker，先配 | Matt |
| `setup-ts-deep-modules` | 叶子 | B7 | 让 TS 包变成深模块（上游开发中） | Matt |
| `sharpen` | 叶子 | B1 | 把任务做深而不是做大，重写提示词 | pstack |
| `show-me-your-work` | 叶子 | B3 | 跑很久没人看着，要留决策轨迹 | pstack |
| `software-factory` | 叶子 | B7 | 设计一条自动化产线（上游开发中） | Matt |
| `statechart` | 叶子 | B8 | 状态流转画不对（需 TLA+ 工具） | pstack |
| `swarm` | 叶子 | B3 | 把一件事切成几片并行做，最后汇总成一份报告（⚠ 本机受限） | pstack |
| `teach` | 叶子 | B1 | 教会我一个技能或概念 | Matt |
| `technical-writing` | 叶子 | B6 | 写给人看的技术文档 | pstack |
| `to-questionnaire` | 叶子 | B1 | 决定答不全，做成问卷给别人填 | Matt |
| `to-spec` | 叶子 | B3 | 把当前对话合成 spec 发到 tracker（需前置：先配 tracker） | Matt |
| `to-tickets` | 叶子 | B3 | 把 spec 切成带阻塞边的票（需前置：先配 tracker） | Matt |
| `triage` | 叶子 | B3 | 把 issue 与外部合并请求过一遍状态机（需前置：先配 tracker） | Matt |
| `typescript-best-practices` | 叶子 | B4 | 要改 ts 或 tsx | pstack |
| `unslop` | 叶子 | B6 | 只是想去掉 AI 腔 | pstack |
| `wait-what` | 叶子 | B1 | 上一条消息没接住，让它重讲一遍 | Matt |
| `wayfinder` | 叶子 | B3 | 大到一次 session 装不下，画成决策票地图（需前置：先配 tracker） | Matt |
| `why` | 叶子 | B2 | 当初为什么这么选、复盘原因 | pstack |
| `writing-beats` | 叶子 | B6 | 写文章·素材有了：先给文章搭 beat 骨架（上游开发中） | Matt |
| `writing-fragments` | 叶子 | B6 | 写文章·还没头绪：先挖素材（上游开发中） | Matt |
| `writing-shape` | 叶子 | B6 | 写文章·素材有了：一段一段写成文章（上游开发中） | Matt |

## 旧名对照

图上只用现役名。下面这些是历史名，别按旧名去装、去调。

| 旧名 | 现名 |
|---|---|
| `to-prd` | `to-spec` |
| `to-issues` | `to-tickets` |
| `request-refactor-plan` | `to-spec` + `improve-codebase-architecture` |
| `writing-great-skills`、`write-a-skill` | —（对应技能现在由 agent 自动调用，不在这张图里） |
| `diagnose` | —（同上：现在由 agent 自动调用，不在这张图里） |
| `review` | —（同上：现在由 agent 自动调用，不在这张图里） |
| `batch-grill-me` | —（同上：现在由 agent 自动调用，不在这张图里） |
| `decision-mapping` | `wayfinder` |
| `design-an-interface` | —（同上：现在由 agent 自动调用，不在这张图里） |
| `ubiquitous-language` | —（同上：现在由 agent 自动调用，不在这张图里） |
| `qa` | `triage` + `to-tickets` |

## 受限与前置清单

节点第三行不是 `OpenCode 可用` 的，先看这里。

**⚠ 受限**（本机缺它们依赖的东西：Cursor 才有的能力、没装的配套 agent 或工具链。可能不可用或降级）

| 技能 | 缺什么 | 替代 |
|---|---|---|
| `poteto-mode` | Custom Mode、`subagent_type`、`environment: "cloud"`、Cursor cloud agents | 先用 `to-spec`、`to-tickets` 把大任务切成票，再用 `implement` 一张张做；没人盯着就配 `show-me-your-work` 留决策记录 |
| `swarm` | `environment: "cloud"` | OpenCode 里并行开多个子代理；并行的 agent 各需要一个独立 worktree |
| `arena` | `run_in_background` / Task 工具 | 手动开几个子代理各做一版，自己挑 |
| `no-comments` | `comment-sicko` agent 未安装 | 自己按注释规范过一遍 |
| `statechart` | TLA+ 工具链 | — |
| `ketchup-video` | 视频生成链路 | 用 `ketchup` 出文字版 |
| `claude-handoff` | Claude Code 命令行（`claude --bg`） | 用 `handoff` 写出交接文档，再开一个新会话把它贴进去 |
| `make-bot-ui` | Cursor 的 Routines 面板和 webhook sender key（本机没装 Cursor） | 自己写一个小页面，配一个接收 POST 的接口 |

**需前置**（先把那件事做完，它才能用）

- `to-spec`、`to-tickets`、`triage`、`wayfinder`：这个仓库要先跑过 `setup-matt-pocock-skills` 配好 tracker。
- `implement`、`implement-spec`：手里要先有 spec 或票，也就是上面几个的产出。

**上游开发中**（上游标了 in-progress，行为可能还会变）

`chief-of-staff`、`loop-me`、`software-factory`、`setup-ts-deep-modules`、`writing-beats`、`writing-fragments`、`writing-shape`。

## 走查：拿三个任务走一遍

**T1 · 把 `d:\code\wolin_project\day2\homework.py` 里的 Qwen 调用换成 DeepSeek**

入口就是「小到不用技能」：直接改，不调任何 skill，主图和分支图都不用进。

**T2 · 给这个 NL2SQL 项目加一个「用户提问 → 生成 SQL → 本地 SQLite 跑通」的功能**

- 第 1 问：要的是一个做出来的东西。第 2 问：一步做不完。进 `B3`。
- `B3`：这个仓库没配过 tracker，先 `setup-matt-pocock-skills`；然后 `to-spec` 把对话合成 spec，`to-tickets` 切成票。
- 出口写着「↪ 拿着票去 B4 · 动手写代码」：`B4` 里手里已经有票，用 `implement-spec` 一把做完（要改 ts/tsx 就先过一遍 `typescript-best-practices`）。
- 第 3 问：做完了，先让几个模型挑一遍毛病。进 `B5`：`interrogate`；怕连带弄坏别处，就再用 `blast-radius`。
- 想留档：走细箭头进 `B6`，`technical-writing` 写文档，`handoff` 把上下文交给下一个会话；想复盘就 `retro`。
- 测试先行、一次性原型这些，agent 自己会做，不用手动点名。

**T3 · 「这段代码当初为什么这么设计？」**

第 1 问：要的是一个说法。第 2 问：心里已经有方向，只是缺事实。进 `B2`，用 `why`。

## 覆盖核验

这张图只收 `disable-model-invocation: true`（只能由人手动调用）的 skill。名单是现读的：每个 skill 目录的 `SKILL.md` 里写了这一行就算手动调用，没写就算 agent 自动调用。

- **57 条索引 = 56 个叶子 + 1 条注解**，对应 80 个手动 skill（55 个各占一个叶子，24 条 `principle-*` 原则合成 1 个叶子，`poteto-help` 是注解），不多不少。
- agent 自动调用的 33 个 skill：全文零出现，一个名字都不提。
- 每个叶子恰好一条 `class` 行；每个判决节点恰好一条 `==>` 默认边；每条细箭头都以「什么时候才走它：」开头；没有悬空的节点引用。
- 索引表里「什么时候用」那一列，和节点第二行逐字一致（后面可以再跟一个括号里的状态）。
- 主图沿粗箭头最多回答 3 个问题；8 张分支图每张不超过 15 个节点。
- 9 个 Mermaid 块（1 张主图 + 8 张分支图）用 mermaid-cli 实跑渲染，全部 `exit=0`。

在仓库根目录跑一遍复核：

```
powershell -ExecutionPolicy Bypass -File scripts\verify-coverage.ps1
```

脚本只依赖本机装好的 skill 目录（默认 `%USERPROFILE%\.agents\skills`）。目录不存在时，它跳过依赖本机技能清单的那几项，其余结构检查照跑。

<details>
<summary>自己复核：把下面整段存成 <code>check.ps1</code> 跑一遍（和仓库里的 <code>scripts\verify-coverage.ps1</code> 是同一份）</summary>

```powershell
# verify-coverage.ps1
# Checks the routing chart: index table, node definitions, class lines, default routes,
# label prefixes, dangling refs, encoding, and the manual/auto skill split.
#
# ASCII-only source on purpose: PS 5.1 parses a BOM-less .ps1 as ANSI and mangles CJK.
# The CJK prefix is built from code points for the same reason.
#
#   powershell -ExecutionPolicy Bypass -File scripts\verify-coverage.ps1
#
# Optional arguments:
#   -Chart       path to the chart markdown (default: skill-router.md next to this script)
#   -SkillsRoot  path to the installed skill folders (default: %USERPROFILE%\.agents\skills)
param(
    [string]$Chart = '',
    [string]$SkillsRoot = ''
)

$ErrorActionPreference = 'Continue'
$script:fail = 0
function Chk($ok, $msg) {
    if ($ok) { Write-Host "  OK   $msg" } else { Write-Host "  FAIL $msg"; $script:fail++ }
}

# ---- locate the chart and the skill folders -------------------------------------------
$here = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
if (-not $Chart) {
    $c1 = Join-Path $here 'skill-router.md'
    $c2 = Join-Path (Split-Path -Parent $here) 'skill-router.md'
    if (Test-Path $c1) { $Chart = $c1 } elseif (Test-Path $c2) { $Chart = $c2 } else { $Chart = $c1 }
}
if (-not $SkillsRoot) { $SkillsRoot = Join-Path $env:USERPROFILE '.agents\skills' }
Write-Host "chart       : $Chart"
Write-Host "skills root : $SkillsRoot"

$text = [System.IO.File]::ReadAllText($Chart)

# CJK prefix built from code points so this script stays ASCII
$prefix = -join (@(0x4EC0,0x4E48,0x65F6,0x5019,0x624D,0x8D70,0x5B83,0xFF1A) | ForEach-Object { [char]$_ })
$lp = [string][char]0xFF08
$rp = [string][char]0xFF09

$haveInventory = Test-Path $SkillsRoot

if ($haveInventory) {
    Write-Host "== ground truth from SKILL.md frontmatter =="
    $manual = @{}; $auto = @{}
    foreach ($d in (Get-ChildItem $SkillsRoot -Directory)) {
        $f = Join-Path $d.FullName 'SKILL.md'
        if (-not (Test-Path $f)) { continue }
        $s = [System.IO.File]::ReadAllText($f)
        $m = [regex]::Match($s, '(?m)^name:\s*([A-Za-z0-9_.\-]+)\s*$')
        if (-not $m.Success) { continue }
        $n = $m.Groups[1].Value
        if ($s -match '(?m)^disable-model-invocation:\s*true\s*$') { $manual[$n] = $true } else { $auto[$n] = $true }
    }
    Write-Host "  manual=$($manual.Count) auto=$($auto.Count) total=$($manual.Count + $auto.Count)"
} else {
    Write-Host "== ground truth SKIPPED: no skill folders at $SkillsRoot =="
    Write-Host "   (the checks that need the local skill folders are skipped; the structural checks still run)"
}

Write-Host "== index table =="
$rowChart = @{}; $rowDesc = @{}
foreach ($line in ($text -split "`n")) {
    $m = [regex]::Match($line, '^\|\s*`([A-Za-z0-9_*.\-]+)`\s*\|\s*([^|]*)\|\s*([^|]*)\|\s*([^|]*)\|')
    if ($m.Success) {
        $rowChart[$m.Groups[1].Value] = $m.Groups[3].Value.Trim()
        $rowDesc[$m.Groups[1].Value] = $m.Groups[4].Value.Trim()
    }
}
$leafRows = @($rowChart.Keys | Where-Object { $rowChart[$_] -match '^B[1-8]$' })
$noteRows = @($rowChart.Keys | Where-Object { $rowChart[$_] -notmatch '^B[1-8]$' })
Chk ($leafRows.Count -eq 56) "leaf rows = $($leafRows.Count) (expect 56)"
Chk ($noteRows.Count -eq 1) "note rows = $($noteRows.Count) (expect 1)"
if ($haveInventory) {
    $missing = @()
    foreach ($n in $manual.Keys) {
        if ($n -like 'principle-*') { if (-not $rowChart.ContainsKey('principle-*')) { $missing += $n } }
        elseif (-not $rowChart.ContainsKey($n)) { $missing += $n }
    }
    Chk ($missing.Count -eq 0) "manual skills missing from index: $($missing.Count) $($missing -join ' ')"
    $extra = @($rowChart.Keys | Where-Object { $_ -ne 'principle-*' -and -not $manual.ContainsKey($_) })
    Chk ($extra.Count -eq 0) "index rows that are not manual skills: $($extra.Count) $($extra -join ' ')"
}

Write-Host "== agent-auto skills must not appear =="
if ($haveInventory) {
    $hits = @()
    foreach ($n in $auto.Keys) {
        $re = '(?<![A-Za-z0-9_\-])' + [regex]::Escape($n) + '(?![A-Za-z0-9_\-])'
        if ([regex]::IsMatch($text, $re, 'IgnoreCase')) { $hits += $n }
    }
    Chk ($hits.Count -eq 0) "agent-auto skill names present: $($hits.Count) $($hits -join ' ')"
} else {
    Write-Host "  SKIP (needs the skill folders)"
}

Write-Host "== mermaid blocks =="
$fence = ([string][char]96) * 3
$blocks = [regex]::Matches($text, "(?s)$fence" + 'mermaid\r?\n(.*?)' + $fence)
Chk ($blocks.Count -eq 9) "mermaid blocks = $($blocks.Count) (expect 9)"

# node shape:  ID["..."]  |  ID(["..."])  |  ID{"..."}   (definitions may sit inline after an edge)
$defRe = '(?m)(?:^|[ \t|>\|])([A-Za-z_][A-Za-z0-9_]*)[ \t]*(\(\[|\[|\{)'
$leafBlock = @{}; $leafLine2 = @{}; $classCount = @{}
$bi = 0
foreach ($b in $blocks) {
    $bi++
    $code = $b.Groups[1].Value
    $shape = @{}; $labels = @{}
    foreach ($dm in [regex]::Matches($code, $defRe)) {
        $id = $dm.Groups[1].Value
        if (-not $shape.ContainsKey($id)) { $shape[$id] = $dm.Groups[2].Value }
    }
    foreach ($lm in [regex]::Matches($code, '(?m)(?:^|[ \t|>\|])(L_[A-Za-z0-9_]*)[ \t]*\["([^"]*)"\]')) {
        $id = $lm.Groups[1].Value
        if (-not $leafBlock.ContainsKey($id)) { $leafBlock[$id] = $bi }
        $lines = $lm.Groups[2].Value -split '<br/>'
        if ($lines.Count -ge 2) { $leafLine2[$id] = $lines[1] }
    }
    if ($bi -eq 1) {
        Chk ($shape.Count -le 20) "main chart node count = $($shape.Count)"
    } else {
        Chk ($shape.Count -le 15) "block $bi node count = $($shape.Count) (limit 15)"
        $entry = 'B' + ($bi - 1)
        Chk ($shape.ContainsKey($entry)) "block $bi has entry node $entry"
    }
    $edges = [regex]::Matches($code, '(?m)(?<src>[A-Za-z_][A-Za-z0-9_]*)[ \t]*(?<arrow>==>|-->)[ \t]*(?:\|(?<lbl>[^|\r\n]*)\|[ \t]*)?(?<tgt>[A-Za-z_][A-Za-z0-9_]*)')
    $dangling = @(); $thin = @(); $judge = @{}
    foreach ($e in $edges) {
        $sId = $e.Groups['src'].Value; $tId = $e.Groups['tgt'].Value
        $ar = $e.Groups['arrow'].Value; $lb = $e.Groups['lbl'].Value
        if (-not $shape.ContainsKey($tId)) { $dangling += "${bi}:$tId" }
        if (-not $shape.ContainsKey($sId)) { $dangling += "${bi}:$sId" }
        if ($ar -eq '-->') { if (-not $lb.StartsWith($prefix)) { $thin += "${bi}:$sId->$tId" } }
        if ($shape.ContainsKey($sId) -and $shape[$sId] -eq '{') { $judge[$sId] = @(@($judge[$sId]) + @($ar)) }
    }
    Chk ($dangling.Count -eq 0) "block $bi dangling refs: $($dangling -join ' ')"
    Chk ($thin.Count -eq 0) "block $bi thin edges missing prefix: $($thin -join ' ')"
    $bad = @()
    foreach ($j in $judge.Keys) {
        $n = @($judge[$j] | Where-Object { $_ -eq '==>' }).Count
        if ($n -ne 1) { $bad += "${j}($n)" }
    }
    Chk ($bad.Count -eq 0) "block $bi decision nodes without exactly one ==> : $($bad -join ' ')"
    foreach ($cm in [regex]::Matches($code, '(?m)^\s*class\s+([A-Za-z0-9_,]+)\s+(matt|pstack|self|principle)\s*$')) {
        foreach ($id in ($cm.Groups[1].Value -split ',')) {
            $id = $id.Trim()
            if ($id -like 'L_*') { $classCount[$id] = [int]$classCount[$id] + 1 }
        }
    }
}
Chk ($leafBlock.Count -eq 56) "leaf node definitions = $($leafBlock.Count) (expect 56)"
$badClass = @()
foreach ($id in $leafBlock.Keys) { if ([int]$classCount[$id] -ne 1) { $badClass += "${id}=$($classCount[$id])" } }
Chk ($badClass.Count -eq 0) "leaves without exactly one class line: $($badClass -join ' ')"

Write-Host "== index rows vs nodes =="
$badMap = @(); $badDesc = @()
foreach ($n in $leafRows) {
    $id = if ($n -eq 'principle-*') { 'L_principle_group' } else { 'L_' + ($n -replace '[^A-Za-z0-9]', '_') }
    if (-not $leafBlock.ContainsKey($id)) { $badMap += "${n}->$id missing"; continue }
    $expectBlock = [int]$rowChart[$n].Substring(1) + 1
    if ([int]$leafBlock[$id] -ne $expectBlock) { $badMap += "${n}->$id in block $($leafBlock[$id]) expected $expectBlock" }
    $d = $rowDesc[$n]
    if ($d.EndsWith($rp)) {
        $i = $d.LastIndexOf($lp)
        if ($i -ge 0) { $d = $d.Substring(0, $i) }
    }
    if ($leafLine2.ContainsKey($id) -and $d -ne $leafLine2[$id]) { $badDesc += "${n} : idx[$d] node[$($leafLine2[$id])]" }
}
Chk ($badMap.Count -eq 0) "index rows without a matching leaf node: $($badMap -join ' | ')"
Chk ($badDesc.Count -eq 0) "index description != node line 2: $($badDesc -join ' | ')"

Write-Host "== encoding =="
$bytes = [System.IO.File]::ReadAllBytes($Chart)
Chk (-not ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)) "file has no UTF-8 BOM"
Chk (-not ($text.Contains("`r`n"))) "file uses LF line endings"

Write-Host ""
if ($script:fail -eq 0) { Write-Host "RESULT: all checks passed" } else { Write-Host "RESULT: $script:fail check(s) FAILED" }
```

</details>

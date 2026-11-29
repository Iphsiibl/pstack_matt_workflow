# pstack + mattpocock skill 选路图

一张 Mermaid 决策图，回答一个问题：这次任务该手动调哪个 skill。

图里只收**人手动调用的 skill**，也就是 `SKILL.md` 里写了 `disable-model-invocation: true` 的那些。agent 自己会调的 skill 一个都不写进来，因为那些不用人操心。理由见 [ADR 0003](docs/adr/0003-only-manually-invoked-skills.md)。

覆盖两个来源里 80 个手动调用的 skill，画成 56 个路线叶子加 1 条注解。

## 看图

主图放在下面。GitHub 直接渲染 Mermaid，Typora、Obsidian、VS Code 也都可以。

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

从「开始一个任务」出发，沿粗箭头走，最多回答 3 个问题，就会走到一张分支图。

1. 小改动直接做，不用看图。
2. 粗箭头上的条件对不上，就看细箭头：每条细箭头都写着「什么时候才走它」。
3. 进了分支图照样沿粗箭头走，走到头的那个节点就是你要手动调用的 skill。
4. 节点第三行写着这个 skill 需要什么宿主能力；你的宿主给不给，自己判断，缺了会怎样见「宿主能力要求」。
5. 已经知道 skill 的名字，去索引表按名字反查。
6. 拿不准用哪个，调 sk-matt，它会替你挑。
7. 调用方式取决于宿主：OpenCode 里写 `@skill 名`，Claude Code 和 Cursor 里输 `/skill 名`。装成插件的带前缀，如 `/pstack:poteto-mode`。详见图表里的「怎么调」。

八张分支图在下面。索引表、宿主能力要求和旧名对照在 [skill-router.md](skill-router.md) 里。

## B1 · 把问题想清楚

这一张管：对方的话没接住、自己的目标还没想清、想换个说法确认、想把计划问透、想学一个技能或概念、不知道该用 Matt 的哪个技能。

不用你操心：拷问计划或设计这类活，agent 自己就会做；这里列的是需要你手动点名的那些。

```mermaid
flowchart TD
  B1(["B1 · 把问题想清楚"]) ==> Q1{"是没看懂对方的话，<br/>还是自己心里还没想清楚？"}
  Q1 ==>|自己没想清楚| Q2{"先对一下目标，<br/>还是任务已经清楚、想把它问透？"}
  Q2 ==>|先对一下目标| L_in_your_own_words["in-your-own-words<br/>复述我的目标，确认我们说的是一件事<br/>pstack"]
  Q2 -->|什么时候才走它：任务有了，想把它改得更好| L_sharpen["sharpen<br/>把任务做深而不是做大，重写提示词<br/>pstack"]
  Q2 -->|什么时候才走它：计划有了，想被问透| Q3{"问一次就够，<br/>还是要边问边留档？"}
  Q3 ==>|问一次就够| L_grill_me["grill-me<br/>一次性高强度拷问计划或设计；不在工作目录里时用这个，它不落盘<br/>Matt"]
  Q3 -->|什么时候才走它：边问边出 ADR 和术语表| L_grill_with_docs["grill-with-docs<br/>拷问的同时要产出 ADR 与术语表；在工作目录里时用这个<br/>Matt"]
  Q3 -->|什么时候才走它：我答不全，得请别人填| L_to_questionnaire["to-questionnaire<br/>决定答不全，做成问卷给别人填<br/>Matt"]
  Q1 -->|什么时候才走它：没看懂对方的话| Q4{"想要它怎么重讲？"}
  Q4 ==>|原样重讲一遍| L_wait_what["wait-what<br/>上一条消息没接住，让它重讲一遍<br/>Matt"]
  Q4 -->|什么时候才走它：换成大白话| L_bro["bro<br/>把上一条消息用大白话复述一遍<br/>pstack"]
  B1 -->|什么时候才走它：不知道这个领域管它叫什么| L_reframe["reframe<br/>换个领域的行话重讲这件事；并用这些词重写需求描述<br/>pstack"]
  B1 -->|什么时候才走它：想学会一个技能或概念| L_teach["teach<br/>教会我一个技能或概念；当前目录就是工作区<br/>Matt"]
  B1 -->|什么时候才走它：不知道该用 Matt 的哪个技能| L_ask_matt["ask-matt<br/>不知道该用 Matt 的哪个技能或哪条流程<br/>Matt"]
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

## B2 · 找答案与事实

这一张管：这段代码怎么跑的、当初为什么这么选、现成路子套不上时怎么办、要不要派一批子代理分头去查。

不用你操心：查外部资料、读网页这类事 agent 自己就做了，不用在这里手动点名技能。

```mermaid
flowchart TD
  B2(["B2 · 找答案与事实"]) ==> Q1{"你想弄明白的是哪一种？"}
  Q1 ==>|这段代码怎么跑的、东西该放哪| L_how["how<br/>这代码怎么跑的、放哪合适、是不是放对了层；改代码前的架构讲解<br/>pstack · 需 Cursor 子代理"]
  Q1 -->|什么时候才走它：想知道当初为什么这么选| L_why["why<br/>当初为什么这么选、复盘原因；设计取舍、回归、复盘、有数据支撑的阈值<br/>pstack"]
  Q1 -->|什么时候才走它：大迁移、多段改动，要一份能事后检查的作战手册| L_figure_it_out["figure-it-out<br/>没有现成路数可套的大活：做一份能照着走、能审计的作战手册；大规模迁移、多部分大改动，或人离开后回头审的活<br/>pstack"]
  B2 -->|什么时候才走它：问题大，要派一批子代理分头去查| L_chief_of_staff["chief-of-staff<br/>派一批子代理去查并沉淀成 wiki，下次会话能接上<br/>Matt · 开发中"]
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

## B3 · 大任务与一堆待办

这一张管：要不要写成正式 spec、怎么切成票、活儿大到一次会话装不下、跑很久没人盯着要不要留痕、要不要几路并行、要不要整段交给 pstack。

不用你操心：规划完接着去 B4 动手；spec 切出来的票，实现类技能会继续接手。

```mermaid
flowchart TD
  B3(["B3 · 大任务与一堆待办"]) ==> Q1{"这件事，一次对话装得下吗？"}
  Q1 ==>|装得下，分几步就能做完| Q2{"这个仓库配过 tracker 了吗？"}
  Q2 ==>|配过了| L_to_spec["to-spec<br/>把当前对话合成 spec 发到 tracker；不访谈，只合成你已经讨论过的<br/>Matt · 需先配 tracker"]
  L_to_spec ==>|spec 写好了，切成票| L_to_tickets["to-tickets<br/>把 spec 切成带阻塞边的票；计划、spec 或当前对话都能切，本地写成文件，发到真 tracker 则用原生阻塞关系<br/>Matt · 需先配 tracker"]
  Q2 -->|什么时候才走它：还没配，这是第一次在这个仓库用| L_setup_matt_pocock_skills["setup-matt-pocock-skills<br/>仓库还没配 tracker，先配；配 issue tracker、triage 标签词表、领域文档布局三样<br/>Matt"]
  L_setup_matt_pocock_skills ==>|配好了，接着写 spec| L_to_spec
  L_to_tickets ==> HANDOFF_B4(["↪ 拿着票去 B4 · 动手写代码"])
  Q1 -->|什么时候才走它：装不下，要好几次对话才做得完| L_wayfinder["wayfinder<br/>大到一次 session 装不下，画成决策票地图；一张张解到路清楚为止，一次会话只解一张票<br/>Matt · 需先配 tracker"]
  B3 -->|什么时候才走它：手上有一堆 issue 和外部合并请求要处理| L_triage["triage<br/>把 issue 与外部合并请求过一遍状态机；分类、验证、必要时拷问，写成 agent 能接手的 brief<br/>Matt · 需先配 tracker"]
  B3 -->|什么时候才走它：要跑很久、没人盯着，想留下决策记录| L_show_me_your_work["show-me-your-work<br/>跑很久没人看着，要留决策轨迹；每个决策一行 TSV，写了什么、为什么、证据、结果<br/>pstack · 需 Cursor 转录文件"]
  B3 -->|什么时候才走它：多阶段的大任务没人盯得住，想整段交出去| L_poteto_mode["poteto-mode<br/>多阶段大任务，没人盯得住时整段交出去；pstack 的整套做事风格：简洁回复、刻意用子代理、不带 AI 腔、简单代码、验证过的工作<br/>pstack · 需 Cursor 子代理与云代理"]
  B3 -->|什么时候才走它：想几路同时做| Q3{"几路各做各的，<br/>还是做同一件事？"}
  Q3 ==>|切成几片同时做，最后汇总成一份报告| L_swarm["swarm<br/>把一件事切成几片并行做，最后汇总成一份报告；也支持竞速、混合赛制、探索<br/>pstack · 需 Cursor 云代理"]
  Q3 -->|什么时候才走它：同一件事做几版，挑一版再把别版的优点拼进来| L_arena["arena<br/>同一任务想看多种实现再挑，把落选方案的优点嫁接回选中的那版<br/>pstack · 需 Cursor 子代理"]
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

## B4 · 动手写代码

这一张管：照着 spec 或票写实现、先把接口和模块结构定下来、改 ts/tsx、给自己的 bot 做一个网页或面板。

不用你操心：测试先行、一次性原型、报数字之前的验收，这三件事 agent 自己会做，不用手动点名。

```mermaid
flowchart TD
  B4(["B4 · 动手写代码"]) ==> Q1{"写之前，要先把接口、类型<br/>和模块结构定下来吗？"}
  Q1 ==>|要，免得一上来就写歪| L_architect["architect<br/>先定接口、签名与模块结构；怕一上来就写歪时<br/>pstack"]
  Q1 -->|什么时候才走它：不用，只是要改 ts 或 tsx| L_typescript_best_practices["typescript-best-practices<br/>要改 ts 或 tsx；读或改任何 `.ts`、`.tsx` 文件都算<br/>pstack"]
  Q1 -->|什么时候才走它：不用，直接写| DO["✍ 直接写，不调 skill<br/>写完回到主图的第 3 问"]
  B4 -->|什么时候才走它：手里已经有 spec 或票| Q2{"按 spec 加票一把做完，<br/>还是一次只做一张？"}
  Q2 ==>|一把做完| L_implement_spec["implement-spec<br/>按 spec 加 tickets 一把实现；票当任务图并行跑，落在同一条集成分支上<br/>Matt · 需先有 spec 或票"]
  Q2 -->|什么时候才走它：一次只做一张| L_implement["implement<br/>按 spec 或票实现一件工作；一次一张票<br/>Matt · 需先有 spec 或票"]
  B4 -->|什么时候才走它：给自己的 bot 做一个网页或面板界面| L_make_bot_ui["make-bot-ui<br/>给自己的 bot 做一个网页/面板界面<br/>pstack · 需 Cursor Automations API"]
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

## B5 · 改完挑毛病

这一张管：让几个模型挑这份改动、算清改动会连带动到哪儿、清理注释、把代码库整体改造成深模块、同一个坑别再踩。

不用你操心：改动符不符合规范、要不要打回重做，agent 会自己按仓库的规范核对，不用手动点名。

```mermaid
flowchart TD
  B5(["B5 · 改完挑毛病"]) ==> Q1{"想怎么查一遍？"}
  Q1 ==>|让几个模型轮流挑刺，只报告、不动手改| L_interrogate["interrogate<br/>多模型挑刺这份改动或设计；只有跑得出来的发现才算数，只报告不改代码<br/>pstack"]
  Q1 -->|什么时候才走它：怕连带弄坏别的地方| L_blast_radius["blast-radius<br/>这次改动会连带动到哪儿；靠真跑一遍代码证明它安全，不是写一段话<br/>pstack"]
  B5 -->|什么时候才走它：同一个错 agent 犯了不止一次| L_correct["correct<br/>找出这个仓库里反复踩的坑，让它不可能再犯；按架构→类型→lint→测试的顺序，文档最后写，每条检查要能在一个真实的老错误上失败<br/>pstack"]
  B5 -->|什么时候才走它：注释写得烂| L_no_comments["no-comments<br/>注释写得烂；派 Comment Sicko 子代理挑，只修被采纳的发现<br/>pstack · 需 Cursor 子代理"]
  B5 -->|什么时候才走它：想把整个代码库整理成深模块| L_improve_codebase_architecture["improve-codebase-architecture<br/>整个代码库想变深；先扫出一份 HTML 报告，再挑一个深入拷问<br/>Matt"]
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

## B6 · 写文档、交接与追进度

这一张管：写给人看的技术文档、挖素材与塑形文章、去 AI 腔、交给下一个 agent 接着干、复盘、追上之前的进度。

不用你操心：写合并请求正文、写给 agent 读的文件，这两件现在由 agent 自动完成，不用手动点名。

```mermaid
flowchart TD
  B6(["B6 · 写文档、交接与追进度"]) ==> Q1{"要写的是什么？"}
  Q1 ==>|给人看的技术文档、README、commit message| L_technical_writing["technical-writing<br/>写给人看的技术文档；Diátaxis 结构、Google 句式、STE 指令规则、Global English 语法<br/>pstack"]
  Q1 -->|什么时候才走它：把这次对话交给下一个 agent 接着干| L_handoff["handoff<br/>把当前对话压成交接文档<br/>Matt"]
  L_handoff -->|什么时候才走它：用的是 Claude Code，想直接丢给后台 agent| L_claude_handoff["claude-handoff<br/>直接交给一个后台新 agent 接着干<br/>Matt · 需 Claude Code 命令行 · 开发中"]
  Q1 -->|什么时候才走它：写文章| Q2{"素材有了吗？"}
  Q2 ==>|还没有，先挖素材| L_writing_fragments["writing-fragments<br/>写文章·还没头绪：先挖素材；不定结构<br/>Matt · 开发中"]
  Q2 -->|什么时候才走它：有了，一段一段写成文章| L_writing_shape["writing-shape<br/>写文章·素材有了：一段一段写成文章<br/>Matt · 开发中"]
  Q2 -->|什么时候才走它：有了，先给文章搭 beat 骨架| L_writing_beats["writing-beats<br/>写文章·素材有了：先给文章搭 beat 骨架；每个词先落地再用<br/>Matt · 开发中"]
  B6 -->|什么时候才走它：离开了一会儿或换了会话，想追上之前的进度| Q3{"还在同一段对话里，<br/>还是已经换了会话？"}
  Q3 ==>|同一段对话，看文字加小图| L_ketchup["ketchup<br/>要追上这次对话的进度；列出每一件等我拍板的事和它需要我判断什么<br/>pstack"]
  Q3 -->|什么时候才走它：同一段对话，还要一段带字幕的视频| L_ketchup_video["ketchup-video<br/>追进度并且要视频；换成一段带字幕的短视频<br/>pstack · 需视频渲染工具"]
  Q3 -->|什么时候才走它：换了会话，要从聊天记录里把上下文找回来| L_recall["recall<br/>找回之前的工作上下文；聊天记录、当前状态、共享记录（用户反馈、历史修复、事故）合起来<br/>pstack · 需 Cursor 转录文件"]
  B6 -->|什么时候才走它：只是想去掉文字里的 AI 腔| L_unslop["unslop<br/>只是想去掉 AI 腔<br/>pstack"]
  B6 -->|什么时候才走它：这次做完了，想复盘| L_retro["retro<br/>复盘一次编码 session<br/>Matt"]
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

## B7 · 搭自己的工作流

这一张管：给自己搭一条自动化产线、把工作流的规格问出来、把 TS 包的依赖边界收好、把这次的教训写回某个 skill。

```mermaid
flowchart TD
  B7(["B7 · 搭自己的工作流"]) ==> Q1{"你想固化下来的是什么？"}
  Q1 ==>|我的偏好和工作习惯| L_automate_me["automate-me<br/>把我的偏好固化成 mode 技能；建或改已有的 `-mode` 技能<br/>pstack · 需 Cursor 内置 create-skill"]
  Q1 -->|什么时候才走它：我想建的工作流，先被问清楚规格| L_loop_me["loop-me<br/>把我想建的工作流规格问出来<br/>Matt · 开发中"]
  Q1 -->|什么时候才走它：一整条自动化产线| L_software_factory["software-factory<br/>设计一条自动化产线；它是这套产线的共享词汇表<br/>Matt · 开发中"]
  B7 -->|什么时候才走它：TS 仓库，想让每个包变成深模块| L_setup_ts_deep_modules["setup-ts-deep-modules<br/>让 TS 包变成深模块；用 dependency-cruiser 实现，实现藏进子目录、只经入口文件可达<br/>Matt · 开发中"]
  B7 -->|什么时候才走它：想把这次对话里的教训写回某个 skill| L_reflect["reflect<br/>把这次的教训固化到某个技能上；落到某个既有 skill 的具体改动上<br/>pstack"]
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

## B8 · 自动验证与数字核验

这一张管：把验证做成长期自动的事、审一个性能数字可不可信、状态流转画得对不对、顺手用上那 24 条原则。

不用你操心：报错、跑不起来、变慢了这类排查，agent 自己会进诊断循环，不用手动点名。

```mermaid
flowchart TD
  B8(["B8 · 自动验证与数字核验"]) ==> Q1{"想怎么证明它是对的？"}
  Q1 ==>|写个验证技能，像用户一样把应用跑一遍| L_create_verification_skill["create-verification-skill<br/>要长期自动验证：项目没有任何脚本化手段能证明 UI、CLI 或服务行为时<br/>pstack"]
  Q1 -->|什么时候才走它：要形式化地证明不变量（并发、状态机这类）| L_create_formal_verification_skill["create-formal-verification-skill<br/>要形式化不变量：并发、重试、状态机、解析器或不安全代码，测试够不着但 bug 代价最高的地方<br/>pstack"]
  Q1 -->|什么时候才走它：验证技能建过了，跟不上代码了| L_maintain_verification_skill["maintain-verification-skill<br/>验证技能跟不上代码了；定期体检验证技能和 feature map，最多提一个合并请求<br/>pstack"]
  Q1 -->|什么时候才走它：正式验证建过了，代码改了要重新对齐| L_maintain_formal_verification_skill["maintain-formal-verification-skill<br/>正式验证要重新对齐代码；并分清每个失败是验证漂移还是代码有 bug<br/>pstack"]
  B8 -->|什么时候才走它：要对外报一个性能数字| Q2{"这个数字经得起别人复查吗？"}
  Q2 ==>|不确定，先审一遍| L_benchmark_checklist["benchmark-checklist<br/>这个性能数字可信吗：限流、调参、极限、错误、可复现性、相关性、有没有真在跑<br/>pstack"]
  Q2 -->|什么时候才走它：怎么测的、测了几次都有记录，直接报| DO["✍ 不调 skill<br/>把数字连同测法一起报出去"]
  B8 -->|什么时候才走它：状态流转画不对| L_statechart["statechart<br/>状态流转画不对；给它一个 TLA+ 模型，它画成 Mermaid 状态图并给出每个状态的最短违规路径<br/>pstack · 需 TLA+ 工具链"]
  B8 -->|什么时候才走它：想翻翻那 24 条原则| L_principle_group["principle-*<br/>24 条原则的合集，多数是别的技能的前置；每条也可以单独 `/principle-<name>` 调<br/>pstack"]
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

## 仓库里有什么

| 文件 | 内容 |
|---|---|
| [skill-router.md](skill-router.md) | 选路图本体：主图、8 张分支图、索引表、旧名对照、宿主能力要求、三个任务的走查 |
| [GLOSSARY.md](GLOSSARY.md) | 术语表。图的用词以它为准 |
| [docs/adr/](docs/adr) | 四条决定：图是静态的只做选路、主干按处境分岔、只收手动调用的 skill、节点标宿主要求而非机器结论 |
| [scripts/verify-coverage.ps1](scripts/verify-coverage.ps1) | 覆盖核验脚本 |
| [scripts/render-chart.ps1](scripts/render-chart.ps1) | 把 Mermaid 块渲染成 SVG |
| [assets/](assets) | 渲染好的 9 张图 |

## 自己复核

```
powershell -ExecutionPolicy Bypass -File scripts\verify-coverage.ps1
```

脚本检查这些事：`n`n- 索引 57 条，56 个叶子加 1 条注解，对应本机 80 个手动调用的 skill。`n- agent 自动调用的 skill 在全文零出现。`n- 每个叶子恰好一条 `class` 行，每个判决节点恰好一条 `==>` 默认边。`n- 每条细箭头都以「什么时候才走它」开头，没有悬空的节点引用。`n- 索引表的「什么时候用」与节点第二行逐字一致，「要求与状态」与节点第三行逐字一致。`n- 正文里的 skill 计数与本机清单一致。`n- README 内嵌的 9 张图与 skill-router.md 的 9 张图逐字一致，内嵌的核验脚本与 `scripts\verify-coverage.ps1` 一致。`n- 文件没有 BOM，用 LF 换行。

其中依赖本机技能清单的几项，要读到本机的 skill 目录，默认 `%USERPROFILE%\.agents\skills`。换机器就传 `-SkillsRoot <path>`。目录不存在时脚本跳过那几项，其余结构检查照跑。

渲染成图：

```
npm install -g @mermaid-js/mermaid-cli
powershell -ExecutionPolicy Bypass -File scripts\render-chart.ps1
```

## 这张图写的是 skill 的要求，不是你机器的结论

节点第三行标的是**这个 skill 需要什么**：Cursor 的具名子代理、Cursor 云端 agent、Claude Code 命令行、issue tracker、TLA+ 工具链……这些是 skill 自身的要求，换台机器也照样成立。

图里不写「在你的机器上能不能用」。那取决于你装了什么、用哪个宿主，还会随宿主版本漂移：同一个 skill 在 Cursor 3.32 和 3.33 上要的东西就可能不同。要判断自己能不能用，拿节点上的要求对照你的宿主即可；每种要求缺了会怎样、有什么替代，见「宿主能力要求」一节。

技能清单本身也按机器走。装了新技能或删了技能，跑一次复核脚本就知道图还准不准。

## 来源

skill 的名字、描述和版权都归原作者，这个仓库只做索引和选路。

- Matt Pocock 的 skills：<https://github.com/mattpocock/skills>，版本 `d653911`
- pstack：<https://github.com/cursor/plugins/tree/main/pstack>，版本 `v0.15.48`

图里没有收录任何本机自建的 skill。
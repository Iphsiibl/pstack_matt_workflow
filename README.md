# pstack + mattpocock skill 选路图

一张 Mermaid 决策图，回答一个问题：这次任务该手动调哪个 skill。

图里只收**人手动调用的 skill**，也就是 `SKILL.md` 里写了 `disable-model-invocation: true` 的那些。agent 自己会调的 skill 一个都不写进来，因为那些不用人操心。理由见 [ADR 0003](docs/adr/0003-only-manually-invoked-skills.md)。

覆盖两个来源里 80 个手动调用的 skill，画成 56 个路线叶子加 1 条注解。

## 看图

主图放在下面。GitHub 会直接渲染 Mermaid，Typora、Obsidian、VS Code 也都可以。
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
从「开始一个任务」出发，沿粗箭头走，最多回答 3 个问题，就会走到一张分支图（`B1`–`B8`）。

1. 小改动直接做，不用看图。
2. 粗箭头上的条件对不上，就看细箭头：每条细箭头都写着「什么时候才走它」。
3. 进了分支图照样沿粗箭头走，走到头的那个节点就是你要手动调用的 skill。
4. 节点第三行写着这个 skill 需要什么宿主能力；**你的宿主给不给，自己判断**，缺了会怎样见「宿主能力要求」。
5. 已经知道 skill 的名字，去索引表按名字反查。
6. 拿不准用哪个，调 `ask-matt`，它会替你挑。
7. 调用方式取决于宿主：OpenCode 里写 `@skill 名`，Claude Code 和 Cursor 里输 `/skill 名`（装成插件的带前缀，如 `/pstack:poteto-mode`）。详见图表里的「怎么调」。

分支图、完整索引表、宿主能力要求和旧名对照都在 [skill-router.md](skill-router.md) 里；本地没有 Mermaid 预览的话，[assets/](assets) 里有渲染好的 9 张图。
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

脚本检查这些事：索引 57 条（56 个叶子加 1 条注解）对应本机 80 个手动调用的 skill；agent 自动调用的 skill 在全文零出现；每个叶子恰好一条 `class` 行；每个判决节点恰好一条 `==>` 默认边；每条细箭头都以「什么时候才走它」开头；没有悬空的节点引用；索引表的「什么时候用」与节点第二行、「要求与状态」与节点第三行逐字一致；正文里的 skill 计数与本机清单一致；README 内嵌的主图与 skill-router.md 的主图一致；内嵌的核验脚本与 `scripts\verify-coverage.ps1` 一致；文件没有 BOM，用 LF 换行。

其中依赖本机技能清单的几项，要读到本机的 skill 目录，默认 `%USERPROFILE%\.agents\skills`。换机器就传 `-SkillsRoot <path>`。目录不存在时脚本跳过那几项，其余结构检查照跑。

渲染成图：

```
npm install -g @mermaid-js/mermaid-cli
powershell -ExecutionPolicy Bypass -File scripts\render-chart.ps1
```

## 这张图写的是 skill 的要求，不是你机器的结论

节点第三行标的是**这个 skill 需要什么**：Cursor 的具名子代理、Cursor 云端 agent、Claude Code 命令行、issue tracker、TLA+ 工具链……这些是 skill 自身的要求，换台机器也照样成立。

图里不写「在你的机器上能不能用」——那取决于你装了什么、用哪个宿主，而且会随时间漂移（同一个 skill 在 Cursor 3.32 和 3.33 上要的东西就可能不同）。要判断自己能不能用，拿节点上的要求对照你的宿主即可；每种要求缺了会怎样、有什么替代，见「宿主能力要求」一节。

技能清单本身也按机器走。装了新技能或删了技能，跑一次复核脚本就知道图还准不准。

## 来源

skill 的名字、描述和版权都归原作者，这个仓库只做索引和选路。

- Matt Pocock 的 skills：<https://github.com/mattpocock/skills>，版本 `d653911`
- pstack：<https://github.com/cursor/plugins/tree/main/pstack>，版本 `v0.15.48`

图里没有收录任何本机自建的 skill。
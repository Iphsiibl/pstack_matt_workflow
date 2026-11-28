# pstack + mattpocock skill 选路图

一张 Mermaid 决策图，回答一个问题：这次任务该手动调哪个 skill。

图里只收**人手动调用的 skill**，也就是 `SKILL.md` 里写了 `disable-model-invocation: true` 的那些。agent 自己会调的 skill 一个都不写进来，因为那些不用人操心。理由见 [ADR 0003](docs/adr/0003-only-manually-invoked-skills.md)。

覆盖 80 个手动调用的 skill，画成 56 个路线叶子加 1 条注解。

## 看图

打开 [skill-router.md](skill-router.md)，用 Typora、Obsidian 或 VS Code 预览。这三个都原生渲染 Mermaid。

没有 Mermaid 预览就看 [assets/01-main.svg](assets/01-main.svg)（主图）和 [assets/02-b1.svg](assets/02-b1.svg)（第一张分支图）起手，其余 8 张在 [assets/](assets) 里。

走法：

1. 小改动直接做，不用看图。
2. 从主图出发，沿粗箭头走，最多回答 3 个问题。
3. 粗箭头上的条件对不上，就看细箭头，每条细箭头都写着「什么时候才走它」。
4. 进了分支图照样沿粗箭头走，走到头的那个节点就是你要手动调用的 skill。节点第三行写着来源和本机能不能用。
5. 已经知道 skill 的名字，去索引表按名字反查。

## 仓库里有什么

| 文件 | 内容 |
|---|---|
| [skill-router.md](skill-router.md) | 选路图本体：主图、8 张分支图、索引表、旧名对照、受限与前置清单、三个任务的走查 |
| [GLOSSARY.md](GLOSSARY.md) | 术语表。图的用词以它为准 |
| [docs/adr/](docs/adr) | 三条决定：图是静态的只做选路、主干按处境分岔、只收手动调用的 skill |
| [scripts/verify-coverage.ps1](scripts/verify-coverage.ps1) | 覆盖核验脚本 |
| [scripts/render-chart.ps1](scripts/render-chart.ps1) | 把 Mermaid 块渲染成 SVG |
| [assets/](assets) | 渲染好的 9 张图 |

## 自己复核

```
powershell -ExecutionPolicy Bypass -File scripts\verify-coverage.ps1
```

脚本检查这些事：索引 57 条（56 个叶子加 1 条注解）对应 80 个手动调用的 skill；agent 自动调用的 33 个 skill 在全文零出现；每个叶子恰好一条 `class` 行；每个判决节点恰好一条 `==>` 默认边；每条细箭头都以「什么时候才走它」开头；没有悬空的节点引用；索引表的「什么时候用」那一列与节点第二行逐字一致；文件没有 BOM，用 LF 换行。

其中依赖本机技能清单的几项，要读到本机的 skill 目录，默认 `%USERPROFILE%\.agents\skills`。换机器就传 `-SkillsRoot <path>`。目录不存在时脚本跳过那几项，其余检查照跑。

渲染成图：

```
npm install -g @mermaid-js/mermaid-cli
powershell -ExecutionPolicy Bypass -File scripts\render-chart.ps1
```

## 这张图反映的是哪台机器

图里的「本机」是作者的 Windows 开发机，没装 Cursor。所以 `poteto-mode`、`swarm`、`arena`、`no-comments`、`make-bot-ui` 标成受限，替代办法在「受限与前置清单」里。换一台机器之前先看那一节。

技能清单本身也按机器走。装了新技能或删了技能，跑一次复核脚本就知道图还准不准。

## 来源

skill 的名字、描述和版权都归原作者，这个仓库只做索引和选路。

- Matt Pocock 的 skills：<https://github.com/mattpocock/skills>，版本 `d653911`
- pstack：<https://github.com/cursor/plugins/tree/main/pstack>，版本 `v0.15.48`

图里没有收录任何本机自建的 skill。

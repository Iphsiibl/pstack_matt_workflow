# 图里只收人手动调用的 skill

Status: accepted

## Context

选路图第一版收了 80 个叶子：39 个 Matt 的、33 个 pstack 的非 principle 技能、24 条 `principle-*` 合成的一个叶子，外加 7 个本机自建的 workflow skill。用户看图时说了一句：这张图要"保留人使用的 skill 的说明"，"不要留 agent 自己自动调用的 skill"，还要"让使用的人更容易读懂"。

三种技能其实长得一样，都是 `SKILL.md` 加一个 `description`。区别在 `SKILL.md` 的 frontmatter：

- 写了 `disable-model-invocation: true` 的，只能由人点名调用。
- 没写的，agent 可以自己决定要不要用。

名单是现读的，不是抄来的。第一版收进去的自建 skill 全部属于第二类（`feature-delivery`、`plan-first`、`drive-with-subagents`、`finish-branch`、`acceptance-check`、`adversarial-review`、`verify-before-claim`、`check-skill-routing`），它们本来就是写给 agent 自己用的。

两个上游的技能也一样。33 个 agent 自动调用的 skill 里，15 个来自 Matt，8 个来自 pstack，1 个来自 pstack 的 `setup-pstack`，8 个是本机自建的，另有 1 个 `xdoc-read`。

按磁盘现读时还发现第一版名单错了两处：`make-bot-ui` 的 `SKILL.md` 写了 `disable-model-invocation: true`，它其实是手动调用的 skill，第一版漏在图外；`xdoc-read` 在磁盘上但不在那份 JSON 名单里，它是自动调用的，不该上图。

## Decision

图里只收 `disable-model-invocation: true` 的 skill。agent 自动调用的 33 个，一个名字都不出现在图里，连注释和附录都不提。

改动不是手改出来的。作者用 pstack 的 arena 流程重做了一版：三个候选并行写同一张图，交叉评审（评审席必须换厂商，不能用发起方自己的模型）打分选出底稿，再把另两版里更好的部分嫁接进来。

## Consequences

- 好：图里每一项都是人得自己敲名字的技能，所以图上的每条路线都是真要人动手的。图从 80 个叶子降到 56 个叶子加 1 条注解，读起来短了一截。
- 好：agent 自动调用的技能在图外，agent 自己会用它们，图和 agent 不抢活。
- 代价：一个技能现在既不在图上，也不该由人点名。想知道它是什么，去它的 `SKILL.md`。
- 代价：清单会随安装的技能变化而失效。所以 `scripts\verify-coverage.ps1` 直接读本机的 skill 目录，不读任何写死的名单。
- 代价：读别人机器的图时，"本机受限"那几行只对作者的机器成立（见「受限与前置清单」）。

# 节点标「需要什么宿主能力」，不标「这台机器上能不能用」

Status: accepted

> [ADR 0005](0005-start-from-available-work.md) 已更新说明位置，保留按能力和前置条件描述的原则。

## Context

第三版图表在每个叶子第三行标状态：35 个节点写「OpenCode 可用」，5 个写「⚠ 本机受限」，其余是「来源仓库开发中」「需前置」「Claude 专用」。

这三类混了两种东西：

1. **skill 自身的事实**——它需要 Cursor 的具名子代理、需要 Claude Code 的命令行、需要 issue tracker。这些跟读图的人在哪台机器上无关。
2. **作者这台机器的结论**——「本机受限」说的是作者那台 Windows 开发机没装 Cursor。README 里也承认了这一点：「图里的『本机』是作者的 Windows 开发机」。但「本机」这个词在图里没有指代对象，读者只能理解成「读者自己的机器」，于是这张图在别人机器上给出了关于别人机器的错误结论。

这不是措辞问题，是分类问题。ADR 0003 已经吃过一次同样的亏：当初作者手抄了一份 skill 清单，与磁盘有两处不符，图表按手抄的清单画，结论整个作废。机器状态只是同一类错误的另一个版本——它和 skill 清单一样，是会随环境漂移的事实，却被写进了只描述 skill 的那张图里。

装上 Cursor 3.32.10 实测之后，情况比想象的更糟：

- `arena`、`swarm` 要的 `run_in_background: true` 在 Cursor 的 TaskV2Params 里**根本不存在**（实际字段是 ShellParams 的 `is_background`）；`swarm` 要的 `environment: "cloud"` 也查不到（实际是 `cloud_agent_bc_id`）。
- `automate-me` 依赖 Cursor 内置的 `create-skill`，全盘搜索**零命中**。
- `how` 要 `subagent_type: generalPurpose`，在 OpenCode 里没有这个子代理类型，但它被标成了「OpenCode 可用」。

也就是说，这几个 skill 在装了 Cursor 的机器上照样跑不通——限制来自 skill 本身与宿主当前版本不匹配，不是来自作者没装什么。「⚠ 本机受限」这个标签把原因指错了方向。

pstack 的 `poteto-help` 自己早就说清楚了（L48）：「多数工作流 skill，包括 `/poteto-mode`、`/how`、`/teach`，都在 spawn Cursor 子代理，有些还带 per-role 模型，而 Custom Modes 和 `/loop` 是 Cursor 的功能，所以这些部分在别的宿主上可能不工作。」图表把这句话的结论丢掉了，反而给出一份基于作者机器的清单。

## Decision

- **节点第三行只写 skill 自身的要求**：需要什么宿主能力、有什么前置、来源仓库把它标成什么状态。不再出现「本机」「可用」这类关于读者机器的断言。
- **「OpenCode 可用」这个标签整体删除**。35 个节点带同一个标签，等于没有信息；读者真正需要知道的是「这个 skill 要什么」，拿到要求后自己判断自己的宿主给不给。
- **状态词表换成宿主能力词表**：需要 Cursor 子代理 / 需要 Cursor 插件 / 需要 Cursor 云代理 / 需要 Claude Code 命令行 / 需要 tracker 配置 / 需要 spec 或票 / 需要 TLA+ 工具链 / 需要视频渲染工具 / 来源仓库标记为开发中。
- **「本机受限」一节改名为「宿主能力要求」**，并按要求分组，每条给出「缺了会怎样」和替代办法。不再判断某台机器行不行。
- **索引表补回 skill 自己描述里的边界条件**。来源仓库 description 里的触发语和禁忌（「Use only when」「Skip when」「no interview」「Do not apply fixes」这类）是 skill 的事实，原先被压缩成短语时整条丢了。改写保留作者的中文短句风格，但把这些边界补回去。
- **走查示例换成读者自己的仓库**，不用作者的本机路径。

## Consequences

- 好：图对任何机器都成立。读者拿自己的宿主对照要求表，自己得出结论。
- 好：来源仓库升级后要同步的点变少了——只剩 skill 集合和 skill 自身的要求会变，机器状态不再混进图里。
- 代价：读者要多读一段要求表才能判断能不能用，不能像原来那样一眼看到「可用」。
- 代价：「开发中」从 7 个修正为 8 个（Matt 那边用**目录名** `skills/in-progress/` 标记，不写在 frontmatter 里，所以按 frontmatter grep 会漏掉 `claude-handoff`）。这说明状态本身也有多个来源，不能只查一处。
- 代价：正文里所有「N 个 skill」这类计数都跟本机安装情况绑定。脚本已经现读本机目录，但正文里的数字是手写的，两者会漂移。核验脚本要一并检查正文数字。
- 影响：ADR 0002 定的「按处境切分」骨架不变，改的是节点和索引表怎么写。

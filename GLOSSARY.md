# GLOSSARY

个人 AI 工作流选路图的术语表。纯术语，不写实现细节。

## 选路图 (routing chart)

一张 Mermaid 决策图：在任务开始时决定"该用哪个技能"。只负责选路，不负责讲解技能是什么。

_Avoid:_ 学习地图、教程、流程手册（那是另一个东西，别混称）

## 叶子 (leaf)

图上代表一个具体技能的最末端节点。每个被覆盖的技能在图上**恰好一个**叶子。

## 默认路线 (default route)

每个分岔上的一条主路径，用加粗标出，表示"没有特别理由就走它"。其余分支必须注明"什么时候才走它"。

## 分岔 (fork)

一次判断，对应图上一个判断节点。常见任务最多经过 3 个分岔。

## 降级标注 (degradation tag)

标在节点上的提醒：这个技能在本机宿主（OpenCode / Claude Code，本机无 Cursor）下可能不可用或降级，通常附带一个替代方案。

## 前置标记 (precondition marker)

标在节点上的提醒：这个技能要先跑另一个技能（例如 tracker 类技能要先跑 `setup-matt-pocock-skills`）才能用。

## 覆盖 (coverage)

图上作为叶子出现的技能集合。当前 = **80 个只能手动调用的 skill**：Matt 24 + pstack 31 + 24 条 `principle-*` 合并成的 1 个叶子 + `poteto-help` 注解（pstack 的 55 个手动技能里，24 条 principle 合成 1 个叶子 + `poteto-help` 只做注解）。

## 手动调用 (manual invocation)

技能的 `SKILL.md` 里写了 `disable-model-invocation: true` —— 只能由人点名调用，agent 不会自己用。选路图只收这类。

## 自动调用 (auto invocation)

没写 `disable-model-invocation: true` 的技能：agent 可以自己决定要不要用。选路图里**一个名字都不出现**，因为不需要人操心。

_Avoid:_ 把自动调用的技能画成叶子（用户明确要求排除）

## 整包托管 (whole-package delegation)

把一个多阶段大任务整体交给一个总路由（pstack 的 `/poteto-mode`）去编排，而不是自己一个个挑技能。

_Avoid:_ 直接做、随便挑一个

## 三连问 (spine)

主图的三段固定判断顺序：① 要答案还是要产物 → ② 能不能一步做完 → ③ 做完怎么算过（跑得起来 / 只是看着对 / 要留档）。常见任务停在第三问。

## 第 0 问出口 (exit)

图最前面的一道判断：这件事小到不需要任何技能吗？是就直接做 —— 在图上是一条最短边，不是最后兜底的分支。

## 旧名 alias

上游已删除或改名的历史技能名（Matt 那边 17 个）。只在新名叶子旁做注解，不占叶子，不推荐安装。

_Avoid:_ 把旧名当独立叶子

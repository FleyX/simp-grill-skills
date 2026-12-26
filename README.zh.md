# simp-grill

[English](./README.md)

一套本地优先的功能开发技能，改编自 [mattpocock/skills](https://github.com/mattpocock/skills)。需求和工单保存在本地，无需接入工单系统。

## 选择工作方式

从 `/grilling` 开始。它按轮次集中澄清影响结果的选择，给出建议，按需维护项目术语、ADR 和界面草图。非开发讨论也可使用。明确要求「仅讨论」时不写入任何文件。

确认共识后访谈结束。看到摘要后，你可以选择：

- **直接执行**。明确要求「按共识开始实施」，由当前 Agent 实现并验证，无需 PRD 或工单。只有要求提交时才一并提交可明确归属本次需求的术语表和 ADR。
- **完整流程**。在同一个不中断的上下文窗口中调用 `/to-spec`，沿用访谈中的决策、文档变更和草图目录。后续每个阶段都需要在看到上一步产物后明确调用。

| 技能 | 产出 |
|---|---|
| `/grilling` | 共识摘要、按需更新的术语和 ADR、确认的草图及豁免范围。 |
| `/to-spec` | 保存本地 PRD 及设计引用，仅提交可明确归属本次需求的术语表和 ADR 修改。 |
| `/to-tickets` | 提出工单方案，说明必要的拆分理由，确认后写入工单及相关设计引用。新会话需要明确提供 PRD 路径。 |
| `/implement` | 并行分派符合条件的工单，主 Agent 逐张审查并单独提交。 |
| `/code-review` | 可选，手动审查从指定基准开始的已提交变更，包括与已确认设计的一致性。 |

确认草图、认可阶段产物、回复「继续」或提前列出后续步骤均不构成执行或跨阶段授权。越界后立即停止，说明情况并保留现场。输入充分时可直接进入后续阶段，缺少信息时只询问缺失内容。例如，已有完整需求时可独立调用 `/to-spec`。常规测试策略由 Agent 自主决定，涉及验收、重要验证缺口、真实外部系统、额外成本或用户要求参与时才询问。

## 前端设计确认

新增页面、大范围调整布局或信息层级、设计复杂弹窗、表单或流程时，按[设计确认规范](./grilling/UI-DESIGN.md)分轮出图。简单字段、局部样式或文案调整、恢复既有界面的修复通常跳过。用户可指定出图、复用已认可的设计稿，或明确豁免特定范围。

例如，讨论用户管理时，先确认列表和筛选，再讨论新增表单。每轮只展示当前需要讨论的模块，默认提供一个可预览的中保真 HTML 原型。后续决定影响已确认页面时，只重新确认受影响部分。

两种执行方式都按已确认设计验证。完整流程中，PRD 记录设计约束及豁免，工单引用相关页面，主 Agent 将原工作区的绝对路径传给子 Agent。环境允许时用浏览器检查关键状态、操作和响应式布局，无法验证时报告缺口。需要实质性改变设计时，暂停相关工作并请用户判断。后续阶段缺少必要设计或确认时，仅阻塞受影响的工作，不自动调用前序技能。

## 本地文档

- `CONTEXT.md` 是纳入版本控制的术语表，每轮结束后批量更新已确定的术语。`docs/adr/` 仅记录难以逆转、缺少上下文会令人费解且存在真实取舍的决策。决策变化时新建 ADR 替代旧记录。访谈期间不提交文档。
- `.scratch/.gitignore` 在创建或迁移工作目录时按需初始化为 `*`，保留已有自定义规则。已被 Git 跟踪的文件需要单独处理。
- `.scratch/<feature>/design/` 在首次出图时创建。直接执行也保留草图，访谈期间每份只保留最新版本。
- `.scratch/<feature>/prd.md` 复用本次访谈的功能目录。PRD 与引用的设计稿一同固化为不可修改的需求快照。新需求使用新目录，重名时另选目录名。当前行为以代码和测试为准。
- `.scratch/<feature>/issues/NN-slug.md` 保存单张工单及其 PRD 和设计引用。重复运行时保护原有计划和完成记录。清理工单时保留 PRD 和设计稿。`.scratch` 下所有产物均不提交。

## 工单粒度与执行

优先尝试用一张工单完成整个功能。共享代码和验证环境的行为尽量合并，包含局部前置重构。上下文容量、审查难度、实际依赖或回滚风险需要时再拆分。预留排错和返工空间，展示计划前复查相邻工单能否合并。

`/to-tickets` 从 `medium` 开始评估每张工单，结合前序决策和已有实现，按完成与验证工单仍需的推理深度推荐档位并简述理由。机械性修改用 `low`，常规开发用 `medium`，复杂逻辑或需要权衡多项约束的设计用 `high`。仅当多项约束紧密耦合、常规方案难以解决时才推荐 `xhigh`，并须说明为什么 `high` 不足以胜任。

不确定性、工作量、文件数量、跨模块、业务重要性和失败代价都不能单独作为升档理由。各档位不设比例。确认计划时可以按编号调整，例如“03 改成 `high`，其他同意”。每张工单的 **Reasoning effort** 字段记录最终确认的档位。

直接调用 `/implement` 处理上下文中当前功能的全部剩余工单，也可以指定功能目录。传入工单路径或编号时只执行该工单。`pending` 工单在全部依赖 `resolved` 后可执行。旧状态 `ready-for-agent` 按 `pending` 处理。符合条件的工单默认在各自独立的 worktree 中并行开发。并发有空位时，按编号从已满足依赖的工单中补位。宿主不支持并行或无法隔离工作区时自动改为串行。

主 Agent 在批次内复用完整 PRD，保护工作区已有改动。每张工单使用全新子 Agent，完整阅读工单和 PRD，自主开发、验证并简短汇报。主 Agent 逐张审查、串行合入，尽量交回同一个子 Agent 返工，最多两轮。每张工单单独提交，记录 SHA 并确认工单已关闭后，在确保安全的前提下立即清理本次为该工单创建的 worktree 和临时分支。

局部失败只阻塞该工单及其下游依赖，其他独立工单继续执行。遇到全局风险时停止整个批次。失败或中断时保留未完成的工作，恢复时先核实已有提交，避免重复开发。最终汇报已完成工单及提交 SHA、失败和阻塞原因，以及保留的 worktree 和分支。

按需单独调用 `/code-review <ref>`。两个独立审查 Agent 使用相同的固定提交，一个检查正确性、回归和测试，另一个检查需求范围和项目规范。主 Agent 核实、去重并按影响排序。缺少需求来源时说明覆盖限制。

## 一次性配置原生子 Agent

在宿主中指定开发角色或子模型默认值。替换示例占位符，选择模型支持的思考强度。用户明确指定的设置优先。技能检查可见配置，无法直接读取时信任宿主配置，发现明确冲突或无法分派时停止并说明。开发不会静默切换为主 Agent 执行。审查使用只读角色。

`/implement` 每批次确定一次模型，逐张读取工单中确认的思考强度。执行时可以临时覆盖，单张工单的指定优先于整批指定，均不改写工单。实际采用的档位在开发、返工和更换子 Agent 时保持不变。

若目标档位不受支持，或既无临时指定也无工单记录，`/implement` 先尝试配置的默认子模型思考强度，再尝试主模型当前的思考强度。若都不可用，则不显式设置，交由宿主决定。临时指定的档位不受支持时，跳过工单记录，直接从子模型默认档位开始尝试。发生降级时说明原因并继续执行。

### [Codex CLI](https://learn.chatgpt.com/docs/agent-configuration/subagents)

将以下默认值合并到 `~/.codex/config.toml` 或可信项目的 `.codex/config.toml`，注意自定义角色可能覆盖默认设置。

```toml
[agents]
default_subagent_model = "<model-id>"
default_subagent_reasoning_effort = "high"
```

### [Kimi Code](https://moonshotai.github.io/kimi-code/en/configuration/config-files)

在 CLI 配置中引用已配置的模型别名并设置默认思考强度。需要固定模型时只配置一个默认模型。

```toml
[secondary_model]
default_model = "<model-alias>"
default_effort = "high"
```

### [OpenCode](https://opencode.ai/docs/agents/)

在 `.opencode/agents/secondary.md` 或 `~/.config/opencode/agents/secondary.md` 定义开发角色，选择供应商支持的模型变体。存在多个开发角色时，在请求中明确指定角色名。

```markdown
---
description: Implements assigned tickets and verifies the changes.
mode: subagent
model: "<provider>/<model>#high"
---

Read the ticket, full PRD and applicable project rules. Implement and verify the scope. Leave commits and ticket status to the primary.
```

## 安装

运行安装脚本时可指定安装目录。

```sh
./install.sh [目标目录]
```

Windows 使用批处理脚本。

```bat
install.bat [目标目录]
```

Linux/macOS 默认安装到 `~/.agents/skills`，Windows 默认安装到 `%USERPROFILE%\.agents\skills`。脚本会复制所有技能目录，重复运行时覆盖同名文件。

升级后统一使用 `/grilling`。安装脚本通过 Git 核对上一版的 `grill/SKILL.md`，匹配时将其改名为 `SKILL.md.disabled` 并保留原文件内容。无法核对或已有备份时仅提示，请检查是否需要移走旧入口。软链接安装需单独清理旧链接。

也可以使用软链接安装。

```sh
for skill_dir in "$PWD"/*/; do
  [ -f "$skill_dir/SKILL.md" ] && ln -s "${skill_dir%/}" ~/.agents/skills/
done
```

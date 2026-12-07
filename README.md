# Poteto Agent Playbook（土豆姐 AI 编程极简套件）

把 **Lauren（[`@poteto`](https://x.com/poteto)，江湖人称“土豆姐”）** 的 Agent 工程化方法论落地为最简单、最容易记住的一套配置：**全局 2 句原则 + 2 个按需 Skill**。

> **为什么不往全局 `AGENTS.md` 里塞长篇大论？**
> 按照 `@poteto` 自己的观点：长篇非结构化文档放在全局上下文里往往是负债而不是资产。日常只留 2 句极短原则兜底，大活儿按需调用对应 Skill，既省 Token 又稳准狠。

---

## ✅ 可以完全独立使用，不用一次全装

这三部分**互相没有任何依赖**，你完全可以**只挑你当下最需要的一个**：

* **只想治好 AI 瞎猜和反复踩坑** → 只复制下面的**全局 2 句话**贴进 `AGENTS.md` / `CLAUDE.md` 就够了。
* **经常有想法但不知道怎么跟 AI 讲清楚** → 只装 **`ask-clear`（说清需求）**。
* **想让 AI 认真提速、砍半代码、补测试或清理冗余文档** → 只装 **`push-100x`（狠活改造）**。
* **三个都想要** → 跑文末的一键安装脚本，或把下面片段依次喂给你的 Agent。

---

## 一览表（只需要记住 2 个 Skill 名字 + 2 句全局规矩）

| 类型 | 英文名 | 中文别名 | 解决什么问题 | 怎么用（直接这么喊） |
| :--- | :--- | :--- | :--- | :--- |
| **全局规则** | **Global Rule** | **全局 2 句紧箍咒** | 杜绝“瞎猜糊弄”和“同一个坑反复踩” | 放进全局 `AGENTS.md`，每次对话自动生效 |
| **Skill 1** | **`ask-clear`** | **说清需求** | 词穷补专业词 + 做深不做大 + 复述对齐后再开干 | “先用 `ask-clear` / 说清需求帮我理清……” |
| **Skill 2** | **`push-100x`** | **狠活改造** | 五大模式：<br>① `100x` 极限提速<br>② `cut-half` 砍半瘦身<br>③ `bug-to-prop` 历史 Bug 转属性测试<br>④ `invariants` 隐式不变量扫雷<br>⑤ `trim-docs` 文档与规则瘦身 | “用 `push-100x` / 狠活改造，对这个模块做【提速 / 瘦身 / 补测试 / 扫雷 / 文档瘦身】” |

---

## 1. 全局 2 句紧箍咒（一键复制）

直接复制下面这两行，贴进你的全局 `AGENTS.md`（或 `CLAUDE.md`）即可独立生效，不用装任何 Skill：

```markdown
- 实证优先（出处 `@poteto`）：排查、提速、重构与审查结论一律以真实运行命令、基准对比、报错日志或失败→通过测试为依据，禁止靠猜测或“理论上可行”下结论。
- 护栏优于说教（出处 `@poteto`）：能用强类型、Linter 规则、断言或 CI 测试机械防住的问题，直接落地到代码与检查工具中，不用自然语言散文反复提醒。
```

---

## 2. Skill 1：`ask-clear`（说清需求）— 可独立安装

### 方式 A：复制下面这句话发给你的 Agent（最省事，自动安装）

```text
请帮我安装独立 Skill `ask-clear`：到 https://github.com/JaffryGao/poteto-agent-playbook 的 `skills/ask-clear/` 拉取 `SKILL.md` 和 `agents/openai.yaml`，保存到我本地的 `~/.agents/skills/ask-clear/`（或你当前运行环境对应的 user-scope skills 目录），并检查格式无误。
```

### 方式 B：或者直接把下面的 `SKILL.md` 原文复制给你的 Agent（离线也能装）

<details>
<summary>点开一键复制 <code>skills/ask-clear/SKILL.md</code> 全文</summary>

```markdown
---
name: ask-clear
description: Clarify vague or unfamiliar requests before coding. Combines vocabulary framing, task deepening, and goal restatement. Use when the user says "说清需求", "词穷", "理清需求", "不知道怎么描述", "ask-clear", "reframe", "sharpen", or starts a complex/ambiguous task where aligning intent prevents rework.
---

# 说清需求 (ask-clear)

Adapted from `@poteto` (Lauren)'s workflow (`"i lack the vocabulary to describe what I want"`, `/reframe`, `/sharpen`, and `/in-your-own-words` in `cursor/plugins/pstack`).

Help the user turn a fuzzy intuition into a sharp, verifiable engineering brief **before** editing code.

## Workflow

### 1. Ground in raw context first
- Inspect the actual target files, code, logs, or data in the workspace rather than relying on summaries.
- If the request has multiple plausible interpretations, name the top 2–3 distinct problem shapes, the exact technical term for each, and the quick check that tells them apart. Pick the likeliest one and explain why.

### 2. Teach the vocabulary (Reframe)
When the user feels stuck or lacks domain terms:
- Give **6–10 high-leverage terms** ranked by how much each changes what gets built. For each:
  - Plain one-sentence meaning
  - Which part of the user's description it names
  - One concrete system/pattern reference and what it lets the user ask an agent to do
- Optionally borrow **1–2 neighboring fields** that solved the same shape under another name, noting where the analogy holds and breaks.
- Call out critical concerns the user didn't mention (failure modes, edge cases, operational trade-offs).

### 3. Make the task deeper, not bigger (Sharpen)
Answer four tightening questions concisely:
1. What would a top specialist do here that wasn't asked for?
2. What is the **rawest source material** to start from (raw traces, source code, git history, real payloads) instead of digested summaries?
3. What specific methods or tools fit best?
4. What **objective external signal** (benchmark, failing test, type check, schema) proves the result is right?

Then settle any technical choice that a quick read-only check or tiny experiment can resolve—recommend the winning option with observed evidence, and leave **only product/taste choices** for the user.

### 4. Confirm understanding (In your own words)
- Restate the user's goal, scope, non-goals, and concrete acceptance criteria in **2–4 plain sentences**.
- **CHECKPOINT**: Wait for the user's confirmation ("yes / go ahead") before making broad code changes, unless the user explicitly asked for immediate execution.

## Do Not
- Do not pad output with generic advice or textbook lectures.
- Do not invent citations or unverified claims; ground every technical claim in inspected files or verified concepts.
- Do not expand scope ("bigger") when the goal is clarity and depth ("deeper").
```

</details>

---

## 3. Skill 2：`push-100x`（狠活改造）— 可独立安装

### 方式 A：复制下面这句话发给你的 Agent（最省事，自动安装）

```text
请帮我安装独立 Skill `push-100x`：到 https://github.com/JaffryGao/poteto-agent-playbook 的 `skills/push-100x/` 拉取 `SKILL.md` 和 `agents/openai.yaml`，保存到我本地的 `~/.agents/skills/push-100x/`（或你当前运行环境对应的 user-scope skills 目录），并检查格式无误。
```

### 方式 B：或者直接把下面的 `SKILL.md` 原文复制给你的 Agent（离线也能装）

<details>
<summary>点开一键复制 <code>skills/push-100x/SKILL.md</code> 全文</summary>

```markdown
---
name: push-100x
description: High-ambition, empirically verified engineering overhaul skill. Use when the user asks for "狠活改造", "百倍优化", "十倍优化", "文档瘦身", "规则瘦身", "清理 AGENTS.md", "push-100x", "make it 100x faster", "delete half the codebase", "turn bugs into property tests", "find implicit invariants", or wants aggressive performance optimization, code/doc pruning, test hardening, or invariant auditing backed by real measurements.
---

# 狠活改造 (push-100x)

Adapted from `@poteto` (Lauren)'s "delusional prompting", "be empirical", and unstructured-text pruning methodology (`@poteto` posts 2126754224843473374, 2127183911050690606, and 2128595523787431957).

Push past safe incremental tweaks to find order-of-magnitude improvements, while enforcing **empirical verification** and **safety checkpoints**.

## Mode Selection

Pick the mode matching the user's goal (or ask briefly if ambiguous):

### Mode A: `100x` — 极限提速
1. Establish a reproducible baseline benchmark and inspect raw profiling/trace data first (never guess bottlenecks).
2. Target first-order levers: algorithmic complexity, I/O round-trips, batching, caching, concurrency, unnecessary serialization, or layout thrashing.
3. Prototype/implement the optimization and prove speedup **empirically** with reproducible before/after numbers on realistic inputs.

### Mode B: `cut-half` — 砍半瘦身
Goal: remove dead code, speculative abstractions, duplicate helpers, and unnecessary layers without changing observable behavior.
1. **CHECKPOINT (Read-only inventory first)**: Scan the target scope and report candidates with caller/reference evidence before deleting anything.
2. Wait for user confirmation on broad or risky deletions.
3. Delete incrementally and run full build + tests after each batch to prove nothing broke.

### Mode C: `bug-to-prop` — 历史 Bug 转属性测试
1. Inspect `git log` (fix commits) and bug records for the target module.
2. Convert past bug classes into property-based or invariant regression tests covering general input spaces, not just one hardcoded case.
3. **Anti-vacuous check**: Prove each new test actually catches its target bug class (e.g., verify via temporary mutation/simulation that the test fails when the bug is present, then revert the mutation and confirm pass).

### Mode D: `invariants` — 隐式不变量扫雷
1. Audit state transitions, concurrency ordering, idempotency, nullability, and boundary assumptions that the code relies on silently.
2. Prefer making invalid states unrepresentable via types, statecharts, or runtime assertions at trust boundaries.
3. For remaining assumptions, construct concrete counterexamples or failing tests to prove vulnerabilities empirically before fixing them.

### Mode E: `trim-docs` — 文档与规则瘦身
Audit `AGENTS.md`, `CLAUDE.md`, `.cursorrules`, skills, and markdown specs:
1. **Inventory (Read-only first)**: List each instruction file with byte/line size and classify claims into:
   - Restates code/types -> Delete candidate.
   - Mechanically enforceable -> Convert into linter, type check, assertion, or CI test first, then delete prose.
   - Irreducible judgment call -> Keep only if concise.
2. **CHECKPOINT**: Present the inventory and conversion plan for confirmation before deleting any file (never auto-delete glossaries or setup docs).
3. **Optional Blinded Ablation**: When rigorous proof is requested, run clean isolated comparisons (full vs domain-only vs minimal root docs) against a pre-registered score threshold, audit which docs were actually opened, and prune what fails.

## Empirical Guardrails (Mandatory)
- Every claim ("faster", "unused", "fixed", "safe", "doc helps") must cite real command output, benchmark measurements, reference grep results, or test transitions (fail -> pass).
- If an optimization or refactor produces messy horizontal workarounds just to pass tests, stop and simplify the underlying design/types first.

## Do Not
- Do not delete setup files, config, glossaries, docs, or code without verifying zero usage and getting confirmation on broad deletions.
- Do not run expensive multi-replicate ablation loops unless the user explicitly asks or confirms the token budget.
- Do not fabricate benchmarks or write vacuous tests that pass even when the bug returns.
- Do not start broad edits across the entire repo without scoping the target module first.
```

</details>

---

## 如果想一次全部安装（macOS / Linux）

```bash
git clone https://github.com/JaffryGao/poteto-agent-playbook.git
cd poteto-agent-playbook
chmod +x install.sh
./install.sh
```

脚本会把 `skills/` 下的 **2 个 Skill**（`ask-clear`、`push-100x`）复制到 `~/.agents/skills/`（标准 User-scope 单一源目录），不会动你原有的其他配置。之后如需要，再把上面的全局 2 句贴进 `AGENTS.md`（或 `CLAUDE.md`）即可。

---

## 出处与致谢（Attribution & Sources）

本仓库全部理念、核心 Prompt 原型与工程工作流均整理、提炼自 **Lauren（`@poteto`）** 在 X 与开源项目中的分享，特此标明出处：

1. **核心原帖（Delusional Prompting 四条高野心 Prompt）**
   * https://x.com/poteto/status/2126754224843473374
   * 要点：`make this 100x faster` / `delete half the codebase without breaking anything` / `turn every bug we've ever fixed into a property test` / `find all implicit invariants, formally prove them or find counterexamples`
2. **实证主义作弊码（Empirical Prompting）**
   * https://x.com/poteto/status/2127183911050690606
   * 要点：`be empirical` / `prove empirically`
3. **非结构化文本负债论 & 完整审计与盲测消融 Prompt**
   * https://x.com/poteto/status/2128593148456898836
   * https://x.com/poteto/status/2128595523787431957
   * 要点：把能机械检查的规则转成代码、强类型、Lint 与测试；其余文本通过盲测消融实验自证价值，未过线直接删除。
4. **需求澄清与领域词汇技巧（`/reframe`、`/sharpen`、`/in-your-own-words`）**
   * 推文：https://x.com/poteto/status/2125029185379008573
   * 推文：https://x.com/poteto/status/2119313621188849806
   * 推文：https://x.com/poteto/status/2110047236369547621
   * 开源 Skill 原型（`cursor/plugins/pstack`）：https://github.com/cursor/plugins/tree/main/pstack

---

## 相比原版的 2 道安全改良

结合社区实测踩坑反馈，本仓库在落地 `@poteto` 原版 Prompt 时内置了两道安全锁：
1. **先盘点后删除（Dry-run Checkpoint）**：`push-100x` 的 `cut-half` 与 `trim-docs` 模式默认先输出只读盘点清单，经人类确认后再执行删除，避免误伤配置文件或术语表。
2. **防空洞测试检验（Anti-vacuous Check）**：`push-100x` 的 `bug-to-prop` 模式要求对新生成的属性测试做反向验证，防止写出“就算 bug 复发也会通过”的无效测试。

---

## License

MIT

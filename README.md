# Poteto Agent Playbook (`v1.1.0`)

**简体中文** | [English](#english)

把 **Lauren（[`@poteto`](https://x.com/poteto)，江湖人称“土豆姐”）** 的 Agent 工程化方法论落地为最简单、最容易记住的一套配置：**全局 2 句原则 + 2 个按需 Skill**。

> **为什么不往全局 `AGENTS.md` 里塞长篇大论？**
> 按照 `@poteto` 自己的观点：长篇非结构化文档放在全局上下文里往往是负债而不是资产。日常只留 2 句极短原则兜底，大活儿按需调用对应 Skill，既省 Token 又稳准狠。
>
> **v1.1.0 更新**：`ask-clear` 新增按需加载的 **130 个中英 UI/UX 专业术语参考库**（[`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md)），仅在 UI/交互类需求时查阅，不污染后端或通用任务上下文。

---

## ✅ 可以完全独立使用，不用一次全装

这三部分**互相没有任何依赖**，你完全可以**只挑你当下最需要的一个**：

* **只想治好 AI 瞎猜和反复踩坑** → 只复制下面的**全局 2 句话**贴进 `AGENTS.md` / `CLAUDE.md` 就够了。
* **经常有想法但不知道怎么跟 AI 讲清楚** → 只装 **`ask-clear`（说清需求）**。
* **想让 AI 认真提速、砍半代码、补测试或清理冗余文档** → 只装 **`push-100x`（狠活改造）**。
* **三个都想要** → 跑下面的一键安装脚本，或把对应指令依次喂给你的 Agent。

---

## 一览表（只需要记住 2 个 Skill 名字 + 2 句全局规矩）

| 类型 | 英文名 | 中文别名 | 解决什么问题 | 怎么用（直接这么喊） |
| :--- | :--- | :--- | :--- | :--- |
| **全局规则** | **Global Rule** | **全局 2 句紧箍咒** | 杜绝“瞎猜糊弄”和“同一个坑反复踩” | 放进全局 `AGENTS.md`，每次对话自动生效 |
| **Skill 1** | **`ask-clear`** | **说清需求** | 词穷补专业词（含按需 UI/UX 130 词中英参考库） + 做深不做大 + 复述对齐后再开干 | “先用 `ask-clear` / 说清需求帮我理清……” |
| **Skill 2** | **`push-100x`** | **狠活改造** | 五大模式：<br>① `100x` 极限提速<br>② `cut-half` 砍半瘦身<br>③ `bug-to-prop` 历史 Bug 转属性测试<br>④ `invariants` 隐式不变量扫雷<br>⑤ `trim-docs` 文档与规则瘦身 | “用 `push-100x` / 狠活改造，对这个模块做【提速 / 瘦身 / 补测试 / 扫雷 / 文档瘦身】” |

---

## 1. 全局 2 句紧箍咒（一键复制）

直接复制下面这两行，贴进你的全局 `AGENTS.md`（或 `CLAUDE.md`）即可独立生效，不用装任何 Skill：

```markdown
- 实证优先：排查、提速、重构与审查结论一律以真实运行命令、基准对比、报错日志或失败→通过测试为依据，禁止靠猜测或“理论上可行”下结论。
- 护栏优于说教：能用强类型、Linter 规则、断言或 CI 测试机械防住的问题，直接落地到代码与检查工具中，不用自然语言散文反复提醒。
```

<p align="center">
  <img src="assets/post2-empirical.png" width="560" alt="@poteto: be empirical / prove empirically" />
</p>

---

## 2. Skill 1：`ask-clear`（说清需求）— 可独立安装

复制下面这句话发给你的 Agent，自动完成安装：

```text
请帮我安装独立 Skill `ask-clear`（v1.1.0）：到 https://github.com/JaffryGao/poteto-agent-playbook 的 `skills/ask-clear/` 拉取全部文件（包括 `SKILL.md`、`agents/openai.yaml` 和 `references/ui-ux-vocabulary.md`），按原目录结构保存到我本地的 `~/.agents/skills/ask-clear/`（或你当前运行环境对应的 user-scope skills 目录），并检查格式无误。
```

<p align="center">
  <img src="assets/post4-reframe.png" width="560" alt="@poteto: you can only prompt what you can imagine (/reframe + /sharpen)" />
</p>

---

## 3. Skill 2：`push-100x`（狠活改造）— 可独立安装

复制下面这句话发给你的 Agent，自动完成安装：

```text
请帮我安装独立 Skill `push-100x`：到 https://github.com/JaffryGao/poteto-agent-playbook 的 `skills/push-100x/` 拉取 `SKILL.md` 和 `agents/openai.yaml`，保存到我本地的 `~/.agents/skills/push-100x/`（或你当前运行环境对应的 user-scope skills 目录），并检查格式无误。
```

<p align="center">
  <img src="assets/post1-delusional.png" width="560" alt="@poteto: your prompts should feel a little delusional" />
</p>

<p align="center">
  <img src="assets/post3-ablation.png" width="560" alt="@poteto: audit unstructured agent-facing text & blinded ablation eval" />
</p>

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
5. **UI/UX 130 术语参考词库（`ask-clear` v1.1.0）**
   * 整理自 [`@VaneAILab`](https://x.com/VaneAILab) 分享的“130 个决定产品高级感的 UI/UX 专业术语”清单，并补充标准英文原词对照，以按需加载方式收录于 [`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md)。

---

## 相比原版的 2 道安全改良

结合社区实测踩坑反馈，本仓库在落地 `@poteto` 原版 Prompt 时内置了两道安全锁：
1. **先盘点后删除（Dry-run Checkpoint）**：`push-100x` 的 `cut-half` 与 `trim-docs` 模式默认先输出只读盘点清单，经人类确认后再执行删除，避免误伤配置文件或术语表。
2. **防空洞测试检验（Anti-vacuous Check）**：`push-100x` 的 `bug-to-prop` 模式要求对新生成的属性测试做反向验证，防止写出“就算 bug 复发也会通过”的无效测试。

---

---

## English

[简体中文](#poteto-agent-playbook-v110) | **English**

A minimal, memorable playbook turning **Lauren's ([`@poteto`](https://x.com/poteto))** AI coding workflow into **2 short global rules + 2 on-demand Skills** (`v1.1.0`).

> **Why keep global `AGENTS.md` tiny instead of pasting long prompts?**
> As `@poteto` points out, long unstructured prose sitting in your global context is often a liability rather than an asset. Keep only 2 crisp guardrails always loaded, and invoke the 2 dedicated Skills only when you actually need them.
>
> **What's new in v1.1.0**: `ask-clear` now includes an on-demand **130-term bilingual UI/UX vocabulary reference** ([`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md)), loaded only for UI/interaction requests so backend or general tasks keep zero extra noise.

---

### ✅ Modular by Design — Use Only What You Need

All three pieces are **completely independent**. You do **not** have to install everything at once:

* **Just want to stop your agent from guessing or repeating mistakes?** → Copy only the **2 global lines** below into your `AGENTS.md` / `CLAUDE.md`.
* **Know roughly what you want, but lack the exact words?** → Install only **`ask-clear`**.
* **Want 100x speedups, dead-code removal, bug-to-property tests, invariant hunting, or rule pruning?** → Install only **`push-100x`**.
* **Want the full pack?** → Run the one-line installer script at the bottom.

---

### Quick Reference

| Component | Name | Purpose | How to Invoke |
| :--- | :--- | :--- | :--- |
| **Global Rule** | **2-Line Guardrails** | Force empirical proof; prefer types/lints/tests over prose | Paste into global `AGENTS.md` (always active) |
| **Skill 1** | **`ask-clear`** | Teach domain vocabulary (incl. on-demand 130-term UI/UX reference) + deepen the task + restate goals before coding | `"Use ask-clear to clarify what I'm trying to build..."` |
| **Skill 2** | **`push-100x`** | 5 modes:<br>① `100x` speedup<br>② `cut-half` dead-code pruning<br>③ `bug-to-prop` bug history → property tests<br>④ `invariants` implicit invariant hunting<br>⑤ `trim-docs` audit & prune bloated rules/docs | `"Run push-100x ([100x / cut-half / bug-to-prop / invariants / trim-docs]) on this module"` |

---

### 1. Global 2-Line Guardrails (Copy & Paste)

Paste these two lines into your global `AGENTS.md` or `CLAUDE.md` — works standalone without any Skill:

```markdown
- Empirical first: back every debugging, speedup, refactor, or review claim with real command output, benchmarks, error logs, or fail-to-pass tests—never guess or claim "should work".
- Guardrails over prose: turn any mechanically enforceable mistake into strong types, lint rules, assertions, or CI tests rather than adding more Markdown reminders.
```

<p align="center">
  <img src="assets/post2-empirical.png" width="560" alt="@poteto: be empirical / prove empirically" />
</p>

---

### 2. Skill 1: `ask-clear` — Standalone Install

Paste this prompt to your AI coding agent to install `ask-clear` on its own:

```text
Please install the standalone skill `ask-clear` (v1.1.0): fetch all files under `skills/ask-clear/` in https://github.com/JaffryGao/poteto-agent-playbook (including `SKILL.md`, `agents/openai.yaml`, and `references/ui-ux-vocabulary.md`), save them with the same directory structure into `~/.agents/skills/ask-clear/` (or the user-scope skills directory used by your runtime), and validate the format.
```

<p align="center">
  <img src="assets/post4-reframe.png" width="560" alt="@poteto: you can only prompt what you can imagine (/reframe + /sharpen)" />
</p>

---

### 3. Skill 2: `push-100x` — Standalone Install

Paste this prompt to your AI coding agent to install `push-100x` on its own:

```text
Please install the standalone skill `push-100x`: fetch `SKILL.md` and `agents/openai.yaml` from `skills/push-100x/` in https://github.com/JaffryGao/poteto-agent-playbook, save them into `~/.agents/skills/push-100x/` (or the user-scope skills directory used by your runtime), and validate the format.
```

<p align="center">
  <img src="assets/post1-delusional.png" width="560" alt="@poteto: your prompts should feel a little delusional" />
</p>

<p align="center">
  <img src="assets/post3-ablation.png" width="560" alt="@poteto: audit unstructured agent-facing text & blinded ablation eval" />
</p>

---

### Full Install Script (macOS / Linux)

```bash
git clone https://github.com/JaffryGao/poteto-agent-playbook.git
cd poteto-agent-playbook
chmod +x install.sh
./install.sh
```

This copies both `ask-clear` and `push-100x` into `~/.agents/skills/` without touching your existing setup. Optionally paste the 2 global lines above into your `AGENTS.md` / `CLAUDE.md`.

---

### Attribution & Original Sources

All core ideas, prompts, and workflows in this repository come from **Lauren ([`@poteto`](https://x.com/poteto))**:

1. **Delusional Prompting (4 high-ambition prompts)**: https://x.com/poteto/status/2126754224843473374
2. **Empirical Prompting (`be empirical` / `prove empirically`)**: https://x.com/poteto/status/2127183911050690606
3. **Unstructured Text as Liability & Blinded Ablation Audit Prompt**: https://x.com/poteto/status/2128593148456898836 & https://x.com/poteto/status/2128595523787431957
4. **Vocabulary Framing & Goal Alignment (`/reframe`, `/sharpen`, `/in-your-own-words`)**:
   * https://x.com/poteto/status/2125029185379008573
   * https://x.com/poteto/status/2119313621188849806
   * https://x.com/poteto/status/2110047236369547621
   * Open-source reference (`cursor/plugins/pstack`): https://github.com/cursor/plugins/tree/main/pstack
5. **130-Term UI/UX Vocabulary Reference (`ask-clear` v1.1.0)**:
   * Curated from [`@VaneAILab`](https://x.com/VaneAILab)'s list of 130 UI/UX terms that define product polish, enriched with standard English equivalents and stored on-demand in [`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md).

### Safety Improvements Added Here

1. **Read-only inventory before deletion**: `cut-half` and `trim-docs` modes in `push-100x` present a read-only report and wait for confirmation before deleting files.
2. **Anti-vacuous test check**: `bug-to-prop` mode verifies new property tests actually fail when the target bug is simulated, avoiding false-positive passes.

---

## License

MIT

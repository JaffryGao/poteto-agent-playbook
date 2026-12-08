---
name: push-100x
description: High-ambition, empirically verified engineering overhaul skill. Use when the user asks for "狠活改造", "百倍优化", "十倍优化", "文档瘦身", "规则瘦身", "清理 AGENTS.md", "push-100x", "make it 100x faster", "delete half the codebase", "turn bugs into property tests", "find implicit invariants", or wants aggressive performance optimization, code/doc pruning, test hardening, or invariant auditing backed by real measurements.
---

# 狠活改造 (push-100x)

Adapted from `@poteto` (Lauren)'s "delusional prompting", "be empirical", and unstructured-text pruning methodology (`@poteto` posts 2126754224843473374, 2127183911050690606, and 2128595523787431957).

Push past safe incremental tweaks to find order-of-magnitude improvements, while enforcing **first-principles questioning**, **empirical verification**, and **safety checkpoints**.

## Phase 0: First-Principles Discovery (Default Before Edits)
Unless the user explicitly says to execute immediately, **do not modify code yet**—deliver an exploration plan first:
1. **Hard constraints**: Do not add hardware/infrastructure resources, and never sacrifice functionality, correctness, stability, or maintainability.
2. **Question everything**: Re-examine the system from first principles. Challenge existing architecture, tech stack, abstractions, and even whether certain work or layers need to exist at all.
3. **Evidence-backed proposal**: Ground findings in real code (`file:line`) and measured runtime/profiling data. Present a concrete plan with **evidence**, **estimated impact/ROI**, and **reproducible verification methods**, then wait for confirmation.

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

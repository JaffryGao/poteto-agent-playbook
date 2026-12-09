---
name: ask-clear
description: Clarify vague or unfamiliar requests before coding. Combines vocabulary framing, task deepening, and goal restatement. Use when the user says "说清需求", "词穷", "理清需求", "不知道怎么描述", "ask-clear", "reframe", "sharpen", needs precise UI/UX interaction or motion terminology, or starts a complex/ambiguous task where aligning intent prevents rework.
metadata:
  version: "1.1.0"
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
- **UI/UX domain lookup (on-demand)**: Only when the request involves UI/UX, interaction feel, motion, state continuity, visual craft, accessibility, or AI interaction, consult `references/ui-ux-vocabulary.md` for precise bilingual terms—still output only the 6–10 highest-leverage terms for the current task, never dump the list.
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
- Do not load or force `references/ui-ux-vocabulary.md` onto non-UI/UX requests, and never dump the full reference vocabulary list to the user.

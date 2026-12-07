# Poteto Agent Playbook（土豆姐 AI 编程极简套件）

把 **Lauren（[`@poteto`](https://x.com/poteto)，江湖人称“土豆姐”）** 的 Agent 工程化方法论落地为最简单、最容易记住的一套配置：**全局 2 句原则 + 2 个按需 Skill**。

> **为什么不往全局 `AGENTS.md` 里塞长篇大论？**
> 按照 `@poteto` 自己的观点：长篇非结构化文档放在全局上下文里往往是负债而不是资产。日常只留 2 句极短原则兜底，大活儿按需调用对应 Skill，既省 Token 又稳准狠。

---

## 一览表（只需要记住这 2 个名字 + 2 句全局规矩）

| 类型 | 英文名 | 中文别名 | 解决什么问题 | 怎么用（直接这么喊） |
| :--- | :--- | :--- | :--- | :--- |
| **全局规则** | **Global Rule** | **全局 2 句紧箍咒** | 杜绝“瞎猜糊弄”和“同一个坑反复踩” | 放进全局 `AGENTS.md`，每次对话自动生效 |
| **Skill 1** | **`ask-clear`** | **说清需求** | 词穷补专业词 + 做深不做大 + 复述对齐后再开干 | “先用 `ask-clear` / 说清需求帮我理清……” |
| **Skill 2** | **`push-100x`** | **狠活改造** | 五大模式：<br>① `100x` 极限提速<br>② `cut-half` 砍半瘦身<br>③ `bug-to-prop` 历史 Bug 转属性测试<br>④ `invariants` 隐式不变量扫雷<br>⑤ `trim-docs` 文档与规则瘦身 | “用 `push-100x` / 狠活改造，对这个模块做【提速 / 瘦身 / 补测试 / 扫雷 / 文档瘦身】” |

---

## 一键安装（macOS / Linux）

```bash
git clone https://github.com/JaffryGao/poteto-agent-playbook.git
cd poteto-agent-playbook
chmod +x install.sh
./install.sh
```

脚本会把 `skills/` 下的 **2 个 Skill**（`ask-clear`、`push-100x`）复制到 `~/.agents/skills/`（标准 User-scope 单一源目录），不会动你原有的其他配置。然后再把 `rules/global-agents-snippet.md` 里的两行规则贴进你的全局 `AGENTS.md`（或 `CLAUDE.md`）即可。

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

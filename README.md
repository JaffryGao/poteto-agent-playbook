# Poteto Agent Playbook (`v1.1.0`)

**简体中文** | [English](#english)

把 **Lauren（[`@poteto`](https://x.com/poteto)，江湖人称“土豆姐”）** 的 Agent 工程化方法论落地为最简单、最容易记住的一套配置：**全局 2 句原则 + 2 个按需 Skill**。

它专门治 AI 编程里最常见的 3 个毛病：
1. **爱瞎猜糊弄**（“理论上可行”“应该好了”，不跑实测就交差）
2. **需求说不清导致连环返工**（你只觉得“这里用着很别扭”，AI 只能靠猜乱改一气）
3. **只敢做边角微调**（想提速、瘦身或加固测试时，不敢从第一性原理动结构）

> **为什么不往全局 `AGENTS.md` 里塞长篇大论？**  
> 按照 `@poteto` 的实证结论：长篇非结构化规则常驻全局上下文往往是负债而不是资产。日常只留 2 句极短原则兜底，大活儿按需调用对应 Skill，既省 Token 又稳准狠。
>
> **v1.1.0 更新**：`ask-clear` 新增按需加载的 **130 个中英 UI/UX 专业术语参考库**（[`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md)），仅在 UI/交互类需求时查阅，不污染后端或通用任务上下文。

---

## 装完到底有什么效果？（Before vs After）

| 常见场景 | 没装之前（常见翻车） | 装完之后（真实变化） |
| :--- | :--- | :--- |
| **模糊 UI / 交互需求**<br>“侧边栏菜单滑起来老闪退、刷新还闪一下，弄高级点” | AI 盲目给你加阴影、改圆角、换渐变色，改三轮还是不对劲 | **`ask-clear` 出场**：命中 `Safe Triangle`、`Hover Intent`、`Loading Delay Threshold`、`Scroll Chaining Prevention` 等精准术语，先做深方案并 2–4 句复述确认，点头再改代码 |
| **排查 Bug / 性能优化**<br>“接口好像有点慢，帮我看看” | 靠猜下结论：“应该是缓存没命中，加个 cache 就快了” | **全局 2 句紧箍咒生效**：必须先跑真实命令、基准数据或报错日志，用“失败 → 通过”测试和实测耗时说话 |
| **系统重构 / 提速 / 补测试**<br>“这段太慢了 / 历史 Bug 总复发” | 要么微调敷衍，要么一顿乱删把配置删挂、写出永远通过的假测试 | **`push-100x` 出场**：默认先走 **Phase 0 第一性原理诊断**交代码证据和 ROI 提案；删前先只读盘点；新测试必须反向注入故障验证防空洞 |
| **团队规则越写越厚**<br>“AI 又忘了我写的注意第 18 条” | 往 `AGENTS.md` 不断堆自然语言禁令，越堆 AI 越容易漏看 | **护栏优于说教 + `trim-docs`**：能靠强类型、Linter、断言和 CI 拦住的问题直接写进工具，删掉废话散文 |

---

## 一套完整的日常使用节奏

三个组件彼此完全独立，但合在一起刚好串起日常开发的三个阶段：

```text
[1. 开工前：需求发散 / 词穷] ──▶ 喊 ask-clear
    摸真实代码现状 ─▶ 补 6–10 个高杠杆术语（UI 场景自动按需查 130 词库）─▶ 挖深方案 ─▶ 复述对齐，点头再写代码

[2. 开发中：每次对话默认生效] ──▶ 全局 2 句紧箍咒
    任何结论必须拿命令输出 / 日志 / 测试说话 ─▶ 重复踩坑转成类型 / Lint / 测试护栏

[3. 还债 / 攻坚：提速、瘦身、加固] ──▶ 喊 push-100x
    Phase 0 第一性原理证据提案（先确认再动刀）─▶ 5 大专项模式（100x / cut-half / bug-to-prop / invariants / trim-docs）
```

---

## ✅ 可以完全独立使用，不用一次全装

这三部分**互相没有任何依赖**，你完全可以**只挑当下最需要的一个**：

* **只想治好 AI 瞎猜和反复踩坑** → 只复制下面的**全局 2 句话**贴进 `AGENTS.md` / `CLAUDE.md` 就够了。
* **经常有想法但不知道怎么跟 AI 讲清楚** → 只装 **`ask-clear`（说清需求）**。
* **想让 AI 认真提速、砍半代码、补测试或清理冗余文档** → 只装 **`push-100x`（狠活改造）**。
* **三个都想要** → 跑下面的一键安装脚本，或把对应指令依次喂给你的 Agent。

---

## 一览表（只需记住 2 个 Skill + 2 句全局规矩）

| 类型 | 英文名 | 中文别名 | 解决什么问题 | 怎么用（直接这么喊） |
| :--- | :--- | :--- | :--- | :--- |
| **全局规则** | **Global Rule** | **全局 2 句紧箍咒** | 杜绝“瞎猜糊弄”和“同一个坑反复踩” | 放进全局 `AGENTS.md`，每次对话自动生效 |
| **Skill 1** | **`ask-clear`** | **说清需求** | 词穷补专业词（含按需 UI/UX 130 词中英参考库）+ 做深不做大 + 复述对齐后再开干 | “先用 `ask-clear` / 说清需求帮我理清……” |
| **Skill 2** | **`push-100x`** | **狠活改造** | Phase 0 先诊断提案，再按 5 大模式落地：<br>① `100x` 极限提速<br>② `cut-half` 砍半瘦身<br>③ `bug-to-prop` 历史 Bug 转属性测试<br>④ `invariants` 隐式不变量扫雷<br>⑤ `trim-docs` 文档与规则瘦身 | “用 `push-100x` / 狠活改造，对这个模块做【提速 / 瘦身 / 补测试 / 扫雷 / 文档瘦身】” |

---

## 1. 全局 2 句紧箍咒（一键复制）

直接复制下面这两行，贴进你的全局 `AGENTS.md`（或 `CLAUDE.md`）即可独立生效，不用装任何 Skill：

```markdown
- 实证优先：排查、提速、重构与审查结论一律以真实运行命令、基准对比、报错日志或失败→通过测试为依据，禁止靠猜测或“理论上可行”下结论。
- 护栏优于说教：能用强类型、Linter 规则、断言或 CI 测试机械防住的问题，直接落地到代码与检查工具中，不用自然语言散文反复提醒。
```

**日常会带来什么改变？**
* AI 不会再说“应该已经修复了”“理论上延迟会降低”，每次结论都得附上实际命令输出、基准前后对比或测试结果。
* 修完一次坑，如果能用类型约束、ESLint/Ruff 规则、运行时断言或单元测试机械防住，它会直接落成硬护栏，而不是在文档里多写一行“注意不要……”。

<p align="center">
  <img src="assets/post2-empirical.png" width="560" alt="@poteto: be empirical / prove empirically" />
</p>

---

## 2. Skill 1：`ask-clear`（说清需求 · `v1.1.0`）— 可独立安装

### 它会按 4 步帮你把模糊直觉变成可执行方案

1. **先摸真实上下文（Ground first）**：先去读工作区里的真实代码、日志和数据，不靠你几句概括脑补；如果有多种解释，直接列出最可能的 2–3 种问题形态及快速区分手段。
2. **精准补词汇（Reframe）**：只挑 **6–10 个最能改变实现结果的高杠杆术语**（不背教科书），讲清：白话含义 + 对应你描述里的哪块体验 + 落地时怎么要求 Agent 实现。涉及界面/交互/动效时，按需查阅内置的 **130 词 UI/UX 中英参考库**。
3. **做深不做大（Sharpen）**：不随便加功能扩大范围，而是答清 4 个关键问题——专家会额外注意什么、最原始一手材料在哪、用什么方法工具最合适、拿什么客观信号验收；能靠只读检查拍板的技术选型直接替你定掉，只把产品/审美决定留给你。
4. **人话复述确认（CHECKPOINT）**：用 **2–4 句大白话**复述目标、改动范围、明确不做的内容与验收标准，**停下来等你确认再动手改代码**。

### 实战效果示例（UI/UX 词穷场景）

> **你原本只会这么说**：  
> “先用 `ask-clear` 理一下：我们侧边栏二级菜单鼠标斜着移过去老是闪退；列表一刷新还老闪出个转圈圈；弹窗滚到底还会带着背后页面一起动，感觉很廉价。”

> **`ask-clear` 会这样帮你拆清（节选）**：
> * **先看现状**：检查当前菜单组件、列表请求加载态及弹窗滚动容器实现。
> * **补上精准术语（精选 5 个高杠杆词）**：
>   1. **安全三角 (`Safe Triangle`)**：斜着把鼠标从一级菜单移向二级子菜单时，用几何安全区避免途中短时离开触发误关闭（比单纯加 `setTimeout` 延迟更跟手）。
>   2. **悬停意图 (`Hover Intent`)**：区分鼠标“路过”和“有意停留”，防止滑过侧边栏时菜单乱弹。
>   3. **防闪烁加载延迟 (`Loading Delay Threshold`)**：极快返回的请求（如 150–300ms 内）不显示 Spinner，避免页面一闪一闪的廉价感。
>   4. **滚动穿透遏制 (`Scroll Chaining Prevention`)**：弹窗内滚到底后不把滚轮事件传给底层页面（CSS 可直接用 `overscroll-behavior: contain`）。
>   5. **减弱动态效果 (`Reduced Motion`)**：尊重系统 `prefers-reduced-motion`，避免动画过度晃眼。
> * **做深不做大 & 验收标准**：用浏览器交互/CSS 属性验证菜单斜移不闪退、慢网模拟才出现 loading、底层滚动条纹丝不动；复述 3 句确认后再开始改。

<details>
<summary><strong>展开查看 v1.1.0 按需加载的 130 词 UI/UX 术语库覆盖范围（13 大维度，仅 UI 任务触发）</strong></summary>

完整词表位于 [`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md)（非 UI/UX 任务完全不加载，不占通用任务上下文）：

1. **操作手感与交互精度（16 词）**：触摸容差 (`Touch Slop`)、滞回机制 (`Hysteresis`)、安全三角 (`Safe Triangle`)、热区扩展 (`Hit Area Expansion`)、滚动穿透遏制 (`Overscroll Containment`) 等
2. **响应速度与动效（14 词）**：弹簧动画 (`Spring Animation`)、可中断动画 (`Interruptible Animation`)、速度连续性 (`Velocity Continuity`)、乐观更新 (`Optimistic UI`)、防闪烁加载延迟 (`Loading Delay Threshold`) 等
3. **状态管理与体验连续性（10 词）**：滚动锚定 (`Scroll Anchoring`)、焦点陷阱 (`Focus Trap`)、焦点归还 (`Focus Return`)、漫游索引 (`Roving Tabindex`)、URL 状态真源等
4. **软件架构与可靠性（12 词）**：本地优先 (`Local-First`)、幂等性 (`Idempotency`)、竞态条件 (`Race Condition`)、有限状态机 (`FSM`)、过期重验证 (`SWR`)、虚拟化渲染等
5. **人机交互与认知（14 词）**：直接操纵 (`Direct Manipulation`)、可供性 (`Affordance`)、意符 (`Signifier`)、执行/评估鸿沟、希克/泰斯勒/雅各布定律等
6. **信息架构与导航（8 词）**：信息气味 (`Information Scent`)、渐进式披露 (`Progressive Disclosure`)、分面导航 (`Faceted Navigation`)、命令面板 (`Command Palette`)、零结果救援等
7. **视觉感知与注意力（11 词）**：变化盲视 (`Change Blindness`)、凸显效应 (`Pop-Out Effect`)、图底关系 (`Figure-Ground`)、格式塔原则、孤立效应等
8. **人体工学（6 词）**：菲茨定律 (`Fitts's Law`)、导引定律 (`Steering Law`)、无限边缘 (`Infinite Edges`)、拇指热区 (`Thumb Zone`)、最小触控目标 (`44×44px`) 等
9. **视觉工艺与字体排版（13 词）**：光学对齐 (`Optical Alignment`)、等宽数字 (`tabular-nums`)、同心圆角 (`Concentric Border Radius`)、超椭圆圆角 (`Squircle`)、OKLCH 色空间等
10. **无障碍与包容性设计（6 词）**：动态字号 (`Dynamic Type`)、情境性能力受限、减弱动态效果 (`prefers-reduced-motion`)、`:focus-visible`、镜像布局等
11. **AI 交互设计（8 词）**：混合主动性交互 (`Mixed-Initiative`)、可调节自主性、信任校准 (`Trust Calibration`)、人在回路 (`HITL`)、幽灵文本 (`Ghost Text`)、差异审阅 (`Diff Review`) 等
12. **容错与反馈设计（6 词）**：撤销优于确认 (`Undo over Confirmation`)、刻意摩擦 (`Intentional Friction`)、早奖励晚惩罚 (`Reward Early, Punish Late`)、打扰梯度、防呆设计等
13. **设计系统与行为伦理（6 词）**：语义设计令牌 (`Semantic Design Tokens`)、容器查询 (`Container Queries`)、无头组件 (`Headless Components`)、峰终定律、冷静技术、暗黑模式反模式等

</details>

### 独立安装 `ask-clear`

复制下面这句话发给你的 Agent，自动完成安装：

```text
请帮我安装独立 Skill `ask-clear`（v1.1.0）：到 https://github.com/JaffryGao/poteto-agent-playbook 的 `skills/ask-clear/` 拉取全部文件（包括 `SKILL.md`、`agents/openai.yaml` 和 `references/ui-ux-vocabulary.md`），按原目录结构保存到我本地的 `~/.agents/skills/ask-clear/`（或你当前运行环境对应的 user-scope skills 目录），并检查格式无误。
```

<p align="center">
  <img src="assets/post4-reframe.png" width="560" alt="@poteto: you can only prompt what you can imagine (/reframe + /sharpen)" />
</p>

---

## 3. Skill 2：`push-100x`（狠活改造）— 可独立安装

### 默认前置关卡：Phase 0 第一性原理诊断

直接喊“帮我大改”最容易失控。`push-100x` 默认先走 **Phase 0（除非你明确要求立刻执行）**：
* **三条硬约束**：不靠堆硬件/基础设施，不牺牲功能完整性、正确性、稳定性或可维护性。
* **敢质疑前提**：先从第一性原理追问——当前架构、技术栈、抽象层甚至某些中间流程本身是否根本多余？
* **先交证据提案，再动代码**：结合真实代码行号（`file:line`）和 Profiling / 基准数据，给出预估收益（ROI）与可复现验证方法，等你确认再动手。

### 5 大模式真实产出对比

| 模式 | 典型诉求 | 它会做什么 | 必须交出的实证结果 |
| :--- | :--- | :--- | :--- |
| **`100x`**<br>极限提速 | “这个批处理/列表太慢了，别微调，做数量级提速” | 先跑基准 + 看原始 Profiling/Trace，直击算法复杂度、I/O 往返、批处理、缓存、并发或布局抖动 | 同一批真实输入上的优化前后基准耗时对比 |
| **`cut-half`**<br>砍半瘦身 | “模块太臃肿，砍掉一半冗余代码但不能影响功能” | **先只读盘点**死代码、过度抽象、重复工具和多余层级（附引用 grep 证据），确认后再分批删除 | 每删一批跑全量构建与测试，证明可观测行为不变 |
| **`bug-to-prop`**<br>历史 Bug 转属性测试 | “这个模块老修老复发，把历史坑都防住” | 翻 `git log` 的 fix 提交和缺陷记录，提炼成覆盖输入空间的 Property-based / 不变量回归测试 | **反向防空洞检查**：临时复现/注入原 Bug 证明新测试必挂，还原后通过 |
| **`invariants`**<br>隐式不变量扫雷 | “帮我找出这段状态/并发逻辑里藏着的雷” | 审计状态流转、并发顺序、幂等性、空值和边界假设，用类型/状态机把非法状态变成不可表示 | 针对剩余隐式假设构造具体反例或失败测试证明风险后再修 |
| **`trim-docs`**<br>文档与规则瘦身 | “`AGENTS.md` / Skill 越写越长，帮我清理无效文字” | 统计字节/行数并分类：复述代码（删）、可机械检查（转 Lint/类型/测试后删）、不可替代判断（精简留） | 只读盘点确认后再删；如要求严格证明，支持盲测消融对比 |

### 可直接照搬的实战喊法

* **提速**：`用 push-100x（100x 模式）先做 Phase 0 诊断：帮我排查这个导出任务为什么慢，不加机器前提下能怎么做到数量级提速？`
* **瘦身**：`用 push-100x（cut-half 模式）先出只读盘点清单，看看 src/sync/ 里哪些中间层和死代码可以直接砍掉。`
* **补测试**：`用 push-100x（bug-to-prop 模式）翻一下近 20 次修复提交，把容易复发的 Bug 变成属性测试，并做防空洞验证。`
* **清规则**：`用 push-100x（trim-docs 模式）盘点我的 AGENTS.md 和规则文件，哪些能转成 Lint/CI 检查、哪些可以直接删？`

### 独立安装 `push-100x`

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
./install.sh --dry-run   # 可选：先预览安装路径，不改文件
./install.sh
```

脚本会把 `skills/` 下的 **2 个 Skill**（`ask-clear`、`push-100x`）复制到 `~/.agents/skills/`（标准 User-scope 单一源目录），不会动你原有的其他配置。之后如需要，再把 [`rules/global-agents-snippet.md`](rules/global-agents-snippet.md) 里的全局 2 句贴进 `AGENTS.md`（或 `CLAUDE.md`）即可。

<details>
<summary><strong>查看仓库目录结构</strong></summary>

```text
poteto-agent-playbook/
├── install.sh                                  # 一键安装脚本（支持 --dry-run）
├── rules/
│   └── global-agents-snippet.md                # 全局 2 句紧箍咒文本
└── skills/
    ├── ask-clear/
    │   ├── SKILL.md                            # 4 步澄清工作流 (v1.1.0)
    │   ├── agents/openai.yaml                  # 客户端 UI 元信息
    │   └── references/
    │       └── ui-ux-vocabulary.md             # 按需加载的 130 词中英 UI/UX 词库
    └── push-100x/
        ├── SKILL.md                            # Phase 0 + 5 大狠活模式
        └── agents/openai.yaml                  # 客户端 UI 元信息
```

</details>

---

## 相比原版的 3 道安全改良

结合社区实测踩坑反馈，本仓库在落地 `@poteto` 原版 Prompt 时内置了三道安全锁：
1. **Phase 0 先诊断提案、确认再动刀**：`push-100x` 默认先输出基于真实代码（`file:line`）与实测数据的探索提案和 ROI 预估，未经确认不直接大面积改写代码。
2. **先盘点后删除（Dry-run Checkpoint）**：`push-100x` 的 `cut-half` 与 `trim-docs` 模式默认先输出只读盘点清单，经人类确认后再执行删除，避免误伤配置文件或术语表。
3. **防空洞测试检验（Anti-vacuous Check）**：`push-100x` 的 `bug-to-prop` 模式要求对新生成的属性测试做反向验证（模拟故障确认测试必挂），防止写出“就算 bug 复发也会通过”的无效测试。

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

---

## English

[简体中文](#poteto-agent-playbook-v110) | **English**

A minimal, memorable playbook turning **Lauren's ([`@poteto`](https://x.com/poteto))** AI coding workflow into **2 short global rules + 2 on-demand Skills** (`v1.1.0`).

It directly targets the 3 most common failure modes when working with coding agents:
1. **Hand-waving & guessing** ("should work now", "probably a cache issue" without running a real check)
2. **Vague prompts causing endless rework** (you know a UI or flow feels off, can't name why, and the agent guesses randomly)
3. **Timid incremental tweaks** (agents patch surface symptoms instead of questioning the architecture or proving speedups)

> **Why keep global `AGENTS.md` tiny instead of pasting long prompts?**  
> As `@poteto` points out, long unstructured prose sitting in your global context is often a liability rather than an asset. Keep only 2 crisp guardrails always loaded, and invoke the 2 dedicated Skills only when you actually need them.
>
> **What's new in v1.1.0**: `ask-clear` now includes an on-demand **130-term bilingual UI/UX vocabulary reference** ([`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md)), loaded only for UI/interaction requests so backend or general tasks keep zero extra noise.

---

### What Actually Changes? (Before vs After)

| Everyday Scenario | Without This Playbook | With This Playbook |
| :--- | :--- | :--- |
| **Vague UI / UX request**<br>"Submenu closes when moving diagonally, refresh flickers, make it feel polished" | Agent randomly adds shadows, rounded corners, or gradients across 3 rounds of guesswork | **`ask-clear` kicks in**: maps your description to `Safe Triangle`, `Hover Intent`, `Loading Delay Threshold`, and `Scroll Chaining Prevention`, deepens the plan, and waits for your sign-off before coding |
| **Debugging / performance claims**<br>"This endpoint feels slow, take a look" | Guesses a root cause ("likely missing cache") and declares victory without numbers | **2-Line Guardrails kick in**: forces real command output, profiling/benchmarks, error logs, or fail-to-pass tests for every claim |
| **Big refactors / speedups / test hardening**<br>"Cut bloat / fix recurring bugs" | Either nibbles at trivial lines, deletes live configs blindly, or writes vacuous tests that always pass | **`push-100x` kicks in**: starts with **Phase 0 first-principles diagnosis** (evidence + ROI proposal), inventories read-only before deleting, and proves new tests fail when bugs are simulated |
| **Bloated instruction files**<br>"The agent keeps ignoring rule #18" | Keeps piling more prose rules into `AGENTS.md`, making context noisier and recall worse | **Guardrails over prose + `trim-docs`**: turns enforceable rules into types, linters, assertions, and CI tests, then prunes dead prose |

---

### How the Three Pieces Fit Together

All three components work standalone, or together across your natural coding loop:

```text
[1. Before Coding: Fuzzy Idea / Lacking Words] ──▶ invoke ask-clear
    Inspect real files ─▶ Pick 6–10 high-leverage terms (on-demand 130-term UI/UX lookup) ─▶ Sharpen ─▶ Restate & confirm

[2. During Coding: Always Active] ──▶ Global 2-Line Guardrails
    Require empirical proof (logs / benchmarks / tests) ─▶ Convert repeat bugs into types / lints / tests

[3. Deep Overhaul: Speed, Pruning, Hardening] ──▶ invoke push-100x
    Phase 0 evidence-backed proposal ─▶ 5 focused modes (100x / cut-half / bug-to-prop / invariants / trim-docs)
```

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
| **Skill 2** | **`push-100x`** | Phase 0 proposal gate + 5 modes:<br>① `100x` speedup<br>② `cut-half` dead-code pruning<br>③ `bug-to-prop` bug history → property tests<br>④ `invariants` implicit invariant hunting<br>⑤ `trim-docs` audit & prune bloated rules/docs | `"Run push-100x ([100x / cut-half / bug-to-prop / invariants / trim-docs]) on this module"` |

---

### 1. Global 2-Line Guardrails (Copy & Paste)

Paste these two lines into your global `AGENTS.md` or `CLAUDE.md` — works standalone without any Skill:

```markdown
- Empirical first: back every debugging, speedup, refactor, or review claim with real command output, benchmarks, error logs, or fail-to-pass tests—never guess or claim "should work".
- Guardrails over prose: turn any mechanically enforceable mistake into strong types, lint rules, assertions, or CI tests rather than adding more Markdown reminders.
```

**What changes in practice?**
* No more "looks right" or "should be faster now" — claims require command logs, reproducible before/after timings, or fail-to-pass tests.
* Recurring mistakes get encoded into type constraints, linter rules, runtime assertions, or unit tests instead of growing a wall of Markdown warnings.

<p align="center">
  <img src="assets/post2-empirical.png" width="560" alt="@poteto: be empirical / prove empirically" />
</p>

---

### 2. Skill 1: `ask-clear` (`v1.1.0`) — Walkthrough, Example & Standalone Install

#### 4-Step Workflow
1. **Ground in raw context first**: Read actual target files, logs, or data instead of relying on summaries; if ambiguous, surface the top 2–3 problem shapes and how to tell them apart.
2. **Teach the vocabulary (`Reframe`)**: Give **6–10 high-leverage terms** ranked by how much each changes implementation—plain meaning, which symptom it names, and what it lets you ask the agent to build. For UI/UX tasks, consult the bundled **130-term bilingual UI/UX reference** on demand.
3. **Make the task deeper, not bigger (`Sharpen`)**: Answer 4 tightening questions (what an expert does unasked, rawest source material, best methods/tools, objective external acceptance signal); settle technical choices with quick read-only checks and leave only product/taste choices to you.
4. **Confirm understanding (`CHECKPOINT`)**: Restate goal, scope, non-goals, and acceptance criteria in **2–4 plain sentences**, then pause for confirmation before broad edits.

#### Concrete Example (UI/UX Request)

> **User prompt**:  
> `"Use ask-clear: our sidebar submenu closes when moving the cursor diagonally, list refreshes flash a spinner, and scrolling inside modals also scrolls the background page."`

> **What `ask-clear` produces (excerpt)**:
> * **Ground first**: Inspects the menu trigger handler, list loading state, and modal scroll container.
> * **High-leverage terms surfaced**:
>   1. **`Safe Triangle`**: Geometry-based corridor between parent item and open submenu so diagonal pointer paths don't close the menu prematurely.
>   2. **`Hover Intent`**: Distinguishes passing cursor travel from deliberate hover before opening panels.
>   3. **`Loading Delay Threshold`**: Suppresses loading spinners for fast responses (e.g., <150–300ms) to eliminate flicker.
>   4. **`Scroll Chaining Prevention`**: Stops modal overscroll from leaking to the underlying page (e.g., `overscroll-behavior: contain`).
>   5. **`Reduced Motion`**: Honors `prefers-reduced-motion` for accessibility.
> * **Sharpen & Checkpoint**: Defines concrete browser checks as the acceptance signal, restates scope in 3 plain sentences, and waits for your `"go ahead"`.

<details>
<summary><strong>Preview the 13 dimensions in the v1.1.0 on-demand 130-term UI/UX reference</strong></summary>

Stored at [`skills/ask-clear/references/ui-ux-vocabulary.md`](skills/ask-clear/references/ui-ux-vocabulary.md) and loaded **only** for UI/UX requests (zero context cost on backend or general tasks):

1. **Interaction Feel & Precision (16)**: `Touch Slop`, `Hysteresis`, `Safe Triangle`, `Hit Area Expansion`, `Scroll Chaining Prevention`, etc.
2. **Responsiveness & Motion (14)**: `Spring Animation`, `Interruptible Animation`, `Velocity Continuity`, `Optimistic UI`, `Loading Delay Threshold`, etc.
3. **State & Experience Continuity (10)**: `Scroll Anchoring`, `Focus Trap`, `Focus Return`, `Roving Tabindex`, `URL as State Source of Truth`, etc.
4. **Frontend Architecture & Reliability (12)**: `Local-First`, `Idempotency`, `Race Condition`, `Finite State Machine`, `Stale-While-Revalidate`, `Virtualized Rendering`, etc.
5. **HCI & Cognition (14)**: `Direct Manipulation`, `Affordance`, `Signifier`, `Gulf of Execution / Evaluation`, `Hick's / Tesler's / Jakob's Law`, etc.
6. **Information Architecture & Navigation (8)**: `Information Scent`, `Progressive Disclosure`, `Faceted Navigation`, `Command Palette`, `Zero-Results Rescue`, etc.
7. **Visual Perception & Attention (11)**: `Change Blindness`, `Pop-Out Effect`, `Figure-Ground Organization`, `Gestalt Principles`, `Von Restorff Effect`, etc.
8. **Ergonomics (6)**: `Fitts's Law`, `Steering Law`, `Infinite Edges`, `Thumb Zone`, `Minimum Touch Target (44×44px)`, etc.
9. **Visual Craft & Typography (13)**: `Optical Alignment`, `tabular-nums`, `Concentric Border Radius`, `Squircle`, `OKLCH Color Space`, etc.
10. **Accessibility & Inclusive Design (6)**: `Dynamic Type`, `Situational Disability`, `prefers-reduced-motion`, `:focus-visible`, `RTL Mirroring`, etc.
11. **AI Interaction Design (8)**: `Mixed-Initiative Interaction`, `Adjustable Autonomy`, `Trust Calibration`, `Human-in-the-Loop`, `Ghost Text`, `Diff Review`, etc.
12. **Error Tolerance & Feedback (6)**: `Undo over Confirmation`, `Intentional Friction`, `Reward Early, Punish Late`, `Interruption Gradient`, `Poka-Yoke`, etc.
13. **Design Systems & Ethics (6)**: `Semantic Design Tokens`, `Container Queries`, `Headless Components`, `Peak-End Rule`, `Calm Technology`, `Dark Patterns`, etc.

</details>

#### Standalone Install

Paste this prompt to your AI coding agent to install `ask-clear` on its own:

```text
Please install the standalone skill `ask-clear` (v1.1.0): fetch all files under `skills/ask-clear/` in https://github.com/JaffryGao/poteto-agent-playbook (including `SKILL.md`, `agents/openai.yaml`, and `references/ui-ux-vocabulary.md`), save them with the same directory structure into `~/.agents/skills/ask-clear/` (or the user-scope skills directory used by your runtime), and validate the format.
```

<p align="center">
  <img src="assets/post4-reframe.png" width="560" alt="@poteto: you can only prompt what you can imagine (/reframe + /sharpen)" />
</p>

---

### 3. Skill 2: `push-100x` — Phase 0, 5 Modes & Standalone Install

#### Default Gate: Phase 0 First-Principles Discovery
Unless you explicitly ask for immediate execution, `push-100x` will **not** edit code right away:
* **Hard constraints**: no extra hardware/infrastructure, and never sacrifice functionality, correctness, stability, or maintainability.
* **Question everything**: challenge current abstractions, stack choices, and whether certain layers need to exist at all.
* **Evidence-backed proposal**: cite real `file:line` references and profiling/benchmark data with estimated ROI and reproducible verification steps, then wait for confirmation.

#### 5 Modes & Required Proof

| Mode | When to Use | Core Action | Empirical Proof Required |
| :--- | :--- | :--- | :--- |
| **`100x`** | "Stop micro-tuning—get an order-of-magnitude speedup" | Profile/trace first, then attack algorithmic complexity, I/O round-trips, batching, caching, concurrency, or layout thrashing | Reproducible before/after timings on realistic inputs |
| **`cut-half`** | "Strip dead code and unnecessary layers safely" | **Read-only inventory first** with caller/reference evidence; wait for confirmation, then delete incrementally | Full build + test pass after each deletion batch |
| **`bug-to-prop`** | "Stop recurring bugs in this module" | Mine `git log` fix commits into property-based or invariant tests over general input spaces | **Anti-vacuous check**: simulate the bug to prove the new test fails, then restore & pass |
| **`invariants`** | "Audit hidden state or concurrency bugs" | Audit state transitions, ordering, idempotency, nullability, and boundaries; make invalid states unrepresentable | Concrete counterexamples or failing tests before fixing |
| **`trim-docs`** | "Audit bloated `AGENTS.md` / rules / docs" | Inventory sizes and classify claims: delete code restatements, convert enforceable rules into lints/types/CI first, keep irreducible calls | Read-only inventory before deletion; optional blinded ablation eval |

#### Standalone Install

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
./install.sh --dry-run   # optional: preview target paths without modifying files
./install.sh
```

This copies both `ask-clear` and `push-100x` into `~/.agents/skills/` without touching your existing setup. Optionally paste the 2 global lines from [`rules/global-agents-snippet.md`](rules/global-agents-snippet.md) into your `AGENTS.md` / `CLAUDE.md`.

<details>
<summary><strong>Repository Structure</strong></summary>

```text
poteto-agent-playbook/
├── install.sh                                  # Installer script (supports --dry-run)
├── rules/
│   └── global-agents-snippet.md                # 2-line global guardrails
└── skills/
    ├── ask-clear/
    │   ├── SKILL.md                            # 4-step clarification workflow (v1.1.0)
    │   ├── agents/openai.yaml                  # Client UI metadata
    │   └── references/
    │       └── ui-ux-vocabulary.md             # On-demand 130-term bilingual UI/UX reference
    └── push-100x/
        ├── SKILL.md                            # Phase 0 + 5 overhaul modes
        └── agents/openai.yaml                  # Client UI metadata
```

</details>

---

### Safety Improvements Added Here

1. **Phase 0 diagnosis before broad edits**: `push-100x` delivers an evidence-backed (`file:line` + measurements) proposal with ROI and verification steps before touching code.
2. **Read-only inventory before deletion**: `cut-half` and `trim-docs` modes in `push-100x` present a read-only report and wait for confirmation before deleting files.
3. **Anti-vacuous test check**: `bug-to-prop` mode verifies new property tests actually fail when the target bug is simulated, avoiding false-positive passes.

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

---

## License

MIT

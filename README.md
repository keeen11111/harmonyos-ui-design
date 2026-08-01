# HarmonyOS UI Best

把你的 AI 变成更懂鸿蒙原生 UI 的设计搭子。

`harmonyos-ui-best` 是一套面向 HarmonyOS / ArkUI / DevEco Studio 的 UI 设计与优化 Skill。它不是一段“让界面更好看”的提示词，而是一整套可复用的方法包：从页面信息架构、第一方 App 截图学习、多设备适配、深色模式、官方图标匹配，到 ArkUI 落地和 UI 质检，都有明确的判断标准和执行路径。

它适合 Codex，也适合 Claude Code、Gemini CLI、Cursor、Cline、Continue、Windsurf、Aider、OpenCode 等支持自定义 Skill、规则、项目知识或上下文包的 AI 编程工具。

## 为什么需要它

很多 AI 能写 ArkUI 代码，但做出来的界面常常像“会运行的草稿”：

- 手机页面直接拉伸到平板，空间变大但信息关系没有变清楚；
- 玻璃、圆角、阴影、渐变一层叠一层，看着热闹但不像鸿蒙；
- 深色模式只是简单反色，图标、图表、地图、卡片层级全乱；
- 图标随手找，导航、工具栏、状态、空态没有一套语义系统；
- 截图复刻只抄样子，没有学到第一方 App 背后的布局逻辑；
- 页面没有 loading、empty、offline、permission、keyboard、large font 等真实状态。

`harmonyos-ui-best` 解决的是这些“最后 30% 的质感问题”。它会逼着 AI 先理解 App，再设计界面，最后用 HarmonyOS 的方式落地。

## 它能做什么

| 能力 | 说明 |
| --- | --- |
| 原生鸿蒙 UI 设计 | 从 App 目标、页面类型、导航模型和内容优先级出发，而不是先挑颜色和圆角。 |
| ArkUI 落地指导 | 面向 DevEco Studio 项目、`.ets` 页面、系统组件、资源、状态和 SDK 假设。 |
| 第一方 App 风格吸收 | 从华为自带 App 截图中提炼层级、密度、材质、宽屏结构和导航规律，不复制品牌资产。 |
| 多设备适配 | 覆盖手机、折叠屏、平板、横屏、分屏、自由窗口、PC、穿戴、智慧屏、车机等场景。 |
| 官方图标系统 | 自动根据 App 类型、导航、命令、对象和状态匹配图标，区分 HarmonyOS Symbol、官方图标库和自有图标。 |
| 深色模式 | 用语义 token、材质、图标、图表、地图、媒体和状态重新设计深色模式，而不是简单反色。 |
| UI 优化闭环 | 把粗糙页面推进到 Functional、Native、Polished、Flagship 四个质量层级。 |
| 质检与验收 | 检查安全区、系统返回、键盘、暗色、字体缩放、状态、适配、可访问性和渲染风险。 |

## 适合谁

- 正在做 HarmonyOS App 的开发者；
- 想让 ArkUI 页面更像原生鸿蒙 App 的独立开发者；
- 需要从华为第一方 App 截图里学习 UI 规律的人；
- 想让 AI 自动生成图标方案、深色模式方案、多端适配方案的人；
- 使用 Codex、Claude、Cursor、Gemini、Cline、Continue 等工具做 App 开发的人；
- 不满足于“能跑”，想让界面更精致、更像产品的人。

## 快速安装

### Codex

Windows PowerShell：

```powershell
git clone https://github.com/keeen11111/harmonyos-ui-design-Best.git "$env:USERPROFILE\.codex\skills\harmonyos-ui-best"
```

macOS / Linux：

```bash
git clone https://github.com/keeen11111/harmonyos-ui-design-Best.git "${CODEX_HOME:-$HOME/.codex}/skills/harmonyos-ui-best"
```

然后在 Codex 里直接说：

```text
Use $harmonyos-ui-best to optimize this HarmonyOS ArkUI page.
```

### Claude Code

如果你的 Claude Code 环境支持本地 Skills，可以放到：

```bash
~/.claude/skills/harmonyos-ui-best
```

然后在对话里显式要求使用这套 Skill：

```text
Use harmonyos-ui-best to redesign this HarmonyOS App screen.
```

### Cursor / Cline / Continue / Gemini CLI / 其他 Agent

这些工具的 Skill 自动加载方式不完全一样。通用做法是把下面这些文件作为项目规则、知识库、上下文或自定义指令提供给模型：

- `SKILL.md`
- `references/ui-optimization-playbook.md`
- `references/adaptive-switching.md`
- `references/icon-auto-matching.md`
- `references/dark-mode-adaptation.md`
- `references/devEco-ui-optimization.md`
- 任务相关的其他 `references/*.md`

你也可以直接把整个仓库作为“设计方法包”放进项目，让 Agent 在处理 HarmonyOS UI 任务时读取。

## 怎么用

### 优化现有页面

```text
Use $harmonyos-ui-best to review and optimize this ArkUI home page.
Focus on native HarmonyOS visual quality, dark mode, tablet adaptation, and production states.
```

### 从截图学习华为第一方 App

```text
Use $harmonyos-ui-best to analyze these Huawei first-party App screenshots.
Extract reusable UI principles, but do not copy Huawei assets, icons, or exact layouts.
Apply the principles to my App's tablet layout.
```

### 自动生成图标方案

```text
Use $harmonyos-ui-best to create an icon matching plan for my health App.
Include bottom tabs, toolbar actions, metric cards, warning states, empty states, and dark mode.
```

### 设计深色模式

```text
Use $harmonyos-ui-best to design a full dark-mode system for this HarmonyOS App.
Define semantic color tokens, material surfaces, icon behavior, chart colors, and QA cases.
```

### 做多设备适配

```text
Use $harmonyos-ui-best to adapt this phone-first HarmonyOS page for foldable, tablet, landscape, and PC/freeform windows.
Preserve state continuity and system back behavior.
```

## 目录地图

```text
harmonyos-ui-best/
├─ SKILL.md
├─ agents/
│  └─ openai.yaml
└─ references/
   ├─ adaptive-switching.md
   ├─ dark-mode-adaptation.md
   ├─ devEco-ui-optimization.md
   ├─ first-party-tablet-patterns.md
   ├─ floating-light-kit.md
   ├─ foundations-and-review.md
   ├─ github-ui-skill-patterns.md
   ├─ icon-auto-matching.md
   ├─ immersive-light.md
   ├─ mainstream-benchmarking.md
   ├─ native-app-patterns.md
   ├─ official-icon-library.md
   ├─ official-sources.md
   ├─ style-cases.md
   └─ ui-optimization-playbook.md
```

## 核心 Reference

| 文件 | 用途 |
| --- | --- |
| `SKILL.md` | 主入口和路由规则，决定什么时候加载哪些 reference。 |
| `references/ui-optimization-playbook.md` | 把粗糙 UI 优化到鸿蒙原生质感的完整流程。 |
| `references/adaptive-switching.md` | 手机、折叠屏、平板、PC、分屏、车机、穿戴等多端适配。 |
| `references/dark-mode-adaptation.md` | 深色模式语义 token、材质、图标、图表、地图、媒体和状态。 |
| `references/icon-auto-matching.md` | 根据 App 类型和功能自动配对图标。 |
| `references/official-icon-library.md` | HarmonyOS Symbol、华为官方图标库、自有图标的使用边界。 |
| `references/first-party-tablet-patterns.md` | 从华为第一方平板截图中提炼的 UI 模式。 |
| `references/devEco-ui-optimization.md` | DevEco Studio / ArkUI 实现与检查规则。 |
| `references/github-ui-skill-patterns.md` | 借鉴公开 UI Skill README 和方法论后的适配说明。 |
| `references/official-sources.md` | 华为官方设计与开发文档入口。 |

## 它和普通提示词有什么不同

普通提示词常常告诉模型“做得更好看”。这套 Skill 会要求模型回答更具体的问题：

- 这个 App 的第一视觉锚点是什么？
- 当前页面是内容沉浸、安静工具，还是创作画布？
- 手机、折叠屏、平板和自由窗口应该如何切换结构？
- 图标来自 HarmonyOS Symbol、官方图标库，还是项目自有资产？
- 深色模式有哪些语义 token，而不是哪些颜色被反转？
- loading、empty、offline、permission、keyboard、large font 状态怎么设计？
- 玻璃材质是表达层级，还是只是装饰？
- 截图里哪些是可迁移规律，哪些是不能复制的品牌资产？

换句话说，它不是给模型一张滤镜，而是给模型一套 UI 判断力。

## 设计边界

这套 Skill 会学习华为官方设计语言和第一方 App 的规律，但不会鼓励复制华为资产。

- 不复制华为 App 图标、Logo、设备渲染图、营销素材、文案和完整布局。
- 不把截图观察伪装成官方规范。
- 不直接打包再分发华为官方图标库资源。
- 使用官方图标库前，请确认项目自己的授权和分发边界。
- 优先使用系统可用的 HarmonyOS Symbol 来表达通用系统动作。

## 验证

在 Codex Skill 环境中，可以用 Skill Creator 的校验脚本检查：

```powershell
python "$env:USERPROFILE\.codex\skills\.system\skill-creator\scripts\quick_validate.py" "$env:USERPROFILE\.codex\skills\harmonyos-ui-best"
```

本仓库当前通过过这些检查：

- Skill frontmatter validation
- Markdown 本地链接检查
- UTF-8 可读性检查
- `git diff --check`

## README 写法参考

这个 README 的结构借鉴了几个公开 Skill / Agent Skill 仓库常见的优秀写法：开头直给价值、快速安装、多 Agent 兼容、示例 Prompt、能力表、目录地图、安全边界和验证方式。

- [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills)
- [ComposioHQ/awesome-codex-skills](https://github.com/ComposioHQ/awesome-codex-skills)
- [heilcheng/awesome-agent-skills](https://github.com/heilcheng/awesome-agent-skills)
- [mattpocock/skills](https://github.com/mattpocock/skills)
- [schneidenbach/codex-review-skills](https://github.com/schneidenbach/codex-review-skills)
- [mgechev/skills-best-practices](https://github.com/mgechev/skills-best-practices)

## License

建议在公开分发前补充明确的开源许可证。华为官方文档、截图和图标资源属于各自权利方；本仓库只记录设计方法、使用边界和官方来源入口。

# HarmonyOS UI Best Site Design

## 0. Research Log

- README pattern: Chinese open-source landing page with immediate value proposition, install command, model compatibility, examples, capability map, and boundary notes.
- Visual direction: HarmonyOS-inspired calm technology surface, using soft luminous panels, precise typography, and product-method previews rather than generic SaaS cards.
- Implementation constraint: static HTML/CSS/JS, no build dependency, works from a local server or static host.

## 1. Product Intent

The site introduces `harmonyos-ui-best` as a multi-agent HarmonyOS UI method pack. It should quickly convince developers that this is more than a prompt: it is a practical design/implementation system for ArkUI, first-party UI learning, multi-device adaptation, dark mode, and icon matching.

## 2. Audience

- HarmonyOS App developers using AI coding agents.
- Designers/developers who want native-feeling ArkUI UI.
- Users of Codex, Claude Code, Cursor, Cline, Continue, Gemini CLI, Aider, OpenCode, and similar tools.

## 3. Visual System

- Atmosphere: quiet flagship, spatial, polished, not loud.
- Page background: cool light surface with soft blue-green and violet atmospheric light.
- Primary text: deep graphite.
- Accent: Harmony-inspired cyan-blue and ecological green.
- Material: translucent panels with subtle blur, fine border, and soft shadow.
- Dark mode: switch by `prefers-color-scheme`, using deep blue-black surfaces, brighter cyan/green accents, softer grid lines, and elevated dark glass panels instead of simple color inversion.
- Radius tokens: `--radius-xl` 32px for hero/studio/boundary panels, `--radius-lg` 24px for cards and mobile header, `--radius-md` 16px for controls/code blocks, `--radius-sm` 14px for compact chips, `--radius-xs` 12px for the brand mark, `--radius-badge` 15px for numbered markers, `--radius-control-group` 18px for fieldsets/reference rows, `--radius-command` 20px for command blocks, `--radius-prompt` 22px for generated-prompt shells, and `--radius-pill` for actions.
- Spacing tokens: named optical steps from `--space-2xs` 6px through `--space-7xl` 32px, with `--space-section` 72px for major vertical rhythm; use radius tokens, not spacing tokens, for component corners.
- Type tokens: `--type-eyebrow` 12px, `--type-code` 13px, `--type-small` 14px, `--type-lede` 18px, `--type-h3` 20px, `--type-studio-title` 30px, and responsive `clamp()` display headings.
- Control and motion tokens: `--control-height` 44px and `--motion-fast` 160ms for copy-button affordance.
- Type: system sans with Chinese-first readability.

## 4. Layout

- Hero: two-column desktop, single-column mobile. Left side explains the value; right side is an interactive prompt studio.
- Proof band: compact capability tiles with concrete tasks.
- Method section: timeline/flow showing how the Skill turns a request into a native UI plan.
- Reference map: grouped file inventory.
- Install section: commands for Codex and universal agent usage.
- Boundary section: clear asset/copyright rules.

## 5. Components

- Hero command block: copyable install command.
- Prompt studio: controls for app type, devices, theme, and output. Generates a prompt in real time.
- Capability tile: icon-like text marker, title, and one-sentence value.
- Reference row: filename and purpose.
- Copy button: idle, copied, focus, hover, disabled-safe.

## 6. Responsive Rules

- Desktop >= 960px: two-column hero and multi-column sections.
- Tablet 720-959px: hero stacks but keeps prompt studio prominent.
- Mobile < 720px: single column, compact controls, no horizontal overflow.
- System dark preference: preserve the same hierarchy and interaction states with dark tokens.

## 7. Accessibility

- Use semantic landmarks.
- Buttons and fields have visible labels.
- Copy actions expose clear text feedback.
- Color contrast must remain readable over translucent surfaces.
- Respect reduced-motion preference.

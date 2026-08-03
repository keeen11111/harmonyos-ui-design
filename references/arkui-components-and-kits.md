# ArkUI component and Kit routing

Use this reference to turn a UI requirement into a small, native ArkUI implementation plan. API availability and import names vary by SDK; verify the current official reference before emitting `.ets` code.

## 1. Start with the component tree

Map the user task to the native component family before considering custom drawing.

| UI need | Prefer | Notes |
| --- | --- | --- |
| Text, icon, simple action | `Text`, `SymbolGlyph`, `Button`, `Image` | Use semantic resources and accessible labels; do not create text icons. |
| Basic arrangement | `Row`, `Column`, `Stack`, `Flex`, `RelativeContainer` | Start with the least complex layout that owns the alignment rule. |
| Long or dynamic content | `Scroll`, `List` + `ListItem`, `LazyForEach` | Keep item state stable and lazy-render sizeable lists. |
| Repeated visual collection | `Grid`, `GridItem`, `Swiper` | Use `Swiper` only for a paged sequence with intentional position feedback. |
| Top-level navigation | `Tabs`, `Navigation`, project router pattern | Preserve the project's established routing and system-back model. |
| Form or picker | Native text input, toggle, slider, picker, checkbox/radio components | Define focus, keyboard, invalid, disabled, and error states. |
| Modal or transient choice | Native dialog, sheet, menu, popover pattern | Keep a clear dismissal path and avoid nesting transient surfaces. |
| Media, visual status, decorative effect | `Image`, `Progress`, `LoadingProgress`, system material | Do not use Canvas when a system component communicates the state. |
| Bespoke chart, drawing, particle, glow, gradient | `Canvas` or the supported graphics API | Define a non-Canvas fallback for reduced motion, failure, and performance pressure. |

## 2. Select Kit only when it adds a required capability

| Kit | UI responsibility | Use it for | Avoid it when |
| --- | --- | --- |
| ArkUI Kit | Declarative component tree, layout, state, interaction, animation | Every native ArkUI page and reusable UI component | Never describe it as an optional visual effect library. |
| Window Kit | Window lifecycle, immersive/system chrome, multi-window or freeform behavior | Window mode, safe-area/chrome coordination, floating or split-window behavior | A normal in-page dialog, tab, or overlay is sufficient. |
| Graphics Kit | Custom rendering, Canvas, gradients, visual effects, drawing-heavy content | Data visualization, drawing board, controlled bespoke effects | Standard image, shape, text, list, or material components meet the need. |
| AI Kit | Product-facing AI interactions | Approved AI results, generation, recognition, or assisted workflows with explicit loading/error/privacy UX | AI is merely decorative or no supported product capability is specified. |

Keep business logic, network access, storage, and media/device capabilities out of this table unless they materially change the visible UI; bring in their relevant Kit only after confirming the integration requirement.

## 3. Animation and effects

1. Use attribute animation for local state changes; use transitions for entering and leaving surfaces.
2. Select a curve or spring to reflect the action: quick feedback for controls, continuous motion for spatial surfaces. Respect reduced-motion requirements where supported.
3. Use system material for layered controls over meaningful backgrounds. Use blur, shadow, glow, or transparency only to clarify depth, focus, or state.
4. Stop or simplify Canvas/particle effects when the page is off-screen, inactive, or unable to sustain smooth rendering.

## 4. Implementation checklist

- Record target SDK and device modes before selecting a versioned API.
- Prefer native components and project tokens; isolate custom components behind a clear input/output contract.
- Use `@State` only for view-owned, local changes; follow the project's existing pattern for shared state.
- Supply stable keys for repeated content and use lazy rendering for large collections.
- Test touch target, focus, screen-reader label, font scale, light/dark mode, loading, empty, error, and disabled states.
- For Window Kit work, test phone plus a wider/freeform mode and verify safe areas, system bars, keyboard, and system back.
- For Graphics Kit/Canvas work, test clipping, redraw frequency, fallback, and readability at high contrast.
- For AI Kit work, test consent/permission where applicable, pending, cancellation, failure, unsupported-device, and privacy-sensitive data states.

## Official sources

- ArkUI declarative components: https://developer.huawei.com/consumer/cn/doc/harmonyos-references/arkui-declarative-comp
- ArkTS UI development: https://developer.huawei.com/consumer/cn/doc/harmonyos-guides-V5/arkts-ui-development-V5
- ArkUI animation: https://developer.huawei.com/consumer/cn/doc/harmonyos-guides-V5/arkts-attribute-animation-V5
- Canvas rendering context: https://developer.huawei.com/consumer/cn/doc/harmonyos-references-V5/ts-canvasrenderingcontext-V5
- HarmonyOS Kit overview: https://developer.huawei.com/consumer/cn/doc/harmonyos-guides-V5/harmonyos-kit-overview-V5
- Official samples: https://github.com/harmonyos-cases

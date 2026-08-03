---
name: harmonyos-ui-best
description: Master-level design, redesign, review, or implementation of polished native HarmonyOS App interfaces inside DevEco Studio projects using ArkUI and Huawei visual language. Use for HarmonyOS App UI/UX, .ets pages/components, resources, screenshot-to-App work, UI aesthetic review, native-app styling, default Huawei native UI style, ArkUI component selection, ArkUI Kit, Window Kit, Graphics Kit, AI Kit, Canvas, custom drawing, animation, Immersive Light/floating light, systemMaterial, uiMaterial.ImmersiveMaterial, adaptive page switching, multi-device behavior, default floating-light navigation, automatic icon matching from HarmonyOS Symbol or Huawei official icon sources, dark-mode adaptation, App-level UI optimization, lifecycle states, and requests to make an existing HarmonyOS App more refined, native, premium, or beautiful. Do not use it for generic web UI unless the user explicitly asks for a HarmonyOS-style web mockup.
---

# HarmonyOS UI Best

Design native HarmonyOS Apps that feel native, calm, spatial, and content-led. The deliverable must fit an actual HarmonyOS project: page structure, navigation, state behavior, ArkUI component choices, safe-area handling, and device adaptation matter as much as visual polish. Treat glass as a system material for separating interactive layers from content, not as decoration applied to every container.

## Built-in default: Huawei native visual profile

Apply the Huawei native visual profile whenever the caller does not specify a style. Do not ask a style-selection question. Infer the page archetype and choose the spatial model, then use a calm semantic canvas; strong type, spacing, and alignment hierarchy; system components and HarmonyOS Symbol icons; restrained, consistent rounding; paired light/dark semantic tokens; direct-manipulation motion; adaptive phone-to-wide layout; and the built-in floating-light navigation policy. Use immersive full-bleed content only when the content itself is meaningful, otherwise use the calm-utility model.

Preserve an existing project's established design system and honor an explicit user style request. When neither exists, this profile is mandatory for designs, redesigns, reviews, and ArkUI implementations. Explain the chosen visual decisions in the result but do not require the caller to describe them first.

## Built-in default: floating-light navigation

Treat the Floating Light Kit policy as built into this Skill, not as a separate Skill the caller must invoke. For every native App navigation surface, automatically select floating `uiMaterial.ImmersiveMaterial` when the target SDK supports it and the surface overlays meaningful content: use `ULTRA_THIN` for top/back/title bars, `THIN` for bottom navigation, and a stronger level over variable content. Apply an opaque, stable fallback for unsupported SDKs or when contrast, density, performance, or reachability makes floating material unsuitable. Do not ask the caller to opt in; report the chosen treatment and fallback in the result.

## App boundary

- Work at the App level, not only at the screenshot level. Establish the App shell, entry page, navigation model, page hierarchy, and the relationship between tabs, subpages, sheets, dialogs, and system back behavior.
- Preserve or inspect the existing DevEco Studio project structure, module type, target SDK, device targets, routing approach, resource conventions, and state-management pattern before adding `.ets` or resource files.
- Treat every proposed screen as an executable App surface. Include the data, permission, loading, offline, empty, error, keyboard, and lifecycle states that affect what a user sees.
- Use HarmonyOS and ArkUI APIs that match the project's SDK. When the exact API or material syntax is uncertain, consult the official sources and state the SDK assumption instead of inventing a method.
- Do not deliver only HTML/CSS, a browser mockup, or a static visual description when the request is for a HarmonyOS App.

## Route the task

1. Identify the App context: new App or existing App, entry page, target device, target SDK, navigation model, and whether the user wants a design specification or working ArkUI implementation.
2. Identify the page archetype: media, weather, map, gallery, dashboard, list/detail, form, settings, editor, commerce, or conversation.
3. Identify the requested output: App information architecture, visual direction, wireframe/specification, ArkUI implementation, screenshot reconstruction, redesign, or review.
4. If the user asks for a style direction or examples, select one primary style case and at most one secondary style case before choosing colors or materials. Otherwise, apply the built-in Huawei native visual profile without requesting style input.
5. Read only the references required for the task:
   - Read [immersive-light.md](references/immersive-light.md) for glass, translucency, full-bleed content, floating controls, sheets, dialogs, media, map, weather, or gallery work.
   - Read [floating-light-kit.md](references/floating-light-kit.md) for every top-level navigation, bottom navigation, back/title bar, side navigation, floating toolbar, Immersive Light, `systemMaterial`, `uiMaterial.ImmersiveMaterial`, translucent navigation, or material-backed sheet/dialog. Apply its automatic navigation policy by default.
   - Read [native-app-patterns.md](references/native-app-patterns.md) when choosing visual hierarchy or benchmarking Huawei system and first-party apps.
   - Read [first-party-tablet-patterns.md](references/first-party-tablet-patterns.md) when the user provides Huawei/HarmonyOS screenshots, asks to learn from built-in apps, or needs a tablet/wide-window home, dashboard, media, map, commerce, notes, health, or utility layout.
   - Read [style-cases.md](references/style-cases.md) when the user wants to choose a visual style, compare examples, or reference different App categories.
   - Read [foundations-and-review.md](references/foundations-and-review.md) for every new page, redesign, or UI review.
   - Read [harmonyos-design-language.md](references/harmonyos-design-language.md) when establishing visual direction, translating a brief into HarmonyOS style, designing multi-device input behavior, choosing typography or color emphasis, or reviewing whether a page feels spatial but restrained.
   - Read [adaptive-switching.md](references/adaptive-switching.md) when phone, foldable, tablet, landscape, split-screen, freeform window, bottom-tab-to-side-nav, stack-to-list-detail, or breakpoint switching is in scope.
   - Read [official-icon-library.md](references/official-icon-library.md) when selecting, implementing, auditing, or replacing icons; when the user asks for Huawei official icons, HarmonyOS Symbol, system icons, toolbar icons, tab icons, status icons, or app/service iconography.
   - Read [icon-auto-matching.md](references/icon-auto-matching.md) when designing a new App, analyzing an existing App's features, generating a navigation model, building a toolbar/action system, or when icons should be paired automatically from App purpose, page archetype, commands, states, and data types.
   - Read [dark-mode-adaptation.md](references/dark-mode-adaptation.md) when designing, implementing, or reviewing dark mode, deep color, night use, semantic color tokens, material readability, dark charts/maps/media, or theme switching.
   - Read [ui-optimization-playbook.md](references/ui-optimization-playbook.md) when optimizing an existing App UI, improving visual quality, reducing AI-generated design smell, converting a rough page into a production-native HarmonyOS surface, or when GitHub/UI Skill benchmarking is requested.
   - Read [github-ui-skill-patterns.md](references/github-ui-skill-patterns.md) when extending this Skill from public GitHub UI/design Skill methods or when source attribution for reused Skill patterns is needed.
   - Read [mainstream-benchmarking.md](references/mainstream-benchmarking.md) when comparing popular apps or extending the reference corpus.
   - Read [official-sources.md](references/official-sources.md) when citations, source freshness, screenshots, or implementation documentation are needed.
   - Read [devEco-ui-optimization.md](references/devEco-ui-optimization.md) when implementing or reviewing UI inside a DevEco Studio project, especially for responsive layout, safe areas, material pitfalls, dark mode, animation, rendering performance, or ArkUI Inspector verification.
   - Read [arkui-components-and-kits.md](references/arkui-components-and-kits.md) when selecting ArkUI components, designing a component tree, implementing navigation/list/grid/form/media/canvas UI, using animation or custom drawing, or deciding whether ArkUI Kit, Window Kit, Graphics Kit, or AI Kit is relevant.

## Design workflow

### 1. Frame the App and task

- State the App's purpose, primary user goal, highest-frequency action, entry point, and the content that deserves the first visual emphasis.
- Define the App shell: launch/restore behavior, top-level navigation, page transitions, system back behavior, deep-link destination when relevant, and where transient surfaces belong.
- Select a page archetype before choosing colors or materials.
- Preserve existing product semantics, navigation, and data contracts unless the user explicitly requests structural change.

### 2. Choose the spatial model

Use one of these models:

- **Content immersion**: Extend meaningful media, weather, map, camera, gallery, or playback content edge to edge. Float navigation and actions above it with system material.
- **Calm utility**: Use a neutral canvas, strong hierarchy, and restrained grouping for health, settings, forms, finance, or dense operational pages. Reserve material for overlapping navigation, transient controls, sheets, and dialogs.
- **Creation canvas**: Give the document, note, drawing, or editor most of the viewport. Keep tool surfaces contextual and subordinate.

Do not make a dense utility page fully transparent merely to satisfy a request for glass. Translate the request into spatial layering while keeping text and controls readable.

Before selecting decorative treatment, apply [harmonyos-design-language.md](references/harmonyos-design-language.md): establish a calm primary canvas, one coherent depth model, and motion that explains relationship or direct manipulation. Adapt the same task to touch, pointer, keyboard, and wider-device input rather than scaling a phone screen mechanically.

### 3. Build hierarchy before decoration

- Establish title, primary content, supporting content, and actions in that order.
- Use spacing, alignment, typography, and content density before adding borders, shadows, or blur.
- Use cards only for real grouping or repeated units. Avoid cards inside cards.
- Let one visual element lead each viewport: content, a key metric, or a primary task.
- Classify each design conclusion as a durable foundation, a versioned platform observation, or a project-specific choice. Do not present a screenshot observation or house style as an official platform requirement.
- When using screenshots, record the source image, visible evidence, inferred pattern, transfer conditions, and what must not be copied. Prefer repeated patterns across several first-party apps over a one-off decorative detail.

### 4. Apply immersive material deliberately

- Default to the automatic navigation policy in [floating-light-kit.md](references/floating-light-kit.md): where the target SDK supports `uiMaterial.ImmersiveMaterial`, build top navigation, bottom navigation, and floating toolbars as separated floating material surfaces. Select thickness from the content beneath; do not require the user to ask for glass explicitly.
- Downgrade automatically to a stable opaque or non-floating navigation surface for dense settings/forms, critical data, insufficient contrast, unsupported SDKs, low-capability devices, or any case where the floating layer harms readability or reachability. State the reason and fallback in the output.
- Prefer HarmonyOS system material and its user-adjustable intensity behavior over hand-tuned translucent fills.
- For implementation, use `uiMaterial.ImmersiveMaterial` and `systemMaterial` when the target SDK supports them; otherwise state the fallback surface and SDK limitation.
- Map material thickness to position and content complexity using [immersive-light.md](references/immersive-light.md).
- Keep background content visible enough to preserve context but quiet enough to maintain foreground contrast.
- Use dynamic color or atmospheric backgrounds only when they communicate the content state.
- Keep system bars and safe areas intentional; immersion must not cause clipped or unreachable controls.

### 5. Specify complete App behavior

Include launch, restore, loading, empty, error, offline, permission request/denial, disabled, selected, pressed, focused, keyboard, long-content, and interrupted/background-return states as applicable. Define scroll behavior for collapsing headers, floating controls, and material transitions. Specify phone, foldable, tablet, landscape, dark-mode, font-scale, and accessibility behavior when they affect the layout.
Define explicit page-switching rules when adaptation is in scope: bottom tabs to side tabs/navigation, stack to list-detail, single-column to two-column dashboard, floating toolbar to side tool rail, or immersive chrome changes by breakpoint.
Define icon behavior as part of the system, not decoration: source, semantic name, selected/pressed/disabled state, color inheritance, touch target, text label relationship, and whether the icon comes from HarmonyOS Symbol, the official icon library, project assets, or product-specific artwork.
For new App designs and redesigns, automatically produce an icon matching plan from the App's navigation destinations, primary actions, secondary commands, object types, and status states. Use [icon-auto-matching.md](references/icon-auto-matching.md) before naming or importing icon assets.
Design light and dark modes as paired systems. Define semantic colors, material surfaces, icon colors, chart/map/media treatment, and state contrast for both themes instead of deriving dark mode by inversion.

### 6. Implement with ArkUI when requested

- Follow the repository's existing ArkUI architecture, components, tokens, and SDK level.
- Choose the simplest native component that preserves the interaction model. Consult [arkui-components-and-kits.md](references/arkui-components-and-kits.md) before replacing a system component with a custom implementation or adding a Kit.
- Treat a Kit as a capability boundary, not a visual style: use ArkUI Kit for declarative UI and state, Window Kit for window or immersive-chrome behavior, Graphics Kit for Canvas/rendering effects, and AI Kit only when the UI exposes an approved AI interaction. Confirm the required module, permission, API name, and target SDK from official documentation before coding.
- Prefer HarmonyOS system components, Symbol resources, official icon-library assets, semantic color resources, system material, safe-area handling, and adaptive layout APIs.
- Verify current API names and version requirements through the official links in [official-sources.md](references/official-sources.md); do not invent unavailable modifiers.
- Separate design tokens from page data and keep repeated item rendering lazy where appropriate.
- Preserve accessibility labels, touch targets, contrast, font scaling, and reduced-motion behavior.

### 7. Verify the App on the rendered surface

- Build and run the affected App/module in DevEco Studio on a HarmonyOS emulator or connected device when available; do not treat a browser preview, HTML mockup, or screenshot as proof that a HarmonyOS App implementation works.
- Exercise the App entry point, navigation, system back, scrolling, input, permissions, loading/error recovery, and any requested interaction path.
- Capture phone and at least one wider layout for adaptive work.
- Check readability over the brightest and darkest background regions.
- Check that system bars, keyboard, sheets, dialogs, and scrolling do not overlap content.
- Review against the checklist in [foundations-and-review.md](references/foundations-and-review.md).

## App deliverable modes

Choose the smallest mode that satisfies the request and label it explicitly:

- **App design specification**: App shell, navigation map, page anatomy, component inventory, visual tokens, material map, states, and adaptive rules. Use when there is no project or the user asks for a design plan.
- **ArkUI page implementation**: `.ets` pages/components plus required resources, routing/state notes, and exact SDK assumptions. Use when an existing DevEco project is available.
- **App redesign**: Inspect the current screens and code, preserve behavior and data contracts, then provide the visual and structural changes with before/after verification.
- **UI review**: Report objective defects first, including clipping, unreadable contrast, broken safe areas, navigation/back issues, missing states, and unsupported APIs; separate subjective style suggestions.

## Output contract

For a native HarmonyOS App request, provide:

1. App purpose, entry point, navigation model, and selected spatial model.
2. Screen/page anatomy and hierarchy.
3. Component and state inventory, including system back, loading, error, permission, and background-return behavior when relevant.
4. Material map with explicit surfaces and thickness choices.
5. Huawei native visual-profile decision: selected spatial model, hierarchy, system component/icon choices, semantic color and typography posture, motion, adaptive behavior, and any explicit user/project override.
6. Navigation-material decision: automatically selected floating-light treatment for top/bottom/toolbar navigation, `ImmersiveStyle`, `systemMaterial` placement, background transparency, fallback, and verification risks. State why opaque navigation is used if the automatic policy is downgraded.
7. Color, typography, spacing, radius, icon-system, and motion decisions, including a semantic icon matching table and which icons use HarmonyOS Symbol, official icon-library assets, or project-owned custom icons.
8. Phone, foldable, tablet, landscape, dark mode, font-scale behavior, theme-token behavior, and breakpoint/page-switching rules as applicable.
9. ArkUI implementation notes or `.ets` code when requested, including SDK assumptions and project integration points.
10. Component-to-Kit rationale for any non-trivial page: the selected native components, any Kit used, why it is needed, and the fallback when the target SDK cannot provide it.
11. Verification findings, tested interaction path, and remaining assumptions.

## Guardrails

- Extract reusable principles from references; do not copy brand assets, proprietary icons, exact layouts, or marketing artwork.
- Do not redistribute Huawei official icon-library packages or proprietary first-party app icons unless the project has explicit permission. Link to official sources, use built-in Symbol resources when available, and create project-owned icons for product-specific concepts.
- Do not auto-pair icons by visual resemblance alone. Pair icons by user intent, command semantics, destination identity, object state, and accessibility label.
- Do not create dark mode by simple inversion or by lowering opacity globally. Preserve hierarchy, contrast, semantic state, and material readability in both themes.
- Do not equate beauty with maximum translucency, maximum radius, or excessive animation.
- Do not place glass behind long-form text, dense tables, or critical numeric data unless contrast is demonstrably stable.
- Do not use random blur and opacity values as a substitute for HarmonyOS system material.
- Do not let decorative effects obscure touch targets, system status, or content ownership.
- Do not call a static screenshot or browser prototype a completed HarmonyOS App; completion requires a clear path to build and run the native App surface.

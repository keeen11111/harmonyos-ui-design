---
name: harmonyos-ui-design
description: Design, redesign, review, or implement polished native HarmonyOS App interfaces inside DevEco Studio projects using ArkUI and native Huawei visual language, Immersive Light/floating light system material, adaptive page switching, immersive full-bleed layouts, multi-device behavior, app navigation, lifecycle states, and production-ready interaction states. Use for HarmonyOS App UI/UX, DevEco Studio projects, .ets pages or components, resources, screenshot-to-App work, UI aesthetic review, native-app styling, floating light, glass/frosted material, systemMaterial, uiMaterial.ImmersiveMaterial, immersive windows, phone/foldable/tablet adaptation, breakpoint switching, and requests to make an existing HarmonyOS App more refined or beautiful. Do not use it for generic web UI unless the user explicitly asks for a HarmonyOS-style web mockup.
---

# HarmonyOS UI Design

Design native HarmonyOS Apps that feel native, calm, spatial, and content-led. The deliverable must fit an actual HarmonyOS project: page structure, navigation, state behavior, ArkUI component choices, safe-area handling, and device adaptation matter as much as visual polish. Treat glass as a system material for separating interactive layers from content, not as decoration applied to every container.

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
4. If the user asks for a style direction or examples, select one primary style case and at most one secondary style case before choosing colors or materials.
5. Read only the references required for the task:
   - Read [immersive-light.md](references/immersive-light.md) for glass, translucency, full-bleed content, floating controls, sheets, dialogs, media, map, weather, or gallery work.
   - Read [floating-light-kit.md](references/floating-light-kit.md) when implementing Immersive Light, floating light, `systemMaterial`, `uiMaterial.ImmersiveMaterial`, translucent navigation, floating tool palettes, or material-backed sheets/dialogs.
   - Read [native-app-patterns.md](references/native-app-patterns.md) when choosing visual hierarchy or benchmarking Huawei system and first-party apps.
   - Read [style-cases.md](references/style-cases.md) when the user wants to choose a visual style, compare examples, or reference different App categories.
   - Read [foundations-and-review.md](references/foundations-and-review.md) for every new page, redesign, or UI review.
   - Read [adaptive-switching.md](references/adaptive-switching.md) when phone, foldable, tablet, landscape, split-screen, freeform window, bottom-tab-to-side-nav, stack-to-list-detail, or breakpoint switching is in scope.
   - Read [mainstream-benchmarking.md](references/mainstream-benchmarking.md) when comparing popular apps or extending the reference corpus.
   - Read [official-sources.md](references/official-sources.md) when citations, source freshness, screenshots, or implementation documentation are needed.
   - Read [devEco-ui-optimization.md](references/devEco-ui-optimization.md) when implementing or reviewing UI inside a DevEco Studio project, especially for responsive layout, safe areas, material pitfalls, dark mode, animation, rendering performance, or ArkUI Inspector verification.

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

### 3. Build hierarchy before decoration

- Establish title, primary content, supporting content, and actions in that order.
- Use spacing, alignment, typography, and content density before adding borders, shadows, or blur.
- Use cards only for real grouping or repeated units. Avoid cards inside cards.
- Let one visual element lead each viewport: content, a key metric, or a primary task.

### 4. Apply immersive material deliberately

- Prefer HarmonyOS system material and its user-adjustable intensity behavior over hand-tuned translucent fills.
- For implementation, use `uiMaterial.ImmersiveMaterial` and `systemMaterial` when the target SDK supports them; otherwise state the fallback surface and SDK limitation.
- Map material thickness to position and content complexity using [immersive-light.md](references/immersive-light.md).
- Keep background content visible enough to preserve context but quiet enough to maintain foreground contrast.
- Use dynamic color or atmospheric backgrounds only when they communicate the content state.
- Keep system bars and safe areas intentional; immersion must not cause clipped or unreachable controls.

### 5. Specify complete App behavior

Include launch, restore, loading, empty, error, offline, permission request/denial, disabled, selected, pressed, focused, keyboard, long-content, and interrupted/background-return states as applicable. Define scroll behavior for collapsing headers, floating controls, and material transitions. Specify phone, foldable, tablet, landscape, dark-mode, font-scale, and accessibility behavior when they affect the layout.
Define explicit page-switching rules when adaptation is in scope: bottom tabs to side tabs/navigation, stack to list-detail, single-column to two-column dashboard, floating toolbar to side tool rail, or immersive chrome changes by breakpoint.

### 6. Implement with ArkUI when requested

- Follow the repository's existing ArkUI architecture, components, tokens, and SDK level.
- Prefer HarmonyOS system components, Symbol resources, system material, safe-area handling, and adaptive layout APIs.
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
5. Floating light implementation notes: `ImmersiveStyle`, `systemMaterial` placement, background transparency, fallback, and verification risks when material is requested.
6. Color, typography, spacing, radius, icon, and motion decisions.
7. Phone, foldable, tablet, landscape, dark mode, font-scale behavior, and breakpoint/page-switching rules as applicable.
8. ArkUI implementation notes or `.ets` code when requested, including SDK assumptions and project integration points.
9. Verification findings, tested interaction path, and remaining assumptions.

## Guardrails

- Extract reusable principles from references; do not copy brand assets, proprietary icons, exact layouts, or marketing artwork.
- Do not equate beauty with maximum translucency, maximum radius, or excessive animation.
- Do not place glass behind long-form text, dense tables, or critical numeric data unless contrast is demonstrably stable.
- Do not use random blur and opacity values as a substitute for HarmonyOS system material.
- Do not let decorative effects obscure touch targets, system status, or content ownership.
- Do not call a static screenshot or browser prototype a completed HarmonyOS App; completion requires a clear path to build and run the native App surface.

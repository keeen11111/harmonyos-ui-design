# HarmonyOS design language

Use this reference to establish a recognizably HarmonyOS direction without copying Huawei marketing art, first-party layouts, or proprietary assets. Treat current official design pages as the source of truth when a page-level rule or asset changes.

## Core stance

Build a calm, content-led interface with visible spatial ownership. Make one content plane primary; use material, elevation, and responsive motion to show which controls sit above it. Prefer coherent hierarchy and direct feedback over decorative translucency, gradients, or shadows.

The HarmonyOS design portal describes Immersive Light as material with optical, spatial, and interactive behavior. Implement that idea with supported system material and contextual interaction, not CSS-like blur imitations or a glass card for every section.

## Visual direction

- Use a quiet neutral foundation. Let selected state, task status, media, or data own color emphasis.
- Establish hierarchy with typography, spacing, grouping, and alignment before color or depth effects.
- Use roundness to clarify component family and touchable grouping; keep radii consistent instead of making every container pill-shaped.
- Prefer HarmonyOS system typography, variable-weight behavior when available, and responsive font scaling. Preserve text hierarchy through size, weight, and spacing; never solve overflow by shrinking all text.
- Use HarmonyOS Symbol or approved official/project icon assets. Preserve semantic identity across outlined, filled, selected, disabled, hover, and focused states.
- Treat visual metaphors such as balance, orbit, suspension, attraction, and light as motion or relationship cues. Do not literalize them into space backgrounds, decorative particles, or unrelated animations.

## Spatial and motion rules

1. Give every viewport one dominant task, content region, or metric.
2. Let a floating control overlap content only when it remains contextually owned by that content.
3. Use material thickness, a scrim, or an opaque surface to protect readability as background complexity rises.
4. Animate only a causal change: navigation continuity, selection, expansion, drag, loading progress, or a direct manipulation result.
5. Keep geometry stable through state changes. Do not let selection, loading, or material response move controls unexpectedly.
6. Stop, simplify, or remove ambient motion on utility, finance, form, and long-reading pages; honor reduced-motion settings.

## Multi-device and multi-input behavior

- Design from a shared task model, then change information architecture by device: stack to list-detail, bottom tabs to side navigation, and compact actions to an expanded toolbar where space and input precision allow.
- Support touch first on handheld devices; on PC, tablet, and freeform surfaces, add system-consistent hover, pointer, focus, keyboard traversal, and contextual affordances.
- Keep the outcome of a command consistent across input modes. A pointer hover must reveal affordance, not introduce a different task flow from touch.
- Use larger viewports to improve scanability, comparison, and continuity; do not merely stretch rows or add empty margins.
- Treat cross-device continuation as a product flow: preserve the user task, relevant state, and recovery path when a task moves or resumes.

## System capability surfaces

Use official design specifications when the product needs a system-facing surface such as a Live View, atomic service entry, multi-window/floating window, picker, login, playback control, or share flow. Preserve the system component's purpose and lifecycle; do not simulate a system surface with a custom page if the platform integration is required.

## Review prompts

- Is the page calm enough that the primary task is obvious in one glance?
- Does depth communicate ownership, or is it decoration?
- Does the page remain coherent in light/dark modes, large text, long localized strings, and image extremes?
- On a wide or pointer-driven device, did the information architecture and interaction affordances improve rather than merely scale?
- Are any visual assets, exact measurements, or first-party layouts being copied instead of extracting a transferable principle?

## Official sources

- HarmonyOS design portal: https://developer.huawei.com/consumer/cn/design/?catalogVersion=V1
- Design concepts: https://developer.huawei.com/consumer/cn/design/concept/
- Design introduction and HMI guidance: https://developer.huawei.com/consumer/cn/design/devstart/
- Cursor interaction: https://developer.huawei.com/consumer/cn/doc/design-guides/hmi-cursor-0000001795531205
- Design resources: https://developer.huawei.com/consumer/cn/design/resource/?catalogVersion=V1
- App planning and multi-device development: https://developer.huawei.com/consumer/cn/app/planning

# Official Huawei icon library and HarmonyOS Symbol

Use this reference when choosing or implementing icons in a HarmonyOS App, especially when the user asks to use Huawei official icons, HarmonyOS Symbol, system icons, toolbar icons, tab icons, or first-party icon style.

## Table of contents

- Source choice
- Selection workflow
- Automatic app icon matching
- HarmonyOS Symbol usage
- Official icon-library asset usage
- Visual style rules
- Adaptive icon behavior
- ArkUI implementation checklist
- What not to copy
- Sources

## Source choice

Use the smallest official source that fits the icon's job:

| Need | Preferred source | Use it for | Avoid |
| --- | --- | --- | --- |
| Common system action or status | HarmonyOS Symbol | back, search, share, add, close, delete, settings, edit, play, pause, favorite, warning, navigation, inline text symbols | exporting and redistributing the symbol set |
| Toolbar, tab, list, empty-state, or general pictogram asset not covered by built-in symbols | Huawei official icon library | SVG/PNG/Icon font source material when the license and project policy allow it | treating it as a bundled dependency without checking permission |
| Brand, service, payment, device, app, partner, or product identity | Project-owned or licensed asset | app logos, business icons, device art, commerce/service marks | copying first-party Huawei app icons or branded artwork |
| Domain-specific concept absent from official sources | Custom project icon in HarmonyOS style | unique product features, private taxonomy, industry-specific actions | forcing a poor official symbol match |

Do not put downloaded Huawei packages into the Skill by default. Keep official URLs and usage rules here, then let each project download or reference assets under its own license and distribution policy.

## Automatic app icon matching

When the task is a new App design, redesign, or implementation, do not wait for the user to name every icon. Read [icon-auto-matching.md](icon-auto-matching.md), infer icons from the App archetype, navigation, commands, object types, and states, then output an icon matching table before implementation.

## Selection workflow

1. Name the icon by semantic purpose, not by shape: `search`, `filter`, `routePlanning`, `favoriteSelected`, `deviceOffline`.
2. Check whether HarmonyOS Symbol covers the action or state. Prefer it for UI chrome because it inherits system behavior better than static artwork.
3. If Symbol is not enough, use the official icon library for generic pictograms where licensing allows project use.
4. If the concept is product-specific, draw or source a project-owned icon following HarmonyOS proportions instead of copying a first-party app icon.
5. Document each non-Symbol icon with source URL, license/permission assumption, file format, color behavior, and dark-mode treatment.
6. Verify selected, unselected, pressed, focused, disabled, loading, error, and high-contrast appearances before handoff.

## HarmonyOS Symbol usage

Use Symbol for navigational and repeated system actions because it should behave like native UI, not like a pasted image.

Guidelines:

- Prefer `SymbolGlyph` for standalone icon controls and `SymbolSpan` for inline symbols inside text.
- Reference symbols through system resources where the project SDK supports them, for example `$r('sys.symbol.xxx')`.
- Let the symbol inherit text or component color unless a semantic state requires an explicit color.
- Pair unfamiliar icons with a text label, tooltip, or accessible description.
- Keep icon-only controls at a real touch target size; do not make the glyph itself the only hit area.
- Keep optical sizes consistent inside a toolbar. A back icon, search icon, and overflow icon should feel like one family.
- Use filled/selected variants only for selected state or meaningful emphasis.
- For destructive actions, use color and confirmation behavior together; do not rely on the icon alone.

## Official icon-library asset usage

Use downloaded assets only when the project has permission to store and redistribute them.

When assets are allowed:

- Prefer SVG for resolution-independent UI icons.
- Keep original source files in a project asset folder with clear naming such as `resources/base/media/ic_filter.svg`.
- Normalize exported sizes to the project's icon scale, but preserve the icon's intended proportions.
- Convert multi-color artwork into project tokens only when the icon is meant to adapt to theme color.
- Do not recolor brand, payment, partner, certification, or device identity icons unless the brand guidelines allow it.
- Keep icon fonts only when the project already uses an icon-font pipeline. For new HarmonyOS App work, prefer Symbol resources or SVG assets.

When assets are not allowed:

- Link the official library page in the design spec.
- Describe the target semantic icon and style constraints.
- Implement with Symbol fallback or a project-owned temporary icon.
- Mark the asset as a licensing/design handoff item, not as completed production artwork.

## Visual style rules

HarmonyOS-style icons should feel light, direct, and legible:

- Use simple geometry and clear silhouettes.
- Keep strokes visually even across the icon set.
- Avoid tiny interior details that collapse below toolbar size.
- Align icons to a shared optical center, not only to the bounding box.
- Use rounded joins and terminals when matching native soft geometry.
- Use one metaphor per action. Do not combine search, filter, and sort into one dense icon.
- Use color sparingly: state, category, risk, or data identity. Do not tint every icon just to add decoration.
- Keep selected/unselected pairs clearly related. A selected tab can use filled weight or stronger color; it should not become a different metaphor.

## Adaptive icon behavior

Icons must adapt with the surrounding navigation model:

| Surface | Icon rule |
| --- | --- |
| Phone bottom tabs | Use icon + short label for top-level destinations. Keep labels visible for primary tabs unless the existing product pattern says otherwise. |
| Phone top toolbar | Use icon-only for universal actions like back, search, close, share, and overflow; add accessible labels. |
| Foldable/tablet side navigation | Keep icons aligned in a rail; show text labels when width allows or when destinations are ambiguous. |
| Wide list-detail | Keep list action icons compact; move object-level actions to the detail header or contextual toolbar. |
| Creation/editor canvas | Use familiar tool symbols, swatches for color, sliders/steppers for numeric controls, and side rails on wide layouts. |
| Map/media immersive surfaces | Put icon controls on material-backed islands; check contrast over bright and dark content. |
| Wearable/compact surface | Favor one icon per step with text fallback; avoid crowded icon rows. |
| Smart screen/TV | Support focus rings and remote navigation. Icons need larger optical size and clear focused state. |
| PC/freeform window | Add hover, focus, keyboard, tooltip, and precise pointer states. |
| Car/drive mode | Use fewer, larger icons; avoid detailed glyphs and low-contrast states. |

## ArkUI implementation checklist

- Confirm target SDK and current Symbol API names before coding.
- Use system symbols for standard actions when available.
- Put custom icon names behind project resources or constants so page code reads semantically.
- Keep decorative icons out of accessibility traversal when they repeat visible text.
- Give actionable icon controls accessible names and disabled-state explanations where useful.
- Test dark mode, large font, high contrast, focus, hover, pressed, selected, disabled, and RTL if the App supports it.
- Verify icons do not shift layout when labels appear, toolbars collapse, or navigation changes between bottom tabs and side rails.

## What not to copy

- Do not copy Huawei first-party app icons, logos, service marks, app-store badges, device renders, payment marks, or partner marks into another product.
- Do not ship a downloaded Huawei icon package inside a skill, template, or public repo unless the license explicitly allows redistribution.
- Do not claim a screenshot-derived icon style is an official requirement. Classify it as a versioned platform observation.
- Do not replace clear text with obscure icon-only controls in dense utility apps.

## Sources

- HarmonyOS Symbol: https://developer.huawei.com/consumer/cn/doc/design-guides/system-icons-0000001929854962
- HarmonyOS official icon library: https://developer.huawei.com/consumer/cn/design/harmonyos-icon/
- HarmonyOS Symbol library: https://developer.huawei.com/consumer/cn/design/harmonyos-symbol/
- SymbolGlyph ArkUI reference: https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-basic-components-symbolglyph
- SymbolSpan ArkUI reference: https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-basic-components-symbolspan

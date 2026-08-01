# Dark mode adaptation

Use this reference when designing, implementing, or reviewing HarmonyOS dark mode. Dark mode is a parallel visual system, not a color inversion pass.

## Contents

- Dark-mode workflow
- Semantic color tokens
- Surface and material rules
- Text and icon rules
- Component and state rules
- Chart, map, media, and image rules
- Multi-device dark behavior
- ArkUI implementation checklist
- QA matrix
- Sources

## Dark-mode workflow

1. Identify the page archetype and spatial model: immersive content, calm utility, or creation canvas.
2. Define semantic roles first: background, surface, elevated surface, material surface, primary text, secondary text, disabled text, divider, primary action, selection, warning, error, success, information, data series, and overlay scrim.
3. Map each semantic role to light and dark theme values. Do not derive dark values by simple inversion or by applying one opacity to the whole screen.
4. Preserve hierarchy across themes: primary content remains primary, secondary content remains quieter, and destructive/status colors remain unambiguous.
5. Re-check material-backed regions over both bright and dark content.
6. Re-check icons, charts, badges, empty states, disabled controls, focus rings, hover states, and system bars.
7. Verify with real content, large font, long localization, screenshots/media extremes, and at least one wide layout when adaptation is in scope.

## Semantic color tokens

Use token roles like these, matching the target repository's naming style:

| Role | Light behavior | Dark behavior |
| --- | --- | --- |
| `pageBg` | Quiet neutral or content-derived background | Dark neutral that preserves page depth without pure black unless the app is media-first |
| `surface` | Main content cards, panels, list rows | Slightly lighter than page background; avoid glowing cards |
| `surfaceElevated` | Sheets, dialogs, menus, floating panels | Higher luminance or material-backed layer with stable text contrast |
| `surfaceMaterial` | Translucent floating chrome | System material when available; verify blur/filter over content extremes |
| `textPrimary` | Highest readable text contrast | Strong contrast without harsh bloom |
| `textSecondary` | Metadata and secondary labels | Lower emphasis but still readable at small sizes |
| `textDisabled` | Disabled labels | Clearly disabled, not mistaken for secondary enabled text |
| `divider` | Low-emphasis separator | Subtle but visible against both page and surface |
| `accent` | Primary action or selected state | Adjust luminance/saturation for dark surfaces; do not reuse light accent blindly |
| `stateError` | Error and destructive state | Keep distinct from accent and warning |
| `stateWarning` | Risk, attention, recoverable problem | Keep readable on dark surfaces and avoid muddy browns |
| `stateSuccess` | Completion or healthy state | Do not let green disappear on dark charts |
| `dataSeries` | Chart categories | Choose dark-safe palette with enough separation between series |

Prefer semantic tokens over component-specific colors. A token system lets icon, text, chart, and material roles move together.

## Surface and material rules

- Keep the page background calm. Avoid pure black for dense utility pages because it can exaggerate contrast and make cards glow.
- Use elevation through luminance, spacing, material, and shadow restraint. Do not stack many bright panels over a dark background.
- Use system material for floating controls, navigation, sheets, and dialogs when supported. Verify it over dark media, bright media, maps, and scrolling content.
- Avoid placing long-form text, tables, forms, payment amounts, or critical metrics on translucent surfaces.
- In immersive pages, add a scrim or material surface only where controls need stable contrast.
- In calm utility pages, prefer stable opaque surfaces for data and forms; reserve material for overlapping chrome.
- In creation canvases, keep the canvas color comfortable for long sessions and make toolbars visually subordinate.

## Text and icon rules

- Use system typography and semantic foreground tokens, not hard-coded light colors.
- Keep text hierarchy clear by size, weight, spacing, and role. Do not rely only on brightness.
- Icons inherit semantic foreground color by default.
- Selected icons can use accent color or filled style, but the metaphor should not change.
- Disabled icons must remain visibly disabled in both themes.
- Warning/error/success icons need matching text or status labels when the result matters.
- Multi-color official assets must be checked in dark mode; convert to theme-aware assets only when allowed and visually safe.
- Empty-state illustrations should be quiet in dark mode. Avoid high-saturation artwork floating over a dark utility page.

## Component and state rules

| State or component | Dark-mode requirement |
| --- | --- |
| Navigation | Selected destination remains obvious without making the whole rail bright. |
| Toolbar | Icon buttons need hover/focus/pressed states on PC/freeform windows. |
| Cards/list rows | Use stable surface contrast; avoid card borders that disappear on dark background. |
| Buttons | Primary, secondary, destructive, disabled, and loading states must remain distinct. |
| Input fields | Placeholder, typed text, validation, focused border, keyboard overlap, and disabled field all need separate treatment. |
| Sheets/dialogs | Use elevated or material surface with stable contrast and readable scrim. |
| Toasts/banners | Status color and text must remain distinct from page accent. |
| Badges | Badges need enough contrast against icons, thumbnails, and dark surfaces. |
| Skeleton/loading | Use low-emphasis motion or shimmer; avoid bright flashing blocks. |
| Focus ring | Visible on dark surfaces, material, media, and maps. |

## Chart, map, media, and image rules

- Charts: choose data colors for dark backgrounds separately. Check line, bar, grid, axis, label, tooltip, selected point, and empty/no-data states.
- Maps: dark map tiles, route lines, labels, pins, traffic colors, current-location marker, and floating controls need independent contrast checks.
- Media: playback controls need material or scrim over both bright and dark frames. Do not assume a dark video frame.
- Images: image cards may need subtle background, border, or placeholder changes so transparent PNGs and dark photos do not disappear.
- Weather/atmosphere: night visuals can be rich, but text and key metrics must stay stable over motion.
- Commerce/product: product photos should keep natural color; adapt chrome around them instead of tinting the product.

## Multi-device dark behavior

- Phone: protect one-handed controls and bottom navigation readability over dark backgrounds.
- Foldable/tablet: large dark canvases need stronger spacing rhythm and quieter panels to avoid visual emptiness.
- PC/freeform: hover, focus, keyboard traversal, and window resizing must remain visible in dark mode.
- Wearable: use high-contrast text and fewer layers; dark mode often becomes the default posture.
- Smart screen/TV: focus state must be visible from distance.
- Car: use low-distraction contrast and avoid dense dark charts or small dim icons.

## ArkUI implementation checklist

- Inspect existing resource strategy before adding new colors. Prefer the project's resource qualifiers or theme token pattern.
- Store color decisions as semantic roles, not raw values repeated in page code.
- Use system colors and system material where available and appropriate.
- Keep theme switching state near the App shell or design-token layer, not scattered across individual components.
- Ensure custom SVG assets either inherit theme color or have separate light/dark variants.
- Confirm status bar and navigation bar icon colors in both themes.
- Confirm dialogs, sheets, menus, popovers, and keyboard-visible states in both themes.
- For implementation, verify current API names against official docs and the project's target SDK.

## QA matrix

Test these surfaces in both light and dark mode:

- Initial loading, progressive loading, skeletons, and empty state.
- Normal content, long content, large font, and long localization.
- Selected, pressed, focused, hover, disabled, warning, error, success, and offline states.
- Navigation, system back, sheets, dialogs, toasts, menus, and keyboard-visible forms.
- Image/media/map/chart extremes: bright image, dark image, colorful chart, low-data chart, map with route and pins.
- Phone below 600vp and one wide layout at or above 840vp when adaptation is in scope.
- System bars, safe areas, immersive content, and material-backed floating controls.

## Sources

- Dark mode: https://developer.huawei.com/consumer/cn/doc/design-guides/dark-mode-0000001823255497
- Color: https://developer.huawei.com/consumer/cn/doc/design-guides/color-0000001776857164
- System material API: https://developer.huawei.com/consumer/cn/doc/harmonyos-references/arkts-apis-uimaterial

# Adaptive Page Switching

Use this reference when designing or implementing page adaptation across phone, foldable, tablet, landscape, split screen, floating window, and desktop-like windows in a DevEco Studio HarmonyOS App.

The goal is structural adaptation. Do not simply scale a phone page.

## Table of contents

- Baseline decisions
- Breakpoint model
- Device family matrix
- Switching patterns
- Surface recipes
- State continuity
- Implementation notes
- QA matrix
- Sources

## Baseline decisions

Before coding, determine:

- Current project target SDK and available adaptive APIs.
- Target devices: phone, foldable, tablet, PC/freeform window, wearable, smart screen/TV, car, or cross-device collaboration surface.
- Navigation model: bottom tabs, side tabs, side navigation, list-detail, split pane, stack navigation, or editor canvas.
- Breakpoint behavior: what changes below 600vp, from 600vp to below 840vp, and at 840vp or wider.
- Input model: touch, stylus, keyboard, mouse/trackpad, remote control, watch crown/button, steering-wheel control, or voice.
- Safe areas: status bar, navigation area, notch, hinge, keyboard, floating-window drag handle, split-screen bounds, rounded screen corner, remote focus margin, and in-vehicle glance constraints.
- State preservation: selected item, scroll position, form draft, playing state, editing selection, and pending request.
- Content priority: what remains visible on the smallest surface and what becomes a supporting pane on larger surfaces.

## Breakpoint model

Use Huawei's current grid guidance as a baseline:

| Window width | Grid | Typical structure |
| --- | --- | --- |
| `< 600vp` | 4 columns | Phone-first single column, bottom navigation, stack navigation |
| `600vp - < 840vp` | 8 columns | Foldable/tablet compact, list-detail when parent-child context matters |
| `>= 840vp` | 12 columns | Tablet/large window, side tab/navigation, multi-column or split-pane layout |

Rules:

- Use window width and aspect ratio, not only device model.
- In split-screen and freeform windows, the App window size is the real layout size.
- Keep the narrowest layout complete before adding wide-window enhancements.
- Maintain continuity when crossing breakpoints: do not reset selection, scroll, or draft state.
- Treat breakpoint numbers as layout thresholds, not device identities. A tablet in split screen can become a phone-width layout; a foldable inner display can become tablet-like.

## Device family matrix

| Device or window | Primary UI posture | Navigation | Content structure | Input and state rules |
| --- | --- | --- | --- | --- |
| Phone portrait | One-handed, task-first, vertical flow | Bottom tabs or stack navigation | Single column with one visual anchor | Keep frequent actions reachable; protect bottom gesture area and keyboard state |
| Phone landscape | Short viewport, wider reach | Compact top/side controls when useful | Preserve content; compress chrome | Avoid tall headers; keep immersive controls away from media/map subjects |
| Foldable outer screen | Phone-like quick use | Bottom tabs or stack | Single column | Preserve continuity when opening to inner screen |
| Foldable inner screen | Context + detail | Side tabs, list-detail, or two-column dashboard | Two panes or multi-column modules | Keep selected item, draft, scroll, and media playback stable across fold/unfold |
| Tablet portrait | Reading, browsing, creation | Side tab/rail or top tabs depending on app | Two columns when relationships matter | Avoid oversized phone cards; use empty space for context or tools |
| Tablet landscape | Workbench or content shelf | Side navigation, rail, or split shell | Multi-column, split pane, canvas + tools | Add persistent contextual panes only when they improve the main task |
| PC/freeform window | Resizable, pointer-friendly | Side navigation or adaptive shell | Fluid panes with min/max widths | Support hover, focus, keyboard shortcuts, tooltips, and window resizing |
| Split screen | Constrained app window | Same as actual width | Preserve complete narrow layout | Do not assume tablet affordances when width collapses |
| Wearable | Glanceable sequence | Step-by-step, list, or crown-friendly flow | One key item per screen | Large targets, short labels, low cognitive load, explicit confirmation |
| Smart screen/TV | Lean-back, remote focus | Focusable rail or simple menu | Large content regions | Visible focus ring, remote-friendly spacing, no tiny hover-only actions |
| Car/drive mode | Low-distraction glance | Few large destinations | Minimal layers and high contrast | Short text, large targets, voice/steering affordances, avoid dense editing |
| Cross-device handoff | Continue the same task | Match destination device | Preserve object and task state | Restore the selected item, draft, route, playback, or form context |

## Switching patterns

### Bottom tabs to side tabs

Use when:

- The App has simple top-level sections.
- Phone uses bottom tabs.
- Wide windows have enough horizontal space.

Switch:

- `< 840vp`: bottom tabs.
- `>= 840vp`: side tabs or side navigation.

Keep:

- Same section identity and selected state.
- Same primary action semantics.
- Bottom gesture area avoidance on phones.

Avoid:

- Keeping a phone bottom tab stretched across tablet width.
- Moving navigation without improving content layout.

### Stack to list-detail

Use when:

- The page has parent-child hierarchy: settings, messages, notes, files, orders, contacts, dashboards.
- The user benefits from seeing context and detail together.

Switch:

- `< 600vp`: list page and detail page in stack navigation.
- `>= 600vp`: list and detail side by side.
- `>= 840vp`: add a third supporting pane only if it adds real value.

Keep:

- Selected item highlighted.
- Detail state and scroll position.
- System back semantics: on phone back returns from detail to list; on wide windows back follows navigation history without losing the split context.

Avoid:

- Empty detail pane with no useful placeholder.
- Rebuilding both panes for a small selection change.

### Utility page to two-column dashboard

Use when:

- Metrics, charts, actions, or cards compete in a single column.
- Wider windows can improve comparison.

Switch:

- Phone: one dominant summary, then supporting modules.
- Foldable/tablet: summary plus secondary modules in columns.
- Large window: limit max content width and use extra space for context, comparison, or history.

Keep:

- One primary anchor.
- Stable chart labels and data hierarchy.

Avoid:

- Enlarging a single ring chart until it dominates the page.
- Making every metric card the same size and importance.

### Creation canvas adaptation

Use when:

- Notes, drawing, document editing, image editing, or design tools.

Switch:

- Phone: canvas first, compact floating toolbar, sheets for advanced settings.
- Foldable/tablet: persistent side tool rail or property pane if it does not reduce the canvas too much.
- Landscape: move contextual tools to the side when vertical space is limited.

Keep:

- Active tool, selection, undo/redo stack, draft state, and cursor or pen context.

Avoid:

- Permanent top and bottom bars consuming the canvas on small screens.
- Hiding active creation state when switching layout.

### Immersive content adaptation

Use when:

- Weather, gallery, media, camera, map, reading, or gameplay.

Switch:

- Phone: full-bleed content plus floating top/bottom controls.
- Landscape: hide or compress nonessential chrome; keep core controls reachable.
- Tablet/wide: reveal timeline, thumbnails, route detail, or side metadata if it improves the task.

Keep:

- Meaningful content behind floating surfaces.
- Status/navigation readability and safe-area avoidance.

Avoid:

- Centering a narrow phone layout over a full-bleed tablet background.
- Letting floating controls cover the subject of a photo, map, or video.

## Surface recipes

Use these recipes as starting points after choosing the page archetype.

### Navigation surfaces

- Phone: bottom tabs for 3-5 peer destinations; stack navigation for drill-down flows; floating primary action only when it does not fight system gestures.
- Foldable/tablet: switch top-level destinations to a side rail or side navigation at wide widths; keep the active destination visible while details change.
- PC/freeform: add hover, focus, tooltip, keyboard traversal, and resize behavior; keep min/max pane widths explicit.
- Smart screen/TV: every destination and action must be reachable by focus order; visible focus is mandatory.
- Wearable/car: use short step flows and fewer choices per screen. Do not port a tabbed phone shell.

### List/detail surfaces

- Phone: list and detail are separate navigation destinations. Back from detail returns to the list and preserves scroll.
- Foldable/tablet: show list and detail together when the list provides meaningful context. Use a placeholder only if it teaches the next action.
- Wide window: permit resizable or ratio-based panes when the project pattern supports it; keep a stable selected state in the list.
- Compact fallback: collapse secondary panes into sheets or stack routes rather than hiding the workflow.

### Dashboard and data surfaces

- Phone: one lead metric or alert, then supporting summaries in priority order.
- Foldable/tablet: use two columns for comparison, history, or related modules. Do not make every card equal.
- Wide window: add persistent filters, side summaries, or inspector panels only when they reduce navigation.
- Wearable: show the current value, direction, and one next action. Move deep charts to phone/tablet.

### Creation and editor surfaces

- Phone: canvas first; keep toolbars compact and contextual; use sheets for advanced options.
- Foldable/tablet: move tools to side rails or property panes when the canvas remains generous.
- PC/freeform: add pointer precision, hover labels, keyboard shortcuts, selection handles, and persistent inspectors.
- Stylus-first surfaces: preserve pen mode, brush, color, undo stack, and selection across rotation and fold/unfold.

### Media, map, and immersive surfaces

- Phone: content owns the viewport; use material-backed floating controls in safe areas.
- Landscape: compress or hide secondary chrome; keep playback/map/camera controls reachable.
- Tablet/wide: reveal timeline, thumbnails, route details, playlists, weather details, or metadata panels beside the content.
- Car or drive mode: reduce interaction count, increase control size, and keep only driving-relevant actions.

### Forms, search, and input surfaces

- Phone: keyboard should not cover the active field, submit action, validation message, or sheet handle.
- Foldable/tablet: keep form context and preview/result panes visible when useful.
- PC/freeform: support keyboard focus order, Enter/Escape behavior, hover states, and pointer selection.
- Large font: let controls grow vertically; do not clip labels inside fixed-height rows.

## State continuity

Layout changes must preserve user intent:

- Selection: the selected list item, tab, segment, media item, route, device, or note remains selected after resize/fold/rotate.
- Position: scroll position, playback time, map camera, cursor, zoom, and inspector state survive breakpoint changes.
- Drafts: text input, form values, drawings, brush settings, filters, and partially completed flows are not reset.
- Requests: loading and retry state remain attached to the same object; do not re-fetch only because panes move.
- Navigation: phone stack history and wide split context describe the same path, even if their visual structures differ.
- Accessibility: focus returns to the equivalent control or content item after layout changes.

## Adaptive deliverable checklist

For each adaptive design or implementation, specify:

- Device/window targets and the exact breakpoints used.
- Navigation switch rules and what stays selected.
- Pane, column, card, toolbar, sheet, and dialog behavior at each breakpoint.
- Safe-area and keyboard behavior.
- Pointer, keyboard, stylus, remote, and touch assumptions.
- Empty, loading, error, offline, permission, disabled, selected, focused, hover, and pressed states.
- Screenshots or run observations for phone and at least one wide layout when implementation is requested.

## Implementation notes

- Prefer the project's existing responsive mechanism if present.
- Use window size, media query, breakpoint system, or adaptive layout APIs available in the target SDK.
- Keep breakpoint state near the App shell or layout container, not scattered across every small component.
- Make adaptive branches share data state. Layout switching should not re-fetch data or reset interaction state unless the product requires it.
- Keep repeated content lazy and keyed. Do not render hidden tablet panes on a phone if they are expensive and invisible.
- When implementing system bars or immersive layout, combine adaptation with safe-area handling.
- Define width thresholds, pane minimums, and max content widths in tokens or layout constants rather than hard-coding them inside every page.
- Avoid rendering a hidden wide-only pane on narrow surfaces when it contains expensive charts, maps, or media.

## QA matrix

Test at minimum:

- Phone portrait below 600vp.
- Phone landscape when the App supports it.
- Foldable/tablet compact around 600-840vp.
- Tablet or wide window at 840vp or above.
- Split screen and freeform/floating window when supported.
- Dark mode and large font.
- Keyboard visible for forms, chat, search, and editors.
- Pointer hover and focus when the App supports PC/freeform windows.
- Remote-control focus when the App supports smart screen or TV.
- Stylus and handwriting continuity when the App supports creation surfaces.
- System back across both phone-stack and wide split layouts.
- Background return and rotation during an active task.

## Sources

- [Layout basics](https://developer.huawei.com/consumer/cn/doc/design-guides/design-layout-basics-0000001795579413)
- [Responsive app structure](https://developer.huawei.com/consumer/cn/doc/design-guides/design-responsive-layout-structure-0000001748539684)
- [Responsive layout methods](https://developer.huawei.com/consumer/cn/doc/design-guides/design-responsive-layout-method-0000001795698449)
- [Multi-window interaction](https://developer.huawei.com/consumer/cn/doc/design-guides/system-features-multi-window-interaction-0000001795392917)
- [Phone guidance](https://developer.huawei.com/consumer/cn/doc/design-guides/phone-0000001776694632)
- [Wearable guidance](https://developer.huawei.com/consumer/cn/doc/design-guides/wearable-0000002164711032)
- [PC app design](https://developer.huawei.com/consumer/cn/doc/design-guides/app-design-0000002353509845)
- [Car app best practices](https://developer.huawei.com/consumer/cn/doc/design-guides/cars-0000001930233436)
- [Navigation bar](https://developer.huawei.com/consumer/cn/doc/design-guides/navigation-0000001957075737)

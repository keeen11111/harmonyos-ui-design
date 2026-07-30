# Adaptive Page Switching

Use this reference when designing or implementing page adaptation across phone, foldable, tablet, landscape, split screen, floating window, and desktop-like windows in a DevEco Studio HarmonyOS App.

The goal is structural adaptation. Do not simply scale a phone page.

## Baseline decisions

Before coding, determine:

- Current project target SDK and available adaptive APIs.
- Target devices: phone, foldable, tablet, PC window, wearable, or smart screen.
- Navigation model: bottom tabs, side tabs, side navigation, list-detail, split pane, stack navigation, or editor canvas.
- Breakpoint behavior: what changes below 600vp, from 600vp to below 840vp, and at 840vp or wider.
- Safe areas: status bar, navigation area, notch, hinge, keyboard, floating-window drag handle, and split-screen bounds.
- State preservation: selected item, scroll position, form draft, playing state, editing selection, and pending request.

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

## Implementation notes

- Prefer the project's existing responsive mechanism if present.
- Use window size, media query, breakpoint system, or adaptive layout APIs available in the target SDK.
- Keep breakpoint state near the App shell or layout container, not scattered across every small component.
- Make adaptive branches share data state. Layout switching should not re-fetch data or reset interaction state unless the product requires it.
- Keep repeated content lazy and keyed. Do not render hidden tablet panes on a phone if they are expensive and invisible.
- When implementing system bars or immersive layout, combine adaptation with safe-area handling.

## QA matrix

Test at minimum:

- Phone portrait below 600vp.
- Phone landscape when the App supports it.
- Foldable/tablet compact around 600-840vp.
- Tablet or wide window at 840vp or above.
- Split screen and freeform/floating window when supported.
- Dark mode and large font.
- Keyboard visible for forms, chat, search, and editors.
- System back across both phone-stack and wide split layouts.
- Background return and rotation during an active task.

## Sources

- [Layout basics](https://developer.huawei.com/consumer/cn/doc/design-guides/design-layout-basics-0000001795579413)
- [Responsive app structure](https://developer.huawei.com/consumer/cn/doc/design-guides/design-responsive-layout-structure-0000001748539684)
- [Responsive layout methods](https://developer.huawei.com/consumer/cn/doc/design-guides/design-responsive-layout-method-0000001795698449)
- [Multi-window interaction](https://developer.huawei.com/consumer/cn/doc/design-guides/system-features-multi-window-interaction-0000001795392917)
- [Phone guidance](https://developer.huawei.com/consumer/cn/doc/design-guides/phone-0000001776694632)

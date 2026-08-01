# HarmonyOS UI optimization playbook

Use this reference when improving an existing HarmonyOS App UI, turning a rough page into a production-native surface, or applying GitHub UI Skill methods in a HarmonyOS-specific way.

## Contents

- Optimization loop
- UI quality ladder
- App shell optimization
- Visual hierarchy optimization
- Component and state optimization
- Icon and dark-mode optimization
- Multi-device optimization
- ArkUI implementation optimization
- Review checklist
- Output format

## Optimization loop

1. Inspect the App's real context: DevEco project structure, target SDK, entry page, navigation, data source, state management, and current components.
2. Identify the App job and page archetype before changing visuals.
3. Capture the current defects: hierarchy, layout, spacing, surface depth, material use, colors, typography, icons, states, dark mode, adaptation, performance, and accessibility.
4. Choose the smallest redesign that changes the user's perceived quality.
5. Convert visual changes into semantic tokens, component rules, and state rules.
6. Implement with existing ArkUI patterns and official APIs.
7. Verify on the rendered App surface: phone, one wide layout, dark mode, large font, navigation/back, keyboard, and critical states.
8. Report remaining assumptions separately from verified behavior.

## UI quality ladder

Use this ladder to decide how far to optimize:

| Level | Description | Required output |
| --- | --- | --- |
| Functional | The App works but looks generic or uneven | Fix obvious layout, clipping, state, and navigation defects |
| Native | The App follows HarmonyOS structure and controls | Use system components, safe areas, adaptation, Symbol icons, and semantic colors |
| Polished | The App has clear hierarchy and calm density | Establish tokens, spacing rhythm, material map, dark mode, and icon plan |
| Flagship | The App feels first-party-grade while remaining distinct | Refine spatial model, content-led composition, microstates, multi-device behavior, and rendered QA evidence |

Aim for `Flagship` only when the task asks for premium visual quality or complete redesign. For small fixes, climb only as high as needed.

## App shell optimization

- Make the entry page obvious and restore state intentionally.
- Keep top-level navigation stable across themes and breakpoints.
- Preserve system back semantics when switching from phone stack to wide list-detail.
- Use bottom tabs on phones only when destinations are peers. On wide layouts, move to a side rail/navigation when it improves scan and content space.
- Place transient actions in sheets, dialogs, menus, or contextual toolbars according to risk and scope.
- Keep permission, login, offline, and empty-first-use flows visually designed, not bolted on.

## Visual hierarchy optimization

- Give each viewport one visual anchor.
- Use text scale, weight, spacing, and alignment before adding decoration.
- Let content, metrics, maps, media, or creation canvas lead the page.
- Use cards for actual objects or repeated groups. Remove cards that only frame another layout.
- Create depth with one model: stable surfaces, system material, or content immersion.
- Limit accent color to action, selection, data meaning, or status.
- Check long Chinese labels, mixed Chinese/English, and large font before freezing layout.

## Component and state optimization

Every repeated component should define:

- default, selected, pressed, focused, hover, disabled, loading, error, warning, success, and offline states when relevant;
- light and dark theme appearance;
- icon and text relationship;
- touch target and pointer target;
- empty and long-content behavior;
- data skeleton or progressive loading behavior;
- accessibility label and reading order.

Use familiar controls: icons for tools, swatches for colors, segmented controls for modes, toggles for binary settings, sliders/steppers for numeric values, menus for option sets, and text buttons for clear commands.

## Icon and dark-mode optimization

- Read [icon-auto-matching.md](icon-auto-matching.md) for automatic App-level icon pairing.
- Read [official-icon-library.md](official-icon-library.md) before using HarmonyOS Symbol or official icon-library assets.
- Read [dark-mode-adaptation.md](dark-mode-adaptation.md) before claiming dark mode is complete.
- Verify icons in light and dark modes, selected and disabled states, and over material/media/map backgrounds.
- Prefer semantic icon names and resource aliases over raw file names in page logic.
- Do not use official artwork, app icons, or partner marks without permission.

## Multi-device optimization

- Read [adaptive-switching.md](adaptive-switching.md) when layout changes with window size, fold state, or input mode.
- Treat current window width as the real layout input.
- Convert phone-only structures into wide structures through side navigation, list-detail, multi-column dashboards, side tool rails, or contextual panels.
- Preserve selected item, scroll, draft, playback, map camera, and active tool through resize, rotation, split screen, and fold/unfold.
- Add hover, focus, tooltip, keyboard, stylus, remote, or car-safe states only for devices that need them.

## ArkUI implementation optimization

- Prefer existing project components, tokens, resources, and routing patterns.
- Move repeated visual values into tokens or helper components only when reuse or clarity justifies it.
- Keep expensive charts, maps, media, and wide-only panes lazy or conditionally rendered.
- Use stable keys for repeated content.
- Avoid wrappers used only for decoration.
- Confirm system material and Symbol API availability for the target SDK.
- Use DevEco Studio Inspector for clipping, overlap, hidden nodes, redundant wrappers, and component boundaries.

## Review checklist

### Objective defects

- clipped text, icon, card, system bar, keyboard, sheet, or dialog;
- unreadable contrast in light or dark mode;
- missing pressed, selected, focused, disabled, loading, empty, error, offline, or permission state;
- unclear icon semantics or missing accessibility labels;
- phone layout stretched on tablet or wide windows;
- system back or selected state reset across adaptation;
- invented or unsupported ArkUI/system material API;
- material used behind dense critical information;
- hidden expensive pane rendered on narrow layout.

### Polish defects

- no single visual anchor;
- too many equal cards or equal metrics;
- arbitrary radii, shadows, gradients, blur, or borders;
- one-note color palette;
- inconsistent icon stroke/fill/size;
- dark mode feels inverted rather than designed;
- wide layout wastes space without revealing relationships.

## Output format

For UI optimization work, provide:

1. Current defects grouped by severity.
2. Target quality level: Functional, Native, Polished, or Flagship.
3. App shell and navigation changes.
4. Visual hierarchy and token changes.
5. Component/state inventory.
6. Icon matching table and asset source plan.
7. Light/dark theme token behavior.
8. Multi-device adaptation rules.
9. ArkUI implementation notes.
10. Rendered verification evidence and remaining assumptions.

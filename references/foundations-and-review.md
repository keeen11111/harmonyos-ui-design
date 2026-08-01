# Foundations and review

Use this reference for every new page, redesign, screenshot reconstruction, and aesthetic review.

## Contents

- Visual hierarchy
- Layout and spacing
- Surfaces and cards
- Color and typography
- Dark mode adaptation
- Icons, controls, and motion
- Required states
- Review checklist and result format
- Evidence and transfer discipline
- UI optimization playbook

## Evidence and transfer discipline

Separate design knowledge into three layers:

- **Durable foundation**: hierarchy, feedback, continuity, readability, accessibility, state truth, and user control.
- **Versioned platform observation**: current system materials, component appearance, navigation treatment, and patterns observed in first-party apps. Record the device, window, theme, and capture/check date.
- **Project overlay**: brand personality, business emphasis, and house style. Never describe this layer as a HarmonyOS requirement.

For screenshot-led work, use this chain:

1. Name the visible evidence, such as a floating bottom island, uninterrupted map canvas, or four-column utility grid.
2. Infer the job it performs, such as preserving context, shortening reach, or increasing wide-window scan density.
3. State the transfer condition: page archetype, width class, content density, theme, and input.
4. State the exclusion: artwork, exact layout, proprietary icon, promotion copy, and brand-specific decoration are not reusable.
5. Validate the transferred pattern with real content, long text, large font, light/dark extremes, and interaction states.

Treat a repeated observation across multiple first-party apps as stronger evidence than a single screenshot. Treat exact dimensions, opacity, blur, radius, and shadow measured from an image as observations, not platform tokens, until verified in official documentation or the target SDK.

## UI optimization playbook

For existing App improvement, rough-to-polished redesign, or flagship-quality UI work, read [ui-optimization-playbook.md](ui-optimization-playbook.md). Use it to turn review findings into App-shell, token, component-state, icon, dark-mode, multi-device, and rendered-QA changes.

## Visual hierarchy

- Give every viewport one dominant signal: the content, primary metric, or current task.
- Use a clear large title only at page level. Keep panel and card titles compact.
- Separate primary and secondary information with scale, weight, spacing, and semantic color before adding decoration.
- Keep the primary action obvious but proportionate to its frequency and consequence.

## Layout and spacing

- Start from the platform safe area and the repository's existing layout tokens.
- Use a small, consistent spacing set. Prefer repeated rhythm over one-off values.
- Align titles, sections, cards, and lists to a shared content axis.
- Keep fixed controls dimensionally stable so state changes do not shift layout.
- On wide screens, transform the information architecture with columns, relocation, or list-detail rather than stretching everything.

## Surfaces and cards

- Use the page background as the default surface.
- Create a card only for a real grouped object, repeated item, or framed tool.
- Avoid cards inside cards and avoid turning every section into a floating panel.
- Use moderate, consistent radii; reserve larger radii for sheets, major media, or system patterns that require them.
- Use borders, shadows, and material sparingly and with one clear depth model.

## Color

- Use neutral canvases plus semantic accents and content-derived color.
- Use accent color for selection, action, or data meaning, not as a blanket tint.
- Check light and dark modes independently; do not generate dark mode by simple inversion.
- Keep error, warning, success, and informational colors distinct from decorative accents.
- Verify contrast over every material and image-backed surface.

## Dark mode adaptation

For dark-mode design or review, read [dark-mode-adaptation.md](dark-mode-adaptation.md). Treat dark mode as a full theme system: semantic colors, surface depth, material readability, icon foreground, chart/map/media palettes, and component states must be specified separately from light mode.

Check:

- whether each semantic role has light and dark values;
- whether material-backed controls remain readable over bright and dark content;
- whether icons, badges, charts, maps, and empty states remain legible;
- whether selected, pressed, focused, hover, disabled, warning, error, success, and offline states remain distinct;
- whether system bars, sheets, dialogs, keyboard-visible forms, and wide-window layouts work in dark mode.

## Typography

- Prefer HarmonyOS system typography and support font scaling.
- Use weight changes to clarify hierarchy; avoid relying only on color.
- Keep numeric metrics aligned and easy to compare.
- Allow Chinese and long localized strings to wrap without colliding with controls.
- Avoid shrinking text responsively based on viewport width.

## Icons and controls

- Prefer HarmonyOS Symbol or the repository's established icon library. For automatic App-level pairing, read [icon-auto-matching.md](icon-auto-matching.md).
- Use familiar icons for common commands and add accessible labels or tooltips where needed.
- Use swatches for color, segmented controls for modes, toggles for binary settings, sliders/steppers for numeric values, and menus for option sets.
- Keep touch targets large enough even when visual glyphs are compact.
- Make pressed, selected, disabled, focused, and loading states visible without changing geometry.

## Motion

- Use motion to explain continuity, hierarchy, and direct manipulation.
- Keep navigation and state transitions short and interruptible.
- Avoid ambient motion on utility pages.
- Couple Immersive Light response to touch or scroll only when it reinforces depth.
- Respect reduced-motion preferences.

## Required states

For each relevant screen, cover:

- initial loading and progressive loading;
- empty and first-use states;
- offline, permission-denied, and recoverable error states;
- disabled, pressed, selected, focused, and validation states;
- keyboard visible, long content, long localization, and large font;
- dark mode and high-contrast backgrounds;
- phone portrait, landscape when relevant, foldable, and tablet.

## Review checklist

### Experience

- Can the user identify the page purpose and next action in one glance?
- Does the first viewport prioritize the highest-value content?
- Are navigation and back behavior predictable?
- Are destructive or irreversible actions clearly separated?

### Visual quality

- Is there one coherent depth model?
- Is material used to express overlap rather than decorate unrelated containers?
- Are spacing, radii, icon sizes, and alignment consistent?
- Does the palette contain meaningful contrast rather than many shades of one hue?
- Does every text label fit at supported font scales?

### Immersion

- Is the background meaningful content?
- Does content continue beneath system and floating regions without clipping?
- Is the material level appropriate to the surface position and information density?
- Is foreground content readable over all background extremes?
- Are opaque utility surfaces used where transparency would harm comprehension?

### ArkUI delivery

- Are system components and material APIs used where available?
- Are safe areas, keyboard avoidance, and system bars handled intentionally?
- Are lists lazy and repeated components stable?
- Are accessibility labels, touch targets, and state semantics present?
- Has the rendered result been checked on at least one phone and one wider viewport when adaptation is in scope?

## Review result format

Report findings by severity, then propose the smallest redesign that fixes the underlying hierarchy or interaction problem. Distinguish objective issues such as clipping, contrast, and missing states from subjective style preferences.

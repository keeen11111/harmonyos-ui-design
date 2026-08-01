# DevEco Studio UI Optimization

Use this reference when the task is to improve a real HarmonyOS App inside DevEco Studio. These rules are distilled from Huawei HarmonyOS design guidance and ArkUI developer documentation. Confirm API availability against the project's target SDK before writing code.

For broader visual optimization, rough-to-polished redesign, or flagship-quality UI work, also read [ui-optimization-playbook.md](ui-optimization-playbook.md).

## 1. Establish the native baseline

- Start with the system controls for tab navigation, title bars, dialogs, menus, selection, and common feedback. Customize only where product identity or task requirements justify it.
- Treat the App as a complete surface: entry page, navigation hierarchy, system back, permissions, loading, empty, offline, error, keyboard, background return, and window changes.
- Prefer HarmonyOS Sans and system typography. Do not compensate for a weak hierarchy by adding more colors, blur, or oversized cards.
- Use semantic color relationships and tokens. Keep brand, primary content, container, background, and on-color roles distinct so light and dark themes can map predictably.

## 2. Use a measurable layout system

### Units and rhythm

- Use `vp` for geometry and `fp` for text. `fp` responds to the user's system font scale; never force text to remain a fixed visual size.
- Build the layout around an 8vp grid. Use 4vp for small icon alignment when needed.
- Use a consistent spacing scale instead of page-specific values. Useful starting points for phone layouts are 8vp for closely related controls, 12vp between cards, and 16vp for clear group boundaries.
- Keep content away from the screen edge. Huawei's current reference margins are 16vp for phones, 24vp for foldables, 32vp for tablets, and 40vp for PCs. Treat these as starting points and verify against the actual window and safe areas.

### Radius and depth

- Keep the same component type on the same radius. Use hierarchy to decide radius rather than assigning a random radius to every container.
- Huawei's current common radius examples are 4vp for tags and badges, 8vp for images and small controls, 16vp for content containers and cards, 20vp for buttons and menus, and 32vp for sheets and large dialogs. Confirm the target design version before treating these as mandatory tokens.
- Let larger radius communicate a higher-level surface. Do not combine very large radius, heavy shadow, bright border, strong gradient, and thick blur on the same object.

### Window and grid adaptation

- Design mobile-first, then extend the smallest complete experience to wider windows.
- Use the window width and aspect ratio as layout inputs, not the physical device name alone. Account for split screen, floating windows, rotation, font scale, and fold state.
- Use the current Huawei grid guidance as a baseline: below 600vp use 4 columns, 600vp to below 840vp use 8 columns, and 840vp or above use 12 columns. The grid content area should stop growing after its recommended maximum rather than stretching indefinitely.
- At 600vp or wider, consider list-detail or two-column layouts for parent-child tasks such as settings, messages, and file browsing.
- At 840vp or wider, consider moving bottom tabs to a side tab or side navigation. Keep the information architecture stable while changing placement and density.
- Choose an adaptation method per element: stretch flexible content, preserve aspect ratio for media, extend or hide lower-priority actions, wrap equal-priority actions, indent long-form content, move vertical groups to horizontal, repeat media items, or split parent-child content into columns.
- Do not scale every element together. Large windows should reveal more information or relationships, not merely a larger phone screen.

## 3. Use safe areas and system bars intentionally

- In immersive layouts, let meaningful content extend behind system bars, then add avoidance for controls and critical information. Do not place primary actions under the notch, hinge, status bar, navigation area, or floating-window drag handle.
- Treat the status bar as part of the page composition. Keep its background continuous with the content plane and choose readable status-bar icon colors.
- Bottom tabs, bottom toolbars, and floating actions must avoid the navigation area. Scrollable content may pass beneath the bar, but the final content should remain reachable and visible above it.
- In full-screen media, gallery, reading, game, and camera scenarios, system bars may auto-hide after the platform-defined delay. Provide a simple gesture path to reveal them again.
- Test the same page in normal, immersive, split-screen, floating-window, and rotated states. A layout that works only in a full-screen portrait emulator is not complete.

## 4. Apply material without breaking readability

- Use system material for spatial separation: floating controls, navigation, transient controls, sheets, and dialogs. Keep dense utility content on a stable surface.
- Map material thickness to the surface's information density. Thin materials suit floating chrome; thicker materials suit transient or text-heavy surfaces.
- Do not put an opaque `backgroundColor` or `backgroundBlurStyle` above `systemMaterial`; it can hide the material effect. Use a transparent background when the system material must remain visible.
- If using `materialColor`, give it alpha. A fully opaque color can cover the material filter and make the component appear to be a plain fill.
- Expect optical refraction and device capability differences. Check high-, medium-, and low-performance devices or use a stable fallback surface where the content must remain legible.
- Keep material layers shallow. Avoid stacking translucent cards over another translucent card, especially behind long text, forms, tables, payment amounts, or charts.

## 5. Improve typography and color

- Establish hierarchy with size, weight, spacing, and semantic color before adding decoration. Keep the number of text styles small and consistent.
- Support large system fonts and long Chinese, English, and mixed-language strings. Allow wrapping; avoid clipping or shrinking text to preserve a single line.
- For ordinary body text, keep strong contrast. Huawei's dark-mode guidance recommends a higher minimum for primary text on dark surfaces than for large or secondary text. Verify the actual foreground/background pair rather than trusting a color name.
- Keep active, warning, error, success, and informational colors semantically stable in light and dark modes. Do not use color alone to communicate status.
- Design dark mode as a separate hierarchy. Preserve relationships between layers and semantic colors, but adjust luminance and contrast for dark environments rather than inverting every color.
- For complete dark-mode design or review, load [dark-mode-adaptation.md](dark-mode-adaptation.md) and verify icons, charts, maps, media, system bars, sheets, dialogs, and keyboard states in both themes.

## 6. Make motion explain the App

- Use motion to explain hierarchy, continuity, direct manipulation, and state change. Remove ambient motion that does not help the task.
- Use short transitions as a baseline: small changes around 100-150ms, local changes around 150-250ms, and larger page or media transitions around 300-350ms. Adjust after observing the rendered surface.
- Use shared elements, shared containers, or shared movement for parent-child navigation and search/detail flows when they clarify what persisted.
- For drag, fling, pinch, and overscroll, use interruptible, velocity-aware motion so the object follows the user's gesture and inherits its direction naturally.
- Respect reduced-motion and power constraints. A weather or media page can carry atmospheric motion; a settings or finance page usually should not.

## 7. Keep ArkUI rendering efficient

- Measure before optimizing. Reproduce the slow path, capture a trace with DevEco Studio CPU Profiler, inspect ArkTS call stacks, change the smallest bottleneck, then capture the same trace again.
- Use ArkUI Inspector to inspect the component tree, layout properties, state-variable impact, hidden and custom components, component borders, interaction events, and 3D layer order.
- Prefer `Repeat` for new repeated rendering when its capabilities fit the project. Use `LazyForEach` for supported large scrolling containers when its data-source contract is needed.
- Give repeated items stable, unique keys. Unstable or duplicate keys can produce incorrect reused content and inefficient updates.
- Keep list/grid item dimensions predictable. Avoid expensive work in every item build and avoid recreating large subtrees for a small state change.
- Reduce unnecessary nesting and use high-performance layout structures. Do not add wrappers only to create visual decoration.
- Use reusable components for repeated list items when profiling shows creation and destruction are significant. Update reusable state in the reuse callback and reset transient item state deliberately.
- Keep state granular. A small state change should not rebuild an entire screen. Avoid creating many state variables when a narrower state boundary is sufficient.
- Defer off-screen images, data, and expensive effects. Use progressive loading and explicit placeholders so performance work does not produce blank or unstable layouts.

## 8. Verify the rendered App

Use this minimum DevEco Studio verification pass:

1. Run the App on a phone emulator or device and verify launch, initial loading, navigation, system back, scrolling, input, keyboard, and error recovery.
2. Check portrait, landscape when relevant, dark mode, large font, and at least one wider window.
3. For adaptive Apps, check a window below 600vp, between 600vp and 840vp, and at or above 840vp when those modes are in scope.
4. Open ArkUI Inspector and check component boundaries, clipping, overlap, redundant wrappers, hidden off-screen nodes, and the top-level component tree.
5. Capture a CPU Profiler trace for any page with long lists, animated material, image-heavy content, or reported jank.
6. Record objective failures separately from aesthetic preferences. A clipped control, unreadable status-bar icon, broken back path, or missing empty state is a defect; a radius or accent-color preference is a design decision.

## Official sources

- [HarmonyOS design concepts](https://developer.huawei.com/consumer/cn/doc/design-guides/design-concepts-0000001795698445)
- [Color](https://developer.huawei.com/consumer/cn/doc/design-guides/color-0000001776857164)
- [Typography](https://developer.huawei.com/consumer/cn/doc/design-guides/typography-0000002622688363)
- [Font](https://developer.huawei.com/consumer/cn/doc/design-guides/font-0000001828772001)
- [Corner radius](https://developer.huawei.com/consumer/cn/doc/design-guides/corner-radius-parameter-0000002556468705)
- [Spacing](https://developer.huawei.com/consumer/cn/doc/design-guides/interval-parameter-0000002562577161)
- [Layout basics](https://developer.huawei.com/consumer/cn/doc/design-guides/design-layout-basics-0000001795579413)
- [Responsive layout structure](https://developer.huawei.com/consumer/cn/doc/design-guides/design-responsive-layout-structure-0000001748539684)
- [Responsive layout methods](https://developer.huawei.com/consumer/cn/doc/design-guides/design-responsive-layout-method-0000001795698449)
- [Animation principles](https://developer.huawei.com/consumer/cn/doc/design-guides/animation-design-principles-0000001750237392)
- [Animation attributes](https://developer.huawei.com/consumer/cn/doc/design-guides/animation-attributes-0000001797117229)
- [Transition animation](https://developer.huawei.com/consumer/cn/doc/design-guides/transition-animation-0000001750078488)
- [Dark mode](https://developer.huawei.com/consumer/cn/doc/design-guides/dark-mode-0000001823255497)
- [Window immersive](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/immersive-window-feature)
- [System material API](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/arkts-apis-uimaterial)
- [Immersive Light FAQ](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-immersive-light-sense-faq)
- [UI high-performance development](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/ui-performance-overview)
- [ArkUI Inspector](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/ide-arkui-inspector)
- [LazyForEach](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-rendering-control-lazyforeach)

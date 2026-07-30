# Immersive Light and spatial UI

Use this reference for frosted material, floating controls, full-bleed content, sheets, dialogs, media, weather, maps, galleries, and immersive windows.

## Official model

Huawei describes HarmonyOS Immersive Light as a move from a visual effect to a perceptual material system. The material uses optical diffusion, dynamic light transmission, refraction, and interaction response to separate foreground controls from background content while preserving spatial continuity.

The design goal is not merely transparency. It is to:

- remove visual breaks between interface and content;
- express Z-axis separation between content and controls;
- keep foreground information legible;
- release more screen area to meaningful content;
- let interaction influence material response without distracting from the task.

The system exposes user-selectable strong, balanced, and weak intensity preferences. Design against the balanced default, then verify that content remains legible at the other strengths. Do not hard-code a single visual result that defeats user preference mapping.

## Material selection

Use the official positional guidance as the default:

| Surface | Material level | Supporting treatment | Reason |
| --- | --- | --- | --- |
| Floating top region | `ULTRA_THIN` | Gradient blur toward content | Keep the title and actions readable while extending content upward |
| Floating bottom navigation or action region | `THIN` | Subtle gradient color overlay | Preserve content context while separating frequent controls |
| Transient control appearing over arbitrary content | `THICK` | Local contrast treatment | Handle unpredictable backgrounds |
| Half-modal sheet or information-rich dialog | `ULTRA_THICK` | Stronger separation and stable text color | Protect readability for larger, denser surfaces |

HarmonyOS provides five material levels from `Ultra_Thin` through `Ultra_Thick`. Confirm exact enum spelling against the target SDK before implementation.

## Use immersion when

- controls overlap scrolling or full-bleed content;
- the background itself communicates state, such as weather, map, media, camera, or gallery content;
- persistent navigation should preserve awareness of the content beneath it;
- a sheet or floating control needs clear Z-axis ownership without a visually heavy opaque block;
- extending content under system bars materially improves the experience.

## Prefer a calm opaque surface when

- users read long paragraphs, compare numbers, complete forms, or manage settings;
- background imagery does not carry task meaning;
- content contrast changes unpredictably and cannot be bounded;
- nested glass layers would make ownership ambiguous;
- power, rendering cost, or device capability makes continuous effects inappropriate.

In these cases, keep the page neutral and apply Immersive Light only to top navigation, bottom navigation, transient controls, sheets, or dialogs.

## Composition rules

1. Extend one meaningful content plane behind system bars and floating controls.
2. Keep the main content plane visually coherent; do not divide it into many translucent cards.
3. Use material to explain which controls float above the content.
4. Add a restrained edge highlight or color response only where it reinforces depth.
5. Avoid stacking more than two translucent layers in the same region.
6. Test against both high-detail and low-contrast backgrounds.
7. Keep text and icons on a stable semantic color, with an adaptive scrim or thicker material when needed.

## Interaction behavior

- Let the top material become slightly more protective as content scrolls underneath it.
- Keep bottom controls positionally stable; material response may change, geometry should not jump.
- Use short, continuous transitions when a surface changes thickness or elevation.
- Tie light response to direct manipulation sparingly. Feedback should confirm touch, not become ambient spectacle.
- Respect reduced-motion and user material-strength preferences.

## Common failures

- Applying blur to every card and losing the distinction between content and controls.
- Using low-opacity white over busy content without checking text contrast.
- Combining strong gradients, thick shadows, glowing borders, and material on the same surface.
- Treating a wallpaper-like image as immersion even though it has no relation to the task.
- Blurring content that users need to inspect, compare, or edit.
- Reproducing system material with arbitrary opacity values when the platform API is available.

## Verification

- Confirm the content continues visually beneath floating surfaces.
- Confirm foreground text remains readable over the brightest and darkest background areas.
- Confirm navigation and system indicators remain distinct in light and dark modes.
- Confirm sheets and dialogs have enough material thickness for their information density.
- Confirm the visual effect degrades gracefully when blur or advanced material is unavailable.

Source: Huawei, “沉浸光感”, updated 2026-06-12. See [official-sources.md](official-sources.md).

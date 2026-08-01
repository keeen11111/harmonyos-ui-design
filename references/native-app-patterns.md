# Huawei native and first-party app patterns

Use these observations as design evidence, not as templates to copy. Source pages and screenshot locations are listed in [official-sources.md](official-sources.md).

For the detailed 2026 tablet screenshot study covering AppGallery, Health, Notes, commerce, service hub, Video, Clock, Maps, and Music, read [first-party-tablet-patterns.md](first-party-tablet-patterns.md).

## Current pattern synthesis

HarmonyOS first-party interfaces combine two visual modes:

- **Immersive content mode** for galleries, weather, media, maps, camera, and other visually meaningful content.
- **Calm utility mode** for health data, settings, forms, lists, and other high-readability tasks.

The shared qualities are large and clear page titles, restrained chrome, direct actions, moderate corner radii, strong spacing rhythm, compact supporting information, and context-preserving navigation.

## Gallery

The 2026 Immersive Light example shows the gallery grid continuing beneath both the status/title region and bottom navigation. The “after” state replaces opaque bars with floating material surfaces while preserving the photo grid as one uninterrupted content plane.

Extract these rules:

- let photos own the viewport;
- use a thin top material for date, search, and overflow actions;
- use a thin bottom material for persistent tabs;
- avoid wrapping the entire grid in a card;
- preserve clear selected-state color and icon contrast;
- let the material reveal context without making labels compete with photos.

## Weather

Huawei Weather publicly presents seven dynamic weather backgrounds and describes real-time simulation of rain, lightning, snow, moon/meteor, and dust conditions. Detailed information appears with lightweight reveal behavior.

Extract these rules:

- make atmospheric state the main content plane;
- use large, immediate current-condition information;
- organize secondary forecasts by time and priority;
- keep controls minimal and readable over motion;
- use material or scrims around controls, not a stack of unrelated translucent cards;
- reduce motion and effects for accessibility and power constraints.

## Health

Huawei Health uses a light neutral canvas, a bold “Today” title, one dominant activity-ring visualization, compact metric summaries, white content modules, lightweight line or bar charts, quick activity actions, and a stable bottom tab bar.

Extract these rules:

- choose one key metric group as the first visual anchor;
- use color to encode data categories, not to tint the whole interface;
- keep supporting cards quiet and consistent;
- place frequent actions near the top but below the primary summary;
- keep chart decoration light and labels readable;
- use glass only where navigation or controls overlap content; do not make every data card transparent.

## Notes

Huawei Notes emphasizes handwriting, brushes, free-form content, mixed media, audio transcription, and an effectively unbounded creation canvas. Public screenshots frame the note itself as the experience rather than surrounding it with heavy application chrome.

Extract these rules:

- maximize the writing or document canvas;
- keep toolbars contextual and visually subordinate;
- group tools by mode and reveal advanced tools progressively;
- preserve pen/color identity with swatches and familiar icons;
- keep recording, transcription, and AI states explicit;
- use material for floating tool palettes only when it preserves the canvas beneath.

## Wallet and service apps

Huawei Wallet groups payment, transport, keys, credentials, and memberships by user intent. Treat trust, legibility, and fast retrieval as more important than visual spectacle.

Extract these rules:

- lead with the item or action used at the moment of need;
- keep security and status information unambiguous;
- use cards only when they represent real wallet objects or service groups;
- avoid translucent backgrounds behind payment amounts, codes, or identity data;
- use sheets for contained actions and confirmation flows.

## Cross-device behavior

- Phone: prioritize one-handed reach, content continuation, and bottom-accessible frequent actions.
- Foldable/tablet: transform structure through extension, relocation, repetition, or columns; do not simply stretch phone cards.
- Wide detail workflows: use list-detail or side panels to preserve context.
- Wearables and compact surfaces: preserve the task sequence rather than reproducing phone density.

## What not to copy

Do not reproduce Huawei product artwork, proprietary icons, branded illustrations, exact app layouts, or marketing motion. Extract hierarchy, material placement, density, interaction flow, and adaptive behavior, then design a distinct product expression.

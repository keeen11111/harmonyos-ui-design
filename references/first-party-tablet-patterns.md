# HarmonyOS first-party tablet pattern study

Use this reference for screenshot analysis and for designing wide HarmonyOS windows. It records transferable observations from nine user-provided screenshots captured on 2026-08-01. Product identities are inferred from visible UI and may be version-specific. Treat every rule here as observed first-party evidence, not an official requirement or an invitation to clone the screen.

## Contents

- Evidence set
- Shared wide-window grammar
- Page archetypes
- Reusable layout recipes
- Material, typography, and density
- Adaptation and interaction rules
- Anti-copy boundary
- Review questions

## Evidence set

| ID | Inferred surface | Visible structure | Strongest transferable lesson |
| --- | --- | --- | --- |
| S1 | AppGallery Explore | asymmetric editorial mosaic, ranked app list, floating five-tab island | mix large narrative modules with dense utility modules while keeping one shared grid |
| S2 | Huawei Health Today | activity-ring hero, metric strip, four-column service cards, floating tabs | make one metric group dominant and keep secondary health tools quiet and modular |
| S3 | Huawei Notes library | four-column bookshelf, object-like covers, sparse top commands | let content objects create identity; do not wrap the entire collection in cards |
| S4 | Huawei commerce/store | full-width product hero, category rail, three-column product cards | use editorial hero plus commerce grid; whitespace can separate promotional layers better than extra panels |
| S5 | Huawei service hub | full-bleed photographic hero, category pills, shortcut rail, activity cards | transition from immersive hero to calm utility without carrying glass into every section |
| S6 | Huawei Video | dark full-bleed hero, pill filters, five-column poster grid, dark floating tabs | derive chrome contrast from media and reserve high chroma for selection |
| S7 | Clock/Alarm | oversized analog and digital time, centered alarm list, primary add action | a utility page can be spacious when one live object is the task anchor |
| S8 | Maps | uninterrupted map canvas, bottom-left search/navigation island, right tool rail | spatial content must remain continuous; controls become local islands at the edges |
| S9 | Huawei Music | large editorial carousel, pill categories, paired song lists, media mini-player | combine browsing, library actions, and persistent playback without covering the main content path |

## Shared wide-window grammar

### 1. One page, one dominant plane

Choose one of four dominant planes before placing controls:

- **Content plane**: map, hero image, poster wall, album art, or editorial media.
- **Metric plane**: activity rings, current time, health summary, or another live measurement.
- **Object plane**: notebooks, products, apps, or other recognizable items.
- **Task plane**: document/canvas, search, comparison, or focused operation.

Do not give the hero, cards, navigation, and decoration equal visual weight. In S2 the activity rings lead; in S7 the clock leads; in S8 the map leads; in S3 the notebooks lead.

### 2. Continuous canvas plus local islands

The screenshots repeatedly avoid permanent full-width bars over meaningful content. Search, navigation, playback, filters, and map tools appear as bounded pills or floating islands. Use this when the underlying content benefits from remaining visible and spatially continuous.

Use an opaque page surface instead when the background is dense text, critical numbers, forms, or a long utility list. A floating island is a Z-axis control layer, not a universal styling treatment.

### 3. Wide layouts expose more relationships

Use width to reveal simultaneous context:

- S1: editorial mosaic plus ranked list.
- S2: visualization plus metric comparison strip.
- S3: four-column object shelf.
- S4: hero story plus category rail plus product grid.
- S9: paired song columns plus horizontal recommendation rows.

Do not center a narrow phone column inside unused tablet space. Increase relationship visibility, not merely component size.

### 4. Strong outer rhythm, quiet inner rhythm

Section transitions use generous whitespace and clear headings. Inside repeated cards and rows, spacing is compact and predictable. This creates scan speed without making the whole page dense.

Align page title, section headings, grid edges, and content columns to a small number of shared axes. Allow hero artwork to break the grid only deliberately.

### 5. Selection is simpler than content

Selected tabs and pills use one decisive change: accent color, dark/light fill reversal, or stronger foreground contrast. They do not add several simultaneous effects. Keep unselected items visually calm so content remains primary.

## Page archetypes

### Editorial discovery: S1, S4, S5, S9

Use a layered sequence:

1. page identity and search/actions;
2. one high-impact hero or editorial carousel;
3. a compact category or shortcut rail;
4. repeated content sections with clear headings;
5. persistent navigation that does not bisect the primary reading path.

Vary module spans to express editorial priority. Preserve a predictable underlying grid so asymmetry feels intentional. Do not reproduce promotional artwork, product arrangements, copy, or exact card spans.

### Calm data dashboard: S2

- Place the summary visualization and its directly comparable metrics in the same first-view region.
- Let semantic color identify data categories, not card backgrounds.
- Keep tool cards consistent in geometry while varying their illustration and action label.
- Include a customization entry as a real grid item when users can control the dashboard.
- Separate live/sync status from content using a transient status pill rather than a permanent warning block.

### Object library and creation: S3

- Render notebooks or documents as recognizable objects with stable aspect ratios.
- Use shelves, rows, or subtle alignment devices to reinforce collection structure without enclosing every object.
- Keep create, search, view-mode, and overflow actions at the collection level.
- Reserve metadata for the minimum needed to distinguish and resume items.
- On narrower windows, reduce columns while preserving object size and title readability.

### Media wall: S6 and S9

- Let the hero establish the page palette, then transition into a stable browsing surface.
- Use poster/cover aspect ratios consistently within each content family.
- Put episode, date, popularity, or play information on predictable edges.
- Use a persistent mini-player only when playback can continue across navigation; keep its controls complete and its state explicit.
- In dark media layouts, protect secondary text contrast and avoid allowing every poster to compete with the selected navigation state.

### Focused utility: S7

- Give the current live state most of the first viewport.
- Keep repeated settings rows broad, calm, and quickly comparable.
- Place the primary create action near the list/navigation relationship, not arbitrarily in a corner.
- Use generous whitespace only when it clarifies focus; collapse it when window height is constrained.

### Spatial canvas: S8

- Keep the map edge to edge, including behind system regions where safe.
- Group search and top-level navigation into one reachable island.
- Put orientation, layers, and locate controls in a separate edge rail because they act on the canvas rather than navigate the app.
- Avoid large opaque sheets until the user asks for details or a route.
- Reposition islands around fold, split-screen, keyboard, and landscape constraints without shrinking the map into a decorative background.

## Reusable layout recipes

Choose a recipe by task, then adapt it instead of copying a screenshot:

| Recipe | Composition | Best for | Avoid when |
| --- | --- | --- | --- |
| Hero + rail + grid | wide hero, horizontal categories, 3-5 column cards | commerce, services, discovery | the task is primarily data entry or long reading |
| Hero + comparison strip + modules | visual anchor, comparable metrics, quiet card grid | health, finance, device dashboards | metrics cannot be summarized safely |
| Editorial mosaic | mixed-span modules on a stable grid | app discovery, campaigns, curated content | all items have equal importance or frequent reordering |
| Object shelf/grid | fixed-aspect objects with metadata below | notes, books, files, collections | objects lack meaningful visual identity |
| Full-bleed canvas + control islands | continuous spatial/media content with edge controls | maps, gallery, camera, playback | background contrast is unpredictable and cannot be stabilized |
| Focus object + repeated rows | oversized live object, comparable settings list, nearby primary action | clock, device control, focused utility | users need simultaneous multi-pane comparison |

## Material, typography, and density

### Material

- Use material for overlapping navigation, search, playback, and tool islands.
- Change material strength according to background complexity. Media and maps need stronger separation than a neutral utility canvas.
- Keep long lists and critical metrics on stable opaque surfaces.
- Do not infer exact blur, opacity, radius, or shadow values from these compressed screenshots.

### Typography

- Use a large, heavy page title with substantial surrounding air.
- Use compact but firm section headings.
- Keep metadata lighter and smaller, but never so faint that it disappears on the neutral canvas.
- Use tabular or visually aligned numerals for comparable metrics and time.
- Test Chinese wrapping, Latin product names, dates, prices, and large font scale independently.

### Density

- Prefer 3-5 columns for repeated tablet content when minimum readable object size is preserved.
- Combine horizontal browsing with vertical section progression; do not make every axis independently scrollable.
- Increase density by exposing relationships and columns, not by shrinking touch targets or text.
- Preserve generous page and section margins even when card interiors are compact.

## Adaptation and interaction rules

- Convert floating bottom tabs to a side rail or side navigation when bottom width becomes wasteful or conflicts with keyboard/desktop input.
- Preserve selection, scroll position, playback, map camera, and open document state across window changes.
- Collapse 4-5 column grids by minimum item width, not by device labels alone.
- For keyboard and mouse, add hover, focus, shortcuts, tooltips, and predictable tab order without changing the touch hierarchy.
- Keep search behavior consistent when its visual placement changes between title region, hero overlay, and bottom control island.
- Ensure floating islands avoid system bars, gesture areas, fold/hinge regions, IME, and transient sheets.
- Define pressed, selected, focused, disabled, loading, empty, error, offline, permission, and background-return states for every recipe used.

## Anti-copy boundary

Extract hierarchy, proportion, density, material placement, navigation semantics, and adaptive behavior. Do not copy:

- Huawei or partner logos, proprietary symbols, artwork, posters, photographs, product renders, or illustrations;
- exact promotional copy, prices, category names, content order, or branded color combinations;
- exact card geometry or a complete screen composition recognizable as a specific first-party app;
- a screenshot's apparent dimensions as if they were official design tokens.

Build a distinct product identity and verify current official guidance before claiming platform compliance.

## Review questions

- What owns the viewport: content, metric, object, or task?
- Which surfaces truly overlap content and therefore justify material?
- What new relationship becomes visible at tablet width?
- Does the wide layout still work in split screen and at large font scale?
- Are navigation, content filters, canvas tools, and transient status visually distinct?
- Is selection recognizable using more than color alone where accessibility requires it?
- Can the design survive real long titles, empty data, failed images, loading, and offline content?
- Which details came from screenshot evidence, which from official guidance, and which are project choices?

## Method provenance

The evidence discipline and review structure were independently synthesized after consulting these public MIT-licensed community Skills on 2026-08-01:

- [dososo/HarmonyOS-Design](https://github.com/dososo/HarmonyOS-Design): durable principles versus versioned platform language, evidence levels, and wide-window review discipline.
- [CoreyLyn/harmonyos-skills](https://github.com/CoreyLyn/harmonyos-skills): separation of HarmonyOS development and review concerns.
- [EarFrog/harmonyos-arkts-skill](https://github.com/EarFrog/harmonyos-arkts-skill): progressive reference routing for ArkUI topics.
- [DengShiyingA/harmonyos-ai-skill](https://github.com/DengShiyingA/harmonyos-ai-skill): broad HarmonyOS NEXT implementation coverage and version awareness.

No prose, branded assets, or exact layouts from those repositories are bundled here. Recheck their current licenses and contents before redistributing derived material.

# Automatic icon matching

Use this reference when a HarmonyOS App needs icons paired automatically from its product type, navigation, commands, object model, and states.

Do not match icons by surface appearance alone. Match icons by user intent and semantic role first, then choose the closest HarmonyOS Symbol or official icon-library asset.

## Contents

- Matching workflow
- Icon inventory template
- Navigation destination pairs
- Command pairs
- Object and data pairs
- State pairs
- App archetype starter sets
- Conflict rules
- Output format
- Sources

## Matching workflow

1. Extract the App archetype: media, map, commerce, health, notes/editor, finance, service hub, social/chat, files, settings, dashboard, device control, travel, learning, or utility.
2. Extract top-level destinations, subpages, primary commands, repeated object types, and status states from the App spec or existing code.
3. Normalize each need into a semantic icon name. Use verbs for commands (`search`, `add`, `share`) and nouns for destinations or objects (`home`, `map`, `order`, `device`).
4. Prefer HarmonyOS Symbol for standard navigation, toolbar commands, status, and inline symbols.
5. Use the official icon library for generic pictograms that are not available as system symbols, if the project is allowed to store the downloaded asset.
6. Use project-owned icons for brand, service identity, custom feature names, domain-specific taxonomies, and user-facing product metaphors.
7. Decide states at the same time: default, selected, pressed, focused, disabled, loading, warning/error, and dark mode.
8. Output an icon matching table before implementation. Missing official matches are acceptable if they are marked as `custom required` or `official asset pending`.

## Icon inventory template

Use this table in design specs and implementation handoffs:

| UI location | Semantic name | User meaning | Preferred source | Fallback | States | Accessibility label |
| --- | --- | --- | --- | --- | --- | --- |
| Bottom tab | `home` | Return to main overview | HarmonyOS Symbol | Official icon library | default, selected, focused | Home |
| Toolbar | `search` | Search current content | HarmonyOS Symbol | none | default, pressed, focused, disabled | Search |
| Card status | `offline` | Device or network unavailable | HarmonyOS Symbol | custom status glyph | default, warning, dark | Offline |

## Navigation destination pairs

Use these as semantic starting points. Confirm the final symbol name in the project's target SDK or official library.

| Destination | Semantic icon name | Notes |
| --- | --- | --- |
| Home/overview | `home` | Use for the App's default overview, not every first tab by habit. |
| Discover/explore | `discover` or `compass` | Use when browsing unknown content; avoid for plain category lists. |
| Search | `search` | Can be a destination or toolbar action; keep one meaning per surface. |
| Messages/chat | `message` or `chat` | Add unread badge as state, not a separate metaphor. |
| Notifications | `notification` or `bell` | Use with count badge and quiet disabled state. |
| Profile/account | `person` or `account` | Do not use a brand avatar as a generic account icon. |
| Settings | `settings` | Keep common system metaphor. |
| Files/library | `folder` or `library` | Use `library` for collected media/content; `folder` for file hierarchy. |
| Favorites/collection | `favorite` or `heart` | Filled state means selected/saved. |
| Map/location | `map`, `location`, or `navigation` | Use `map` for surface; `location` for point; `navigation` for route guidance. |
| Cart/orders | `cart`, `bag`, or `order` | Cart is pre-purchase; order is post-purchase. |
| Wallet/payment | `wallet`, `card`, or `payment` | Avoid copying payment-brand marks. |
| Health/activity | `activity`, `heart`, or `dataTrend` | Use category color for data series, not a full-page tint. |
| Devices | `device`, `watch`, `headphones`, or `screen` | Use device-specific icons only when the device type matters. |
| Music/audio | `music`, `play`, or `playlist` | Destination uses `music`; action uses `play`. |
| Video | `video` or `playCircle` | Destination and playback command should remain distinct. |
| Notes/editor | `note`, `edit`, or `brush` | Use `note` for destination, `edit`/`brush` for action/tool. |
| Service hub | `grid`, `service`, or `apps` | Use when the destination is a collection of services. |

## Command pairs

| Command | Semantic icon name | Source priority | Pairing rule |
| --- | --- | --- | --- |
| Back | `back` | Symbol | Keep platform direction and system back behavior. |
| Close | `close` | Symbol | Use for dismissing a modal/sheet, not returning in navigation history. |
| Add/create | `add` or `plus` | Symbol | Use with label for domain-specific creation when ambiguity is possible. |
| Edit | `edit` | Symbol | Use `brush` or `pen` only for creation tools. |
| Delete/remove | `delete` or `trash` | Symbol | Pair with destructive color and confirmation when risk is high. |
| Search | `search` | Symbol | Same icon across destination and toolbar; state differs by location. |
| Filter | `filter` | Symbol or official asset | Add active-state dot/badge when filters are applied. |
| Sort | `sort` | Symbol or official asset | Do not combine filter and sort into one icon unless the product uses a shared menu. |
| Share | `share` | Symbol | Use native share behavior where possible. |
| More | `more` or `overflow` | Symbol | Use for secondary commands only. |
| Download/upload | `download` or `upload` | Symbol | Include progress and error state. |
| Refresh/sync | `refresh` or `sync` | Symbol | Use `sync` for account/cloud state; `refresh` for reload. |
| Play/pause | `play` or `pause` | Symbol | Keep playback controls consistent across media cards and player. |
| Record | `record` or `mic` | Symbol | Show active recording state clearly. |
| Scan | `scan` or `camera` | Symbol or official asset | Use `camera` when opening camera; `scan` when interpreting a code/object. |
| Route/start navigation | `route` or `navigation` | Symbol or official asset | Keep location permission and GPS state visible. |

## Object and data pairs

| Object or data | Semantic icon name | Notes |
| --- | --- | --- |
| Chart/trend | `trend`, `chart`, or `data` | Use for analytics summaries; charts themselves need labels, not only icons. |
| Calendar/date | `calendar` | Pair with date text. |
| Time/alarm | `clock` or `alarm` | Use `alarm` for scheduled alert; `clock` for time display. |
| Document | `document` or `fileText` | Use file-type icons only when file type matters. |
| Image/photo | `image` or `photo` | Avoid using photo icon for generic media if video/audio are mixed. |
| Location/place | `pin` or `location` | Use `pin` for saved place; `location` for current location. |
| Device online | `device` with status mark | State mark should be separate from the base device icon. |
| Security/privacy | `lock`, `shield`, or `privacy` | Use `lock` for access, `shield` for protection, `privacy` for data handling. |
| AI/assistant | `spark`, `assistant`, or custom | Prefer project-owned icon if the assistant is product identity. |
| Membership/vip | `badge`, `crown`, or custom | Avoid symbols that imply paid status unless product semantics match. |

## State pairs

| State | Icon treatment |
| --- | --- |
| Selected | Filled or stronger semantic color; keep same metaphor as default. |
| Pressed | Same icon, state layer or component feedback; do not swap glyph. |
| Disabled | Lower emphasis using disabled token; keep accessible explanation for important controls. |
| Loading | Use progress indicator near the action; avoid replacing the icon if it removes context. |
| Error | Add semantic error color and text; icon alone is not enough. |
| Warning | Use warning token and short label for recoverable issues. |
| Success | Use check/completed only after the action finishes. |
| Offline | Use offline/network state icon near affected content, not only in a global banner. |
| Permission denied | Use lock/location/camera/mic semantic icon plus recovery action. |
| Empty | Use a quiet illustrative icon only if it explains the missing content or first action. |

## App archetype starter sets

Use these starter sets, then refine from actual features:

| App archetype | Top destinations | Frequent commands | State icons |
| --- | --- | --- | --- |
| Map/travel | `map`, `search`, `favorite`, `profile` | `location`, `route`, `navigation`, `filter`, `share` | `offline`, `gpsWeak`, `permissionDenied`, `trafficWarning` |
| Health/fitness | `home`, `activity`, `chart`, `device`, `profile` | `add`, `sync`, `calendar`, `share`, `settings` | `goalComplete`, `warning`, `deviceOffline`, `lowBattery` |
| Notes/editor | `note`, `folder`, `search`, `profile` | `add`, `edit`, `brush`, `mic`, `image`, `undo`, `redo` | `syncing`, `offline`, `locked`, `conflict` |
| Commerce | `home`, `category`, `cart`, `order`, `profile` | `search`, `filter`, `favorite`, `share`, `scan` | `discount`, `soldOut`, `delivery`, `refund` |
| Media/music | `home`, `library`, `playlist`, `search`, `profile` | `play`, `pause`, `next`, `favorite`, `download`, `cast` | `playing`, `downloaded`, `offline`, `explicit` |
| Video | `home`, `category`, `watchHistory`, `profile` | `play`, `pause`, `fullscreen`, `favorite`, `download`, `cast` | `new`, `vip`, `offline`, `loading` |
| Service hub | `home`, `apps`, `message`, `profile` | `search`, `scan`, `add`, `share`, `settings` | `unread`, `available`, `maintenance`, `permission` |
| Smart home/device | `home`, `room`, `device`, `automation`, `profile` | `power`, `add`, `schedule`, `settings`, `sync` | `online`, `offline`, `lowBattery`, `alert` |
| Finance | `home`, `chart`, `transaction`, `card`, `profile` | `search`, `filter`, `transfer`, `scan`, `download` | `risk`, `success`, `pending`, `failed` |

## Conflict rules

- If two destinations want the same icon, rename the semantic roles before choosing assets. For example, use `library` for saved media and `folder` for file storage.
- If one icon could mean both action and destination, reserve the action meaning for the toolbar and choose a destination noun for navigation.
- If an icon is unfamiliar, keep a text label visible or provide a tooltip on pointer surfaces.
- If the official library has a beautiful icon with weak semantics, do not use it. Clarity beats visual match.
- If no official icon fits, create a custom project icon and record the style constraints.
- If an icon has brand, partner, payment, or certification meaning, use only licensed assets.

## Output format

For every App design, output:

1. An icon inventory table using the template above.
2. A source summary: Symbol, official icon-library asset, existing project asset, or custom required.
3. State mapping for selected, pressed, focused, disabled, loading/error, and dark mode.
4. Implementation notes: resource names, SDK assumptions, accessibility labels, and fallback icons.
5. A licensing note for every non-Symbol asset.

## Sources

- HarmonyOS Symbol: https://developer.huawei.com/consumer/cn/doc/design-guides/system-icons-0000001929854962
- HarmonyOS official icon library: https://developer.huawei.com/consumer/cn/design/harmonyos-icon/
- HarmonyOS Symbol library: https://developer.huawei.com/consumer/cn/design/harmonyos-symbol/

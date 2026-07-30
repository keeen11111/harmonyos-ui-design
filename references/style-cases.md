# HarmonyOS UI Style Cases

Use this reference when the user wants to choose a visual direction, compare examples, or reference different App categories. These are pattern extractions, not cloning templates. Do not copy proprietary logos, icons, screenshots, exact layouts, or branded artwork.

## How to use

1. Ask for the App category, primary task, target device, and desired emotional tone.
2. Select one primary case and at most one secondary case.
3. Use Huawei first-party Apps for HarmonyOS-native material, spacing, navigation, and device behavior.
4. Use mainstream Apps for task patterns such as feed density, composer persistence, quick capture, or comparison.
5. Convert the references into a distinct direction: hierarchy, surfaces, color roles, motion, and responsive behavior.
6. State which brand-specific details were deliberately excluded.

## Case A: Immersive natural

**Use for:** weather, maps, gallery, camera, reading, music, video, and other content whose background communicates state.

**References:**

- Huawei Weather: [official product page](https://consumer.huawei.com/cn/mobileservices/weather/)
- HarmonyOS Immersive Light sample: [Spatialization](https://gitcode.com/HarmonyOS_Samples/Spatialization)
- Huawei Gallery architecture example: [HarmonyOS Gallery case PDF](https://www.harmonyos.com/resource/ppt/activity/sub-forum3/2021HDC-HarmonyOS-3-9.pdf)

**Extract:**

- Let meaningful content own the viewport and continue beneath system bars or floating controls.
- Make the current state the first visual anchor: weather, selected photo, playing media, route, or reading position.
- Use a light floating top region for context and a stable floating bottom region for frequent actions.
- Use system material to express Z-axis separation, not to turn every content block into a glass card.
- Let atmosphere respond to content state, but reduce motion when it does not help the task.

**Avoid:** glass behind long text, multiple translucent layers, unrelated gradient decoration, and background motion that competes with controls.

**Prompt seed:**

```text
Use the Immersive Natural case to design a HarmonyOS weather App home page in DevEco Studio. Keep the weather state as the main content plane and use system material only for floating controls.
```

## Case B: Calm data

**Use for:** health, fitness, finance dashboards, analytics, productivity overviews, and operational status pages.

**References:**

- Huawei Health: [official product page](https://consumer.huawei.com/cn/mobileservices/health/)
- Keep: [official product page](https://keep.com/)

**Extract:**

- Choose one primary metric group or current task as the first anchor.
- Use a neutral, stable canvas; let color encode data categories and state.
- Group related metrics into quiet modules with consistent internal spacing.
- Put frequent actions near the primary summary without competing with it.
- Use charts to answer a question; label the comparison and time range.
- Keep glass for navigation, transient controls, sheets, or dialogs that overlap data.

**Avoid:** transparent surfaces behind critical numbers, too many equally prominent charts, and gradients used as data legends.

**Prompt seed:**

```text
Use the Calm Data case to redesign a HarmonyOS health dashboard. Keep one primary metric group, make chart comparisons readable, and use material only for floating navigation and dialogs.
```

## Case C: Focused creation

**Use for:** notes, handwriting, drawing, diagramming, photo editing, document editors, and AI-assisted creation.

**References:**

- Huawei Notes: [official product page](https://consumer.huawei.com/cn/mobileservices/notes/)
- Notion: [official product page](https://www.notion.com/personal)
- Google Keep: [official App Store page](https://apps.apple.com/us/app/google-keep-notes-and-lists/id1029207872)

**Extract:**

- Give the document, canvas, or content the largest uninterrupted area.
- Keep primary tools reachable and contextual; reveal advanced tools progressively.
- Use symbols, swatches, segmented modes, and compact tool groups.
- Keep creation identity visible: pen, color, selection, recording, transcription, or AI status.
- Use floating material for palettes and toolbars only when the canvas remains legible underneath.
- Support save, restore, undo, redo, selection, keyboard, and interrupted-session states.

**Avoid:** permanent chrome consuming the canvas, hidden active-tool state, excessive modal steps, and card-heavy dashboard layouts for editors.

**Prompt seed:**

```text
Use the Focused Creation case to design a HarmonyOS Notes editor with handwriting, recording, and AI summary. Keep the canvas primary and make the floating tool palette adaptive on tablet.
```

## Case D: Trustworthy utility

**Use for:** wallet, payment, transport cards, identity, keys, credentials, privacy, account, and confirmation flows.

**References:**

- Huawei Wallet: [official product page](https://consumer.huawei.com/cn/mobileservices/wallet/)
- Huawei Pay bank card flow: [official page](https://consumer.huawei.com/cn/mobileservices/wallet/huawei-pay/bankcard/)
- Huawei Card: [official page](https://consumer.huawei.com/cn/mobileservices/wallet/card/)

**Extract:**

- Lead with the item or action needed now: card, code, balance, pass, key, or confirmation.
- Keep amounts, status, identity, expiry, and security information unambiguous.
- Use real cards for real wallet objects; do not turn every grouping into a decorative card.
- Use sheets and dialogs for contained actions, confirmation, permission, and recovery.
- Place the primary action where it is reachable and separate irreversible actions.
- Preserve continuity when authentication or a system payment surface interrupts the App.

**Avoid:** translucency behind payment amounts or QR codes, low contrast over card artwork, decorative animation before security actions, and hidden risk information.

**Prompt seed:**

```text
Use the Trustworthy Utility case to design a HarmonyOS transport-card App. Prioritize fast retrieval, readable status, secure confirmation, offline behavior, and stable payment surfaces.
```

## Case E: Content community

**Use for:** social feeds, interest communities, articles, discovery, reviews, inspiration, and media-heavy user-generated content.

**References:**

- Xiaohongshu: [official Google Play listing](https://play.google.com/store/apps/details?hl=zh&id=com.xingin.xhs)
- WeChat: [official App Store listing](https://apps.apple.com/cn/app/%E5%BE%AE%E4%BF%A1/id414478124)
- Huawei services catalogue: [official Huawei services page](https://consumer.huawei.com/cn/mobileservices/)

**Extract:**

- Make the feed scannable through image hierarchy, title length, metadata, and predictable rhythm.
- Keep refresh, search, publish, save, share, comment, and follow actions discoverable.
- Preserve reading or scroll position when navigating to detail and returning.
- Treat image-heavy cards as content objects, not decorative glass containers.
- Use bottom navigation for frequent mode changes on phones; adapt to side navigation or split layouts on larger windows.
- Support skeleton loading, partial media load, offline cache, empty feeds, moderation, and error states.

**Avoid:** copying another platform's exact card layout, hiding actions behind unfamiliar gestures, infinite motion, and making every post equally loud.

**Prompt seed:**

```text
Use the Content Community case to design a HarmonyOS interest-feed App. Keep the feed scannable, preserve reading position, adapt navigation on tablet, and define loading, empty, offline, and publish states.
```

## Case F: Conversation and service

**Use for:** chat, AI assistants, customer service, collaboration, messaging, and task-oriented conversational flows.

**References:**

- WeChat: [official App Store listing](https://apps.apple.com/cn/app/%E5%BE%AE%E4%BF%A1/id414478124)
- Notion collaboration and workspace: [official product page](https://www.notion.com/)

**Extract:**

- Make message ownership clear through alignment, grouping, identity cues, and status.
- Keep the composer persistent and reachable while messages scroll.
- Treat streaming, typing, sending, failed send, retry, attachment, permission, and offline states as first-class UI.
- Keep AI or tool actions contextual; do not turn every response into a decorative card.
- Preserve draft text and scroll position across backgrounding and attachment flows.
- On large windows, consider a conversation list plus detail pane.

**Avoid:** ambiguous sender ownership, composer movement with the keyboard, streaming that jumps the page, and glass behind dense message history.

**Prompt seed:**

```text
Use the Conversation and Service case to design a HarmonyOS AI assistant page. Keep the composer stable above the keyboard, define streaming and failed-send states, and use a two-pane layout on tablet.
```

## Case G: Multi-device efficiency

**Use for:** tablets, foldables, desktop windows, document management, settings, mail, calendar, and multi-task workflows.

**References:**

- HarmonyOS design portal: [official design guidance](https://developer.huawei.com/consumer/cn/design/)
- Huawei Notes: [official product page](https://consumer.huawei.com/cn/mobileservices/notes/)
- Huawei Health: [official product page](https://consumer.huawei.com/cn/mobileservices/health/)

**Extract:**

- Treat window width and aspect ratio as layout inputs.
- Keep the information architecture recognizable while relocating navigation and exposing more context.
- At wider windows, use side tabs, side navigation, list-detail, split panes, or repeated content rather than stretching phone cards.
- Keep a selected item and its detail visible together when comparison or editing benefits from context.
- Design for freeform windows, split screen, rotation, keyboard, mouse, and touch.
- Keep the narrowest window complete before adding wide-window enhancements.

**Avoid:** a phone page centered inside a huge empty tablet canvas, a bottom tab bar wasting desktop width, oversized dialogs, and losing selection during window changes.

**Prompt seed:**

```text
Use the Multi-device Efficiency case to redesign this HarmonyOS App for phone, foldable, and tablet. Keep the phone task complete, then add list-detail and side navigation at wider breakpoints.
```

## Reference selection output

When presenting a style recommendation, report:

1. Primary style case and why it matches the App's task.
2. Secondary reference, if needed, and which interaction pattern it contributes.
3. HarmonyOS rules preserved: safe areas, system navigation, material, typography, and responsive behavior.
4. Extracted principles: hierarchy, surfaces, color, spacing, motion, and state behavior.
5. Brand-specific details deliberately excluded.
6. Suggested next artifact: design spec, `.ets` page, component recipe, or DevEco Studio review.

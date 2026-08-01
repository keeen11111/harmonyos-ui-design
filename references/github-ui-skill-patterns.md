# GitHub UI Skill patterns adapted for HarmonyOS

Use this reference when extending Best from public UI/design Skill methods or when the user asks to borrow ideas from GitHub UI optimization Skills.

This file records methods to reuse, not text to copy. Keep HarmonyOS official guidance, ArkUI constraints, and first-party app evidence higher priority than generic web UI advice.

## Sources reviewed

| Source | Reusable pattern | HarmonyOS adaptation |
| --- | --- | --- |
| `Ilm-Alan/frontend-design` | Design anchors, visual quality bar, anti-generic UI guidance, tokenized visual direction | Convert anchors into App purpose, page archetype, spatial model, semantic tokens, icon plan, and native ArkUI surface rules |
| `garrytan/gstack/design-review` | Review-first workflow, concrete UI findings, visual hierarchy and implementation feedback | Use severity-first HarmonyOS UI review with safe areas, system back, lifecycle states, ArkUI APIs, dark mode, and multi-device checks |
| Public design-skill catalogs such as `bergside/awesome-design-skills` | Split large design knowledge into focused Skills/references; route by task type | Keep `SKILL.md` as a routing surface and move detailed HarmonyOS material, icon, dark-mode, adaptation, benchmarking, and QA rules into references |
| UI/visual QA Skill patterns observed across Codex/GitHub examples | Rendered-surface validation, screenshot evidence, accessibility and state gates | Require DevEco Studio/emulator/device observation for native App work; use screenshots as evidence but not as completion by themselves |

## Patterns to reuse

### Design anchor before styling

Before choosing color, radius, blur, or icon style, define:

- App purpose and user job;
- primary surface and entry point;
- one viewport anchor: content, metric, object, or task;
- page archetype;
- navigation model;
- device/window targets;
- light/dark theme posture.

### Token-driven implementation

Translate visual decisions into reusable roles:

- color roles: background, surface, material, text, accent, state, data series;
- spacing roles: page margin, group gap, item gap, control gap;
- radius roles: badge, card, sheet, media, control;
- typography roles: page title, section title, body, metadata, metric;
- icon roles: destination, command, object, status;
- motion roles: navigation, local feedback, direct manipulation.

Do not leave UI optimization as a screenshot-only instruction. Every visual improvement should become a token, component rule, or state rule when implementing.

### Anti-generic UI pass

Run this pass after the first design or implementation:

- Remove decorative cards that do not represent an object, repeated item, or tool.
- Remove arbitrary gradients, excessive blur, excessive shadows, and one-note palettes.
- Replace placeholder marketing copy with real product content or realistic data states.
- Replace repeated generic icons with semantic icon matching.
- Check that every screen has one leading visual signal.
- Check that empty, loading, error, permission, offline, selected, pressed, focused, disabled, and dark-mode states exist where relevant.
- Check that wide layouts reveal relationships instead of stretching phone cards.

### Review output discipline

For UI review, lead with objective defects:

- clipping, overlap, unreadable contrast, broken safe areas;
- missing system back or navigation state;
- unsupported or invented ArkUI/material APIs;
- dark-mode or large-font failures;
- missing loading/error/permission/offline states;
- icons with unclear meaning or inaccessible labels;
- poor tablet/foldable/freeform adaptation.

Then provide the smallest redesign or implementation change that fixes the underlying problem.

## What not to reuse

- Do not import web-specific hero-section, landing-page, CSS, or browser-only patterns into a native HarmonyOS App unless the user asks for a HarmonyOS-style web mockup.
- Do not copy another Skill's prose, prompts, or examples. Re-express the transferable method in HarmonyOS terms.
- Do not let generic "beautiful UI" guidance outrank platform APIs, App behavior, accessibility, safe areas, performance, or rendered native verification.
- Do not treat GitHub repos as official HarmonyOS sources. Classify them as process inspiration.

## Public source links

- `Ilm-Alan/frontend-design`: https://github.com/Ilm-Alan/frontend-design
- `garrytan/gstack` design review Skill: https://github.com/garrytan/gstack/blob/main/design-review/SKILL.md
- `bergside/awesome-design-skills`: https://github.com/bergside/awesome-design-skills

# HarmonyOS UI Best

`harmonyos-ui-best` is a Codex Skill for designing, reviewing, and implementing premium native HarmonyOS App UI with ArkUI. It focuses on first-party-grade visual polish without losing the practical details that make a real HarmonyOS App feel correct: navigation, lifecycle states, safe areas, adaptive layout, dark mode, icon systems, and rendered-surface verification.

It is built for DevEco Studio projects, `.ets` pages/components, HarmonyOS visual language, Immersive Light, system material, multi-device adaptation, screenshot-to-App analysis, and UI optimization work.

## What It Does

- Designs native HarmonyOS App screens from product goals, page archetypes, and real user tasks.
- Turns rough UI into a polished HarmonyOS surface with hierarchy, spacing, material, typography, icon, motion, and state rules.
- Learns from Huawei first-party App screenshots without copying brand assets, proprietary icons, exact layouts, or marketing artwork.
- Plans phone, foldable, tablet, landscape, split-screen, PC/freeform, wearable, smart screen, and car-oriented adaptation.
- Automatically matches icons from App purpose, navigation, commands, object types, and states.
- Separates `HarmonyOS Symbol`, Huawei official icon-library assets, existing project assets, and custom project icons.
- Designs dark mode as a real theme system instead of simple color inversion.
- Produces implementation notes for ArkUI, DevEco Studio, system material, safe areas, accessibility, and production states.

## Best For

- HarmonyOS App UI/UX design
- DevEco Studio ArkUI page implementation
- Existing HarmonyOS UI redesign
- Screenshot-to-native-App translation
- Immersive Light and floating material surfaces
- Tablet and wide-window layouts
- Dark-mode adaptation
- Official icon-library and Symbol planning
- UI review and optimization

Use it when you want the result to feel native, calm, spatial, content-led, and production-ready.

## Installation

Clone this repository into your Codex skills directory using the Skill folder name `harmonyos-ui-best`.

Windows PowerShell:

```powershell
git clone https://github.com/keeen11111/harmonyos-ui-design.git "$env:USERPROFILE\.codex\skills\harmonyos-ui-best"
```

macOS/Linux:

```bash
git clone https://github.com/keeen11111/harmonyos-ui-design.git "${CODEX_HOME:-$HOME/.codex}/skills/harmonyos-ui-best"
```

The repository name can stay `harmonyos-ui-design` on GitHub, but the local Skill folder and `SKILL.md` frontmatter use:

```yaml
name: harmonyos-ui-best
```

## Usage

Invoke the Skill in Codex:

```text
Use $harmonyos-ui-best to redesign this HarmonyOS App home page for phone, foldable, tablet, and dark mode.
```

Example prompts:

```text
Use $harmonyos-ui-best to turn this rough ArkUI page into a polished HarmonyOS native interface.
```

```text
Use $harmonyos-ui-best to analyze these Huawei first-party App screenshots and transfer the UI principles into my App.
```

```text
Use $harmonyos-ui-best to generate an icon matching plan and dark-mode token plan for this HarmonyOS App.
```

## Skill Structure

The main routing logic lives in:

- `SKILL.md`

Detailed guidance is split into references so Codex loads only what the task needs:

- `references/adaptive-switching.md`: phone, foldable, tablet, PC/freeform, wearable, TV, car, and split-window adaptation.
- `references/dark-mode-adaptation.md`: semantic color tokens, material, icons, charts, maps, media, states, and QA for dark mode.
- `references/devEco-ui-optimization.md`: DevEco Studio and ArkUI implementation-quality checks.
- `references/first-party-tablet-patterns.md`: distilled patterns from Huawei first-party tablet screenshots.
- `references/icon-auto-matching.md`: automatic icon matching by App archetype, navigation, commands, objects, and states.
- `references/official-icon-library.md`: HarmonyOS Symbol, Huawei official icon library, asset-source rules, and licensing boundaries.
- `references/ui-optimization-playbook.md`: rough-to-polished HarmonyOS UI optimization workflow.
- `references/github-ui-skill-patterns.md`: public GitHub UI Skill methods adapted into HarmonyOS-specific practice.
- `references/official-sources.md`: official Huawei design and implementation source links.

## Validation

Validate the Skill folder with the official Skill Creator checker:

```powershell
python "$env:USERPROFILE\.codex\skills\.system\skill-creator\scripts\quick_validate.py" "$env:USERPROFILE\.codex\skills\harmonyos-ui-best"
```

In this repository, the current Skill has been checked with:

- Skill frontmatter validation
- Markdown local-link validation
- UTF-8 readability check
- `git diff --check`

## Design Boundaries

This Skill extracts reusable UI principles, not proprietary assets.

- Do not copy Huawei first-party App icons, logos, device renders, exact layouts, promotion copy, or brand artwork.
- Use official Huawei links as source references, and confirm licensing before bundling downloaded icon-library assets into a project.
- Prefer built-in HarmonyOS Symbol resources for common system actions when the target SDK supports them.
- Treat screenshot observations as versioned platform evidence, not official design requirements.

## License

Add a license before distributing this repository broadly. Until then, treat the contents as a personal Codex Skill and verify third-party asset licenses separately.

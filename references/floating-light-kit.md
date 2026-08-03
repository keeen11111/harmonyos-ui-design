# Floating Light Kit

Use this reference when implementing HarmonyOS Immersive Light, floating glass controls, system material, translucent navigation, sheets, dialogs, and App surfaces that need a native floating-light effect inside DevEco Studio.

This is a practical ArkUI-oriented kit. Confirm exact API availability against the project's target SDK before editing `.ets` files.

## Official API baseline

- Import from ArkUI:

```ts
import { uiMaterial } from '@kit.ArkUI';
```

- Use `systemMaterial` on a component with an `uiMaterial.ImmersiveMaterial` instance:

```ts
.systemMaterial(new uiMaterial.ImmersiveMaterial({
  style: uiMaterial.ImmersiveStyle.THIN
}))
```

- `ImmersiveMaterial` starts at API version 26.0.0 and is Stage-model-only in the official reference. Do not use this API unless the project target supports it.
- Material behavior can vary by device capability and by the user's system Immersive Light strength setting. Design for the balanced case, then verify strong and weak system settings if possible.

## Material levels

Use these as the default mapping:

| Surface | Style | Use |
| --- | --- | --- |
| Floating title or top chrome | `ULTRA_THIN` | Keep content continuous while making text/icons readable |
| Bottom navigation or persistent action bar | `THIN` | Preserve context under frequent controls |
| Floating transient control over unknown content | `REGULAR` or `THICK` | Protect contrast over unpredictable backgrounds |
| Half-modal sheet, popover, rich dialog | `THICK` or `ULTRA_THICK` | Keep longer text, forms, or confirmation readable |
| Dense utility cards, data tables, payment amounts | Prefer opaque stable surface | Do not use glass as decoration |

## Automatic navigation policy

Treat floating material navigation as the default for native App work. Apply it without waiting for a separate "glass" or "Immersive Light" request when all of the following are true:

- The target SDK supports `uiMaterial.ImmersiveMaterial`.
- The navigation overlays meaningful content or needs a clear elevated layer.
- Text, icons, touch targets, safe areas, and system bars remain reliable.

Apply these defaults:

| Navigation surface | Default treatment | Automatic adaptation |
| --- | --- | --- |
| Top/back/title bar | Floating `ULTRA_THIN` material | Raise to `THIN` over varied or lower-contrast content. |
| Bottom tabs / persistent action bar | Floating `THIN` material | Switch to side navigation on wide layouts; retain material when it remains a floating layer. |
| Compact floating toolbar | Floating `THIN` material | Raise to `REGULAR` or `THICK` over photos, maps, or canvas content. |
| Side navigation | Material only when it overlays content | Prefer a stable opaque rail when it permanently owns layout space. |

Do not force floating material navigation on settings, data-entry, payment, identity, dense utility, or long-reading surfaces. Use a stable opaque surface when contrast, performance, device support, or interaction reachability is uncertain. State the selected fallback and its reason in the implementation notes.

## Component recipe

Use a small helper component or builder for repeated floating surfaces. Match the project's local component style before adding a new abstraction.

```ts
import { uiMaterial } from '@kit.ArkUI';

@Component
export struct FloatingMaterialSurface {
  @BuilderParam content: () => void;
  style: uiMaterial.ImmersiveStyle = uiMaterial.ImmersiveStyle.THIN;
  radius: number = 24;

  build() {
    Column() {
      this.content()
    }
    .backgroundColor(Color.Transparent)
    .borderRadius(this.radius)
    .systemMaterial(new uiMaterial.ImmersiveMaterial({
      style: this.style,
      applyShadow: true
    }))
  }
}
```

When the project does not use shared components, apply the same pattern directly on the surface:

```ts
Row() {
  // navigation or actions
}
.backgroundColor(Color.Transparent)
.borderRadius(24)
.systemMaterial(new uiMaterial.ImmersiveMaterial({
  style: uiMaterial.ImmersiveStyle.THIN,
  applyShadow: true
}))
```

## Placement recipes

### Floating top chrome

- Extend the content plane behind the status bar.
- Place title, location, search, overflow, or back controls inside a compact material layer.
- Use `ULTRA_THIN` for simple controls over predictable backgrounds.
- Increase to `THIN` or add a subtle transparent `materialColor` when the background varies strongly.
- Verify status-bar icon readability separately from App chrome readability.

### Floating bottom navigation

- Keep the geometry stable while scrolling. Material response may change, but the bar should not jump.
- Avoid the bottom navigation area and gesture area.
- Use `THIN` as the default.
- On tablet or wide windows, switch to side tabs or side navigation instead of stretching the bottom bar.

### Floating tool palette

- Use for editor, note, drawing, photo, map, and media controls.
- Keep tools icon-led and compact; use swatches for color and segmented controls for modes.
- Use `THIN` for predictable canvas backgrounds and `REGULAR` or `THICK` over photos or maps.
- Preserve active tool, selected color, recording, AI, or selection state.

### Sheet and dialog

- Use thicker material only for transient elevated surfaces.
- For confirmation, payment, identity, form, or long text, prefer an opaque or `ULTRA_THICK` surface with stable semantic text colors.
- Do not place critical numbers, QR codes, or identity data over transparent glass.

## Common implementation failures

- Setting an opaque `backgroundColor` after or above `systemMaterial`, which can hide the material effect.
- Combining `backgroundBlurStyle` and `systemMaterial` on the same layer without checking that the material remains visible.
- Passing a fully opaque `materialColor`, which can cover the material filter.
- Putting multiple glass cards on top of a glass page.
- Using glass behind long-form text, dense data, payment, QR, or identity content.
- Forgetting that low-performance devices may show a different material fallback.
- Treating a browser/CSS blur preview as proof that the HarmonyOS material works.

## Verification checklist

- Confirm the project target SDK supports `uiMaterial.ImmersiveMaterial`.
- Run on a HarmonyOS emulator or device, not only a static preview.
- Verify material visibility over light, dark, high-detail, and low-contrast content.
- Check user Immersive Light strength if available.
- Check light mode, dark mode, and large font.
- Check phone portrait and at least one wider window when the surface is persistent navigation.
- Open ArkUI Inspector and confirm the material surface is not hidden by an opaque background layer.

## Sources

- [System material API](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/arkts-apis-uimaterial)
- [Immersive Light guide](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-immersive-light-sense)
- [Immersive Light FAQ](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-immersive-light-sense-faq)
- [Window immersive](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/immersive-window-feature)

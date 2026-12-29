# Acceptance checklist

- [ ] Compare optical and frost on a high-contrast asymmetric grid. Curved lines near edge, stable center, no stale snapshot; capture two scene positions.
- [ ] Validate coordinate orientation on each renderer; no flipped or offset scene.
- [ ] Backdrop movement beneath controls is reflected; no shader feedback or label distortion.
- [ ] Text contrast at least 4.5:1 for normal text, 3:1 for large text/control indicators where applicable; test worst backgrounds, dark and light.
- [ ] Tap targets, keyboard navigation, semantic labels and state verified; reduced transparency yields opaque controls; reduced motion removes overshoot.
- [ ] Safe area, large fonts, rotation, long labels, scrolling, back navigation, disabled/loading states.
- [ ] Profile actual target device for representative transitions and scroll, compare baseline, note frame budget (16.7 ms at 60 Hz, 8.3 ms at 120 Hz) and texture memory. A desktop screenshot does not prove mobile performance.
- [ ] Record platform, renderer, SDK, test commands, screenshot evidence, failures and explicit fallback. Do not call blur optical or infer Apple equivalence.

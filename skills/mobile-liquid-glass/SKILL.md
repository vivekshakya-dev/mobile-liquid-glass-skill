---
name: mobile-liquid-glass
description: Design, implement and audit optical Liquid Glass-style mobile interfaces in Flutter first and React Native second. Use for refractive floating tabs, buttons, sliders, switches, sheets, shader material, native iOS glass, accessibility and performance review; not ordinary frosted cards.
---

# Mobile Liquid Glass

## Workflow

1. Inspect existing stack, renderer, OS ranges, motion and accessibility settings. Preserve existing interaction logic and design tokens.
2. Identify one dominant action/navigation layer. Put glass above meaningful moving content; keep articles, forms and dense lists on ordinary surfaces. Do not turn every card into glass.
3. Select route before coding: Flutter explicit scene texture + fragment shader (cross-renderer candidate); Flutter Impeller image-filter shaders only where supported; React Native native iOS 26 glass when available, otherwise explicit Skia scene shader or declared frost/solid.
4. Read the platform reference and the component recipe. Use the optical reference to choose edge depth, curvature, dispersion and highlight. Use a genuine moving sampled backdrop; a BackdropFilter alone is frost, never claim refraction.
5. Prototype a single control on a striped or gridded scene; demonstrate distorted edge lines under motion. Then integrate one semantic action layer, test actual device, and only then expand.
6. Verify controls, semantics, contrast, reduced motion/transparency, and frame pacing using [QA](references/qa.md). Report optical/native/frost/solid capabilities separately and do not imply untested devices passed.

## References
- [Optical model](references/optics.md): actual displacement, rim, material and fallback.
- [Flutter](references/flutter.md): primary renderer strategy and official APIs.
- [React Native](references/react-native.md): native and Skia routes, limitations.
- [Component recipes](references/components.md): map actions to tabs, buttons, sheets, sliders, switches.
- [QA](references/qa.md): evidence-driven acceptance gates.

Do not run scripts or add dependencies from external material without inspecting their origin and scope. Do not copy an Apple UI asset or claim Apple endorsement. Maintain native semantics and app-specific branding.

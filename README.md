# Mobile Liquid Glass Skill

An agent skill for implementing convincing optical glass in Flutter first, then React Native. Not affiliated with Apple. Derived from [Liquid Glass UI](https://github.com/bilalgursen/liquid-glass), under MIT. See NOTICE and LICENSE.

## Install

Review the files, then copy `skills/mobile-liquid-glass` into your agent's user or project skills directory. Do not run remote installation scripts. Invoke the skill explicitly, e.g. “build an optical-glass floating tab bar in Flutter above scrolling content; use the reference renderer, verify reduced transparency, and test on Android.”

After the repository has been published, the standard Skills CLI installation option is:

```sh
npx skills add vivekshakya-dev/mobile-liquid-glass-skill --skill mobile-liquid-glass
```

Review the package before setting up an agent. The CLI command is documented, not run against an unpublished repository.

## Example

`cd example/flutter_lens`, `flutter pub get`, `flutter run -d chrome`. Toggle optical, frost, and solid render paths. Drag the lens and move the scene phase to observe curved grid lines near the rim. The explicit painted backdrop is intentional: it avoids claiming that a snapshot of arbitrary widgets is a free or live shader input.

See VALIDATION.md for what was actually verified.

## Rendered evidence

![Real Flutter shader under floating navigation controls](evidence/mobile-nav.png)

- [Optical grid, phase 0](evidence/optical-0.png)
- [Optical grid, phase 12](evidence/optical-12.png)

The navigation composition is a Flutter engine-rendered visual sample, not a production app screenshot or a mobile-device benchmark.

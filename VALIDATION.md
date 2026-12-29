# Validation

## Verified locally

- Skill schema: skill-creator quick_validate.py passed.
- Upstream MIT LICENSE copied byte-for-byte; SHA-256 matches source.
- Flutter dependency resolution: flutter pub get --offline passed.
- flutter analyze --no-pub: no issues.
- flutter test --no-pub: 3 tests passed.
  - Semantic mode control is present and selectable.
  - Actual Flutter test engine shader renders two distinct scene phases. The test confirms an amber stripe is displaced into a pixel that is dark in the original scene. A tint or highlight alone cannot pass that assertion.
  - Original mobile navigation composition renders the same shader under legible foreground labels; a separate tint scrim improves contrast. Uses a locally available system font only for screenshot generation; no fonts are distributed.
- Evidence: [phase 0](evidence/optical-0.png), [phase 12](evidence/optical-12.png). Also see [mobile navigation](evidence/mobile-nav.png). All rendered by the Flutter test engine, then visually inspected. Look at the lines bending around the corners and the mostly clear center.

## Not verified

Physical Android or iOS devices, actual mobile GPU frame pacing, Impeller/Skia backend parity, web run, native iOS glass, React Native execution, arbitrary widget backdrop capture. The example uses a small explicit scene image and is not a production widget-tree renderer. The web entry point is supplied but has not been launched. Frost and solid are distinctly labeled; no claim of Apple-native equivalence or universal optical support.

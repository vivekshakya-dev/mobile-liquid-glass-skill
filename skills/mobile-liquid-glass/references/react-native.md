# React Native (secondary)

Official Expo: https://docs.expo.dev/versions/latest/sdk/glass-effect/
Official Skia: https://shopify.github.io/react-native-skia/

Expo GlassEffect GlassView and GlassContainer provide native Liquid Glass on supported iOS 26+ runtimes. Check isGlassEffectAPIAvailable(), isLiquidGlassAvailable(), and AccessibilityInfo.isReduceTransparencyEnabled() separately. Avoid setting animated opacity on GlassView or its parent (native render restrictions); native glass container grouping is not React DOM CSS. It is unavailable on Android; use platform-dependent paths and explicitly verify current SDK/build availability.

For portable optical graphics, use React Native Skia RuntimeEffect/Shader with an explicit ImageShader or rendered scene child, sample at displaced coordinates derived from a rounded SDF, and compose native text/controls on top. Skia shader coordinates and child sampling are not Flutter GLSL; use SkSL and runtime docs. Do not claim access to arbitrary native view backdrops without implementing and testing capture. Expo BlurView is frost, not refraction. Android native views, accessibility, gestures and rendering performance need real device verification. This route is documented, not runtime-validated in this repository.

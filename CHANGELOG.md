## 0.6.0

- 43 new free bespoke multi-part icons, among them `KSavedCheckIcon`, `KMessageDotsIcon`, `KWindmillSpinIcon`, `KLightbulbGlowIcon`, `KGlobeSpinIcon`, `KRobotBotIcon`, `KLaptopOpenIcon`, `KPuzzleSnapIcon` and `KDiamondSparkleIcon`.
- The icon pack grows from 2,000 to 6,000 icons. 400 of the new ones are free through `KipluoIcon.bySlug`; the rest install with `npx kipluo add <name> --flutter`. Kipluo now has 6,139 live icons, 1,078 of them free.
- Icon accents follow the theme: softer accent, success and danger tints in dark mode and in the Minimal style, through the new `iconAccent`, `iconOk` and `iconBad` theme colours.
- Ships `THIRD_PARTY_NOTICES.md` with the licences of the icon sets the pack glyphs come from (Lucide, Tabler Icons and Microsoft Fluent UI System Icons).

## 0.5.0

- Full page sections, built to sit in your own product: `EditorialSplitHero` and `ShaderHorizonHero` heroes, `LiveBentoFeatures` and `TabbedFeatureMatrix` feature blocks, `ToggleTierPricing` and `SegmentedPlanPricing` pricing tables, and `CoverflowTestimonials` and `MarqueeTestimonials`.
- Backgrounds and shaders with no extra dependencies: `AuroraBeamsBackground`, `SpotlightGridBackground` (its spotlight drifts on its own until touched), `FlutedGlassShader` and `MeshSilkShader`. Shader captions sit on a readable backing.
- 3D components: `Floating3DNav` and `Flip3DCard`.
- Hero particle backdrops fade out behind text, so headlines stay readable.
- Premium additions (install with `npx kipluo add <name> --flutter`): 28 widgets and loaders, including six new 3D loaders (Wave Ribbon, Voxel Tetris, Flip Matrix, Sonar Ring, Scan Slab and Flux Ring), Step Deck 3D, Perspective Selector 3D, Extruded Gauge 3D, Arc Reveal 3D, Prism Wave, Dither Vortex and Aurora Nebula shaders, Kinetic Dot Field, and the remaining hero, feature, pricing and testimonial sections.

## 0.4.0

- First 3D loaders, with no extra dependencies: `IsometricCubeGridLoader`, `BrickBar3DLoader` and `KineticSpheres3DLoader`. Drag to orbit them; determinate progress, complete and error states, reduced motion and Playful / Minimal / Mono styles all work.
- New `iso3d` core: isometric and perspective projection with depth-sorted faces, used by the 3D loaders.
- Premium addition (install with `npx kipluo add wireframe-prism-loader --flutter`): Wireframe Prism.

## 0.3.2

- Subtler `KipluoAuraBurst`: thinner lines and a shorter, quicker animation.
- Reworked number widgets from waves 4 and 6-8 and refreshed wave 4 loaders.

## 0.3.1

- Removed the line-release burst from the wave 6-8 charts, controls, interactions, feedback and number widgets. `KnobAngleDial` now fires a small line bump at the needle tip when it settles.
- Dual Radar Compare is larger with clearer grid lines and distinct React and Flutter profiles.

## 0.3.0

- 21 new free widgets and loaders: `SpringDrawerHandle`, `SpringSplitPane`, `SpringDateStrip`, `SpringMultiSelect`, `SpringAreaSpark`, `MilestoneOdometer`, `InlineConfirmPill`, `SpotlightBentoCard`, `SpringCombobox`, `TactileRadioCards`, `StackedBarChart`, `BatteryLevelMeter`, `BannerAnnouncement`, `PendulumCradleLoader`, `SignaturePad`, `SpringColorSwatches`, `PillFilterBar`, `WaterfallDeltaChart`, `CountdownBlocks`, `StepChecklistCard` and `VinylSpinLoader`.
- The free icon pack grows to 638 live icons, including new multi-part bespoke icons.
- New synthesized sounds: jump, giggle, aww, pour, clack, squish, thrust, zap, crackle, sand, bubble, blip, vinyl, space and splash.
- `KipluoAuraBurst` can draw lines only (`ring: false`) and fan its rays over an arc (`fanAngle`, `fanSpread`).
- Premium additions (install with `npx kipluo add <name> --flutter`): 27 widgets and loaders including Knob Angle Dial, Spring Treemap, Speedometer Arc, Bezier Curve Editor, Waveform Trimmer, Scatter Spring Plot, Activity Rings, Dual Radar Compare and Time Range Arc, plus premium bespoke and pack icons.

## 0.2.0

- New free widgets: `ElasticStepTracker`, `PullChainToggle`, `SpringTooltip` and `SpringWaffleChart`.
- New free live icons: `KUmbrellaPopIcon`, `KWifiPulseIcon`, `KRainCloudIcon` and `KDropPinIcon`.
- Premium additions (install with `npx kipluo add <name> --flutter`): Momentum Wheel Picker, Scrub Number Input, Bubble Physics Chart, Liquid Progress loader, and the Battery Charge, Winking Moon, Growing Plant and Rolling Dice icons.

## 0.1.1

- Source now public at https://github.com/AngeloGetuaban/flutter-kipluo, with repository and issue tracker links on pub.dev.
- Minimum Flutter version set to 3.38, the first release with Dart 3.10 (already required).

## 0.1.0

- First release: spring engine (`KSprings`), `KipluoTheme` styles, colours and shadow, synthesized spatial sound (`KipluoSound`).
- 36 free widgets and loaders, free bespoke animated icons and the free icon pack.

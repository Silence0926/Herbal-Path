# Technical Baseline / 技术基线

## Current Baseline / 当前基线

| Area | Decision | Status |
|---|---|---|
| Engine | Godot 4.3.0 standard build | Pinned; cloud import/parse, main-scene smoke launch, software OpenGL launch, and Windows x86_64 export verified |
| Language | GDScript | Selected; first interaction contract test passes in CI |
| Rendering | Compatibility renderer | Configured; Mesa software-render launch verified; target-device rendering/performance validation pending |
| Primary target | Windows desktop | CI exports a non-empty x86_64 executable; clean Windows device launch remains pending |
| Additional targets | Web, Android, iOS | Targets only; not yet validated |
| Perspective | First-person | Confirmed; player controller and ray-based interaction foundation implemented |
| World | Connected experience with streamed regions as needed | Architecture direction; current scene remains a small greybox |
| Visual style | Stylized 3D | Confirmed; Art Bible and production assets pending |

## Architecture Rules / 架构规则

- Separate player input, movement, camera, interaction, and hand animation responsibilities.
- Use stable content identifiers for herbs, characters, cases, and reference records.
- Keep educational content data-driven and source-attributed.
- Use a common interaction contract; interactable objects must not depend on player-specific implementation details.
- Keep platform-specific input and rendering adaptations behind clear interfaces.
- Stream world regions and preserve persistent world state instead of loading the entire future world at once.
- Treat all unverified plant identity, traditional theory, historical-source claims, and modern pharmacological statements as unapproved content until qualified review.

## Validation Gates / 技术验证关卡

1. Open/import the project with the pinned Godot 4.3.0 editor — cloud headless import/parse passed.
2. Launch the configured main scene in headless mode — cloud smoke launch passed; the dummy headless renderer still emits a mesh warning.
3. Launch the configured main scene with Mesa software OpenGL — passed without the headless mesh warning.
4. Run the herb interaction contract and world-wiring tests — passed in CI.
5. Export a Windows x86_64 build in CI — passed; non-empty PE executable artifact uploaded.
6. Launch the exported build on a clean Windows environment — pending.
7. Validate first-person movement, mouse capture, collision, and camera pitch limits — pending interactive runtime test.
8. Validate visible-hand placement and useful field of view — pending visual review.
9. Validate interaction targeting and feedback on a real graphical runtime — pending.
10. Prototype Web and Android exports; measure performance on representative devices — pending.
11. Assess iOS export and signing requirements before claiming iOS readiness — pending.

## Current Limitations / 当前限制

- Current arm meshes are primitive placeholders, not final anatomical hand models or animations.
- Current herb specimen is a fictional geometric placeholder, not a real identified plant or an approved materia-medica entry.
- The current scene is a greybox test space, not the final Chinese-inspired world.
- No medicinal-plant data has been approved or professionally reviewed yet.
- Cloud headless/software-render validation is not a substitute for interactive target-device testing.
- Windows export currently reports a non-blocking rcedit resource-modification warning; executable generation itself succeeds.

# Technical Baseline / 技术基线

## Current Baseline / 当前基线

| Area | Decision | Status |
|---|---|---|
| Engine | Godot 4.3.0 standard build | Pinned; cloud import, parse, and headless main-scene launch verified |
| Language | GDScript | Selected |
| Rendering | Compatibility renderer | Configured; target-device rendering/performance validation pending |
| Primary target | Windows desktop | First validation target; cloud export pipeline being established |
| Additional targets | Web, Android, iOS | Targets only; not yet validated |
| Perspective | First-person | Confirmed |
| World | Connected experience with streamed regions as needed | Architecture direction |
| Visual style | Stylized 3D | Confirmed; Art Bible and production assets pending |

## Architecture Rules / 架构规则

- Separate player input, movement, camera, interaction, and hand animation responsibilities.
- Use stable content identifiers for herbs, characters, cases, and reference records.
- Keep educational content data-driven and source-attributed.
- Use a common interaction contract; interactable objects must not depend on player-specific implementation details.
- Keep platform-specific input and rendering adaptations behind clear interfaces.
- Stream world regions and preserve persistent world state instead of loading the entire future world at once.

## Validation Gates / 技术验证关卡

1. Open/import the project with the pinned Godot 4.3.0 editor — cloud headless import/parse passed.
2. Launch the configured main scene in headless mode — cloud smoke launch passed.
3. Export a Windows x86_64 build in CI — workflow implementation added; first export run pending.
4. Launch the exported build on a clean Windows environment — pending.
5. Validate first-person movement, mouse capture, collision, and camera pitch limits — pending interactive runtime test.
6. Validate visible-hand placement and useful field of view — pending visual review.
7. Validate interaction targeting and feedback — pending.
8. Prototype Web and Android exports; measure performance on representative devices — pending.
9. Assess iOS export and signing requirements before claiming iOS readiness — pending.

## Current Limitations / 当前限制

- Current arm meshes are primitive placeholders, not final anatomical hand models or animations.
- Current scene is a greybox test space, not the final Chinese-inspired world.
- No medicinal-plant data has been approved or professionally reviewed yet.
- Cloud headless validation is not a substitute for graphical runtime or target-device testing.
- Windows executable export is not yet confirmed until the new CI run produces its artifact.

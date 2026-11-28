# Technical Baseline / 技术基线

## Current Baseline / 当前基线

| Area | Decision | Status |
|---|---|---|
| Engine | Godot 4.x | Selected; exact editor version to be pinned after validation |
| Language | GDScript | Selected |
| Rendering | Compatibility renderer | Initial cross-platform baseline; validation pending |
| Primary target | Windows desktop | First validation target |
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

1. Open and run the project with the pinned Godot 4.x editor.
2. Validate first-person movement, mouse capture, collision, and camera pitch limits.
3. Validate visible-hand placement and useful field of view.
4. Validate interaction targeting and feedback.
5. Validate Windows export.
6. Prototype Web and Android exports; measure performance on representative devices.
7. Assess iOS export and signing requirements before claiming iOS readiness.

## Current Limitations / 当前限制

- Current arm meshes are primitive placeholders, not final anatomical hand models or animations.
- Current scene is a greybox test space, not the final Chinese-inspired world.
- No medicinal-plant data has been approved or professionally reviewed yet.
- No platform export has been executed or verified yet.

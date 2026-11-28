# Acceptance Criteria / 验收标准

## Gate 0 — Project Integrity / 项目完整性

- [x] Project imports and parses in the pinned Godot 4.3.0 cloud headless environment.
- [x] Configured main scene launches in Godot 4.3.0 headless smoke test.
- [x] Windows x86_64 CI export produces a non-empty executable artifact.
- [ ] Exported Windows executable launches on a clean Windows test environment.
- [ ] Repository contains no credentials, signing keys, or private user data.
- [x] Project conventions and current limitations are documented.

## Gate 1 — First-Person Foundation / 第一人称基础

- [ ] WASD movement and mouse look work in an interactive graphical runtime.
- [ ] Player collision prevents walking through the ground and solid test objects.
- [ ] Jump and sprint work with configurable values.
- [ ] Mouse can be released and recaptured.
- [ ] Camera pitch is clamped to a comfortable range.
- [ ] Both placeholder hands remain visible without blocking the center of view.

## Gate 2 — Interaction / 交互

- [ ] Interaction ray targets objects in range in an interactive graphical runtime.
- [x] Interactable objects follow the documented HerbalPathInteractable base contract.
- [x] Incomplete herb records fail safely in automated tests.
- [ ] Player receives clear, readable feedback during graphical interaction.

## Gate 3 — Learning Vertical Slice / 学习垂直切片

- [ ] One specimen can be inspected from multiple angles in the graphical runtime.
- [x] The placeholder specimen is linked to a stable content ID.
- [ ] A bilingual learning entry distinguishes traditional theory, historical sources, modern evidence, and fictional case material.
- [ ] One guided learning interaction can be completed and replayed.

## Platform Gates / 平台验收

- [ ] Windows export launches and accepts input on a clean test environment.
- [ ] Web export loads and completes the core interaction flow in supported browsers.
- [ ] Android export passes touch-control and performance tests on named devices.
- [ ] iOS export passes signing, installation, and interaction tests on named devices.

A checkbox is complete only when a reproducible test or review record exists. Cloud headless validation and export are not substitutes for interactive device acceptance.

只有存在可复现的测试或审查记录，才能勾选完成。云端无头验证和导出不能替代真实设备交互验收。

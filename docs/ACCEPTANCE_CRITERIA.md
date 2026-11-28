# Acceptance Criteria / 验收标准

## Gate 0 — Project Integrity / 项目完整性

- [ ] Project opens in the documented Godot 4.x version without parse errors.
- [ ] Main scene launches.
- [ ] Repository contains no credentials, signing keys, or private user data.
- [ ] Project conventions and current limitations are documented.

## Gate 1 — First-Person Foundation / 第一人称基础

- [ ] WASD movement and mouse look work.
- [ ] Player collision prevents walking through the ground and solid test objects.
- [ ] Jump and sprint work with configurable values.
- [ ] Mouse can be released and recaptured.
- [ ] Camera pitch is clamped to a comfortable range.
- [ ] Both placeholder hands remain visible without blocking the center of view.

## Gate 2 — Interaction / 交互

- [ ] Interaction ray targets objects in range.
- [ ] Interactable objects follow a documented common contract.
- [ ] Invalid interactions fail safely.
- [ ] Player receives clear feedback for successful and unsuccessful interactions.

## Gate 3 — Learning Vertical Slice / 学习垂直切片

- [ ] One specimen can be inspected from multiple angles.
- [ ] Specimen identity is linked to a stable content ID.
- [ ] A bilingual learning entry distinguishes traditional theory, historical sources, modern evidence, and fictional case material.
- [ ] One guided learning interaction can be completed and replayed.

## Platform Gates / 平台验收

- [ ] Windows export launches on a clean test environment.
- [ ] Web export loads and completes the core interaction flow in supported browsers.
- [ ] Android export passes touch-control and performance tests on named devices.
- [ ] iOS export passes signing, installation, and interaction tests on named devices.

A checkbox is not complete until a reproducible test or review record exists.
没有可复现的测试或审查记录，不得将验收项标记为完成。

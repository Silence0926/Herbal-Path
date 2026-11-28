# Windows Export Pipeline Implementation Plan

> **For agentic workers:** Execute this plan task-by-task. The repository changes are configuration and documentation; validate them through the GitHub Actions workflow after each change.

**Goal:** Produce a downloadable Windows x86_64 build of Herbal Path from a clean GitHub Actions runner.

**Architecture:** Keep the existing Godot 4.3.0 headless validation job and add a Windows export step using the official Godot export preset format. Use the Chickensoft setup action to install the matching Godot 4.3.0 editor and export templates, then upload the generated executable as a short-lived workflow artifact.

**Tech Stack:** Godot 4.3.0, GDScript, GitHub Actions, Chickensoft setup-godot, upload-artifact v4.

**Spec:** Existing `docs/TECHNICAL_BASELINE.md` and `docs/ACCEPTANCE_CRITERIA.md`.

## Global Constraints

- Keep Godot pinned to 4.3.0 until a deliberate engine upgrade is validated.
- Keep the Compatibility renderer as the cross-platform baseline.
- Do not commit export credentials, signing keys, or certificates.
- An exported executable is a build artifact, not proof of successful interactive runtime testing.

## Review Focus

- Export preset name must exactly match the CLI name `Windows Desktop`.
- Export templates must match Godot 4.3.0.
- The output directory must exist before export.
- Export preset configuration must be version-controlled, while credentials remain ignored.
- A successful export must not be described as a tested Windows runtime.

---

### Task 1: Version-control the Windows export preset

**Files:**
- Create: `export_presets.cfg`
- Modify: `.gitignore`

- [ ] Add a Windows Desktop x86_64 preset with output under `build/HerbalPath.exe`.
- [ ] Stop ignoring `export_presets.cfg`; continue ignoring credentials and generated build output.
- [ ] Verify the new preset is present in the branch and no credentials file is tracked.

### Task 2: Add automated Windows export and artifact upload

**Files:**
- Modify: `.github/workflows/godot-ci.yml`

- [ ] Install Godot 4.3.0 with export templates enabled.
- [ ] Create the build directory.
- [ ] Export the project using the Windows Desktop preset.
- [ ] Assert the executable exists and is non-empty.
- [ ] Upload the executable as a GitHub Actions artifact.

### Task 3: Document the new delivery path and its limits

**Files:**
- Modify: `README.md`
- Modify: `docs/TECHNICAL_BASELINE.md`
- Modify: `docs/ACCEPTANCE_CRITERIA.md`

- [ ] Document where the Windows build artifact is published and how long it is retained.
- [ ] Distinguish cloud export validation from real Windows device acceptance.
- [ ] Keep the Windows clean-machine launch checkbox open until a real device test exists.

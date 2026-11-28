# First-Person Interaction Foundation — Implementation Plan

**Date:** 2026-11-28  
**Branch:** `feature/first-person-interaction`  
**Engine:** Godot 4.3.0 / GDScript

## Goal

Extend the existing first-person controller's raycast interaction stub into a small, reusable interaction contract and a first inspectable herb specimen. Keep the existing movement, camera, scene style, renderer, and engine baseline intact.

## Scope

- Define a reusable interactable base class with a safe, structured interaction result.
- Define a herb specimen class with a stable content ID and bilingual display/observation fields.
- Update the player to validate the target and consume structured results rather than calling arbitrary methods.
- Add a minimal on-screen prompt/result feedback layer.
- Add an interactable herb placeholder to the existing greybox world.
- Add a headless GDScript contract test and run it in CI before export.

## Non-goals

- Final plant art, skeletal hand animation, inventory, collection mechanics, medical claims, or a complete herbal database.
- Claiming that the interaction has passed real Windows mouse/keyboard usability review.
- Changing Godot version, renderer, or existing movement tuning.

## Design Decisions

- Physics targets must inherit `HerbalPathInteractable`; arbitrary collider methods are not invoked.
- `interact(actor)` returns a Dictionary with explicit `success`, `kind`, `content_id`, `title`, and `message` fields.
- Herb records use stable IDs; bilingual content is presentation metadata only. No medical efficacy, dosage, or treatment advice is included.
- The first specimen is a clearly temporary geometric placeholder.
- Player feedback is presented through a small CanvasLayer HUD, independent of specimen implementation.

## Files

- Add `scripts/interactions/interactable.gd`.
- Add `scripts/herbs/herb_specimen.gd`.
- Add `scripts/ui/interaction_hud.gd`.
- Add `scenes/ui/interaction_hud.tscn`.
- Add `scenes/herbs/herb_specimen.tscn`.
- Add `tests/test_interaction_contract.gd`.
- Update `scenes/player/player.tscn`, `scripts/player/player_controller.gd`, `scenes/main.tscn`, and `.github/workflows/godot-ci.yml`.

## Verification

1. Add the contract test before implementation and confirm CI fails because the production contract is absent.
2. Implement the smallest production code that satisfies the test.
3. Run project import/parse, the contract test, headless scene launch, software OpenGL launch, and Windows export in GitHub Actions.
4. Inspect the resulting job logs and artifact metadata before reporting status.
5. Keep real Windows device acceptance unchecked until an actual device run is observed.

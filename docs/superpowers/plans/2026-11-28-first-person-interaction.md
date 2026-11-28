# First-Person Interaction Foundation — Implementation Plan

**Date:** 2026-11-28  
**Branch:** feature/first-person-interaction  
**Engine:** Godot 4.3.0 / GDScript

## Goal

Extend the existing first-person controller's raycast interaction stub into a reusable interaction contract and a first inspectable herb specimen, without changing movement tuning, renderer, or engine baseline.

## Design Decisions

- Physics targets must inherit HerbalPathInteractable; arbitrary collider methods are not invoked.
- interact(actor) returns a Dictionary with explicit success, kind, content_id, title, and message fields.
- Herb records use stable IDs; bilingual content is presentation metadata only. No medical efficacy, dosage, or treatment advice is included.
- The first specimen is a fictional geometric placeholder, not a real plant identification.
- Player feedback is presented through a small CanvasLayer HUD, independent of specimen implementation.

## Implemented

- Added scripts/interactions/interactable.gd as the shared physics-object interaction contract.
- Added scripts/herbs/herb_specimen.gd with bilingual identity/observation fields and safe invalid-record handling.
- Added scripts/ui/interaction_hud.gd and scenes/ui/interaction_hud.tscn.
- Added scenes/herbs/herb_specimen.tscn and placed the fictional placeholder in the greybox main world.
- Updated the player to display an interaction prompt and consume structured interaction results.
- Added a headless GDScript test for valid records, invalid records, stable IDs, and scene/HUD wiring.
- Added the test to the GitHub Actions pipeline.

## Verification Evidence

- The initial test run failed for the expected reason: the herb specimen production script did not exist.
- After implementation, the test printed PASS: herb specimen interaction contract and invalid-data handling.
- The latest scene-integrated test run printed PASS: herb inspection contract, invalid-data handling, and world wiring.
- Latest completed CI run at the time of writing: 46129523744; project import, contract tests, headless scene launch, Mesa software-render launch, Windows export, executable verification, and artifact upload all passed.
- A Windows x86_64 artifact was uploaded as part of the latest run. Real Windows interactive launch remains unverified.

## Deferred

- Final plant art, skeletal hand animation, inventory, collection mechanics, a curated herbal database, medical content review, and actual Windows/Android device acceptance.

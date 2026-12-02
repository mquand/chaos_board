---
name: chaos-board-testing
description: Write and run GUT (Godot Unit Test v9.4.0) unit, integration, invariant, and determinism tests for CHAOS BOARD. Use when implementing or reviewing any module, rule, transaction, challenge, or bot code under core/, modules/, systems/, or tests/.
---

# CHAOS BOARD Testing with GUT

This project uses **GUT v9.4.0** (Godot 4.3–4.4 compatible, `res://addons/gut/`) configured via `res://.gutconfig.json`.

## Running Tests (on a machine with Godot 4.3+ or in CI)

```bash
godot --headless --path . -s addons/gut/gut_cmdln.gd -gconfig=res://.gutconfig.json -gexit
```

Run GDScript lint & formatting checks (`gdtoolkit==4.*`):

```bash
gdformat --check core modules content systems ui tests
gdlint core modules content systems ui tests
```

## Test File Conventions

- Place unit tests in `res://tests/unit/test_<subject>.gd`.
- Place integration / multi-rule tests in `res://tests/integration/test_<subject>.gd`.
- Place deterministic board/FEN/state fixtures in `res://tests/fixtures/`.
- All test scripts extend `GutTest` (`extends GutTest`) and use strict static typing.
- Prefix test methods with `test_`.

## Mandatory Invariant Checks

Every gameplay subsystem must include tests proving:
1. **No illegal commit:** Invalid actions or proposals never mutate authoritative `MatchState`.
2. **Atomic rollback:** Post-effect validation failure aborts the entire transaction with zero side effects and zero emitted events.
3. **Challenge independence:** Engine rejects illegal Boss proposals even when the player does not Challenge.
4. **Fake Clue isolation:** Fake clues and Boss dialogue never mutate `MatchState`.
5. **Determinism:** Identical `initial_seed` + action sequence + content versions produce identical canonical SHA-256 `state_hash` values.
6. **Hidden info isolation:** `HIDDEN` rules/clauses never leak into public UI/Boss observation snapshots.

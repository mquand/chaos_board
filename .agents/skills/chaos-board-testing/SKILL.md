---
name: chaos-board-testing
description: Write and run GUT (Godot Unit Test v9.7.1) unit, integration, and determinism tests for CHAOS BOARD when Godot code exists under core/, modules/, content/, systems/, ui/, or tests/.
---

# CHAOS BOARD Testing with GUT

This project uses **GUT v9.7.1** (Godot 4.7.x compatible, `res://addons/gut/`) configured via `res://.gutconfig.json`.

## Running Tests (on a machine with Godot 4.3+ or in CI)

```bash
godot --headless --path . -s addons/gut/gut_cmdln.gd -gconfig=res://.gutconfig.json -gexit
```

Run GDScript lint & formatting checks (`gdtoolkit==4.*`):

```bash
gdformat --check .
gdlint .
```

## Test File Conventions

- Place unit tests in `res://tests/unit/test_<subject>.gd`.
- Place integration / scenario tests in `res://tests/integration/test_<subject>.gd`.
- Place deterministic board/state fixtures in `res://tests/fixtures/`.
- All test scripts extend `GutTest` (`extends GutTest`) and use strict static typing.
- Prefix test methods with `test_`.

## Mandatory Invariant Checks

Every gameplay subsystem must include tests proving:
1. **No illegal mutation:** Invalid moves/actions/bets are rejected cleanly without mutating match state.
2. **Formula / Rule accuracy:** Score multipliers, damage math, card/relic triggers, and edge cases resolve deterministically in documented priority order.
3. **Determinism:** Identical seed + action sequence produce identical results across replays.
4. **Hidden info isolation:** Face-down cards, Boss secret state, or hidden unit identities do not leak to public view snapshots before reveal.

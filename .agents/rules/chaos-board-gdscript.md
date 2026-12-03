---
trigger: always_on
---

# CHAOS BOARD — GDScript & Architecture Rules

- Target **Godot 4.3+ / GDScript 2.0** only (strict static typing on all variables, parameters, and return types; never use Godot 3 syntax).
- Before designing or writing gameplay code, read `AGENTS.md`, `docs/DESIGN_1_CROWNBREAKER.md`, and `docs/DESIGN_2_SOVEREIGNS_ANTE.md` to confirm which mechanics belong to the chosen design.
- Keep core gameplay state and scoring/betting/combat rules strictly decoupled from UI presentation (`ui/` only dispatches player actions and renders snapshots).
- Never use global `randi()` / `randf()` in gameplay; use a dedicated `SeededRNG` instance for reproducible runs and tests.
- Format code with `gdformat` and verify clean lint with `gdlint` (`gdtoolkit==4.*`).
- Every gameplay subsystem, card/relic effect, Boss rule, and bug fix requires GUT unit/integration tests under `tests/`.

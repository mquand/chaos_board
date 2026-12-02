---
trigger: always_on
---

# CHAOS BOARD — GDScript & Architecture Rules

- Target **Godot 4.3+ / GDScript 2.0** only (strict static typing on all variables, parameters, and return types; never use Godot 3 syntax).
- Before editing code or adding features, verify scope against `docs/MVP_LOCK.md` and `AGENTS.md`.
- Maintain strict ownership boundaries:
  - `core/` must never reference `ui/`, `modules/chess/`, or `systems/`.
  - `ui/` and `Boss/AI` must never mutate Match State directly.
  - All state mutations must go through `core/transactions/` atomic commit after Effective Ruleset Final Validation.
  - Never use global `randi()` / `randf()` in gameplay; always pass domain-separated `SeededRNG`.
- Format code for `gdformat` and keep it clean for `gdlint` (`gdtoolkit==4.*`).
- Every gameplay rule, module contract, and bug fix requires GUT unit/integration tests under `tests/`.

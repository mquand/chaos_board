# 08 — Technical Architecture & Implementation Specification

> Trạng thái: Bản phục dựng từ Technical Architecture v0.1; chưa được triển khai hoặc kiểm chứng. Stack định hướng: Godot 4 + GDScript.
> 

# Architecture goals

Tách CHAOS CORE khỏi game modules; thêm game/rule content không cần sửa Core; state mutation có kiểm soát; replay deterministic; testable; MVP-first.

# Layers

- Foundation: IDs, types, result/error, seeded RNG, serialization, logging.
- Board Framework: square/hex/graph/path/intersection topology.
- Unit Framework: identity, owner, type, status, capabilities.
- Action System: requests, candidates, validation, execution.
- Rule Engine: registry, lifecycle, conditions, transformations, conflicts, effects, final validation.
- Challenge & Hidden Info: proposals, claims, clue/discovery state.
- Boss/AI: scripted behavior, heuristics, authorized memory.
- Progression: run, nodes, rewards, unlocks, inventory.
- Infrastructure: save, replay, event bus, content manifest.
- Presentation: UI, board rendering, animation, audio; no authoritative mutation.

# Suggested project layout

res://core/foundation/
res://core/board/
res://core/units/
res://core/actions/
res://core/rules/
res://core/transactions/
res://core/events/
res://modules/chess/
res://modules/...
res://content/rules/
res://content/bosses/
res://content/artifacts/
res://systems/challenge/
res://systems/progression/
res://systems/replay/
res://systems/save/
res://ui/

# Game Module Contract

Mỗi module cung cấp metadata/version, initial_state, action_candidates, base_validation, apply_base_action, objective_evaluation, capabilities, serialization/deserialization và test fixtures. Chess là module đầu tiên, không hardcode trong Core.

# Runtime & transactions

Rule Definition immutable; Rule Instance mutable runtime. Boss/UI không giữ reference có quyền sửa Match State. Event Bus truyền committed events, không lưu gameplay state. MVP dùng deep-copy staged state: clone → apply action/effects → validate → commit/discard. Chỉ tối ưu khi profiling chứng minh cần.

# Determinism

Tất cả randomness qua seeded RNG; tách RNG domains (map, combat, reward, boss presentation). Replay lưu seed, module/rule versions, actions, challenge events, random outcomes và state hashes.

# Bot

MVP: legal action generator + heuristic evaluator + priority selector + personality parameters. Chưa cần Minimax/MCTS. Chess bot quality là rủi ro; cân nhắc chess library có license phù hợp. Stockfish không giải quyết trực tiếp arbitrary Chaos rules. Chỉ thêm C#/GDExtension/threading khi profiling cần.

# Save, content & security

Save versioned, atomic, backup và migration. DLC/content dùng manifest, game module, rule pack, boss pack, compatibility metadata, version và entitlement check. DLC đăng ký content qua API, không mutate Core. Final validation không bypass; boss chỉ submit proposal/claim; UI chỉ gửi command; events publish sau commit.

# Implementation phases

1. Chess Core + tests
2. Action/transaction/replay
3. Rule Engine với 1–3 rules
4. The Rulebreaker + Challenge
5. Vertical slice
6. Chaos Run
7. Content pipeline và expansion

# Glossary/enum appendix cần bổ sung

Chuẩn hóa RuleTier, RuleVisibility, RuleLifecycle, StackingPolicy, ConflictPolicy, ActionValidationResult, ProposalStatus, ChallengeResult, MatchPhase và EffectType. Đồng bộ ID conventions và priority table trên tất cả docs.

# Non-goals MVP

Không online PvP, không full custom rule editor, không 24 base games, không paid gacha, không LLM gameplay AI, không resolver framework phức tạp trước khi có nhu cầu đo được.

## Canonical architecture decisions — Audit 32 (2026-12-02)

Phần này là chuẩn kiến trúc áp dụng cho implementation và supersedes mô tả ownership/pipeline nếu có khác biệt. Stack vẫn là định hướng Godot 4 + GDScript; chưa có code/build evidence.

### Ownership boundaries

- Game Module: initial state, candidate generation, base-game legality, game-specific invariants, objective evaluation và serialization.
- Rule Engine: rule registry/lifecycle, transformations, conflict resolution, effective-ruleset validation và effect collection.
- Core/Transaction Coordinator: permission, expected state version, action orchestration, staged-state validation, universal safety invariants, atomic commit và event publication.
- Boss/AI: chỉ phát command, claim, fake clue hoặc proposal qua public API; không mutate Match State.
- UI/Presentation: render authoritative snapshots và gửi intent; không mutate Match State.
- Infrastructure: save/replay/platform services; không quyết định gameplay legality.

### Two separate execution tracks

**Ordinary Action Track:** Request → Permission → Base candidates → Variant transforms → Chaos transforms → Conflict resolution → Effective Ruleset Final Validation → Stage → Effects → Post-effect validation → Commit/Abort → Publish events → Objective evaluation → Replay record.

**Boss Proposal Track:** Proposal → Engine truth verification → Challenge window → Proposal resolution → reward/penalty. Proposal không được gửi qua ordinary Action Track và không trực tiếp thay đổi Match State. Challenge không quyết định legality; Engine vẫn reject nội dung/action invalid dù không có Challenge.

Fake Clue chỉ tác động presentation/information layer. Hidden Rule vẫn là rule thật trong authoritative ruleset.

### Transaction invariant

MVP dùng deep-copy staged state: clone authoritative state → apply primary action và triggered effects lên staged copy → validate staged result → atomic commit hoặc discard. Không partial commit. Event bus chỉ nhận committed events sau commit và không giữ gameplay state. Effect queue cần deterministic ordering, chain-depth/trigger-count limit và loop guard.

### Determinism and replay

Mọi randomness phải đi qua seeded RNG; tách domain cho map, gameplay/combat, reward, boss behavior và boss presentation. Không dùng global/random calls ngoài RNG service. Replay ghi initial state, module/rule/content versions, seed và RNG state/outcomes, player/boss commands, challenge events, event sequence và state hashes.

### Implementation constraint

Không triển khai custom rule editor, generalized resolver phức tạp, Minimax/MCTS hay C#/GDExtension trước khi có nhu cầu được chứng minh bằng profiling/playtest. Ưu tiên build vertical slice Chess → Action/Transaction → Replay → một Chaos Rule.
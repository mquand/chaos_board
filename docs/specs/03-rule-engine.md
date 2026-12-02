# 03 — Rule Engine Specification

> Trạng thái: Bản phục dựng từ thiết kế đã lưu; cần đối chiếu bản gốc và chuẩn hóa enum/priority.
> 

# Rule tiers

- Base Rules: do Game Module cung cấp.
- Variant Rules: biến thể dành cho game cụ thể.
- Chaos Rules: modifier có thể áp dụng đa game nếu capability tương thích.
Hidden Rule là thuộc tính visibility của rule thật, không phải tier độc lập. Troll mô tả mục đích/trình bày.

# Data model

Rule Definition bất biến: id, version, display name, category, source game, compatibility, priority, visibility, activation condition, duration, stacking/conflict policies, triggers, transformations, effects, counterplay, clue profile, balance cost và tests.
Rule Instance chứa runtime state: instance ID, definition/version, owner, activation state, duration, counters, stacks và discovery state.

# Lifecycle

REGISTERED → ELIGIBLE → ACTIVE → SUSPENDED/EXPIRED → REMOVED. Mọi transition có nguyên nhân và log.

# Processing

Lấy candidate từ Base Game, áp dụng Variant rồi Chaos transformations, resolve conflicts, gọi final validation của Game Module và safety validation của Core. Priority quyết định thứ tự xử lý, không cấp quyền bypass validation.

# Conflict & stacking

Mỗi rule khai báo stacking policy (unique, refresh, stack, replace) và conflict policy (priority winner, mutual cancel, explicit resolver). Không dùng ngẫu nhiên trừ khi rule định nghĩa rõ và dùng seeded RNG.

# Trigger/effect system

Trigger có event type, conditions, scope, max trigger count và ordering. Effect có schema, permission, deterministic order và validation. Effect Queue giới hạn chain depth, tổng trigger và phát hiện loop.

# Hidden rules & Challenge

Hidden Rule có hiệu lực thật dù người chơi chưa biết. False Claim là phát biểu sai. Fake Clue là dữ liệu trình bày đánh lạc hướng, không mutate Match State. Challenge kiểm chứng claim/proposal; không quyết định action invalid có được commit hay không.

# Transaction & determinism

Stage action và effects; validate resulting state; commit atomically hoặc abort. Chỉ sau commit mới publish events. Mọi randomness qua seeded RNG với domain tách biệt. Log rule evaluation, conflict resolution, trigger ordering, validation, effect result và state hash.

# API dự kiến

register_rule, activate_rule, deactivate_rule, get_effective_ruleset, transform_candidates, evaluate_triggers, enqueue_effect, validate_action, stage_transaction, commit_transaction, abort_transaction, reveal_rule và serialize_runtime_state.

# Việc cần khóa

Chuẩn hóa enum dùng chung giữa docs; thống nhất priority tiers (đề xuất Safety 100, System 80, Base/Variant 60, Chaos 40, Presentation 20); rà soát ví dụ priority 30 ở Rule Library.

## Canonical decisions — Audit 32 (2026-12-02)

Phần này là chuẩn áp dụng cho implementation; nếu nội dung phía trên khác nhau, ưu tiên phần này. Các quyết định dưới đây là baseline kỹ thuật được đề xuất để khóa trước khi code, chưa phải bằng chứng đã triển khai.

### Rule priority

| Priority | Class | Meaning |
| --- | --- | --- |
| 100 | Safety | Universal safety constraints |
| 80 | System | Core/system rules |
| 60 | Base / Variant | Game base rules and game-specific variants |
| 40 | Chaos | Chaos modifiers |
| 20 | Presentation | Non-authoritative presentation rules |

Priority chỉ xác định thứ tự xử lý/conflict; tuyệt đối không cấp quyền bỏ qua validation. Ví dụ Chaos Rule priority 30 được chuẩn hóa thành 40, trừ khi có quyết định riêng được ghi rõ.

### Canonical enums

- RuleTier: BASE, VARIANT, CHAOS
- Visibility: PUBLIC, HIDDEN, DISCOVERED, OWNER_ONLY
- DurationType: INSTANT, UNTIL_END_OF_TURN, TURN_COUNT, PERMANENT, CONDITION
- StackPolicy: UNIQUE, REFRESH, ADD_DURATION, STACK_LIMITED
- ConflictPolicy: REJECT, OVERRIDE_BY_PRIORITY, MERGE, COEXIST
- ActionStatus: REQUESTED, PENDING, COMMITTED, REJECTED, ABORTED
- ContentStatus: DRAFT, REVIEW, APPROVED, DEPRECATED, RETIRED

Các enum bổ sung cần registry/schema trung tâm: ProposalStatus, ChallengeResult, MatchPhase, EffectExecutionStatus và RuleInstanceLifecycle. EffectType là registry/allowlist có version, không bắt buộc là closed enum.

### Validation ownership và Action pipeline

- Game Module sở hữu base-game legality và game-specific invariants.
- Rule Engine sở hữu effective-ruleset legality, transformed-action legality và rule conflict constraints.
- Core/Transaction Coordinator sở hữu permission, state-version check, universal safety invariants, staged-state validation và atomic commit.

Pipeline chuẩn: Action Request → Permission Check → Candidate Generation → Variant Transformation → Chaos Transformation → Conflict Resolution → Effective Ruleset Final Validation → Transaction Staging → Effect Processing → Post-effect Validation → Commit/Abort → Event Publication → Objective Check → Replay Log.

Không publish gameplay events trước commit. Transaction stage cả action chính lẫn chuỗi effects; validate trạng thái staged cuối cùng rồi mới commit atomically.

### Proposal Track tách biệt

Boss Proposal → Truth Verification bằng Rule Engine → Challenge Window → Resolve Proposal → Reward/Penalty. Proposal không đi vào Action pipeline và không có quyền mutate Match State. Nếu proposal/action bất hợp lệ, Engine từ chối bất kể người chơi có Challenge hay không; Challenge chỉ ảnh hưởng reward/penalty.

Fake Clue chỉ là presentation data, không mutate Match State. Hidden Rule là rule thật đang active nhưng chưa được biết; False Claim là phát biểu sai về rule/proposal.

### Determinism

Mọi random outcome phải qua seeded RNG với domain tách biệt. Replay phải lưu seed/domain state hoặc random outcomes đủ để tái lập, phiên bản module/rule/content và state hash.
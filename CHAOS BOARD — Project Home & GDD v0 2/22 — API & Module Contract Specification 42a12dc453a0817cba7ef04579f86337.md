# 22 — API & Module Contract Specification

**Version:** 0.1 · Draft

## 1. Purpose

Định nghĩa ranh giới giao tiếp giữa Core, Game Module, Rule Engine, Boss/AI, UI và Infrastructure. Tên hàm dưới đây là contract đề xuất, không khẳng định đã tồn tại trong code.

## 2. Ownership

- Core: lifecycle trận đấu, action orchestration, transaction, deterministic services.
- Game Module: game-specific state, candidate generation, base legality, objectives, serialization.
- Rule Engine: active rules, transformations, conflict resolution, effective validation.
- Boss/AI: tạo quyết định/claim/proposal qua public command; không ghi state trực tiếp.
- UI: render state và gửi player intent.
- Infrastructure: persistence, replay storage, platform services.

## 3. Game Module Contract

Đề xuất interface:

- get_metadata()
- create_initial_state(config, rng_context)
- generate_candidates(state, actor)
- validate_base_action(state, action)
- evaluate_objectives(state)
- serialize_state(state) / deserialize_state(data)
- get_capabilities()

Module trả kết quả có cấu trúc; không tự commit action. Capability phải khai báo rõ như board topology, unit ownership, turn model, capture, promotion hoặc reserve.

## 4. Rule Engine Contract

Đề xuất interface:

- register_definition(definition)
- create_instance(definition_id, config)
- build_effective_ruleset(context)
- transform_candidates(context, candidates)
- resolve_conflicts(proposals)
- validate_action(context, action)
- collect_effects(context, committed_action)

Rule Engine trả decision/result và diagnostics; transaction coordinator mới sở hữu commit.

## 5. Action Contract

Action request gồm action_id, actor_id, action_type, payload, source, expected_state_version và optional correlation_id. Validation result gồm accepted/rejected, reason_code, diagnostics và staged effects. Không tin client-supplied legality.

## 6. Transaction Contract

- Begin từ authoritative state version.
- Stage primary action và triggered effects.
- Validate toàn bộ staged result.
- Commit atomically hoặc abort.
- Publish committed events sau commit.
- Reject stale state version; không partial commit.

## 7. Event Contract

Event immutable, versioned, có event_id, match_id, sequence, type, schema_version, payload và causation/correlation IDs. Event là thông báo, không phải nguồn state độc lập.

## 8. Error Model

Dùng stable error codes: INVALID_ACTION, PERMISSION_DENIED, RULE_CONFLICT, FINAL_VALIDATION_FAILED, STALE_STATE, TRANSACTION_ABORTED, INVALID_CONTENT, SERIALIZATION_FAILED. Tránh phụ thuộc UI vào raw error strings.

## 9. Dependency Rules

- Core không import UI.
- Game Module không gọi UI.
- UI không sửa state.
- Boss không truy cập private engine internals.
- Infrastructure không quyết định gameplay legality.
- Module-to-module calls đi qua contract được công bố.

## 10. Compatibility & Versioning

Version public contracts; additive optional fields ưu tiên backward compatibility. Breaking change cần schema version bump, migration notes và consumer tests.

## 11. Acceptance Criteria

- [ ]  State ownership rõ ràng.
- [ ]  Public APIs có input/output/error semantics.
- [ ]  Transaction là đường duy nhất commit gameplay.
- [ ]  Event chỉ publish sau commit.
- [ ]  Không có dependency vòng.
- [ ]  Contract có version và test.

## Canonical contract addendum — Audit 32 (2026-12-02)

Phần này làm rõ contract ownership và execution semantics. Tên API vẫn là đề xuất cho tới khi có implementation; không được hiểu là các hàm đã tồn tại.

### Canonical ownership

| Concern | Owner | Non-owner constraints |
| --- | --- | --- |
| Base legality and game invariants | Game Module | Core/Rule Engine không hardcode luật Chess |
| Effective ruleset and transformed legality | Rule Engine | Boss/UI không tự quyết định legality |
| Permission, state version, staged validation, commit | Core Transaction Coordinator | Module không tự commit |
| Presentation and player intent | UI | UI không mutate Match State |
| Claims, proposals, behavior policy | Boss/AI | Boss không truy cập private state ngoài quyền được cấp |
| Persistence and replay storage | Infrastructure | Infrastructure không quyết định gameplay legality |

### Action execution contract

Action request phải có action_id, actor_id, action_type, payload, source, expected_state_version và correlation_id tùy chọn. Server/Core tự xác minh legality; không tin client-supplied legal flag hoặc candidate list.

Execution order chuẩn: permission → candidate generation → variant transform → chaos transform → conflict resolution → effective-ruleset validation → transaction stage → effect processing → post-effect validation → commit/abort → event publication → objective evaluation → replay logging.

Transaction coordinator stage cả primary action và triggered effects trên state copy/versioned workspace. Chỉ commit khi toàn bộ staged state hợp lệ. Stale state version, validation failure hoặc effect failure dẫn tới abort toàn bộ; không partial commit. Publish immutable, versioned events sau commit.

### Proposal and Challenge contract

Proposal là message/command riêng, không phải ActionRequest. Proposal verifier đọc authoritative Rule Engine state và trả verdict + evidence/diagnostics. Challenge window chỉ cho phép player contest claim/proposal. Proposal resolution xử lý reward/penalty; không có nhánh nào cho phép proposal mutate board state trực tiếp.

Challenge không phải validation bypass: illegal action luôn bị reject. Fake Clue chỉ thuộc information/presentation model, không ghi Match State. Hidden Rule là active rule có authoritative definition dù chưa discover.

### Required result semantics

Mỗi validation/evaluation result tối thiểu gồm status, stable reason_code, diagnostics và optional staged effects/proposal evidence. UI hiển thị localized message từ reason_code; không phụ thuộc raw error string.

Stable action/error outcomes: REQUESTED, PENDING, COMMITTED, REJECTED, ABORTED; reason codes tối thiểu INVALID_ACTION, PERMISSION_DENIED, RULE_CONFLICT, FINAL_VALIDATION_FAILED, STALE_STATE, TRANSACTION_ABORTED, INVALID_CONTENT, SERIALIZATION_FAILED.

### Canonical enum registry

Dùng duy nhất enum registry trong Core/content schema: RuleTier (BASE, VARIANT, CHAOS), Visibility (PUBLIC, HIDDEN, DISCOVERED, OWNER_ONLY), DurationType (INSTANT, UNTIL_END_OF_TURN, TURN_COUNT, PERMANENT, CONDITION), StackPolicy (UNIQUE, REFRESH, ADD_DURATION, STACK_LIMITED), ConflictPolicy (REJECT, OVERRIDE_BY_PRIORITY, MERGE, COEXIST), ActionStatus (REQUESTED, PENDING, COMMITTED, REJECTED, ABORTED), ContentStatus (DRAFT, REVIEW, APPROVED, DEPRECATED, RETIRED). Các enum ProposalStatus, ChallengeResult, MatchPhase, EffectExecutionStatus và RuleInstanceLifecycle cần được thêm vào schema trước implementation.

### Contract versioning

Public API có contract_version và schema_version. Breaking change phải bump version, migration notes và consumer/contract tests. Additive optional fields được ưu tiên để giữ backward compatibility.
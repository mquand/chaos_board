# 11 — Content & Data Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Data contract proposal; schema cần implement và validate

## 1. Mục tiêu

Chuẩn hóa authoring, validation, loading, versioning và phân phối content. Content data-driven nhưng không được phép vượt qua Core safety checks.

Phạm vi: Game Modules, Rules, Bosses, Artifacts, Events, Nodes, Encounters, Rewards, currencies, unlocks, localization và DLC packs.

## 2. ID và Naming

Dùng lowercase namespace, snake_case, stable ID và không tái sử dụng ID đã retire. Tham chiếu chéo bằng ID, không bằng display name.

Canonical examples:

- game.chess
- rule.base.chess.standard
- rule.variant.chess.example
- rule.chaos.chess.backward_pawns
- boss.rulebreaker
- artifact.referees_badge

Đây là chuẩn đề xuất. Các ID cũ như chaos.backward_pawns và CHESS_MOV_BACKWARD_PAWNS cần migration map; không đổi âm thầm ID đang được save/replay tham chiếu.

## 3. Content Pack Manifest

Mỗi pack khai báo:

- pack_id, pack_version.
- minimum_core_version và compatibility range.
- dependencies và conflicts.
- entitlement_id nếu là DLC.
- content_entries.
- localization_bundle.
- asset_manifest.
- signature/hash nếu pipeline yêu cầu.

Core load content qua registry/API. DLC không import hoặc mutate Core internals.

## 4. Schema chung

Mỗi content record có id, schema_version, content_version, name_key, description_key, tags, source_pack, compatibility, unlock_conditions và optional debug_metadata.

Không lưu executable script tùy ý trong JSON/content. Behavior chỉ dùng action/effect/condition types đã đăng ký và whitelist.

## 5. Rule Definition và Instance

Rule Definition immutable, gồm:

- id, tier, game_module_id.
- priority.
- activation_conditions.
- affected_action_types.
- candidate_transformers và validators.
- triggers và effects.
- duration_policy, stack_policy, conflict_tags.
- compatibility_tags, information_visibility.
- challenge_metadata, budget_cost, ui_metadata.

Rule Instance runtime giữ charges, remaining turns, owner và trigger counters. Không ghi runtime state ngược vào Definition.

## 6. Boss và Artifact Schema

Boss record gồm phase definitions, personality parameters, allowed rule pool, ability IDs, claim/proposal/fake-clue templates, behavior memory policy, reward table, telegraph policy và information permissions.

Claim phải tham chiếu truth source/verifier. Text template không tự quyết định verdict.

Artifact gồm rarity, trigger, effect IDs, charges/cooldown, stack policy, compatibility, visibility, UI metadata và acquisition rules.

Board Anchor là Artifact identity; underlying behavior là Effect riêng, ví dụ prevent board transform hoặc lock tile position.

## 7. Node, Encounter và Reward

Node: type, encounter pool, difficulty band, entry/exit conditions, reward table và map generation tags.

Encounter: game module, boss, active/fixed rules, rule budget, objective, starting state, difficulty modifiers và completion conditions.

Reward: type, quantity, selection policy, rarity weights, duplicate policy và unlock target. Random table cần seeded RNG, validate weights/ranges/fallback.

## 8. Canonical Enums

Định nghĩa enum duy nhất trong Core schema; các docs tham chiếu, không tự tạo biến thể:

- RuleTier: BASE, VARIANT, CHAOS.
- Visibility: PUBLIC, HIDDEN, DISCOVERED, OWNER_ONLY.
- DurationType: INSTANT, UNTIL_END_OF_TURN, TURN_COUNT, PERMANENT, CONDITION.
- StackPolicy: UNIQUE, REFRESH, ADD_DURATION, STACK_LIMITED.
- ConflictPolicy: REJECT, OVERRIDE_BY_PRIORITY, MERGE, COEXIST.
- ActionStatus: REQUESTED, PENDING, COMMITTED, REJECTED, ABORTED.
- ContentStatus: DRAFT, REVIEW, APPROVED, DEPRECATED, RETIRED.

Tên cuối cùng cần chốt trong code. Priority là ordering, không phải permission.

## 9. Validation Pipeline

1. Parse.
2. Validate schema version.
3. Required fields/types.
4. Stable IDs/duplicates.
5. Reference resolution.
6. Dependency/conflict graph.
7. Enum values.
8. Whitelisted action/effect/condition types.
9. Core/Game Module compatibility.
10. Priority/duration/stack/conflict policies.
11. Localization và asset references.
12. Rule interaction tests.
13. Build deterministic registry.
14. Emit report; fail closed khi có critical error.

Không load partial content khi dependency critical thiếu.

## 10. Localization và Assets

Text tách khỏi logic bằng stable keys. Hỗ trợ pluralization, placeholders, fallback language. Boss dialogue, rule descriptions, tutorial và accessibility labels đều cần localization.

Asset manifest khai báo asset_id, path, type, hash, import settings, license/source, platform constraints và fallback. Missing asset phải có fallback hoặc lỗi validation.

## 11. Save/Replay Compatibility

Lưu Core version, Game Module version, content pack IDs/versions, Rule definition versions, RNG seed/domain state, migration version và content registry hash.

Không sửa nội dung cũ tại chỗ nếu làm replay đổi kết quả. Dùng version bump và migration rõ ràng.

## 12. Authoring Workflow

Designer tạo entry từ template → schema validation → lint → compatibility test → Rule interaction test → localization review → UX review → balance review → approval → pack build/hash → in-game smoke test → release.

## 13. Acceptance Criteria

- [ ]  Mọi entry có stable ID và schema version.
- [ ]  Definition/Instance tách biệt.
- [ ]  Không có executable content tùy ý.
- [ ]  Manifest dependency/conflict được validate.
- [ ]  Canonical enums dùng thống nhất.
- [ ]  Cross-reference resolve được.
- [ ]  Localization/assets được lint.
- [ ]  Save/replay xác định content version.
- [ ]  DLC đăng ký qua API, không sửa Core.

## 14. Open Questions

- JSON, Godot Resources hay hybrid.
- Có cần custom editor trong giai đoạn sau.
- Signature/anti-tamper cho offline content.
- Mod support có ngoài MVP không.

## Canonical schema decisions — Audit 32 (2026-12-02)

Phần này là schema baseline dùng chung; nếu ví dụ/enum ở phần trên khác nhau, ưu tiên nội dung tại đây. Chưa có nghĩa là schema đã được implement hoặc content đã được duyệt.

### Canonical identifiers

Dùng lowercase namespaced snake_case. ID mới của Backward Pawns là `rule.chaos.chess.backward_pawns`. Các ID cũ chỉ là migration aliases, không tái sử dụng cho content mới. Namespace theo entity type: `rule.*`, `boss.*`, `artifact.*`, `effect.*`, `game.*`, `pack.*`.

### Canonical enums

- RuleTier: BASE, VARIANT, CHAOS
- Visibility: PUBLIC, HIDDEN, DISCOVERED, OWNER_ONLY
- DurationType: INSTANT, UNTIL_END_OF_TURN, TURN_COUNT, PERMANENT, CONDITION
- StackPolicy: UNIQUE, REFRESH, ADD_DURATION, STACK_LIMITED
- ConflictPolicy: REJECT, OVERRIDE_BY_PRIORITY, MERGE, COEXIST
- ActionStatus: REQUESTED, PENDING, COMMITTED, REJECTED, ABORTED
- ContentStatus: DRAFT, REVIEW, APPROVED, DEPRECATED, RETIRED

Các enum bổ sung cần định nghĩa tại schema trung tâm trước khi subsystem dùng đến: ProposalStatus, ChallengeResult, MatchPhase, EffectExecutionStatus, RuleInstanceLifecycle. EffectType dùng registry/allowlist có version và schema validation.

### Priority policy

Safety 100, System 80, Base/Variant 60, Chaos 40, Presentation 20. Priority chỉ quyết định ordering/conflict resolution; không thể cấp permission hoặc bypass final validation. Không chấp nhận priority Chaos 30 trong content mới.

### Validation ownership

Game Module validate base legality và game invariants; Rule Engine validate effective ruleset và transformed legality; Core/Transaction Coordinator kiểm tra permission, state version, universal safety invariants, staged result và atomic commit.

### Content namespace and unresolved references

Boss/Artifact/Rule/Effect là các entity riêng, không dùng display name làm reference. Ví dụ Loaded Dice cần namespace riêng nếu xuất hiện vừa là Boss ability vừa là Artifact. Contract, Decoy, Mimic, Echo Effect, Gravity Zone và Ownership Lock chưa được xem là content hợp lệ cho tới khi có schema definition, stable ID, compatibility và tests. Board Anchor là Artifact identity; behavior của nó tham chiếu Effect riêng.

### Compatibility

Save/replay phải pin Core, Game Module, content pack và Rule Definition versions. Không sửa behavior của một content version đã phát hành theo cách làm thay đổi replay cũ; dùng version bump và migration.
# 12 — QA, Testing & Validation Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Test strategy; coverage targets cần chốt theo MVP

## 1. Mục tiêu

Đảm bảo gameplay deterministic, legality không bị bypass, Rule interactions có thể kiểm thử, save/replay đáng tin cậy và Chaos không tạo lỗi không thể giải thích.

## 2. Test Pyramid

1. Unit: condition, transformer, validator, effect, RNG, serialization.
2. Contract: Game Module/Core, Rule/Engine, UI/action API.
3. Integration: action pipeline, transaction, Challenge, Boss, progression.
4. System: complete match/run/save/load/replay.
5. Exploratory playtest: clarity, fairness, pacing, exploits.
6. Compatibility: content packs, migrations, platforms.

## 3. Critical Invariants

Automated tests bắt buộc:

- Rejected/aborted action không đổi authoritative Match State.
- Candidate generation không đồng nghĩa final legality.
- Final Validation luôn chạy.
- Challenge không quyết định action illegal có commit không.
- Fake Clue không mutate Match State.
- Boss/UI không mutate Match State trực tiếp.
- Effect ordering deterministic.
- Effect chain có depth/loop guard.
- Event chỉ publish sau commit.
- Replay cùng version/seed/input tạo cùng state hash.
- Hidden information không leak qua UI/log/API trái quyền.
- RNG domains không vô tình dùng chung state.
- Content pack lỗi critical phải fail closed.

## 4. Chess Module Test Matrix

Bao phủ legal/illegal moves từng piece; check, checkmate, stalemate; castling rights/attacked squares/blockers; en passant timing/expiry/discovered check; promotion; draw claims và automatic draws; insufficient material/dead position; repetition identity; 50-move claim và 75-move automatic; precedence checkmate trước 75-move automatic khi cùng nước đi.

Dùng known-position fixtures và differential tests với implementation chuẩn ở position không có Chaos Rules.

## 5. Rule Engine Tests

Unit: condition evaluation, candidate transformation, priority ordering, conflict resolution, duration, stack, trigger matching, effect queue, permission và final validation.

Integration: Base+Variant+Chaos composition, activation/deactivation, hidden visibility, Challenge truth verification, Proposal Track tách ordinary Action pipeline, transaction rollback, trigger chain cap và deterministic simultaneous effects.

Property/fuzz tests: không crash, không commit illegal action, không invalid state sau commit, không infinite trigger loop, serialization round-trip bảo toàn state.

## 6. Rule Interaction Matrix

Mỗi Rule có standalone test, pairwise tests với Rule liên quan và high-risk triple combinations. Risk tiers:

- Low: presentation/metadata.
- Medium: candidate transformation đơn giản.
- High: board transform, ownership, turn order, extra turn, hidden info, effect chain, transaction mutation.

Rule High risk cần explicit interaction matrix và sign-off.

## 7. Challenge và Boss Tests

- Truthful/false claim cho verdict đúng.
- Không Challenge thì legality vẫn do Engine quyết định.
- Illegal proposal không mutate state bất kể người chơi Challenge.
- Challenge success/failure cập nhật resource/reward theo policy.
- Simultaneous windows deterministic.
- Fake clue không thành authoritative evidence trái policy.
- Boss không biết hidden info trái quyền.
- Boss memory chỉ dùng observable behavior.
- Contract terms hiển thị trước confirmation.

## 8. Transaction và Event Tests

Stage primary action + effects trên staged state; post-effect validation; commit toàn bộ hoặc abort toàn bộ; không publish event trước commit; abort không để lại event giả; crash/reload boundary không tạo partial commit; event consumer không mutate source state.

## 9. Save, Replay và Migration

Test save/load round-trip, corrupt save recovery, version migration, unknown content behavior, replay determinism, state hash checkpoints, missing asset fallback và first divergent event report.

## 10. Bot và Performance

Test legal action compliance, deterministic decisions, hidden info permissions, benchmark tactical fixtures, search budget cap và profiling p50/p95 cho action pipeline, candidate generation, effect queue, AI decision, save/load.

Không chốt millisecond target trước khi chọn target hardware; tạo baseline rồi đặt budget.

## 11. UI/UX Tests

Legal move highlight khớp Core; selection reconcile sau state update; Challenge panel đúng cost/deadline/claim; Active Rule và Boss Claim phân biệt; hidden info không leak; animation skip không đổi gameplay; keyboard navigation/remapping; UI scale, colorblind-safe, reduce motion và localization overflow.

## 12. Playtest Protocol

Mỗi session ghi build/version, seed, content pack versions, player cohort, mode, encounter, active rules, nhiệm vụ quan sát, thời lượng, quit point, confusion, exploit, fairness feedback và Challenge comprehension.

Tách bug, balance feedback và preference. Một phản hồi đơn lẻ không đủ làm căn cứ thay Rule.

## 13. Bug Severity

- S0 Critical: state corruption, economy/progression exploit, illegal action commit, data loss.
- S1 High: crash/blocker, replay desync, hidden information leak, soft-lock.
- S2 Medium: defect có workaround hoặc display sai không làm sai state.
- S3 Low: visual/audio polish và minor text/layout.

Bug report cần reproduction steps, expected/actual, build, seed, logs và save/replay artifact.

## 14. Release Gates

Không release nếu còn S0/S1, critical invariant fail, save migration/replay fail, content manifest fail, Rule High risk chưa test/sign-off hoặc performance vượt budget đã thống nhất.

## 15. Acceptance Criteria

- [ ]  Automated tests chạy trong CI.
- [ ]  Critical invariants được test.
- [ ]  Chess edge cases có fixtures.
- [ ]  Rule interaction matrix được duy trì.
- [ ]  Transaction rollback/commit được test.
- [ ]  Replay deterministic pass.
- [ ]  Migration test cho mọi version hỗ trợ.
- [ ]  Boss permissions được test.
- [ ]  Playtest protocol và severity được dùng thống nhất.
- [ ]  Release gates có thể kiểm tra tự động.

## 16. Open Questions

- Framework test GDScript và CI runner.
- Target hardware/performance budgets.
- Pairwise/triple Rule combinations chạy trong CI.
- Telemetry/privacy policy cho playtest và production.
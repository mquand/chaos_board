# 32 — Cross-Document Technical Audit & Canonical Decisions

**Project:** CHAOS BOARD
**Version:** 0.1 — Audit baseline
**Scope:** Documents 01–31 in the CHAOS BOARD Notion project
**Status:** Static document audit; no source code or playable build was available for implementation verification.

## 1. Executive Summary

Đã đọc và đối chiếu nội dung 31 tài liệu. Bộ tài liệu có định hướng nhất quán ở các nguyên tắc cốt lõi: Engine là truth source; illegal action không commit; Challenge không quyết định legality; transaction commit nguyên tử; Rule Definition immutable; gameplay deterministic; Boss/UI không mutate authoritative state.

Tuy nhiên, tài liệu chưa đủ điều kiện làm implementation contract cuối cùng. Có các điểm cần chuẩn hóa trước khi chia task code, đặc biệt là Rule ID, priority, enum, validation ownership, proposal/action separation và MVP scope.

**Kết luận:** Có thể bắt đầu project foundation và Chess Module prototype; chưa nên triển khai content authoring hàng loạt hoặc Rule interaction phức tạp trước khi khóa các contract P0.

## 2. Audit Method & Limitations

- Đối chiếu cấu trúc, thuật ngữ, pipeline, schema và quyết định giữa 01–31.
- Phân biệt nguyên tắc đã được nhắc nhất quán với đề xuất cần phê duyệt.
- Không xác nhận bất kỳ behavior nào đã tồn tại trong code.
- Tài liệu 01–08 được ghi rõ là bản phục dựng từ ngữ cảnh/thiết kế đã lưu, không phải bản gốc được phục hồi nguyên văn. Cần đối chiếu nguồn gốc nếu có.
- Tài liệu 09–31 là draft specification; chưa được xác minh bằng build, automated tests hoặc playtest.

## 3. Findings — P0: Must Resolve Before Core Implementation

### AUD-001 — Rule ID Convention Mismatch

**Evidence:** 04 nêu hai ID cho Backward Pawns: `chaos.backward_pawns` và `CHESS_MOV_BACKWARD_PAWNS`; 11 đã đưa ra canonical namespace ví dụ `rule.chaos.chess.backward_pawns`.

**Decision đề xuất:**

- Canonical ID: `rule.chaos.chess.backward_pawns`.
- Quy ước: lowercase namespace + snake_case; ID không phụ thuộc display name hoặc ngôn ngữ.
- Legacy IDs chỉ được giữ làm migration aliases; không dùng làm ID mới.
- Không tái sử dụng ID đã retired.

**Required changes:** 03, 04, 08, 11, 24, 30 và content authoring templates.

### AUD-002 — Rule Priority Mismatch

**Evidence:** 03 đề xuất tier ordering Safety 100, System 80, Base/Variant 60, Chaos 40, Presentation 20; 04 có ví dụ Backward Pawns dùng priority 30.

**Canonical priority proposal:**

| Priority | Tier | Meaning |
| --- | --- | --- |
| 100 | Safety | Invariants và safety constraints |
| 80 | System | Core/system resolution |
| 60 | Base / Variant | Game foundation và game-specific variant |
| 40 | Chaos | Chaos transformations |
| 20 | Presentation | Presentation-only behavior |

**Rules:**

- Priority chỉ xác định thứ tự xử lý, không cấp quyền.
- Không priority nào được bypass permission, final validation hoặc transaction checks.
- Cùng priority phải có deterministic tie-break policy; đề xuất stable registration order hoặc explicit resolver, tuyệt đối không dựa vào thứ tự dictionary không ổn định.
- Priority 30 trong ví dụ cũ phải được sửa thành 40 nếu đó là Chaos Rule thông thường; ngoại lệ phải có rationale và test.

### AUD-003 — Canonical Enum Divergence

**Evidence:** 03 yêu cầu chuẩn hóa enum; 04 ghi nhận enum divergence; 08 liệt kê glossary/enum appendix còn thiếu; 11 đưa ra enum proposal nhưng chưa bao phủ toàn bộ runtime states.

**Canonical enum baseline đề xuất lấy từ 11:**

| Enum | Canonical values |
| --- | --- |
| RuleTier | BASE, VARIANT, CHAOS |
| Visibility | PUBLIC, HIDDEN, DISCOVERED, OWNER_ONLY |
| DurationType | INSTANT, UNTIL_END_OF_TURN, TURN_COUNT, PERMANENT, CONDITION |
| StackPolicy | UNIQUE, REFRESH, ADD_DURATION, STACK_LIMITED |
| ConflictPolicy | REJECT, OVERRIDE_BY_PRIORITY, MERGE, COEXIST |
| ActionStatus | REQUESTED, PENDING, COMMITTED, REJECTED, ABORTED |
| ContentStatus | DRAFT, REVIEW, APPROVED, DEPRECATED, RETIRED |

**Additional enums still required before implementation:** ProposalStatus, ChallengeResult, MatchPhase, EffectExecutionStatus và RuleInstanceLifecycle. EffectType nên là registry/allowlist có version, không nhất thiết là một enum đóng nếu content cần mở rộng.

**Mapping cần áp dụng:**

- Stack `STACK` → `STACK_LIMITED` nếu có giới hạn; nếu không giới hạn phải có quyết định riêng.
- Stack `REPLACE` → dùng conflict resolution hoặc explicit replacement behavior; không coi là StackPolicy mặc định.
- Conflict `MUTUAL_CANCEL` → biểu diễn bằng resolver/policy cụ thể, không tạo enum riêng nếu có thể mô hình bằng REJECT.
- Conflict `PRIORITY_WINNER` → `OVERRIDE_BY_PRIORITY`.
- Conflict `EXPLICIT_RESOLVER` → resolver ID/strategy được đăng ký, không phải giá trị enum chung.

### AUD-004 — Validation Ownership & Action Pipeline

**Risk:** Nếu Game Module, Rule Engine và Core đều được mô tả là nơi “final validate” mà không phân vai, có thể dẫn đến validation trùng, thiếu validation hoặc một module vô tình override safety.

**Canonical responsibility:**

- Game Module: base-game legality và game-specific invariants.
- Rule Engine: effective ruleset, transformed action legality, rule conflict và rule constraints.
- Core/Transaction Coordinator: permission, state version, universal safety invariants, staged-state validation và atomic commit.
- UI/Boss: chỉ gửi intent/claim/proposal; không xác thực thay authoritative engine.

**Ordinary Action Pipeline:**

1. Action Request.
2. Permission Check.
3. Base Game Candidate Generation.
4. Variant Transformation.
5. Chaos Transformation.
6. Conflict Resolution.
7. Effective Ruleset Validation — gồm base-game constraints, Rule Engine constraints và Core safety invariants.
8. Stage action + effects.
9. Process deterministic effect queue.
10. Post-effect validation trên staged state.
11. Commit atomically hoặc abort.
12. Publish committed events.
13. Objective check.
14. Replay log/state hash.

Final validation không thể bị bypass. Nếu bất kỳ validation nào fail, toàn transaction abort; không partial commit.

### AUD-005 — Proposal Track Must Remain Separate

**Evidence:** 01 và 06 mô tả Proposal Track riêng; 03 có thể bị hiểu nhầm nếu Challenge được đặt trong ordinary action pipeline.

**Canonical Proposal Track:**
Boss Proposal → Engine Truth Verification → Challenge Window → Resolve Proposal → Reward/Penalty.

- Proposal không phải committed Action.
- Proposal không mutate Match State.
- Illegal proposal luôn bị Engine từ chối, dù player Challenge hay không.
- Challenge chỉ ảnh hưởng reward/penalty/information outcome.
- Fake Clue chỉ là presentation data, không mutate Match State.
- Không đặt Challenge Gate sau ordinary action final validation để quyết định action có commit hay không.

## 4. Findings — P1: Resolve Before Content Expansion / MVP Lock

### AUD-006 — Referenced Content Without Complete Definitions

04 ghi nhận các tham chiếu chưa có định nghĩa đầy đủ: Contract, Loaded Dice, Decoy, Mimic, Echo Effect, Gravity Zone và Ownership Lock. Board Anchor xuất hiện như Artifact và mechanic.

**Required action:**

- Tạo canonical record cho mọi ID được tham chiếu; hoặc
- Đánh dấu NOT_IN_MVP / DEPRECATED và loại khỏi dependency của MVP.
- Tách Artifact identity khỏi Effect implementation. Ví dụ Board Anchor là Artifact; hiệu ứng lock tile/deny transform là Effect.
- Tránh trùng tên Loaded Dice giữa Boss/Artifact; dùng namespace riêng.

Không cho phép content pack APPROVED nếu có dangling IDs hoặc missing required definitions.

### AUD-007 — Challenge Economy Is Incomplete

06 đã xác định failed Challenge tiêu hao Challenge Resource và không mất lượt trong MVP; nhưng success reward/refund, cooldown, timeout, target scope và simultaneous windows chưa khóa.

**Required action:**

- Chốt cost, success reward, failure penalty, expiry behavior và refund policy.
- Định nghĩa một Challenge target và một resolution window cho MVP; multi-target/simultaneous challenge để post-MVP nếu chưa cần.
- Test case phải bao gồm challenge đúng, sai, hết hạn, target không hợp lệ và proposal bị bỏ qua.

### AUD-008 — MVP Run Scope Is Ambiguous

07 định hướng full Run 3 Areas × 4–6 Nodes; 19 cho phép “một Chaos Run ngắn hoặc chuỗi encounter tuyến tính”; 27 yêu cầu base game có basic Chaos Run.

**MVP proposal:**

- Chọn một short Chaos Run có start, một số encounter/reward node và một Boss cuối.
- Chưa yêu cầu full 3 Areas × 4–6 Nodes, toàn bộ node types hoặc meta economy hoàn chỉnh.
- Chốt số encounter/node sau vertical slice playtest.
- Không xây nhiều mode trước khi loop này chứng minh được retention/pacing cơ bản.

### AUD-009 — Technical Contracts Need One Source of Truth

22 mô tả API đề xuất; 08 mô tả architecture; 21 mô tả build sequence; các tài liệu chưa có một bảng contract/version matrix duy nhất.

**Required action:**

- 11 là nguồn chuẩn cho content schema và canonical enums.
- 22 là nguồn chuẩn cho public module/API contracts.
- 08 là nguồn chuẩn cho architecture boundaries.
- 21 là nguồn chuẩn cho implementation sequence.
- Mỗi thay đổi schema/API phải ghi version, migration impact và consumer tests.
- Tên hàm trong 22 là đề xuất cho tới khi được implement; không coi là API đã tồn tại.

### AUD-010 — Save, Replay & RNG Contract Needs Exact Semantics

24 yêu cầu seed, RNG domain/state policy, actions, challenge decisions và state hashes. 08/10/11/21/25 cũng đề cập determinism nhưng chưa có một định nghĩa byte-level hoặc algorithm-level thống nhất.

**Required action:**

- Chốt PRNG algorithm và version.
- Chốt domain names, seed derivation và cách lưu RNG state/counter.
- Chốt canonical serialization/hash algorithm.
- Chốt replay compatibility: same code/content version deterministic; cross-version replay chỉ hỗ trợ khi có compatibility adapter hoặc replay interpreter được kiểm chứng.
- Ghi rõ random outcomes có được log trực tiếp hay tái tạo bằng RNG state; tránh vừa log kết quả vừa vô tình consume RNG lần hai.

## 5. Findings — P2: Production Readiness Gaps

- **AUD-011 — Roadmap is not a dated schedule:** 19 là milestone plan, chưa có team capacity, estimate, owner hoặc release target. Không tự gán ngày.
- **AUD-012 — Platform/Performance target undecided:** 09 ưu tiên PC desktop cho MVP, nhưng 26 chưa khóa OS/hardware/FPS/load budgets. Cần xác nhận target platform trước khi performance gate.
- **AUD-013 — CI/CD provider undecided:** 23 có pipeline requirements nhưng chưa có provider, runner, export matrix hoặc secret strategy cụ thể.
- **AUD-014 — Asset inventory is a schema, not an inventory:** 30 mới định nghĩa fields/status; chưa có asset records, source files hoặc license evidence.
- **AUD-015 — Test catalog is a framework, not executable coverage:** 31 có test suites/schema; chưa có test IDs đầy đủ, fixtures, automation mapping và evidence.
- **AUD-016 — Reconstructed source documents:** 01–08 cần đối chiếu bản gốc trước khi coi là nội dung chuẩn cuối cùng.

## 6. Canonical Ownership Matrix

| Concern | Source of truth |
| --- | --- |
| Core gameplay invariants/action lifecycle | 01 |
| Chess legality | 02 |
| Rule processing/lifecycle/priority | 03 |
| Rule content definitions | 04 + schema in 11 |
| Cross-game module composition | 05 |
| Boss, claim, proposal, Challenge behavior | 06 |
| Run and progression | 07 |
| Architecture boundaries | 08 |
| UI behavior/presentation | 09 |
| Bot/Boss decision policy | 10 |
| IDs, enums, manifests, content schema | 11 |
| QA strategy and release gates | 12 |
| Balance values and economy policy | 13 |
| Visual/audio/narrative/accessibility/tutorial | 14–18 |
| Production sequence and milestone gates | 19 |
| Risk/ADR process | 20 |
| Implementation decomposition | 21 |
| Public API/module contracts | 22 |
| Build/CI/CD | 23 |
| Save/replay/migration | 24 |
| Security/trust boundaries | 25 |
| Performance/platform | 26 |
| Monetization/DLC | 27 |
| Release/distribution | 28 |
| Post-launch support | 29 |
| Asset inventory | 30 |
| Executable test catalog | 31 |

## 7. Remediation Plan

### Gate A — Contract Freeze

- [ ]  Adopt canonical ID convention and migration aliases.
- [ ]  Adopt priority table 100/80/60/40/20.
- [ ]  Adopt canonical enums and fill missing runtime enums.
- [ ]  Publish one authoritative Action Pipeline and separate Proposal Track.
- [ ]  Clarify Game Module / Rule Engine / Core validation ownership.
- [ ]  Resolve or remove undefined Rule/Boss/Artifact references from MVP.

### Gate B — MVP Lock

- [ ]  Select short Chaos Run scope.
- [ ]  Lock one Boss and a small tested Rule set.
- [ ]  Lock Challenge resource/reward policy.
- [ ]  Confirm PC target and minimum hardware.
- [ ]  Decide whether release target is internal prototype, demo or commercial Early Access.

### Gate C — Implementation Readiness

- [ ]  Technical spikes completed.
- [ ]  API contracts versioned.
- [ ]  Save/replay/RNG semantics fixed.
- [ ]  CI pipeline running.
- [ ]  Critical test cases have IDs and fixtures.
- [ ]  Backlog tasks link to specs and acceptance criteria.

## 8. Recommended Immediate Build Order

1. Godot project skeleton, CI smoke build and test harness.
2. Core IDs/enums/result types and immutable state snapshots.
3. Chess Module legal move generation and reference fixtures.
4. Action request + validation + transaction skeleton.
5. Deterministic replay and state hash.
6. Rule Engine with one safe transformation.
7. One Chaos Rule and high-risk regression tests.
8. Rule Inspector and board feedback.
9. One Boss Proposal/Challenge loop.
10. Basic Bot and short Run slice.

Do not begin with a large Rule Library, multiple game modules, online PvP or a full content editor.

## 9. Audit Exit Criteria

Audit can be marked resolved only when:

- Canonical decisions are accepted and reflected in source documents.
- Cross-reference validation reports no dangling IDs.
- Enum/priority/ID lint passes.
- Action and Proposal pipelines have contract tests.
- Critical invariants have automated tests.
- MVP scope is explicit and approved.
- Implementation evidence exists; documentation changes alone do not count as code verification.

## 10. Related Documents

01–31 are the audited source set. This page records cross-document findings and canonical proposals; it does not claim that the proposed fixes are already implemented in source code.
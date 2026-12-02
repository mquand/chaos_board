# CHAOS BOARD — MVP Lock & Vertical Slice Contract

**Trạng thái:** Baseline khóa phạm vi thực thi (Vertical Slice)  
**Áp dụng cho:** Phase 1 Implementation (Single-player / Local trên Godot 4)  
**Nguồn chuẩn kiến trúc & enum:** Kết hợp từ [08 — Technical Architecture](specs/core/08-technical-architecture.md), [11 — Content & Data](specs/core/11-content-and-data.md), [22 — API & Module Contract](specs/core/22-api-and-module-contract.md) và [32 — Cross-Document Technical Audit](specs/core/32-cross-document-technical-audit.md).

---

## 1. Mục tiêu Vertical Slice

Chứng minh vòng lặp cốt lõi của **CHAOS BOARD** có vui, dễ hiểu và cân bằng hay không **trước khi** mở rộng sang Roguelite Run dài, nhiều Boss hay nhiều game nền:

> *Đánh cờ chiến thuật + đọc Rule Inspector + phát hiện Hidden Rule / Boss Bluff + bấm Challenge để lật kẽo & nhận lợi thế.*

---

## 2. Phạm vi khóa cứng (IN-SCOPE vs OUT-OF-SCOPE)

### ✅ Trong phạm vi MVP (Làm ngay)
- **Topology duy nhất:** 2D Grid Board (hỗ trợ `8x8` tiêu chuẩn và `6x6` / setup midgame rút gọn để giữ nhịp 5–10 phút/trận).
- **1 Base Game:** Chess (`game.chess`) — đầy đủ legal moves, check/checkmate/stalemate, castling, en passant, promotion, repetition/50-move.
- **3 Chaos Rules mẫu (đại diện 3 nhóm):**
  1. `rule.chaos.chess.backward_pawns` (*Movement*): Tốt được đi lùi 1 ô trống; không ăn quân lùi; không dùng cho nước phong cấp; vẫn kiểm tra King safety.
  2. `rule.chaos.board.disappearing_tiles` (*Board*): Ô đánh dấu đếm ngược và biến mất sau `N` lượt (có telegraph trước). Định nghĩa rõ: không làm biến mất ô đang có Vua hoặc gây trạng thái bất hợp lệ; quân bị loại xử lý deterministic.
  3. `rule.chaos.info.fine_print` (*Information / Troll*): Một luật công khai kèm 1 ngoại lệ ẩn (`HIDDEN`) nằm sẵn trong authoritative ruleset; Boss có thể tuyên bố sai về điều khoản này.
- **1 Boss:** `boss.rulebreaker` (*The Rulebreaker*) — xuất hiện xuyên suốt cả 3 trận (từ vai trò trọng tài lươn/bluff nhẹ ở Trận 1 đến đối đầu toàn lực ở Trận 3) với scripted bluff/proposal policy + observable behavior memory.
- **Bot AI:** Legal candidate generator + **2-ply tactical check** (tránh tự thí quân lớn / sót chiếu hết 1 nước) + personality parameters (không dùng LLM).
- **Challenge Loop & Economy hoàn chỉnh (bao gồm cơ chế Cướp ngoại lệ `Fine Print`).**
- **Chuỗi chơi thử (Vertical Slice Loop — 3 trận có lựa chọn build):**
  - **Trận 1 (Skirmish Handcrafted 6×6):** Thế cờ giao tranh sớm + `Backward Pawns` + *The Rulebreaker* tung 1 `False Claim` lộ liễu để người chơi nếm mùi Challenge ngay lượt đầu.
  - **Mini-Draft sau trận (chọn 1 trong 2 đặc quyền):** Màn hình chọn nhanh 1 modifier cho trận sau (vd: mở khóa `Backward Pawns` lợi thế hơn, `+2 Challenge Tokens`, hoặc khóa bảo hộ 1 ô trung tâm không sập).
  - **Trận 2 (Skirmish Handcrafted 6×6):** `Disappearing Tiles` đặt chủ đích tại các ô trung tâm/trọng yếu + `Fine Print` giấu ngoại lệ.
  - **Mini-Draft sau trận 2 (chọn 1 trong 2 đặc quyền).**
  - **Trận 3 (Final Boss 8×8 / Showdown):** Đối đầu trực diện *The Rulebreaker* với đủ 3 Chaos Rules + đặc quyền đã draft.
- **Kiến trúc lõi:** Action Pipeline tách biệt Proposal Track, Deep-copy Staged Transaction, Deterministic Seeded RNG tách domain, State Hash & Replay Log.

### ❌ Ngoài phạm vi MVP (Hoãn / Không làm trong Phase 1)
- Đa tô-pô (`Track Graph`, `Region Graph`, `Tile Map`, `Layered Board`).
- Các game nguồn khác (Xiangqi, Shogi, Ludo, Go, Quoridor...).
- Các khái niệm chưa có schema ở Audit 32 (`Contract`, `Loaded Dice`, `Decoy`, `Mimic`, `Echo Effect`, `Gravity Zone`, `Ownership Lock`).
- Shop, Workshop, Rest, Meta Currency, Artifacts mở rộng, Custom Rule Editor.
- Online PvP, Grand Tournament, Paid Gacha, DLC, Live Ops.

---

## 3. Chốt các điểm mở P0/P1 từ Audit 32

### 3.1. Quy ước ID, Priority & Enum chuẩn
- **ID format:** `lowercase.snake_case` có namespace (`game.*`, `rule.*`, `boss.*`, `artifact.*`, `effect.*`).
- **Priority Tiers:** `Safety = 100`, `System = 80`, `Base / Variant = 60`, `Chaos = 40`, `Presentation = 20`. Priority chỉ quyết định thứ tự xử lý, **không bao giờ bypass validation**. Tie-break theo thứ tự đăng ký ổn định (`registration_order`).
- **Canonical Enums (định nghĩa duy nhất trong `core/foundation/`):**
  - `RuleTier`: `BASE`, `VARIANT`, `CHAOS`
  - `Visibility`: `PUBLIC`, `HIDDEN`, `DISCOVERED`, `OWNER_ONLY`
  - `DurationType`: `INSTANT`, `UNTIL_END_OF_TURN`, `TURN_COUNT`, `PERMANENT`, `CONDITION`
  - `StackPolicy`: `UNIQUE`, `REFRESH`, `ADD_DURATION`, `STACK_LIMITED`
  - `ConflictPolicy`: `REJECT`, `OVERRIDE_BY_PRIORITY`, `MERGE`, `COEXIST`
  - `ActionStatus`: `REQUESTED`, `PENDING`, `COMMITTED`, `REJECTED`, `ABORTED`
  - `ContentStatus`: `DRAFT`, `REVIEW`, `APPROVED`, `DEPRECATED`, `RETIRED`
  - Bổ sung cho runtime: `MatchPhase`, `ProposalStatus`, `ChallengeResult`, `EffectExecutionStatus`, `RuleInstanceLifecycle`.

### 3.2. Phân quyền Validation & Hai luồng xử lý tách biệt
- **Game Module (`modules/chess/`):** Base legality, candidate moves, chess invariants, objective evaluation.
- **Rule Engine (`core/rules/`):** Effective ruleset, candidate transformation, conflict resolution, transformed legality.
- **Transaction Coordinator (`core/transactions/`):** Permission, expected `state_version`, deep-copy staged execution, effect queue (depth/loop guard), post-effect validation, atomic commit/abort, post-commit events.

**Hai track tách biệt:**
1. **Ordinary Action Track:** `Request → Permission → Base Candidates → Variant Transform → Chaos Transform → Conflict Resolve → Effective Validation → Stage → Effects → Post-Effect Validation → Commit/Abort → Publish Events → Objective Check → Replay Log`.
2. **Boss Proposal Track:** `Boss Proposal / Claim → Engine Truth Verification → Challenge Window → Resolve Proposal → Reward/Penalty`. Proposal **không bao giờ** đi qua Action Track và không thể mutate Match State.

### 3.3. Challenge Economy (Khắc phục lỗ hổng động lực người chơi)
- **Nguyên tắc bất biến:** Engine luôn tự từ chối hành động bất hợp lệ, kể cả khi người chơi không Challenge.
- **Để người chơi có lý do rõ ràng khi bấm Challenge:**
  - **Challenge Resource:** Mỗi trận người chơi khởi đầu với **3 Challenge Tokens** (cap 5).
  - **Chi phí kích hoạt:** 1 Token để mở Challenge đối với một `Boss Claim` hoặc `Pending Proposal` trong cửa sổ phản đối.
  - **Nếu Challenge ĐÚNG (bắt được nói dối / nước đi láo):**
    - Hoàn lại 1 Token đã đặt **+ thưởng +1 Token** (tối đa tới cap).
    - Hủy proposal/tuyên bố sai, lật `HIDDEN` clause/rule liên quan sang `DISCOVERED` (nếu có).
    - **Cướp ngoại lệ (`Fine Print` Flip):** Nếu bắt trúng `Fine Print` của Boss, người chơi được quyền **áp dụng ngoại lệ đó có lợi cho phe mình** trong phần còn lại của trận (*gậy ông đập lưng ông*).
    - **Phạt Boss:** Boss mất quyền tung Bluff/Proposal trong 2 lượt tiếp theo và chịu bất lợi chiến thuật nhẹ theo encounter (vd: mất tempo/công cụ).
  - **Nếu Challenge SAI (Boss nói thật / nước đi hợp lệ):**
    - Mất 1 Token đã dùng.
    - **Không mất lượt** trong MVP.
    - Nếu là tuyên bố thật về luật ẩn, thông tin đó được ghi vào Rule Inspector để người chơi nắm rõ.

### 3.4. Determinism & Replay Baseline
- Mọi randomness qua `SeededRNG` (dùng `RandomNumberGenerator` của Godot với seed cố định + tách domain: `combat`, `boss_behavior`, `boss_presentation`).
- Replay lưu: `core_version`, `module_version`, `rule_versions`, `initial_seed`, `actions[]`, `challenges[]`, `state_hash` (SHA-256 trên canonical serialized Match State sau mỗi commit).

---

## 4. Ba cột mốc thực thi (Build Sequence)

1. **Mốc 1 — Foundation & Chess Core:**
   - `core/foundation/` (IDs, Enums, Result, SeededRNG, Canonical Hash)
   - `core/board/`, `core/units/`, `core/actions/`, `core/transactions/`, `core/events/`
   - `modules/chess/` + Unit test toàn bộ luật Chess (check, mate, stalemate, castling, en passant, promotion, draws) + Replay determinism test.
2. **Mốc 2 — Rule Engine, 3 Chaos Rules & The Rulebreaker:**
   - `core/rules/` + 3 Chaos Rules + Pairwise interaction tests.
   - `systems/challenge/` + `boss.rulebreaker` + Bot 2-ply tactical check.
3. **Mốc 3 — Vertical Slice UI & Playtest:**
   - Match Screen tối thiểu (bàn cờ 6×6 / 8×8, chọn quân, highlight nước hợp lệ từ Core, Rule Inspector phân biệt *Active Rule / Boss Claim / Clue*, Challenge Window) + màn chọn **Mini-Draft 1-trong-2** giữa các trận.
   - Chuỗi 3 trận mẫu có *The Rulebreaker* đồng hành từ Trận 1 & ô sập đặt tại vùng giao tranh trung tâm → Playtest 3–5 người để đo thời lượng trận, mức độ dễ hiểu và cảm giác khi dùng Challenge.

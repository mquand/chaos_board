# AGENTS.md — Hướng dẫn cho AI Agents làm việc trên CHAOS BOARD

Tài liệu này là hướng dẫn bắt buộc dành cho mọi AI agent (Antigravity, Codex, Claude Code, Cursor...) tham gia phát triển hoặc chỉnh sửa repository **CHAOS BOARD**.

---

## 1. Trạng thái hiện tại & Nguồn chân lý (Source of Truth)

- **Stack:** Godot 4 (`4.7+`) + GDScript, nền tảng ưu tiên PC desktop (`1280x720`, Windows/cross-platform).
- **Trạng thái repo:** Đã có cấu trúc thư mục Godot 4 (`project.godot`, `core/`, `modules/`, `content/`, `systems/`, `ui/`, `tests/`) và bộ tài liệu thiết kế tại `docs/`. Chưa có code gameplay được triển khai trừ khi thấy file `.gd` thực tế trong repo.
- **Thứ tự ưu tiên đọc tài liệu trước khi code:**
  1. [docs/MVP_LOCK.md](docs/MVP_LOCK.md) — **Phạm vi khóa cứng cho Phase 1 (Vertical Slice).** Mọi task code hiện tại phải bám file này.
  2. [docs/specs/core/32-cross-document-technical-audit.md](docs/specs/core/32-cross-document-technical-audit.md) — Các quyết định chuẩn hóa P0/P1.
  3. [docs/specs/core/08-technical-architecture.md](docs/specs/core/08-technical-architecture.md), [11-content-and-data.md](docs/specs/core/11-content-and-data.md), [22-api-and-module-contract.md](docs/specs/core/22-api-and-module-contract.md).
  4. [docs/README.md](docs/README.md) — Chỉ mục đầy đủ các tài liệu `core/`, `production/`, `deferred/`.

---

## 2. Giới hạn phạm vi MVP (KHÔNG tự ý mở rộng)

Chỉ triển khai những gì nằm trong [docs/MVP_LOCK.md](docs/MVP_LOCK.md):
- **Topology:** Chỉ `2D Grid Board` (`8x8` chuẩn và `6x6` / midgame setup).
- **Base Game:** Chỉ `game.chess` (`modules/chess/`).
- **3 Chaos Rules mẫu:**
  - `rule.chaos.chess.backward_pawns`
  - `rule.chaos.board.disappearing_tiles`
  - `rule.chaos.info.fine_print`
- **1 Boss:** `boss.rulebreaker` (*The Rulebreaker*) xuất hiện xuyên suốt 3 trận.
- **AI Bot:** Legal candidate generator + 2-ply tactical check + personality parameters.
- **Loop chơi thử:** 3 trận có Mini-Draft (chọn 1 trong 2 đặc quyền giữa trận) + cơ chế cướp ngoại lệ `Fine Print` khi Challenge đúng.

**Cấm tự ý code các phần ngoài MVP nếu user chưa yêu cầu:**
- Đa tô-pô (`Track Graph`, `Region Graph`, `Tile Map`, `Layered Board`), Xiangqi/Shogi/Ludo/Go.
- Shop, Workshop, Rest, Meta Currency, Custom Rule Editor, Online PvP, Grand Tournament, DLC/Gacha.
- Các entity chưa định nghĩa schema trong Audit 32 (`Contract`, `Loaded Dice`, `Decoy`, `Mimic`, `Echo Effect`, `Gravity Zone`, `Ownership Lock`).
- Tài liệu trong `docs/specs/deferred/`.

---

## 3. Các nguyên tắc bất biến (Non-Negotiable Invariants)

1. **Rule Engine là nguồn chân lý:** *"Boss được nói dối. Rule Engine thì không."*
2. **Không bao giờ bypass Final Validation:** Candidate move do Game Module sinh ra chỉ là pseudo-legal/ứng viên; phải đi qua Rule Transformations + Conflict Resolution + Effective Ruleset Final Validation trước khi commit.
3. **Illegal action / Illegal proposal KHÔNG BAO GIỜ mutate Match State.**
4. **Fake Clue chỉ là dữ liệu hiển thị (presentation)** — tuyệt đối không mutate Match State.
5. **Challenge không quyết định legality:**
   - Nếu Boss gửi nước đi/đề xuất sai luật, Engine **luôn tự từ chối** bất kể người chơi có bấm Challenge hay không.
   - Challenge chỉ quyết định hoàn/trừ `Challenge Token`, lật thông tin `HIDDEN` thành `DISCOVERED`, và thưởng/phạt Boss theo [docs/MVP_LOCK.md](docs/MVP_LOCK.md).
6. **Tách biệt 2 execution tracks:**
   - **Ordinary Action Track:** `Request → Permission → Base Candidates → Variant Transform → Chaos Transform → Conflict Resolve → Effective Validation → Stage → Effects → Post-Effect Validation → Commit/Abort → Publish Events → Objective Check → Replay Log`.
   - **Boss Proposal Track:** `Boss Proposal / Claim → Engine Truth Verification → Challenge Window → Resolve Proposal → Reward/Penalty`. Proposal không bao giờ đi vào Action Track.
7. **Transaction nguyên tử (Atomic):** MVP dùng deep-copy staged state (`clone → apply primary action + effect queue → post-effect validation → commit hoặc discard toàn bộ`). Không partial commit. Effect queue bắt buộc có giới hạn `chain_depth` và `trigger_count` chống lặp vô hạn.
8. **Event Bus chỉ phát sau commit:** Không publish gameplay event khi transaction chưa commit; event listeners không được giữ reference để sửa Match State trực tiếp.
9. **Determinism & Seeded RNG:** Cấm dùng `randi()`, `randf()` toàn cục trong gameplay. Mọi randomness phải qua `SeededRNG` tách domain (`combat`, `boss_behavior`, `boss_presentation`).
10. **Không dùng LLM / AI Model API** để điều khiển gameplay, Boss AI hay sinh luật.
11. **Bảo mật thông tin ẩn (Hidden Info):** Không serialize `HIDDEN` rules/clauses vào payload UI công khai hoặc log thường; UI và Boss chỉ nhận view model theo đúng quyền quan sát.

---

## 4. Ranh giới sở hữu Module & Cấu trúc thư mục

```text
core/
├── foundation/     # Typed IDs, Canonical Enums, Result/Error codes, SeededRNG, Canonical SHA-256 Hash
├── board/          # 2D Grid Board topology & tile state (không chứa logic cờ vua)
├── units/          # Unit identity, owner vs controller (tách riêng), status
├── actions/        # ActionRequest, ActionResult, candidate structures
├── rules/          # Immutable RuleDefinition, mutable RuleInstance, Registry, ConflictResolver
├── transactions/   # TransactionCoordinator, deep-copy staging, EffectQueue, atomic commit/abort
└── events/         # Post-commit immutable events & EventBus
modules/
└── chess/          # Chess Module (luật cờ vua chuẩn, candidates, check/mate/draw, objective)
content/            # Data-driven definitions: rules/, bosses/, artifacts/ (không chứa executable code tùy ý)
systems/
├── challenge/      # Proposal Track, TruthVerifier, ChallengeWindow, Challenge Token ledger
├── progression/    # (Hậu Vertical Slice) Run graph, slots/budget, economy
├── replay/         # Action/challenge log + state hash verification
└── save/           # Atomic save, checksum, backup & version migration
ui/                 # Presentation only — chỉ gửi intent & render snapshot, không mutate Match State
tests/              # unit/, integration/, fixtures/
docs/               # Tài liệu (có .gdignore để Godot bỏ qua khi import)
```

**Quy tắc phụ thuộc bắt buộc:**
- `core/` **KHÔNG** import `ui/`, `modules/chess/`, hay `systems/`. Core không được hardcode luật Chess.
- `modules/chess/` **KHÔNG** gọi `ui/`.
- `ui/` và `Boss/AI` **KHÔNG** sửa Match State trực tiếp; chỉ giao tiếp qua public Action/Proposal API.

---

## 5. Quy ước kỹ thuật chuẩn (Canonical Conventions)

- **ID Format:** `lowercase.snake_case` có namespace theo loại entity:
  - `game.chess`
  - `rule.base.chess.standard`, `rule.chaos.chess.backward_pawns`, `rule.chaos.board.disappearing_tiles`, `rule.chaos.info.fine_print`
  - `boss.rulebreaker`
  - `artifact.*`, `effect.*`
  - Không dùng lại ID cũ (`chaos.backward_pawns`, `CHESS_MOV_BACKWARD_PAWNS`) cho content mới.
- **Priority Tiers (không phải permission bypass):**
  - `100` Safety | `80` System | `60` Base / Variant | `40` Chaos | `20` Presentation
  - Cùng priority tie-break bằng `registration_order` ổn định (tuyệt đối không phụ thuộc thứ tự Dictionary không xác định).
- **Canonical Enums (định nghĩa duy nhất tại `core/foundation/`):**
  - `RuleTier`: `BASE`, `VARIANT`, `CHAOS`
  - `Visibility`: `PUBLIC`, `HIDDEN`, `DISCOVERED`, `OWNER_ONLY`
  - `DurationType`: `INSTANT`, `UNTIL_END_OF_TURN`, `TURN_COUNT`, `PERMANENT`, `CONDITION`
  - `StackPolicy`: `UNIQUE`, `REFRESH`, `ADD_DURATION`, `STACK_LIMITED`
  - `ConflictPolicy`: `REJECT`, `OVERRIDE_BY_PRIORITY`, `MERGE`, `COEXIST`
  - `ActionStatus`: `REQUESTED`, `PENDING`, `COMMITTED`, `REJECTED`, `ABORTED`
  - `ContentStatus`: `DRAFT`, `REVIEW`, `APPROVED`, `DEPRECATED`, `RETIRED`
  - Cần định nghĩa thêm trước khi dùng: `MatchPhase`, `ProposalStatus`, `ChallengeResult`, `EffectExecutionStatus`, `RuleInstanceLifecycle`.
- **Error / Reason Codes ổn định:** `INVALID_ACTION`, `PERMISSION_DENIED`, `RULE_CONFLICT`, `FINAL_VALIDATION_FAILED`, `STALE_STATE`, `TRANSACTION_ABORTED`, `INVALID_CONTENT`, `SERIALIZATION_FAILED`. UI map mã lỗi sang text hiển thị, không parse raw error string.

---

## 6. Trình tự triển khai & Yêu cầu kiểm thử (Workflow for Agents)

Làm tuần tự theo **3 cột mốc** trong [docs/MVP_LOCK.md](docs/MVP_LOCK.md):
1. **Mốc 1:** `core/foundation/` → `core/board/`, `core/units/`, `core/actions/`, `core/transactions/`, `core/events/` → `modules/chess/` + full Chess unit tests + Replay determinism test.
2. **Mốc 2:** `core/rules/` + 3 Chaos Rules + pairwise conflict tests → `systems/challenge/` + `boss.rulebreaker` + Bot 2-ply tactical check.
3. **Mốc 3:** Minimal Match UI (`ui/`) + 3-Match Vertical Slice playable.

**Checklist & Tooling tích hợp sẵn trong repo:**
- **Skills (`.agents/skills/`):** `godot-gdscript` (GDScript 2.0 static typing + style guide), `godot-4-api-pitfalls` (tránh nhầm API Godot 3), `godot-signals`, `godot-control-layout`, `godot-scene-organization`, và `chaos-board-testing`.
- **Rules (`.agents/rules/`):** [chaos-board-gdscript.md](.agents/rules/chaos-board-gdscript.md).
- **Test Framework:** `GUT v9.7.1` (tương thích Godot 4.7.x) đã cài tại `addons/gut/` (cấu hình trong `.gutconfig.json`). Viết test kế thừa `GutTest` trong `tests/unit/` và `tests/integration/`.
- **Chạy kiểm thử theo môi trường:**
  - **Máy có cài Godot:** Chạy trực tiếp trên máy bằng `./scripts/run_tests.sh` (hoặc mở GUT panel trong Godot Editor).
  - **Máy không cài Godot:** Push lên GitHub để GitHub Actions (`.github/workflows/ci.yml`) tự chạy docs check, `gdformat --check`, `gdlint`, và `godot --headless` GUT tests.
- **Lint & Config:** Cấu hình `gdtoolkit` nằm tại `.gdlintrc`.
- Không xóa `.gitkeep` ở thư mục đang còn trống; chỉ xóa khi đã có file code thật bên trong.
- Mọi Rule mới phải tách `RuleDefinition` (immutable) khỏi `RuleInstance` (mutable runtime) và có unit test độc lập + interaction test.
- Mọi bug logic phải kèm regression test fixture.
- Chỉ báo cáo test PASS khi đã **thực sự chạy được test runner trên máy có Godot hoặc trên CI** và quan sát kết quả pass sau lần sửa cuối; nếu môi trường hiện tại không có `godot` binary, phải nêu rõ là **chưa chạy kiểm chứng runtime**.

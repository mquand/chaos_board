# 04 — Chaos Rule Library Specification

> Trạng thái: Bản phục dựng khung + audit notes; cần đối chiếu thư viện luật gốc trước khi khóa.
> 

# Rule taxonomy

Movement, Capture, Piece State, Board, Turn, Information, Objective, Economy và Troll-tagged rules. Troll là tag/purpose; không mặc định là tier luật riêng.

# Required metadata

Mỗi rule có id ổn định, version, display name, description, category, source game, compatible games/capabilities, priority, visibility, activation condition, duration, stacking/conflict policy, counterplay, clue profile, rarity, balance cost, trigger limits, effects và test cases.

# Lifecycle & loadout

Catalog → unlocked → selectable → equipped → active → suspended/expired → archived. Tách Rule Definition khỏi Rule Instance. Rule Slot là số lượng rule được trang bị; Rule Budget là tổng balance cost. Đây là hai giới hạn khác nhau.

# Sample rule specifications

- Backward Pawns: Pawn có thể lùi một ô nếu trống; không capture lùi; vẫn áp dụng check và king safety.
- Shifting Tiles: ô được đánh dấu di chuyển sau countdown; cần cảnh báo; quân trên ô di chuyển cùng tile. Phải định nghĩa collision, occupied destination, board bounds và king safety.
- Betrayal: quân capture trên cursed tile đổi quyền kiểm soát trong một turn; sau đó trả về owner gốc nếu còn tồn tại; King miễn nhiễm; không trigger lặp vô hạn.
- Fine Print: rule công khai có hidden exception tồn tại trong Engine trước khi kích hoạt. Boss có thể nói dối về clause; player có thể Challenge claim cụ thể.
- Double Step: không tự động cấp En Passant; chỉ cấp nếu rule định nghĩa rõ tương tác.
- Board Anchor: phân biệt Artifact với underlying effect mechanic.

# Compatibility & balance

Rule khai báo required/excluded capabilities, board topology, unit types và objective assumptions. Không tương thích thì không được equip/activate. Balance metadata gồm complexity, power, chaos, clarity, counterplay; không thay thế playtest.

# Audit bắt buộc

- ID mismatch: chaos.backward_pawns vs CHESS_MOV_BACKWARD_PAWNS; chọn canonical ID.
- Priority mismatch: Rule Engine tier Chaos 40 nhưng ví dụ Backward Pawns dùng 30.
- Enum definitions giữa docs 03/04 phải thống nhất.
- Boss/Artifact references Contract, Loaded Dice, Decoy, Mimic, Echo Effect, Gravity Zone, Ownership Lock cần định nghĩa hoặc loại bỏ.
- Loaded Dice trùng tên khái niệm Boss Gambler; dùng namespace riêng.
- Shifting Tiles collision policy chưa đủ.
- Betrayal ownership/control timing phải rõ.
- Priority không được dùng như permission bypass.

# Acceptance checklist

Trigger xác định; không loop vô hạn; có counterplay; UI giải thích được; automated tests; không phá objective; compatibility đầy đủ; replay deterministic.

## Canonical library decisions — Audit 32 (2026-12-02)

Phần này chuẩn hóa các điểm mâu thuẫn trong ví dụ và metadata phía trên; áp dụng cho content mới. Đây là baseline thiết kế, chưa phải xác nhận đã được playtest.

### Canonical ID và priority

- Backward Pawns canonical ID: `rule.chaos.chess.backward_pawns`.
- ID cũ `chaos.backward_pawns` và `CHESS_MOV_BACKWARD_PAWNS` chỉ được giữ làm migration aliases khi cần đọc save/content cũ; không dùng làm ID mới.
- Priority chuẩn: Safety 100, System 80, Base/Variant 60, Chaos 40, Presentation 20. Priority là thứ tự xử lý, không phải quyền bypass validation. Ví dụ Chaos priority 30 đổi thành 40.

### Canonical enum values

RuleTier = BASE | VARIANT | CHAOS
Visibility = PUBLIC | HIDDEN | DISCOVERED | OWNER_ONLY
DurationType = INSTANT | UNTIL_END_OF_TURN | TURN_COUNT | PERMANENT | CONDITION
StackPolicy = UNIQUE | REFRESH | ADD_DURATION | STACK_LIMITED
ConflictPolicy = REJECT | OVERRIDE_BY_PRIORITY | MERGE | COEXIST
ActionStatus = REQUESTED | PENDING | COMMITTED | REJECTED | ABORTED
ContentStatus = DRAFT | REVIEW | APPROVED | DEPRECATED | RETIRED

Định nghĩa enum duy nhất nằm trong Core/content schema; Rule Library chỉ tham chiếu. Các enum ProposalStatus, ChallengeResult, MatchPhase, EffectExecutionStatus và RuleInstanceLifecycle cần được bổ sung trước khi implement các subsystem tương ứng.

### Canonical behavior constraints

- Backward Pawns: chỉ lùi một ô vào ô trống; không capture lùi; kiểm tra check và king safety vẫn bắt buộc.
- Shifting Tiles: trước khi implement phải chốt deterministic collision policy, occupied destination, out-of-bounds handling và king safety. Không được để một tile transform tạo trạng thái invalid rồi commit.
- Betrayal: quyền sở hữu gốc (owner) và quyền điều khiển tạm thời (controller) là hai field/khái niệm riêng. Effect áp dụng đúng một turn theo định nghĩa turn boundary; sau đó restore controller về owner nếu unit còn tồn tại. King immune; trigger phải idempotent hoặc có guard chống lặp.
- Fine Print: hidden clause tồn tại trong authoritative ruleset trước khi kích hoạt. Boss claim chỉ là nội dung cần verify, không phải nguồn sự thật.
- Double Step: không tự cấp En Passant nếu rule không khai báo rõ.
- Board Anchor là Artifact; behavior khóa board/tile là Effect riêng.

### Reference namespace và content gaps

Không dùng tên trần gây nhập nhằng giữa Boss, Artifact, Rule và Effect. Dùng namespace theo loại, ví dụ `boss.gambler.loaded_dice`, `artifact.loaded_dice_charm`, `effect.board_anchor.lock_tile`. Các tham chiếu Contract, Decoy, Mimic, Echo Effect, Gravity Zone và Ownership Lock phải có definition + schema + tests trước khi đưa vào approved content; nếu chưa có thì không được xem là content implementable.

### Acceptance gate

Rule chỉ được đánh dấu APPROVED khi có schema hợp lệ, compatibility rõ, trigger/effect deterministic, counterplay/UI clue, giới hạn loop, objective safety và automated tests. Balance metadata không thay thế playtest.
# CHAOS BOARD — Project Home & GDD v0.2

# CHAOS BOARD — Project Home

## Trạng thái tài liệu

- GDD v0.2: bản tổng quan thiết kế, trạng thái đề xuất; thông số cân bằng cần prototype/playtest.
- Specifications 01–07: bản nháp đã soạn trong các phiên trước; cần rà soát đồng bộ trước khi xem là baseline triển khai.
- Specification 08: Technical Architecture v0.1 draft; chưa được triển khai/kiểm chứng.
- Specifications 09–22: chưa soạn đầy đủ.

## Cấu trúc tài liệu

| ID | Tài liệu | Trạng thái |
| --- | --- | --- |
| GDD | Game Design Document v0.2 | Có nội dung đầy đủ |
| 01 | Core Gameplay Specification | Draft |
| 02 | Chess Module Specification | Draft |
| 03 | Rule Engine Specification | Draft |
| 04 | Chaos Rule Library Specification | Draft; cần audit đồng bộ ID/enum/priority |
| 05 | Chaos & Hybrid Gameplay Specification | Draft |
| 06 | Troll & Boss Gameplay Specification | Draft |
| 07 | Game Mode & Roguelite Progression Specification | Draft |
| 08 | Technical Architecture & Implementation Specification | v0.1 draft |
| 09–22 | Các đặc tả mở rộng | Chưa soạn đầy đủ |

## Nguyên tắc thiết kế cần giữ

- “The rules are part of the battlefield.”
- “Boss được nói dối. Rule Engine thì không.”
- Illegal action không được mutate authoritative Match State.
- Challenge không quyết định tính hợp lệ của action; Engine luôn xác thực.
- Fake Clue không mutate Match State.
- Final Validation không thể bị bypass.
- Transaction phải stage action và effect chain, validate rồi mới commit.
- Gameplay deterministic, seeded RNG, replayable.
- Không dùng LLM/AI Model để điều khiển gameplay.

---

# GDD v0.2 — Nội dung gốc

# CHAOS BOARD

## Game Design Document — Tổng quan & thiết kế hệ thống

**Phiên bản:** 0.2 — Design Direction
**Ngày:** 01/12/2026
**Trạng thái:** Bản thiết kế đề xuất; thông số cân bằng cần prototype và playtest
**Thể loại:** Strategy / Board Game / Roguelite / Bluffing / Rule Manipulation
**Nền tảng ưu tiên:** PC
**Engine định hướng:** Godot 4
**Chế độ trọng tâm:** Single-player; Local PvP và Online PvP mở rộng sau
**Góc nhìn:** 2D top-down

> **High concept:** Một game chiến thuật nơi người chơi không chỉ đấu bằng quân cờ mà còn đấu bằng luật. Mỗi trận được tạo từ một game nền, các luật biến thể và những hiệu ứng Chaos. Đối thủ có thể bluff, che giấu điều khoản hoặc đưa ra tuyên bố sai; người chơi phải quan sát, tìm bằng chứng, Challenge và khai thác kẽ hở để chiến thắng.
> 

---

# 0. Các quyết định thiết kế cốt lõi

Đây là các quyết định đề xuất để giữ dự án có bản sắc và có thể phát triển được.

| Hạng mục | Quyết định đề xuất |
| --- | --- |
| Bản sắc | Boardgame framework có luật thay đổi, không phải bộ sưu tập game cờ tách rời |
| Nhịp gameplay | Chiến thuật là chính; Chaos xuất hiện theo sự kiện, lượt hoặc điều kiện |
| Cấu hình trận | 1 Base Game + 0–2 module bổ trợ + Variant Rules + Chaos Rules |
| Hệ thống luật | Base Rules, Variant Rules, Chaos Rules; thông tin ẩn là thuộc tính của luật |
| Troll | Boss/NPC troll, người chơi thao túng luật, bluff giữa người chơi, bàn cờ troll |
| Sự thật hệ thống | Rule Engine là trọng tài cuối cùng; Boss không thể ghi một nước đi bất hợp lệ vào Match State |
| AI | Bot theo luật và heuristic; không dùng LLM/AI Model để tự sinh luật hoặc điều khiển gameplay |
| MVP | Chess + 3 luật + 1 Boss + Challenge + một vòng lặp trận ngắn |
| Multiplayer | Local trước; online và chế độ xếp hạng sau |
| Gacha | Không thuộc MVP; ưu tiên mở khóa bằng gameplay |

**Tỷ lệ nhịp chơi mục tiêu:** khoảng 70–80% thời gian dành cho suy nghĩ chiến thuật và 20–30% cho sự kiện Chaos, điều tra hoặc phản công. Đây là mục tiêu cảm giác, không phải tỷ lệ cứng trong code.

---

# 1. Tổng quan sản phẩm

## 1.1. Tên và tagline

**CHAOS BOARD**

Tagline đề xuất:

- *The rules are part of the battlefield.*
- *Know the rules. Break the rules. Catch the liar.*

Câu định vị tiếng Việt:

> Bạn không chỉ chơi một ván cờ. Bạn đang chơi một ván cờ mà luật chơi cũng đang chơi lại bạn.
> 

## 1.2. Tầm nhìn

CHAOS BOARD là một game chiến thuật bàn cờ có thể thay đổi luật. Người chơi có thể:

- Chơi các game nền khác nhau như Chess, Xiangqi, Shogi hoặc Ludo.
- Thu thập và trang bị luật biến thể.
- Kết hợp một số cơ chế từ các game khác nhau.
- Dùng luật như tài nguyên chiến thuật.
- Đối đầu Boss có phong cách troll riêng.
- Tìm hiểu luật ẩn, bắt lỗi tuyên bố sai và khai thác loophole.
- Tạo bộ luật riêng trong Custom Mode.

Game không nên trở thành:

- Một game cờ vua chỉ thêm hiệu ứng ngẫu nhiên.
- Một menu chứa hàng chục trò chơi hoàn toàn độc lập nhưng không liên kết.
- Một game mà Boss có thể gian lận vô hạn và người chơi không thể phản công.
- Một hệ thống có quá nhiều luật cùng lúc khiến người chơi không hiểu vì sao nước đi xảy ra.

## 1.3. Đối tượng người chơi

- Người thích game chiến thuật theo lượt và boardgame.
- Người thích roguelite, mở khóa và thử nghiệm build.
- Người thích puzzle, đọc manh mối và tìm loophole.
- Người thích bluff, mind game và đối đầu Boss có cá tính.

Không yêu cầu người chơi phải giỏi cờ vua từ đầu. Game cần có hướng dẫn, bộ luật đơn giản và các trận đầu dễ đọc.

## 1.4. Năm trụ cột gameplay

1. **Board Strategy:** Di chuyển quân, kiểm soát vị trí, bảo vệ mục tiêu và lập kế hoạch.
2. **Rule Collection:** Mở khóa và lựa chọn luật cho từng run hoặc trận đấu.
3. **Rule Fusion:** Kết hợp những cơ chế có nguồn gốc từ nhiều boardgame.
4. **Troll & Mind Games:** Bluff, che giấu thông tin, tuyên bố sai, hợp đồng và Challenge.
5. **Fair Chaos:** Hiệu ứng lạ nhưng có nguyên nhân, có dấu hiệu và có thể xác minh.

---

# 2. Vòng lặp gameplay tổng thể

## 2.1. Core Loop của một trận

1. **Chọn game nền:** Ví dụ Chess.
2. **Chọn bộ luật:** Trang bị Variant Rules và Chaos Rules tương thích.
3. **Xem mục tiêu:** Chiếu hết, giữ vị trí, sống sót hoặc chiếm khu vực.
4. **Bắt đầu trận:** Người chơi và đối thủ triển khai quân.
5. **Đấu chiến thuật:** Di chuyển, ăn quân, chiếm ô và dùng tài nguyên.
6. **Chaos Event:** Luật được kích hoạt, Boss đưa ra tuyên bố hoặc bàn cờ thay đổi.
7. **Điều tra / phản công:** Xem Rule Journal, kiểm tra manh mối hoặc Challenge.
8. **Kết thúc trận:** Xác định thắng, thua hoặc hòa.
9. **Nhận thưởng:** Luật, Artifact, tiền trong run, thông tin Boss hoặc cosmetic.
10. **Tiến sang trận tiếp theo:** Chọn node và xây dựng run.

## 2.2. Core Loop của Chaos Run

**Chuẩn bị → Chọn node → Đấu → Nhận thưởng → Nâng build → Boss → Kết thúc run / mở khóa**

Mỗi run nên ngắn đủ để người chơi muốn thử lại, nhưng có nhiều quyết định về luật và hướng build.

## 2.3. Nhịp của một trận tiêu chuẩn

Một trận mẫu có các giai đoạn:

- **Opening:** Giới thiệu bàn, game nền, luật đang hoạt động và mục tiêu.
- **Development:** Người chơi triển khai quân, tranh vị trí và nhận diện chiến thuật đối phương.
- **Chaos Trigger:** Một luật hoặc hành vi troll được kích hoạt.
- **Investigation:** Người chơi kiểm tra thông tin, đọc manh mối hoặc Challenge.
- **Resolution:** Luật và hành động được xác minh, trạng thái bàn được cập nhật.
- **Endgame:** Người chơi hoàn thành mục tiêu hoặc bị đối thủ đánh bại.

Mục tiêu prototype: trận tiêu chuẩn khoảng 5–10 phút. Boss trận có thể dài hơn. Thời lượng thật cần xác nhận qua playtest.

---

# 3. Cấu trúc một trận và bàn cờ

## 3.1. Match Configuration

Một trận có cấu hình:

- `base_game`: game nền, ví dụ Chess.
- `supporting_modules`: 0–2 module bổ trợ.
- `variant_rules`: luật dành riêng cho game nền.
- `chaos_rules`: luật dùng chung hoặc tương thích nhiều game.
- `boss_profile`: hành vi đối thủ nếu là PvE.
- `objective`: điều kiện thắng chính.
- `seed`: nguồn ngẫu nhiên có thể tái tạo.
- `difficulty`: mức thử thách.
- `player_loadout`: luật, Artifact và tài nguyên người chơi mang vào.

## 3.2. Nguyên tắc bàn cờ

Không phải mọi game đều cần dùng cùng một cấu trúc lưới.

- **Grid Board:** Bàn ô vuông, phù hợp Chess, Xiangqi, Shogi, Checkers.
- **Track Graph:** Đường chạy, phù hợp Ludo và Backgammon.
- **Region Graph:** Các vùng lãnh thổ, phù hợp module Go/Risk.
- **Tile Map:** Bản đồ ghép mảnh, phù hợp Carcassonne.
- **Layered Board:** Bàn có độ cao, phù hợp Santorini.

MVP chỉ cần Grid Board. Track Graph sẽ là module phát triển sau.

## 3.3. Thành phần bàn

- Ô thường.
- Ô đặc biệt.
- Chướng ngại vật.
- Cổng dịch chuyển.
- Vùng kiểm soát.
- Tường hoặc địa hình có thể phá.
- Ô nguyền rủa.
- Ô biến mất có đếm ngược.
- Tile có trạng thái ẩn hoặc bị che thông tin.

Mỗi thay đổi bàn phải được ghi vào Match State và Replay Log.

---

# 4. Các trò chơi nguồn và vai trò của chúng

CHAOS BOARD không cần tái tạo mọi trò chơi thành một game hoàn chỉnh ngay lập tức. Cần phân biệt **Full Base Game** và **Supporting Module**.

## 4.1. Nhóm ưu tiên P0 — Nền tảng gameplay

| Game nguồn | Vai trò | Dạng triển khai đề xuất |
| --- | --- | --- |
| Chess | Di chuyển chiến thuật, chiếu hết, phong cấp | Full Base Game đầu tiên |
| Xiangqi | Pháo, sông, cung và giới hạn vùng | Full Base Game giai đoạn sau |
| Shogi | Bắt quân, tái triển khai, thăng cấp | Full Base Game giai đoạn sau |
| Ludo | Xúc xắc, đường chạy, đưa quân dự bị vào | Supporting Module trước; Full Game sau nếu cần |
| Go | Bao vây, kiểm soát lãnh thổ | Territory Module trước; không cần full Go trong MVP |

## 4.2. Nhóm ưu tiên P1 — Mở rộng chiều sâu

| Game nguồn | Cơ chế nên khai thác |
| --- | --- |
| Checkers / Draughts | Chuỗi ăn quân, phong cấp |
| Stratego | Danh tính quân ẩn, suy luận cấp bậc |
| Reversi / Othello | Lật quyền sở hữu quân |
| Backgammon | Xúc xắc, chặn tuyến, xác suất |
| Quoridor | Xây tường, chặn đường |
| Santorini | Độ cao, xây và phá địa hình |
| Battleship | Tấn công vào vị trí chưa biết |

## 4.3. Nhóm ưu tiên P2 — Nguồn cơ chế bổ trợ

| Game nguồn | Cơ chế có thể chuyển hóa |
| --- | --- |
| Snakes & Ladders | Ô sự kiện, tiến/lùi, dịch chuyển |
| Pachisi | Đường chạy và vùng an toàn |
| Gomoku | Xếp chuỗi để đạt mục tiêu phụ |
| Nine Men's Morris | Tạo bộ quân và loại quân |
| Mancala | Phân phối tài nguyên |
| Carcassonne | Ghép tile và mở rộng bản đồ |
| Catan | Tài nguyên, giao dịch, xây dựng |
| Ticket to Ride | Tuyến đường và kết nối |
| Risk | Kiểm soát khu vực, tăng viện |
| Monopoly | Quyền sở hữu, thu phí và giao dịch |
| Blokus | Chiếm không gian bằng hình học |
| Mastermind | Giải mã luật hoặc thông tin ẩn |

## 4.4. Vai trò cụ thể của từng nhóm

### Chess

Dùng để dạy người chơi tư duy vị trí và giá trị quân. Đây là game đầu tiên cần làm thật chắc.

### Xiangqi

Bổ sung hình thái chiến thuật khác biệt nhờ Pháo, Sông và Cung. Không dùng chung logic di chuyển Chess.

### Shogi

Mang lại khả năng tái triển khai quân đã bắt. Đây là nguồn cơ chế mạnh cho các luật hồi sinh, dự bị và chiếm ưu thế quân số.

### Ludo

Dùng làm module tiếp viện hoặc đường chạy. Xúc xắc tạo biến số nhưng người chơi vẫn phải lựa chọn cách sử dụng kết quả.

### Go

Dùng làm lớp kiểm soát lãnh thổ. Trong giai đoạn đầu, chỉ cần vùng ảnh hưởng và điểm kiểm soát, chưa cần toàn bộ luật Go.

### Stratego

Dùng cho thông tin ẩn và suy luận. Phù hợp các trận điều tra hoặc Boss lừa thông tin.

### Reversi

Dùng làm cơ chế đổi quyền kiểm soát. Có thể tạo luật phản bội hoặc lây nhiễm.

### Quoridor

Dùng để thêm tường, mê cung và chặn lối. Rất hợp Boss Architect.

### Santorini

Dùng cho độ cao và biến đổi địa hình.

### Mastermind

Dùng làm cơ chế phá mã, suy luận điều khoản ẩn hoặc xác định luật giả.

## 4.5. Quy tắc kết hợp game

Một trận không nên kết hợp mọi game.

- Một game nền quyết định luật di chuyển chính.
- Module bổ trợ chỉ thêm một cơ chế cụ thể.
- Variant Rule chỉ áp dụng khi tương thích với Base Game.
- Chaos Rule có thể áp dụng nhiều game nhưng phải khai báo điều kiện tương thích.
- Một trận MVP không dùng quá một game nền và một module bổ trợ.

Ví dụ:

- **Chess + Shogi Module:** Quân bị bắt có thể trở thành quân dự bị.
- **Chess + Ludo Module:** Đường chạy đưa quân tiếp viện vào bàn.
- **Chess + Go Module:** Kiểm soát vùng để nhận lợi thế.
- **Xiangqi + Quoridor Module:** Đặt tường, tạo góc bắn cho Pháo.

---

# 5. Hệ thống luật

## 5.1. Ba tầng luật

### Tier 1 — Base Rules

Luật gốc của game nền:

- Cấu trúc bàn.
- Loại quân.
- Di chuyển và ăn quân.
- Thứ tự lượt.
- Các giới hạn cơ bản.
- Điều kiện thắng/thua/hòa.

Base Rules là nền tảng. Chúng không bị thay đổi tùy tiện bởi UI hoặc Boss.

### Tier 2 — Variant Rules

Biến thể riêng cho một game:

- Chỉ áp dụng cho game tương thích.
- Thay đổi một phần cách đi, ăn quân, bố trí hoặc điều kiện.
- Phải giữ nhận diện của game nền trừ khi chế độ Hybrid cho phép khác.

Ví dụ Chess Variant:

- Tốt có thể lùi.
- Mã có cú nhảy phụ.
- Vua được đổi vị trí theo điều kiện.

Ví dụ Shogi Variant:

- Quân thả xuống cần hồi một lượt.
- Quân dự bị có thể thăng cấp trước khi triển khai.

### Tier 3 — Chaos Rules

Luật đa dụng có thể tác động lên nhiều game:

- Thay đổi địa hình.
- Tạo cổng dịch chuyển.
- Thay đổi lượt.
- Ẩn danh quân.
- Tạo hiệu ứng nhân bản, ngủ, đổi phe.
- Bổ sung hoặc thay đổi mục tiêu.

Chaos Rules cần khai báo tương thích và thứ tự ưu tiên.

## 5.2. Phân biệt luật ẩn với luật giả

Đây là phân biệt quan trọng:

- **Hidden Rule:** Một luật thật đang có hiệu lực nhưng người chơi chưa biết hoặc chưa mở khóa thông tin.
- **False Claim:** Một nhân vật tuyên bố sai về luật thật.
- **Fake Clue:** Một manh mối đánh lạc hướng nhưng không làm sai trạng thái game.
- **Illegal Action Proposal:** Một đối thủ đưa ra đề xuất hành động không hợp lệ để dụ người chơi bỏ qua hoặc Challenge.

Luật ẩn có thể tạo bất ngờ. Tuyên bố giả có thể đánh lừa người chơi. Nhưng Rule Engine luôn phải có kết quả xác thực đúng.

## 5.3. Metadata bắt buộc của một Rule

Mỗi luật phải có:

- `id`
- `display_name`
- `description`
- `category`
- `source_game`
- `compatible_games`
- `priority`
- `visibility`
- `activation_condition`
- `duration`
- `stacking_policy`
- `conflict_policy`
- `counterplay`
- `clue_profile`
- `rarity`
- `balance_cost`
- `test_cases`

Không cho phép thêm luật chỉ bằng một đoạn mô tả văn bản. Luật phải có logic và test xác định.

## 5.4. Nhóm luật

1. **Movement:** Thay đổi cách di chuyển.
2. **Capture:** Thay đổi cách ăn quân.
3. **Piece State:** Ngủ, giáp, nguyền, tiến hóa, đổi phe.
4. **Board:** Địa hình, cổng, tường, ô biến mất.
5. **Turn:** Lượt phụ, đảo lượt, giới hạn hành động.
6. **Information:** Ẩn danh, tin đồn, dấu hiệu giả.
7. **Objective:** Mục tiêu phụ, mục tiêu thay thế.
8. **Economy:** Thuế, nợ, đấu giá và tài nguyên.
9. **Troll:** Cơ chế được dùng để gây nhiễu, lừa hoặc thử người chơi.

Troll không nhất thiết là một tầng luật độc lập. Một Troll Rule có thể thuộc Movement, Board hoặc Information; “Troll” mô tả mục đích và cách trình bày của luật.

---

# 6. Thư viện luật mẫu

Các luật dưới đây là thiết kế mẫu để bắt đầu xây dựng thư viện. Mỗi luật phải được test độc lập trước khi cho phép kết hợp.

## 6.1. Movement Rules

### 1. Backward Pawns — Tốt đi lùi

- **Tác động:** Tốt được phép di chuyển lùi một ô khi ô đó trống.
- **Giới hạn:** Không được ăn quân theo hướng lùi; không áp dụng cho nước phong cấp.
- **Counterplay:** Chặn ô lùi hoặc khai thác việc tốt không còn bảo vệ tuyến tiến.
- **Game:** Chess.

### 2. Double Step — Bước kép

- **Tác động:** Một quân được đi thêm một ô sau khi di chuyển hợp lệ.
- **Giới hạn:** Không được dùng để vượt qua một trạng thái cấm hoặc thực hiện hai lần ăn quân nếu luật không cho phép.
- **Counterplay:** Buộc quân dùng bước kép vào vị trí dễ bị tấn công.

### 3. Reverse Step — Đảo hướng

- **Tác động:** Một số loại quân được phép đi theo hướng ngược lại trong điều kiện đã định.
- **Giới hạn:** Chỉ áp dụng cho các hướng được khai báo.
- **Counterplay:** Dự đoán vùng tấn công mới.

### 4. Heavy Piece — Quân nặng

- **Tác động:** Quân bị miễn nhiễm với đẩy, kéo hoặc dịch chuyển cưỡng bức.
- **Giới hạn:** Có thể bị chậm hoặc mất quyền đi phụ.
- **Counterplay:** Khóa đường và kiểm soát các ô xung quanh.

## 6.2. Capture & Piece Rules

### 5. Echo Capture — Dư ảnh ăn quân

- **Tác động:** Khi một quân ăn quân, ô vừa bị ăn để lại một Echo trong một lượt.
- **Hiệu ứng:** Echo tạo một vùng cản hoặc vùng nguy hiểm theo luật đã chọn.
- **Counterplay:** Tránh đứng trên ô Echo hoặc chờ nó biến mất.

### 6. Betrayal — Phản bội

- **Tác động:** Quân vừa thực hiện hành động ăn quân trên ô được đánh dấu sẽ bị đổi quyền điều khiển trong một vòng.
- **Giới hạn:** Quân Vua và quân chỉ huy có thể được miễn trừ; cấu hình này cần chỉ định rõ trong từng trận.
- **Counterplay:** Tránh ô đánh dấu, dùng luật thanh tẩy hoặc dụ đối thủ kích hoạt trước.
- **Troll Hook:** Boss có thể nói sai rằng đổi phe là vĩnh viễn; người chơi có thể Challenge tuyên bố đó.

### 7. Clone on Capture — Nhân bản khi ăn

- **Tác động:** Một số hành động ăn quân tạo ra bản sao yếu hơn.
- **Giới hạn:** Mỗi người chơi có số bản sao tối đa.
- **Counterplay:** Không để quân quan trọng bị ăn ở vùng có lợi cho đối phương.

### 8. Sleep — Ngủ

- **Tác động:** Quân bị đánh dấu không thể hành động trong một lượt.
- **Counterplay:** Dùng quân khác bảo vệ hoặc chờ trạng thái kết thúc.

### 9. Undead Piece — Quân bất tử

- **Tác động:** Quân bị loại có thể trở lại một lần sau thời gian hồi.
- **Giới hạn:** Có thể trở lại với trạng thái yếu hơn hoặc vị trí giới hạn.
- **Counterplay:** Kiểm soát ô hồi sinh.

### 10. Evolution — Tiến hóa

- **Tác động:** Quân thay đổi vai trò khi hoàn thành điều kiện.
- **Giới hạn:** Phải khai báo các dạng tiến hóa có thể có.
- **Counterplay:** Ngăn quân đạt điều kiện tiến hóa.

## 6.3. Board Rules

### 11. Shifting Tiles — Ô dịch chuyển

- **Tác động:** Một nhóm ô dịch chuyển theo mẫu sau đếm ngược.
- **Báo trước:** Có dấu hiệu trên bàn và thông báo trước lượt thay đổi.
- **Counterplay:** Rời khỏi vùng bị dịch chuyển hoặc tận dụng vị trí mới.

### 12. Disappearing Tiles — Ô biến mất

- **Tác động:** Ô được đánh dấu sẽ biến mất sau N lượt.
- **Báo trước:** Đếm ngược rõ ràng.
- **Counterplay:** Di chuyển quân khỏi ô hoặc dùng năng lực khóa ô.

### 13. Teleport Gate — Cổng dịch chuyển

- **Tác động:** Đi vào cổng sẽ đưa quân đến cổng ghép cặp.
- **Giới hạn:** Phải có quy tắc xử lý khi ô đích bị chiếm.
- **Counterplay:** Kiểm soát cổng đích.

### 14. Cursed Tile — Ô nguyền rủa

- **Tác động:** Quân đứng trên ô nhận hiệu ứng bất lợi.
- **Counterplay:** Tránh ô hoặc kích hoạt thanh tẩy.

### 15. Gravity Zone — Vùng trọng lực

- **Tác động:** Hướng di chuyển trong vùng bị thay đổi theo một vector cố định.
- **Báo trước:** Hướng trọng lực hiển thị bằng icon.
- **Counterplay:** Dẫn dụ quân đối phương đi vào vùng bất lợi.

### 16. Moving Wall — Tường di chuyển

- **Tác động:** Tường đổi vị trí theo chu kỳ hoặc điều kiện.
- **Counterplay:** Dự đoán tuyến di chuyển và giữ nhiều đường tiếp cận.

## 6.4. Turn & Economy Rules

### 17. Extra Turn — Lượt phụ

- **Tác động:** Hoàn thành một điều kiện cho phép hành động thêm.
- **Giới hạn:** Không được tạo chuỗi lượt phụ vô hạn; mỗi người có giới hạn trong một vòng.

### 18. Turn Tax — Thuế lượt

- **Tác động:** Một hành động mạnh tiêu tốn tài nguyên hoặc giảm quyền hành động tiếp theo.
- **Counterplay:** Chờ đối phương cạn tài nguyên.

### 19. Debt — Nợ

- **Tác động:** Người chơi có thể vay tài nguyên để kích hoạt luật hoặc Artifact.
- **Giới hạn:** Nợ phải được trả theo thời hạn; không trả sẽ chịu tác động rõ ràng.
- **Counterplay:** Ép đối phương dùng tài nguyên trước khi đến hạn trả.

### 20. Auction Turn — Đấu giá lượt

- **Tác động:** Hai bên trả tài nguyên để giành quyền dùng một hành động đặc biệt.
- **Counterplay:** Để đối thủ trả giá quá cao hoặc giữ tài nguyên cho giai đoạn sau.

## 6.5. Information & Troll Rules

### 21. Hidden Identity — Danh tính ẩn

- **Tác động:** Một số quân che giấu vai trò hoặc trạng thái.
- **Counterplay:** Trinh sát, kiểm tra hoặc suy luận qua hành vi.

### 22. False Sign — Dấu hiệu giả

- **Tác động:** Một biển chỉ dẫn hoặc thông báo có thể gây hiểu lầm.
- **Giới hạn:** Không được thay đổi trạng thái thật của bàn.
- **Counterplay:** Đối chiếu Rule Journal hoặc kiểm tra bằng hành động an toàn.

### 23. Rumor — Tin đồn

- **Tác động:** Người chơi nhận thông tin về luật hoặc quân, nhưng mức độ tin cậy không được bảo đảm.
- **Counterplay:** Kiểm chứng trước khi hành động lớn.

### 24. Fine Print — Điều khoản nhỏ

- **Tác động:** Một luật công khai có thêm ngoại lệ được giấu.
- **Counterplay:** Tìm manh mối hoặc yêu cầu kiểm tra điều khoản.

---

# 7. Troll System

## 7.1. Triết lý Troll

Troll không chỉ là hiệu ứng hài hước. Đây là công cụ tạo mind game.

Một trò troll tốt phải có đủ:

1. **Intent:** Có mục đích rõ ràng.
2. **Tell:** Có dấu hiệu để người chơi nhận biết.
3. **Risk:** Người chơi phải quyết định có nên tin hoặc phản ứng không.
4. **Counterplay:** Có cách phản công, kiểm chứng hoặc giảm thiệt hại.
5. **Resolution:** Rule Engine có thể giải thích kết quả.

## 7.2. Bốn nhóm Troll

### A. Game / NPC / Boss troll người chơi

Ví dụ:

- Hướng dẫn bỏ sót một ngoại lệ.
- NPC nói sai điều khoản.
- Boss giả vờ thực hiện nước đi phạm luật.
- Phần thưởng có điều kiện phụ.
- Boss đưa ra một lời giải thích nghe rất hợp lý nhưng sai một chi tiết.
- Bảng chỉ dẫn khiến người chơi chọn đường bất lợi.

### B. Luật bị thao túng

Ví dụ:

- Rewrite: thay đổi một phần luật.
- Sabotage: làm suy yếu một luật đang hoạt động.
- Reverse: đảo chiều tác động.
- Steal: tạm thời lấy năng lực luật từ đối thủ.
- Fine Print: thêm ngoại lệ.
- Loophole: khai thác điều kiện chưa được đối thủ chú ý.

### C. Người chơi troll đối thủ

Ví dụ:

- Bluff: nói sai về ý định hoặc thông tin trong phạm vi luật cho phép.
- Decoy: tạo mục tiêu hoặc dấu hiệu giả.
- Bait: đặt một quân làm mồi.
- Contract: đề xuất giao dịch có điều khoản.
- Challenge: buộc đối thủ chứng minh hành động hoặc tuyên bố.
- Fake Threat: tạo áp lực bằng một mối đe dọa không thực sự có hiệu lực.

Trong PvP, các hành vi này phải được giới hạn bằng luật chung, không được dùng công cụ ngoài gameplay.

### D. Bàn cờ / thế giới troll người chơi

Ví dụ:

- Một hàng ô biến mất sau đếm ngược.
- Cổng dịch chuyển đổi cặp kết nối.
- Tường di chuyển.
- Trọng lực đổi hướng.
- Bàn cờ xoay.
- Một vùng bị sương mù.
- Địa hình sụp đổ khi chịu đủ tác động.

## 7.3. Bộ hành động Troll chủ động

| Action | Tác dụng | Giới hạn/counterplay |
| --- | --- | --- |
| Challenge | Yêu cầu xác minh một nước đi hoặc tuyên bố | Tốn Challenge Token hoặc lượt phản đối |
| Bluff | Đưa ra thông tin sai có chủ đích | Có thể bị kiểm chứng |
| Rewrite | Thay một phần luật | Cần chi phí, thời hạn và phạm vi rõ |
| Sabotage | Vô hiệu hóa hoặc làm yếu một luật | Có thời hạn; có thể bị thanh tẩy |
| Loophole | Kích hoạt ngoại lệ có lợi | Chỉ hợp lệ khi đúng điều kiện |
| Reverse | Đảo chiều hiệu ứng | Không được tạo vòng lặp |
| Steal | Mượn hoặc cướp hiệu ứng luật | Giới hạn một lần hoặc thời gian ngắn |
| Appeal | Yêu cầu xem lại kết quả | Chỉ dùng khi có cơ sở |

## 7.4. Challenge System — Cơ chế bắt lỗi

Challenge là cơ chế nhận diện của CHAOS BOARD.

### Luồng Challenge

1. Đối thủ đưa ra nước đi đề xuất hoặc tuyên bố về luật.
2. Người chơi có cửa sổ phản đối.
3. Rule Engine kiểm tra hành động/tuyên bố dựa trên luật thật và trạng thái tại thời điểm đó.
4. Nếu sai: đề xuất bị hủy, tuyên bố bị đánh dấu sai và người Challenge nhận thưởng theo chế độ.
5. Nếu đúng: hành động được thực hiện hoặc tuyên bố được xác nhận; người Challenge bị trừ tài nguyên.
6. Kết quả được lưu trong Replay Log.

### Phân biệt ba trạng thái

- **Illegal Action:** Nước đi thật sự không hợp lệ.
- **Legal but Suspicious:** Nước đi hợp lệ nhưng nhìn đáng ngờ.
- **False Claim:** Boss tuyên bố sai về luật, kể cả khi chưa thực hiện nước đi.

### Quy tắc an toàn

- Nước đi bất hợp lệ không bao giờ được commit vào Match State.
- Boss có thể đưa ra `Pending Proposal`, nhưng trạng thái bàn chưa thay đổi.
- Nếu người chơi không Challenge, Rule Engine vẫn tự kiểm tra. Nếu bất hợp lệ, đề xuất bị từ chối; người chơi chỉ mất cơ hội nhận thưởng Challenge.
- Challenge sai phải có hình phạt đủ nhẹ trong chế độ casual và rõ ràng trong PvP cạnh tranh.
- Không cho spam Challenge vào mọi hành động bình thường.

## 7.5. Manh mối và luật ẩn

Luật ẩn có thể được khám phá theo các cấp:

- **Clue 1 — Tell:** Âm thanh, animation hoặc biểu tượng đáng ngờ.
- **Clue 2 — Pattern:** Hành vi lặp lại hé lộ quy luật.
- **Clue 3 — Test:** Người chơi có thể thử nghiệm với rủi ro thấp.
- **Reveal:** Luật được công bố khi người chơi điều tra thành công hoặc điều kiện kích hoạt xảy ra.

Không dùng luật ẩn hoàn toàn không thể phát hiện trong các trận chiến thuật chính.

---

# 8. Boss và tính cách đối thủ

Boss không cần chơi nước cờ tối ưu. Boss cần có bản sắc, biết tạo áp lực và có cách khắc chế rõ ràng.

## 8.1. Boss 1 — The Rulebreaker

**Vai trò:** Boss đầu tiên, dạy người chơi về Challenge và False Claim.

- Phong cách: nói dối về điều khoản, giải thích nước đi sai, đưa ra Pending Proposal.
- Luật chủ đề: Fine Print, False Sign, Backward Pawns hoặc một luật ẩn đơn giản.
- Dấu hiệu: lời thoại lặp mẫu, biểu tượng điều khoản nhấp nháy.
- Cách khắc chế: quan sát, đọc Rule Journal và Challenge đúng lúc.
- Phần thưởng: mở khóa Challenge Token hoặc luật Backward Pawns.

## 8.2. Boss 2 — The Lawyer

**Vai trò:** Chuyên gia điều khoản nhỏ.

- Phong cách: dùng luật hợp lệ nhưng có ngoại lệ.
- Cơ chế: Fine Print, Contract, Debt, Auction Turn.
- Cách khắc chế: đọc điều khoản, tránh ký hợp đồng chưa kiểm tra.
- Phần thưởng: luật Contract hoặc Artifact giảm phí.

## 8.3. Boss 3 — The Magician

**Vai trò:** Đánh lạc hướng và ẩn danh.

- Phong cách: tráo vị trí, che danh tính và tạo mồi nhử.
- Cơ chế: Hidden Identity, Teleport Gate, Decoy.
- Cách khắc chế: trinh sát và xác minh trước khi dồn lực.

## 8.4. Boss 4 — The Architect

**Vai trò:** Kiểm soát bàn cờ.

- Phong cách: thay đổi đường đi, dựng tường, dịch chuyển vùng.
- Cơ chế: Moving Wall, Shifting Tiles, Gravity Zone.
- Cách khắc chế: dự đoán chu kỳ, giữ nhiều tuyến rút lui.

## 8.5. Boss 5 — The Gambler

**Vai trò:** Đánh cược và ép quyết định.

- Phong cách: đưa ra lựa chọn rủi ro/phần thưởng.
- Cơ chế: Auction Turn, Debt, Dice Event.
- Cách khắc chế: quản lý tài nguyên và từ chối cược bất lợi.

## 8.6. Boss 6 — The Copycat

**Vai trò:** Sao chép bộ luật của người chơi.

- Phong cách: quan sát build, sao chép một phần luật và phản lại.
- Cơ chế: Steal, Mimic, Reverse.
- Cách khắc chế: dùng luật có điều kiện, tránh phụ thuộc một combo duy nhất.

## 8.7. AI Boss không cần Machine Learning

Boss có thể dựa trên:

- Bộ quy tắc hành vi.
- Heuristic chiến thuật.
- Các trigger xác định.
- Trạng thái nhớ hành vi trong một run.
- Personality parameters như Aggression, Greed, Caution, BluffRate.

Ví dụ:

- Nếu người chơi Challenge liên tục, Boss giảm tuyên bố giả vô căn cứ và chuyển sang luật thật có ngoại lệ.
- Nếu người chơi thường xuyên ăn quân, Boss ưu tiên bẫy Betrayal.
- Nếu người chơi phòng thủ quá lâu, Boss dùng Board Chaos để ép đổi vị trí.
- Nếu người chơi thích dùng một combo, Boss tìm cách làm suy yếu thành phần quan trọng của combo.

Đây là logic được lập trình. Không cần LLM, GPT, Claude, Gemini hay AI Model API.

---

# 9. Các chế độ chơi

## 9.1. Chaos Run — Chế độ chính

**Vai trò:** Trải nghiệm Single-player chủ lực, nơi người chơi xây dựng bộ luật qua một chuỗi trận.

### Luồng run

1. Chọn loadout khởi đầu.
2. Chọn tuyến đường trên bản đồ.
3. Đấu các trận thường, sự kiện hoặc thử thách.
4. Nhận luật, Artifact và tài nguyên.
5. Chọn nâng cấp hoặc thay đổi build.
6. Đánh Elite.
7. Đánh Boss.
8. Hoàn thành run hoặc thất bại.
9. Mở khóa nội dung lâu dài.

### Các node trên bản đồ

| Node | Nội dung |
| --- | --- |
| Standard Match | Trận chiến thông thường |
| Troll Encounter | Gặp NPC/Boss nhỏ có trò lừa |
| Rule Trial | Thử thách hiểu và sử dụng luật |
| Mystery Node | Điều tra luật ẩn hoặc giải mã |
| Shop | Mua luật, Artifact hoặc dịch vụ |
| Workshop | Nâng cấp, tháo, thay hoặc kết hợp luật |
| Rest Site | Hồi tài nguyên hoặc xóa trạng thái bất lợi |
| Elite Match | Trận khó, thưởng tốt |
| Boss Match | Đối đầu Boss có luật chủ đề |

### Cấu trúc run đề xuất

- 3 khu vực.
- Mỗi khu vực có 4–6 node lựa chọn.
- Một Elite hoặc sự kiện lớn ở giữa.
- Một Boss ở cuối khu vực.
- Run hoàn chỉnh có thể dài 30–45 phút; cần playtest để xác nhận.

### Thất bại và tiến trình

- Run kết thúc khi người chơi thua trận quan trọng hoặc hoàn thành điều kiện run.
- Người chơi giữ các unlock vĩnh viễn đã đạt.
- Tài nguyên trong run có thể bị reset.
- Không nên khiến người chơi mất toàn bộ tiến trình mở khóa vì một lần thất bại.

## 9.2. Boss Arena — Đấu Boss độc lập

**Vai trò:** Luyện kỹ năng đối phó từng phong cách troll.

- Chọn Boss đã mở khóa.
- Xem mức độ khó và một phần thông tin về chủ đề.
- Chọn bộ luật phù hợp.
- Đấu một trận riêng.
- Có mục tiêu phụ như Challenge đúng, sống sót hoặc thắng trong giới hạn lượt.

Dùng để người chơi luyện Boss mà không cần chơi cả run.

## 9.3. Rule Mystery — Điều tra luật

**Vai trò:** Chế độ suy luận, đọc manh mối và phát hiện luật giả.

Luồng:

1. Nhận bàn cờ cùng một bộ luật chưa đầy đủ.
2. Xem các tuyên bố của NPC.
3. Quan sát một vài lượt hoặc sự kiện.
4. Thu thập manh mối.
5. Chọn giả thuyết về luật đang hoạt động.
6. Kiểm chứng bằng hành động hoặc Challenge.
7. Giải quyết mục tiêu cuối.

Chế độ này có thể dùng các puzzle ngắn, không nhất thiết phải là trận đánh dài.

## 9.4. Puzzle Mode — Thử thách chiến thuật

- Bàn cờ và luật được cố định.
- Người chơi tìm một chuỗi hành động để thắng.
- Có thể yêu cầu thắng trong N nước, bắt đúng quân hoặc tận dụng một loophole.
- Chấm điểm theo số nước, số lần thử hoặc thời gian.
- Có Daily Puzzle ở giai đoạn sau.

## 9.5. Custom Chaos — Tạo trận tùy chỉnh

Người chơi chọn:

- Base Game.
- Module bổ trợ.
- Variant Rules.
- Chaos Rules.
- Boss hoặc đối thủ.
- Mục tiêu.
- Kích thước bàn.
- Số lượt tối đa.
- Public/Hidden Rules.
- Seed.

Cho phép lưu preset và chia sẻ cấu hình. Custom Chaos là nơi thử nghiệm luật, không phải nơi phải đảm bảo cân bằng xếp hạng.

## 9.6. Local Duel — Chơi hai người cùng thiết bị

- Hai người thay phiên sử dụng cùng thiết bị.
- Chơi bộ luật công khai hoặc preset đã chọn.
- Ẩn thông tin chỉ dùng khi có cơ chế che màn hình/pass-and-play rõ ràng.
- Challenge phải có cửa sổ phản đối.
- Không dùng luật ẩn bất công khi cả hai cùng nhìn một màn hình.

## 9.7. Online PvP — Định hướng mở rộng

Các format:

- **Standard Duel:** Luật công khai và preset chuẩn.
- **Draft Duel:** Hai bên lần lượt chọn/cấm luật.
- **Chaos Duel:** Rút luật từ pool chung, hai bên có cùng điều kiện.
- **Bluff Duel:** Có bluff và thông tin ẩn nhưng phải có quy tắc kiểm chứng.

Online PvP không thuộc MVP. Server phải là nơi xác thực hành động và trạng thái trận.

## 9.8. Grand Tournament — Đấu giải

- Nhiều vòng đấu.
- Mỗi vòng có luật được công bố.
- Có thể dùng ban/pick.
- Điểm tính theo thắng/thua, mục tiêu phụ và hiệu suất.
- Có bảng xếp hạng ở giai đoạn online.

### Thứ tự ưu tiên phát triển mode

1. Chaos Run.
2. Boss Arena.
3. Rule Mystery / Puzzle.
4. Local Duel.
5. Custom Chaos.
6. Online PvP / Tournament.

---

# 10. Progression, luật, Artifact và phần thưởng

## 10.1. Các loại unlock

- **Rules:** Luật nền mở rộng, Variant và Chaos Rules.
- **Artifacts:** Vật phẩm thay đổi tương tác luật.
- **Pieces:** Quân đặc biệt hoặc biến thể quân.
- **Boss Intel:** Manh mối về Boss.
- **Boards:** Bàn, tile và hiệu ứng môi trường.
- **Cosmetics:** Skin, animation, hiệu ứng, avatar.

## 10.2. Rule Collection

Người chơi có một thư viện luật đã mở khóa. Mỗi luật có:

- Mô tả.
- Game tương thích.
- Độ hiếm.
- Độ phức tạp.
- Sức mạnh ước tính.
- Cách mở khóa.
- Bộ test hoặc ví dụ minh họa.

## 10.3. Artifact mẫu

1. **Referee's Badge:** Một lần mỗi trận, giảm phí Challenge.
2. **Rule Lens:** Hiển thị thêm một manh mối về luật ẩn.
3. **Emergency Clause:** Hủy một hiệu ứng Chaos sắp kích hoạt.
4. **Loaded Dice:** Đổi một kết quả xúc xắc trong giới hạn.
5. **Echo Battery:** Tích trữ một Echo để dùng sau.
6. **Contract Seal:** Tăng phần thưởng khi hoàn thành hợp đồng.
7. **Anti-Mimic Charm:** Ngăn Boss sao chép một luật của người chơi.
8. **Board Anchor:** Khóa một ô khỏi Shifting Tiles trong một chu kỳ.

## 10.4. Kinh tế

Có thể dùng hai nhóm tài nguyên:

- **Run Currency:** Dùng trong một run, reset khi run kết thúc.
- **Meta Currency:** Dùng để mở khóa nội dung lâu dài.

Không nên có quá nhiều loại tiền trong MVP. Một loại tiền run và một loại unlock lâu dài là đủ.

## 10.5. Gacha và monetization

Không đưa gacha trả phí vào MVP. Ưu tiên:

- Unlock qua Chaos Run.
- Thành tựu.
- Boss Intel.
- Cửa hàng trong run.
- Thử thách theo tuần.

Nếu sau này có gacha:

- Không bán lợi thế trực tiếp trong Ranked PvP.
- Công khai tỷ lệ và quy tắc.
- Có cách kiếm nội dung gameplay bằng chơi.
- Cosmetic là loại phần thưởng phù hợp hơn.

---

# 11. Điều kiện thắng và kết thúc trận

Không phải trận nào cũng cần chiếu hết.

## 11.1. Nhóm Objective

- **Checkmate:** Chiếu hết Vua.
- **Elimination:** Loại bỏ quân chủ lực hoặc toàn bộ quân đối phương.
- **Territory:** Kiểm soát đủ số vùng.
- **Race:** Đưa quân về đích.
- **Survival:** Sống sót đến hết số lượt.
- **Contract:** Hoàn thành hợp đồng.
- **Puzzle:** Hoàn thành chuỗi hành động.
- **Hybrid:** Kết hợp tối đa hai điều kiện chính/phụ.

## 11.2. Quy tắc mục tiêu

- Mỗi trận có một điều kiện thắng chính.
- Có thể có một vài mục tiêu phụ.
- HUD phải hiển thị mục tiêu.
- Khi luật thay đổi mục tiêu, phải báo rõ thời điểm và điều kiện.
- Nếu hai điều kiện thắng cùng xảy ra trong một action, dùng thứ tự ưu tiên định trước.

---

# 12. Rule Engine và kiến trúc xử lý

## 12.1. Nguyên tắc

Rule Engine là nguồn chân lý của gameplay. UI, Boss, animation và lời thoại không được tự quyết định nước đi hợp lệ.

Các nhiệm vụ:

- Sinh hành động ứng viên.
- Áp dụng Variant Rules.
- Áp dụng Chaos Rules.
- Giải quyết xung đột.
- Kiểm tra trạng thái cuối.
- Commit hoặc reject.
- Phát event.
- Xác định thắng/thua/hòa.
- Ghi Replay Log.

## 12.2. Pipeline hành động đề xuất

1. **Action Request:** Người chơi hoặc bot gửi ý định hành động.
2. **Permission Check:** Kiểm tra lượt, quyền và điều kiện đầu vào.
3. **Candidate Generation:** Base Game tạo các hành động cơ bản; rule module có quyền bổ sung ứng viên nếu được phép.
4. **Variant Transformation:** Variant Rules thêm, bỏ hoặc sửa ứng viên.
5. **Chaos Transformation:** Chaos Rules thay đổi ứng viên và điều kiện.
6. **Conflict Resolution:** Xử lý các luật xung đột theo priority và policy.
7. **Effective Validation:** Kiểm tra ứng viên theo tập luật hiệu lực cuối cùng.
8. **Challenge Gate:** Nếu đây là Pending Proposal hoặc claim đáng ngờ, mở cửa sổ phản đối.
9. **Commit:** Chỉ hành động được xác thực mới thay đổi Match State.
10. **Event Processing:** Xử lý hiệu ứng sau hành động theo giới hạn.
11. **Objective Check:** Kiểm tra kết thúc trận.
12. **Replay Log:** Ghi lại hành động, luật và kết quả.

### Điểm sửa quan trọng

Không được gọi `base_rules.validate_and_prepare()` rồi từ chối ngay một hành động trước khi Variant Rules có cơ hội bổ sung hoặc sửa nó.

Base Game nên cung cấp candidate actions. Các luật biến thể có thể thêm hoặc sửa candidate. Final Validation phải kiểm tra theo **Effective Ruleset** cuối cùng, không chỉ theo Base Rules ban đầu.

## 12.3. Conflict Resolution

Thứ tự xử lý đề xuất:

1. System Safety Invariants.
2. Base Game behavior.
3. Variant Rule priorities.
4. Chaos Rule priorities.
5. Environmental effects.
6. Final state validation.

Mỗi luật có:

- Priority.
- Stacking policy.
- Conflict policy.
- Maximum trigger count.
- Duration.
- Scope.

Nếu hai luật không thể đồng thời tồn tại, resolver phải có kết quả xác định: một luật ưu tiên, hai luật triệt tiêu hoặc một luật bị vô hiệu hóa. Không giải quyết ngẫu nhiên trừ khi cấu hình nói rõ.

## 12.4. Match State

Lưu:

- Board.
- Pieces.
- Current player.
- Turn number.
- Active Rules.
- Hidden Rules.
- Rule Discovery State.
- Resources.
- Objectives.
- Seed/RNG state.
- Pending Proposals.
- Challenge Tokens.
- Event queue.
- Replay history.

## 12.5. Replay và tính tái lập

Mỗi action log cần ghi:

- Action ID.
- Actor.
- Action payload.
- State version trước và sau.
- Active rules.
- Seed/RNG index.
- Triggered events.
- Validation result.
- Challenge result.

Có thể phát lại trận để debug, xem lại nước đi và xác minh Challenge.

---

# 13. AI đối thủ

## 13.1. MVP AI

Không cần Minimax, MCTS hoặc LLM ở giai đoạn đầu.

Bot MVP gồm:

- Legal Action Generator.
- Heuristic Evaluator.
- Priority-based Action Selector.
- Personality Parameters.

Đánh giá cơ bản:

- Giá trị quân.
- Mức an toàn của quân.
- Kiểm soát trung tâm.
- Khoảng cách tới mục tiêu.
- Khả năng ăn quân.

[01 — Core Gameplay Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/01%20%E2%80%94%20Core%20Gameplay%20Specification%2042a12dc453a0814489d9f9ac93094c07.md)

[02 — Chess Module Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/02%20%E2%80%94%20Chess%20Module%20Specification%2042a12dc453a081c9ad11e0a3a6cb10a9.md)

[03 — Rule Engine Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/03%20%E2%80%94%20Rule%20Engine%20Specification%2042a12dc453a0811e9c69c976c70578e8.md)

[04 — Chaos Rule Library Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/04%20%E2%80%94%20Chaos%20Rule%20Library%20Specification%2042a12dc453a0817a9e9be0d82793ffd8.md)

[05 — Chaos & Hybrid Gameplay Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/05%20%E2%80%94%20Chaos%20&%20Hybrid%20Gameplay%20Specification%2042a12dc453a0818f8e9bd898d88ed84a.md)

[06 — Troll & Boss Gameplay Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/06%20%E2%80%94%20Troll%20&%20Boss%20Gameplay%20Specification%2042a12dc453a081c8a9c2fe3f5da38743.md)

[07 — Game Mode & Roguelite Progression Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/07%20%E2%80%94%20Game%20Mode%20&%20Roguelite%20Progression%20Specificati%2042a12dc453a0815fb7e4e53cdd06a03b.md)

[08 — Technical Architecture & Implementation Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/08%20%E2%80%94%20Technical%20Architecture%20&%20Implementation%20Speci%2042a12dc453a081458a64d26e58a592c4.md)

[09 — UI/UX & Interaction Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/09%20%E2%80%94%20UI%20UX%20&%20Interaction%20Specification%2042a12dc453a081a88eebc9cc1f04f38e.md)

[10 — AI & Bot Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/10%20%E2%80%94%20AI%20&%20Bot%20Specification%2042a12dc453a081699920d530cb1aeef4.md)

[11 — Content & Data Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/11%20%E2%80%94%20Content%20&%20Data%20Specification%2042a12dc453a081728b35fc93d177f35c.md)

[12 — QA, Testing & Validation Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/12%20%E2%80%94%20QA,%20Testing%20&%20Validation%20Specification%2042a12dc453a0810ebee5fc6e878f0faf.md)

[13 — Game Balance & Economy Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/13%20%E2%80%94%20Game%20Balance%20&%20Economy%20Specification%2042a12dc453a08111bf33f2e2b58471ae.md)

[14 — Art & Visual Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/14%20%E2%80%94%20Art%20&%20Visual%20Specification%2042a12dc453a081efbdd8c9fb0f10dc69.md)

[15 — Audio Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/15%20%E2%80%94%20Audio%20Specification%2042a12dc453a0813ca2aff69ddfc32c15.md)

[16 — Narrative & Worldbuilding Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/16%20%E2%80%94%20Narrative%20&%20Worldbuilding%20Specification%2042a12dc453a081708b21df6de60a823b.md)

[17 — Accessibility & Localization Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/17%20%E2%80%94%20Accessibility%20&%20Localization%20Specification%2042a12dc453a081d68531d4d7011adaf6.md)

[18 — Tutorial & Onboarding Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/18%20%E2%80%94%20Tutorial%20&%20Onboarding%20Specification%2042a12dc453a081e1a15edbb9e36e61b0.md)

[19 — Production Roadmap & Milestone Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/19%20%E2%80%94%20Production%20Roadmap%20&%20Milestone%20Specification%2042a12dc453a08179a629d5e33fdfa90e.md)

[20 — Risk Management & Decision Log Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/20%20%E2%80%94%20Risk%20Management%20&%20Decision%20Log%20Specification%2042a12dc453a081c6a86eccfb6da977b4.md)

[21 — Detailed Technical Implementation Plan](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/21%20%E2%80%94%20Detailed%20Technical%20Implementation%20Plan%2042a12dc453a081288556e643ecc0062c.md)

[22 — API & Module Contract Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/22%20%E2%80%94%20API%20&%20Module%20Contract%20Specification%2042a12dc453a0817cba7ef04579f86337.md)

[23 — Build, CI/CD & DevOps Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/23%20%E2%80%94%20Build,%20CI%20CD%20&%20DevOps%20Specification%2042a12dc453a081409f61de1a133d493a.md)

[24 — Save Data & Migration Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/24%20%E2%80%94%20Save%20Data%20&%20Migration%20Specification%2042a12dc453a081448175ce0523db3b97.md)

[25 — Security & Anti-Cheat Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/25%20%E2%80%94%20Security%20&%20Anti-Cheat%20Specification%2042a12dc453a081b5a270cc1842cfef5a.md)

[26 — Performance & Platform Requirements Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/26%20%E2%80%94%20Performance%20&%20Platform%20Requirements%20Specifica%2042a12dc453a081169831d053c695d517.md)

[27 — Monetization & DLC Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/27%20%E2%80%94%20Monetization%20&%20DLC%20Specification%2042a12dc453a081c19b22d7115f647542.md)

[28 — Release & Distribution Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/28%20%E2%80%94%20Release%20&%20Distribution%20Specification%2042a12dc453a08188b1c2c359cc0f1407.md)

[29 — Live Operations & Post-Launch Support Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/29%20%E2%80%94%20Live%20Operations%20&%20Post-Launch%20Support%20Specifi%2042a12dc453a081deb1e9e7c4838f5d4a.md)

[30 — Production Asset Inventory Specification](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/30%20%E2%80%94%20Production%20Asset%20Inventory%20Specification%2042a12dc453a081e6a6e7f746bf50c54c.md)

[31 — Test Plan & Test Case Catalog](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/31%20%E2%80%94%20Test%20Plan%20&%20Test%20Case%20Catalog%2042a12dc453a081dc9c2bc9386a886616.md)

[32 — Cross-Document Technical Audit & Canonical Decisions](CHAOS%20BOARD%20%E2%80%94%20Project%20Home%20&%20GDD%20v0%202/32%20%E2%80%94%20Cross-Document%20Technical%20Audit%20&%20Canonical%20De%2042a12dc453a08161b48bec75c4c4dbb7.md)
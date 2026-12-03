# PHƯƠNG ÁN A — Crownbreaker: Debt & Gambit (Hybrid Edition)

> **Công thức 1 câu:** Lấy **Core Combat nổ điểm siêu mượt kiểu *Balatro × Into the Breach*** từ [Mẫu 1 — Crownbreaker](../DESIGN_1_CROWNBREAKER.md) làm xương sống duy nhất, cấy thêm **tầng Meta-Game, *Tử Trận*, *Lò Rèn Ấn Triện*, *Pre-Match Ante*, *Bản đồ 3 Hồi*, *10 Sự Kiện* và *Boss Tâm Lý*** từ [Mẫu 2 — Sovereign's Ante](../DESIGN_2_SOVEREIGNS_ANTE.md).

---

## 1. Tại sao Phương án A giải quyết được điểm yếu của cả 2 mẫu gốc?

| Vấn đề của bản gốc | Cách Phương án A xử lý |
| :--- | :--- |
| **Mẫu 1 thiếu chất "Debt & Gambit" (Kaiji/Liar Game)** vì bỏ hẳn cược/nợ, chỉ còn tính điểm lạnh lùng. | Cấy **Pre-Match Ante (Cược Thách Thức trước trận)**, **Tín Dụng Đen (`Loan Shark`)**, **10 Sự Kiện Tâm Lý** và luật **Tử Trận (`Fallen Pieces`)** để mỗi nước đi liều thực sự có cái giá phải trả xuyên suốt run. |
| **Mẫu 1 chỉ có 9 ải cố định**, thiếu lựa chọn chiến lược giữa các trận. | Thay bằng **Bản đồ 3 Hồi (`Ascent Lattice`)** với `Sương Mù Cược` và 7 loại node chọn nhánh. |
| **Mẫu 2 gặp nghịch lý "AI Bluff/Fold"** trong PvE và dễ quá tải 4 pha + tay bài khi code MVP. | **Không đưa hệ thống rút bài điều quân hay Tố/Fold từng lượt vào combat.** Người chơi điều khiển quân trực tiếp trên bàn `6×6` trước mũi tên ý định minh bạch 100% (`Greedy Intent AI`). |

---

## 2. Core Combat Loop (Lớp chiến thuật bàn `6×6`)

Mỗi trận đấu (Blind) chỉ xoay quanh **1 vòng lặp sạch sẽ, không thẻ bài trên tay**:

```text
[Đầu lượt người chơi]
  └─> AI đã tính & hiển thị trước 100% Mũi tên Ý định (Red Intent Arrow)
[Người chơi đi 1 nước cờ hợp lệ]
  └─> Kiểm tra Ăn quân + Đòn Chiến Thuật (Check, Fork, Pin, Discovery)
  └─> Kiểm tra Chất liệu quân (NORMAL / GLASS / GOLD / STEEL) & Ô bàn cờ (GOLD / ICE)
  └─> Chạy Pipeline Relic từ trái sang phải (tối đa 5 ô) + Ấn Triện trên quân
  └─> Chốt điểm: floor((Base + ∑Tactical + ∑FlatChips) × (1 + ∑AddMult) × ∏xMult)
  └─> Cập nhật CurrentScore, Gold, Kiểm tra Vỡ Thủy Tinh -> Nếu vỡ, đẩy vào FallenPool
  └─> Nếu đủ TargetScore -> THẮNG ẢI! (Nếu không cấp ExtraMove thì trừ 1 lượt)
[Lượt AI]
  └─> AI thực hiện nước Intent đã báo (hoặc nước dự phòng cao điểm kế tiếp nếu quân Intent chết/bị chặn)
  └─> Nếu AI ăn quân thường của người chơi -> Đẩy quân đó vào FallenPool (Tử Trận)
  └─> Nếu Vua người chơi bị ăn HOẶC hết lượt mà chưa đủ điểm (hoặc hết toàn bộ quân tấn công) -> THUA RUN
```

### 2.1. Bàn cờ & Thuộc tính ô
- **Kích thước:** `6×6` (`x in 0..5`, `y in 0..5`, tọa độ hiển thị `A1–F6`).
- **4 trạng thái ô (TileModifier):**
  1. `NORMAL`: Ô thường.
  2. `GOLD_TILE`: `×1.5` (`xMult`) nếu nước đi kết thúc tại đây **và** có ăn quân hoặc Chiếu tướng.
  3. `ICE_TILE`: Quân rời đi hoặc dừng trên ô băng có thể trượt thêm 1 ô theo cùng vector (chỉ áp dụng cho quân trượt/bước thẳng-chéo nếu ô kế tiếp trống; riêng Mã nhảy qua không kích hoạt trượt; quy tắc chính xác chốt trong `BoardRules` để có thể preview đường trượt trên UI trước khi thả quân).
  4. `COLLAPSED`: Hố sụp (tạo bởi Boss Hồi 3 *Bàn Cờ Nứt Vỡ*), không quân nào được đứng hoặc đi xuyên qua (trừ quân nhảy kiểu Mã).

### 2.2. Quân cờ, Chất liệu & Ấn Triện
- **Đội hình khởi đầu (Starter Army — 5 quân):** `1 Vua` + `1 Xe` + `1 Mã` + `1 Tượng` + `1 Tốt` (bố trí ở 2 hàng cuối phía người chơi `y = 0, 1`).
- **4 Chất liệu (`Material`) kế thừa từ Mẫu 1:**
  - `NORMAL`: Không hiệu ứng phụ.
  - `GLASS`: `×2.0` `xMult` khi ăn quân hoặc chiếu tướng, nhưng sau khi đánh giá điểm có **25% tỷ lệ vỡ vĩnh viễn** (`SeededRNG` riêng của combat).
  - `GOLD`: `+3 Gold` mỗi lần quân này thực hiện Chiếu tướng.
  - `STEEL`: Không cần trực tiếp đi nước đó — miễn đang đứng cạnh Vua địch (`Chebyshev distance == 1`), tự động cộng `×1.5` `xMult` cho mọi nước đi ghi điểm.
- **Ấn Triện (`Crest` — tối đa 1 khe trên mỗi quân thường, cấy từ Mẫu 2 `Piece Foundry`):**
  - *Ấn Triện Tiên Phong:* Đầu mỗi trận tiến lên sẵn `1` hàng nếu ô trước trống.
  - *Ấn Triện Giáp Nặng:* Lần đầu bị AI tấn công trong trận, chặn đòn ăn quân và đẩy lùi quân địch về ô cũ (vẫn tính sống sót, lớp giáp vỡ đến hết trận).
  - *Ấn Triện Hư Không:* Quân trượt (Xe, Tượng) được đi xuyên qua tối đa `1` quân đồng minh trên đường đi.
  - *Ấn Triện Cảm Tử:* Khi quân này vỡ hoặc bị AI ăn, cộng ngay `+5 AddMult` cho nước đi kế tiếp của bạn và giữ `extra_gold +2` nếu qua ải.
  - *Ấn Triện Tế Đàn / Sát Thủ (nâng cấp Shop giữa/cuối run):* Tự nhân thêm `×1.5` hoặc thưởng `+2 Gold` khi ăn quân.
- **Luật Tử Trận (`Fallen Pieces` từ Mẫu 2):**
  - Bất kỳ quân thường nào bị AI ăn **hoặc** quân `GLASS` tự vỡ đều chuyển vào `fallen_pieces` — **vắng mặt ở các trận tiếp theo** cho đến khi bạn trả Vàng tái chiêu mộ ở *Trạm Dưỡng Quân* hoặc *Lò Rèn* (riêng nếu mất sạch mọi quân thường chỉ còn Vua ở màn mới, hệ thống cấp khẩn cấp 1 `Tốt Đánh Thuê` để chống soft-lock, nhưng trừ `-3 Gold` lãi phạt).

### 2.3. Công thức Điểm & Luật Chống Farm Điểm Giả

```text
Score = floor((BaseCapture + ∑Tactical + ∑FlatChips) × (1 + ∑AddMult) × ∏xMult)
```

| Nguồn điểm | Giá trị | Điều kiện kích hoạt chuẩn hóa (Logic Engine) |
| :--- | :---: | :--- |
| **Ăn Tốt (Pawn)** | `+40 Chips` | Quân địch bị loại khỏi bàn. |
| **Ăn Mã / Tượng** | `+90 Chips` | Quân địch bị loại khỏi bàn. |
| **Ăn Xe (Rook)** | `+140 Chips` | Quân địch bị loại khỏi bàn. |
| **Ăn Hậu (Queen)** | `+220 Chips` | Quân địch bị loại khỏi bàn. |
| **Chiếu tướng (`Check`)** | `+60 Chips` | Vua địch nằm trong tầm tấn công hợp lệ của ít nhất 1 quân bạn sau nước đi. |
| **Bắt đôi (`Fork`)** | `+100 Chips` | **Bản thân quân vừa đi** đang đe dọa đồng thời `>= 2` quân địch (khác Tốt, hoặc gồm cả Vua + `>= 1` quân khác). |
| **Ghim quân (`Pin`)** | `+80 Chips` | Quân trượt vừa đi tạo tia tấn công tới một quân địch đang chắn giữa đường thẳng/chéo tới Vua địch (tạo thế ghim mới sau nước đi). |
| **Chiếu mở (`Discovery`)** | `+150 Chips` | Quân vừa đi rời khỏi `from` khiến một **quân đồng minh khác** (trước đó bị quân vừa đi che đường) bất ngờ chiếu thẳng Vua địch. |
| **Ô Hoàng Kim** | `×1.5 xMult` | Ô đích `to` là `GOLD_TILE` và nước đi có ăn quân hoặc ít nhất 1 tactical pattern. |

**Chống khai thác lặp (Anti-Farm Guards):**
1. Giới hạn kích hoạt hiệu ứng *"đi thêm lượt"* (`grantExtraMove`) tối đa **2 lần/lượt** trên toàn bàn (riêng mỗi quân tối đa 1 lần mặc định theo Relic).
2. `Check / Pin / Fork` cùng 1 cặp `(piece_id, target_key)` chỉ cho điểm đầy đủ lần đầu; nếu dùng đúng quân đó lặp lại y nguyên thế `Check` mà không ăn quân/không đổi thế ghim trong 2 lượt liên tiếp, điểm Tactical giảm còn `50%` ở lần 2 và `0` từ lần 3 trong cùng ải.

---

## 3. Cơ chế "Debt & Gambit" (Đặt cược Tâm lý không cần AI Bluff)

Để mang trọn không khí *Kaiji / Liar Game* vào nhịp chơi PvE mà AI không bị giả tạo, Phương án A đặt toàn bộ cơ chế **Đặt Cược** vào 3 điểm chạm sắc bén:

### 3.1. Pre-Match Ante (Cược Thách Thức trước mỗi ải)
Trước khi bước vào bất kỳ ải *Small / Big / Elite* nào, người chơi nhìn thấy mục tiêu chuẩn + đội hình địch và chọn **1 trong 4 mức Cược Đầu Trận**:
- **Cược Sàn (`Standard Ante` — Miễn phí):** Đánh đúng luật gốc, thưởng Vàng tiêu chuẩn.
- **Cược Thiếu Lượt (`Blood Clock` — Độ khó +1):** `-1 Lượt đi` (ví dụ `6 -> 5` lượt). **Thưởng nếu thắng:** `+60% Vàng thưởng ải` + `1 lượt Reroll Shop miễn phí`.
- **Cược Điểm Trần (`High-Stakes Target` — Độ khó +2):** Tăng `Target Score` thêm `+40%`. **Thưởng nếu thắng:** `+100% Vàng thưởng ải` + chắc chắn mở slot Relic `Uncommon/Rare` trong Shop tới.
- **Cược Cấm Chiếu / Độc Hành (`Asymmetric Bet` — Độ khó +3):** Khóa `1` quân mạnh nhất (trừ Vua) không được ra sân trận này, HOẶC nhận `0` điểm từ đòn Chiếu tướng. **Thưởng nếu thắng:** Nhận thẳng `+1 Relic ngẫu nhiên` hoặc nâng cấp `1 Material -> GLASS/GOLD` miễn phí.

### 3.2. Tín Dụng Đen (`Loan Shark` từ Mẫu 2)
Tại *Chợ Đen*, nếu thiếu tiền mua Relic/Ấn Triện chốt build, người chơi có thể bấm **Vay Nóng (`+45 Gold`)** tối đa 1 lần/Chợ Đen.
- **Hệ quả ("Giấy Ghi Nợ — IOU"):** Mỗi lần qua 1 ải chiến đấu, bạn bị thu lãi cưỡng bức: **tự động trừ `10% Target Score` khởi đầu âm** (tức cần thêm `+15%` chỉ tiêu ở ải kế tiếp) **HOẶC** đầu ải giao nộp `5 Gold` tiền lãi cho đến khi trả đứt `60 Gold` gốc+lãi tại Cửa Hàng.

### 3.3. AI Greedy Intent (`Into the Breach` style)
AI không cần tính Minimax hay giả vờ tố cược:
1. Đầu lượt người chơi, `GreedyIntentAI` chấm điểm toàn bộ nước hợp lệ của địch:
   - Ăn Vua người chơi: `+1000`
   - Ăn quân thường: `+100` (Tốt) / `+220` (Mã/Tượng) / `+340` (Xe) / `+500` (Hậu), cộng thêm `+120` nếu quân đó đang mang Chất liệu hoặc Ấn Triện
   - Đe dọa Vua / tiến gần Vua (`-ManhattanDistance * 10`)
   - Tránh ô `COLLAPSED`, giữ luật Boss riêng
2. Vẽ **1 Mũi Tên Đỏ** rõ ràng trên bàn cờ cho nước cao điểm nhất.
3. Người chơi tự do tận dụng thông tin minh bạch này để bày mồi nhử (đặt quân `STEEL`/`GLASS` hay dùng `Giáp Nặng` chặn mũi tên) hoặc cắt cổ quân chuẩn bị đi nước đó.

---

## 4. Tầng Meta, Bản Đồ 3 Hồi, Boss & Sự Kiện

### 4.1. Đường cong chỉ tiêu 3 Ante & Dàn Boss (kết hợp Mẫu 1 + Mẫu 2)
Giữ chuẩn đường cong số học của Mẫu 1 (9 bậc độ khó qua 3 Hồi), nhưng bản đồ **Ascent Lattice** cho phép chọn nhánh từ **Tầng 1 đến Tầng 24** (8 tầng/Hồi — tinh gọn từ bản 40 tầng của Mẫu 2 để mỗi Run kéo dài **25–35 phút**, không bị loãng):

| Hồi | Dải Điểm Target | Số lượt | Pool Boss cuối Hồi (chọn ngẫu nhiên 1 mỗi Hồi — chuyển thể sang Core A) |
| :--- | :--- | :---: | :--- |
| **Hồi 1: Tầng Hầm Con Nợ** | `300 -> 550 -> 900` | `6` | **Boss 1A — Bức Tường Sắt:** Tốt địch không thể bị ăn từ phía thẳng trước mặt.<br>**Boss 1B — Kẻ Đào Mỏ Mù Lòa:** Kết thúc lượt 3, mọi Tốt trên bàn hóa thành **Khối Vàng** bất động; mọi nước đi ăn/chiếu đứng cạnh `1` Khối Vàng cộng `+120 Chips`. |
| **Hồi 2: Sòng Bạc Tầng Trung** | `1.400 -> 2.200 -> 3.500` | `5–6` | **Boss 2A — Kẻ Mù Lòa:** Đòn `Chiếu tướng` cho `0` điểm và không kích hoạt Relic.<br>**Boss 2B — Nữ Bá Tước E-Card:** Đòn ăn/chiếu bằng quân cao cấp (Xe/Tượng/Hậu) bị chia đôi điểm (`×0.5`); nhưng đòn có **Tốt** tham gia được bỏ qua giảm điểm và nhân `×3.0 xMult`! |
| **Hồi 3: Đỉnh Tháp Vô Luật** | `5.000 -> 7.500 -> 12.000` | `5` | **Boss 3A — Bàn Cờ Nứt Vỡ:** Sau mỗi lượt AI, `2` ô ngẫu nhiên sụp thành `COLLAPSED`.<br>**Boss 3B — Quản Trò Vô Diện:** Sau mỗi `2` lượt, toàn bàn cờ **xoay `90°` theo chiều kim đồng hồ** (hướng tiến của Tốt tự động cập nhật theo trục mới); và nếu điểm đạt `>= 75% Target`, bước vào **Sudden Death**: chỉ còn `1` lượt cuối nhưng toàn bộ `xMult` đang có được `×1.5`. |

### 4.2. Sương Mù Cược & 7 Loại Node trên Bản Đồ
- **Sương Mù Cược (`Fog of Stakes`):** Luôn thấy trước `3` tầng kế tiếp; từ tầng thứ `4` trở đi hiện `?`. Người chơi có thể trả `8 Gold` để *Soi Tương Lai* mở lộ nhánh `6` tầng.
- **7 loại ô Node:**
  1. `⚔️ Giao Tranh Thường` (Small/Big Blind + `4–7 Gold` + chọn thêm 1 quân/nâng cấp nhỏ).
  2. `💀 Tinh Anh` (Địch có 1 Relic thụ động + Target cao hơn `+25%`, thưởng `+1 Relic` + `8–10 Gold`).
  3. `❓ Sự Kiện Tâm Lý` (Bốc 1 trong 10 sự kiện Game Theory chuyển thể).
  4. `💰 Chợ Đen & Lò Rèn` (Mua/bán 15 Relics + Gắn Material *Glass/Gold/Steel* + Khắc 6 Ấn Triện + Hồi sinh quân Tử Trận + Tín Dụng Đen).
  5. `🔥 Trạm Dưỡng Quân` (Chọn 1 trong 3: *Hồi sinh tối đa 2 quân Tử Trận*, *Rèn 1 quân thường -> Material*, hoặc *+1 Vàng lãi suất + Gỡ 1 IOU*).
  6. `📦 Rương Báu Bị Khóa` (Nhận miễn phí `1` Relic Hiếm nhưng kèm 1 lời nguyền run: `-1` lượt mỗi ải ở Hồi hiện tại HOẶC khóa `1` ô Relic).
  7. `👑 Ải Trùm (Boss)` (Thưởng `+10–15 Gold`, hồi sinh miễn phí `1` quân Tử Trận, nhận 1 Boss Relic độc quyền).

### 4.3. Bảng Chuyển Thể 10 Sự Kiện Tâm Lý (từ Mẫu 2 -> Kinh tế Mẫu A)
1. **Chiếc Hộp Kẻ Tham Lam:** Chọn `Mở` hay `Khóa` đối đầu AI có hint thoại (Mở+Mở: `+10G`; Khóa+Mở: `+20G`; Mở+Khóa: mất `5G` hoặc `1` quân Tốt).
2. **Cân Đong Sinh Mệnh:** Tự nguyện đưa `1` quân thường (lần 1) hoặc `1` ô Relic (lần 2) lên bàn cân để đổi ngay Relic Hiếm/Huyền thoại.
3. **Khế Ước Tay Ném Bóng Bẩn:** Chọn *Ký Độc Hành* (trận tới khóa Mã/Xe nhưng thắng được `+25G + 1 Relic`) hoặc *Bỏ qua*.
4. **Ổ Đạn Nữ Bá Tước:** Push-your-luck bóp cò tối đa 4 phát (`+10G`, `+15G`, `+1 Relic`, `Free Material+Crest`), nếu nổ súng -> mất thưởng sự kiện + `1` quân ngẫu nhiên rơi vào `FallenPool`.
5. **Bẫy Axit 15 Giây:** Giải một thế cờ `6×6` có sẵn trong `15 giây` (tìm nước vừa `Check` vừa `Fork/Discovery`) -> Đúng được `+20G + 1 Gold Material`; sai mất `10G` hoặc vào trận sau mất `1` lượt.
6. **Phiên Đấu Giá Mù (All-Pay Auction):** Đấu giá với bóng ma giữ `8–30G` tranh 1 Relic Hiếm — kẻ thua vẫn mất `50%` tiền đã đặt.
7. **Đấu Trường Nhân Bản:** Cược `1` quân mang đấu bản sao (tỷ lệ thắng `45% + 10%` mỗi Relic cùng hướng build) -> Thắng: nhân đôi thành **2 quân y hệt** (giữ nguyên Material/Crest!); Thua: quân đó bị nuốt vĩnh viễn.
8. **Bữa Tiệc Kẻ Phản Bội:** Góp `10G` rút 1/4 thẻ (3 Hợp tác / 1 Phản bội), có thể chi `+5G` hối lộ lên 100% thành công nhận gấp đôi vốn + miễn phí Reroll.
9. **Con Xúc Xắc Chinchiro:** Sòng phẳng (`10G`, 45% thắng `+22G`) hoặc Xúc xắc bịp (`15G`, 85% thắng `+35G`, 15% bị bắt mất sạch Vàng + trận tới `-1 lượt`).
10. **Tiệm Cầm Đồ Ký Ức:** Bán 1 Relic (`+18G`), Cầm cố 1 loại quân 2 trận lấy `Ấn Triện`, hoặc trả `15G` hồi sinh toàn bộ `FallenPool`.

### 4.4. Bộ 15 Cổ Vật (Relics) Khởi Đầu
Giữ nguyên 100% danh sách **15 Relics chia 4 nhóm** của [Mẫu 1 (Mục 2 — Turn 4)](../DESIGN_1_CROWNBREAKER.md) (*Móng Ngựa Sắt, Đòn Đánh Chéo Cánh, Chiến Mã Bất Khả Chiến Bại, Kính Lúp Phóng Đại, Kẻ Tử Vì Đạo, Thợ Thổi Thủy Tinh, Lệnh Tổng Động Viên, Thuế Máu, Tốt Cảm Tử, Vương Miện Phế Tích, Kẻ Săn Vàng, Lưỡi Hái Đứng Góc, Đồng Hồ Cát Bạc, Bản Đồ Chiến Thuật, Gương Phản Chiếu*), **bổ sung 3 Boss Relic** lấy từ Mẫu 2 (*Cuốc Chim Hoàng Kim*, *Xiềng Xích Nô Lệ*, *Mảnh Gương Vỡ*).

---

## 5. Kiến Trúc Godot 4.7+ (GDScript 2.0)

### 5.1. Cấu trúc thư mục Code
```text
core/
├── rng/
│   └── seeded_rng.gd              # SeededRNG tách domain (combat, shop, shatter, event)
├── state/
│   ├── piece_data.gd              # PieceType, Material, Crest, pos, extra_moves_used
│   ├── board_state.gd             # Lưới 6x6, TileModifier, xoay bàn 90°, danh sách quân
│   ├── move_context.gd            # Snapshot 1 nước đi: chips, add_mult, x_mult, tactics, gold
│   ├── match_state.gd             # CurrentScore, TargetScore, TurnsLeft, ActiveBoss, Intent
│   └── run_state.gd               # ArmyPool, FallenPool, Gold, Relics(<=5), IOU, MapGraph
├── rules/
│   ├── move_generator.gd          # Luật đi Vua/Hậu/Xe/Mã/Tượng/Tốt + Ice Slide + Crest Hư Không
│   ├── tactics_detector.gd        # Quét Check, Fork, Pin, Discovery + Anti-farm tracker
│   └── combat_engine.gd           # Điều phối nước đi, Material, Shatter, Hook Relic, Win/Loss
├── content/
│   ├── relic_catalog.gd           # Đăng ký 15 Relics + 3 Boss Relics qua hook chuẩn
│   ├── boss_catalog.gd            # Boss rules (Bức Tường Sắt, Kẻ Đào Mỏ, E-Card, Vô Diện...)
│   └── event_catalog.gd           # 10 Sự kiện tâm lý
└── ai/
    └── greedy_intent_ai.gd        # Tính trước nước đi điểm cao nhất -> IntentMove
ui/
├── screens/                       # Title, RunMap, PreMatchAnteModal, CombatScreen, Shop, Event
├── board/                         # BoardView 6x6, IntentArrowOverlay, ScorePopupJuice
└── controllers/                   # MatchController nhận signal từ CombatEngine
tests/
├── unit/                          # GUT unit tests (tactics, scoring, relics, ai, boss)
└── integration/                   # GUT full-run simulation & determinism tests
```

### 5.2. Hợp đồng giao tiếp Logic <-> UI
- `core/` **không bao giờ** kế thừa `Node` trừ khi cần `RefCounted` / `Resource`. Mọi xử lý chạy bằng `CombatEngine.execute_player_move(match_state, piece_id, target_pos) -> MoveResult`.
- `MoveResult` trả về danh sách từng bước (`steps: Array[ScoreStep]`) để UI chạy tween nhảy số kiểu *Balatro* (`+40 Pawn` -> `+100 Fork` -> `×2.0 Glass` -> `×3.0 Relic` -> **POP!**) kèm âm thanh `piece_capture.ogg` / `challenge_trigger.ogg` / `tile_collapse.ogg` từ `assets/audio/sfx/`.

---

## 6. Lộ Trình MVP & Bộ Kiểm Thử Bắt Buộc (GUT)

### Lộ trình 4 Milestones
1. **M1 — Pure 6×6 Engine & Score Juice (Tuần 1):** `BoardState`, `MoveGenerator`, `TacticsDetector`, `CombatEngine`, `GreedyIntentAI`, công thức tính điểm chuẩn + GUT tests.
2. **M2 — 15 Relics, Materials & 3 Bosses (Tuần 2):** Hook pipeline `RelicCatalog` (đặc biệt `Gương Phản Chiếu`), `GLASS` shatter, `GOLD`/`STEEL`, 3 Ante Blind curve + 3 Boss đầu.
3. **M3 — Meta Loop: Bản Đồ Sương Mù, Tử Trận, Foundry & Pre-Match Ante (Tuần 3):** `RunState`, `FallenPool`, `Pre-Match Gambit`, Shop (Relic + Foundry Crest + Loan Shark) + 10 Sự Kiện.
4. **M4 — Polish UI & Playtest (Tuần 4):** Nạp SVG từ `assets/pieces/meridian_shaded/`, mũi tên Intent đỏ, animation nhảy số Chips × Mult, âm thanh Kenney SFX và playtest 3 chỉ số *Cảm giác Balatro*.

### Bộ GUT Tests Bắt Buộc (`tests/`)
- `test_tactics_detector.gd`: Xác minh 100% trường hợp `Check`, `Fork` (bỏ qua Tốt đơn lẻ), `Pin` thẳng/chéo, `Discovery Check`, và quy tắc Anti-Farm.
- `test_scoring_pipeline.gd`: Thứ tự cộng `FlatChips` -> `AddMult` -> nhân `∏xMult` -> làm tròn `floor()`, cộng dồn `Gương Phản Chiếu`, `GLASS` shatter và `STEEL` đứng cạnh Vua.
- `test_greedy_intent_ai.gd`: Tính xác định với `SeededRNG`, fallback khi quân mang mũi tên Intent bị người chơi ăn mất.
- `test_meta_gambits_and_fallen.gd`: Quân vỡ/bị ăn rơi đúng vào `FallenPool`, hồi sinh tại Shrine/Shop, khóa quân/lượt từ `Pre-Match Ante`, lãi phạt `Loan Shark`.
- `test_boss_modifiers.gd`: Luật `Bức Tường Sắt`, `Kẻ Mù Lòa`, `Bàn Cờ Nứt Vỡ`, `Kẻ Đào Mỏ`, `Nữ Bá Tước E-Card`, và phép xoay bàn `90°` của `Quản Trò Vô Diện`.

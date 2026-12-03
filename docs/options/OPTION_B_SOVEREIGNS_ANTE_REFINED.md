# PHƯƠNG ÁN B — Sovereign's Ante Refined

> **Công thức 1 câu:** Giữ nguyên **100% Core Loop, Bộ bài, Vương Ấn, 4+1 Vị Vua, 8 Boss, Bản đồ 40 tầng, Shop 3 khu và 15 FAQ** của [Mẫu 2 — Sovereign's Ante](../DESIGN_2_SOVEREIGNS_ANTE.md), đồng thời cấy **3 giải pháp kỹ thuật từ [Mẫu 1 — Crownbreaker](../DESIGN_1_CROWNBREAKER.md)** để giải bài toán AI PvE, giảm quá tải tính toán (Analysis Paralysis) và khóa chặt MVP Act 1.

---

## 1. Tại sao cần bản "Refined" thay vì bê nguyên Mẫu 2 đi code ngay?

Mẫu 2 sở hữu bản GDD cực kỳ xuất sắc về cảm xúc (*HP Vua = Vốn cược*, *Tế Đàn*, *Tử Trận*, *8 Boss anime đấu trí*), nhưng khi đưa từ **giấy (Print-and-Play)** vào **game PvE Godot 4**, có 3 rào cản lớn phải giải quyết trước:

| Rủi ro của Mẫu 2 thuần túy | Giải pháp cấy từ Mẫu 1 trong Phương án B |
| :--- | :--- |
| **1. Nghịch lý "Bluffing vs AI":** Người chơi dễ thấy AI *Raise/Fold* giống RNG giả tạo hoặc thuộc bài AI quá nhanh. | Chuẩn hóa **AI Tells HUD + AI Intent Overlay**: tách rõ *Hành vi cờ* (báo trước ý đồ nguy hiểm kiểu *Into the Breach*) và *Tâm lý cược* (hiển thị dấu hiệu Tell thật của Boss để người chơi suy luận có cơ sở). |
| **2. Analysis Paralysis (Quá tải tính toán):** Vừa đọc 4 lá bài + 2 AP + Pot/Max Bet + kiểm tra đường chiếu đa hướng khiến 1 lượt mất >2 phút. | Cấy **Tactical Preview & Pattern Detector (`Check / Fork / Pin / Discovery`)**: Hover lên quân hoặc thẻ bài lập tức sáng rõ đường chiếu, sát thương dự kiến `(Base + Pot + Bonus) × Mult` và các điều kiện Relic sắp nổ. |
| **3. Scope Creep (Ngợp khối lượng code):** 40 tầng + 8 Boss luật dị + 20 lá + 5 nâng cấp `+` + 10 Events + 3 khu Shop quá nặng cho phiên bản đầu. | Khóa **Phase 1 MVP Vertical Slice (Chỉ Act 1)** theo kỷ luật cắt scope của Mẫu 1 để kiểm chứng độ vui cốt lõi trước khi mở Act 2–3. |

---

## 2. Core Combat Loop — 4 Pha Tuần Tự & Toàn Bộ Luật Gốc

Giữ trọn vẹn luật chuẩn trong [Official Print-and-Play Rulebook](../DESIGN_2_SOVEREIGNS_ANTE.md):

### 2.1. Thành phần trận đấu chuẩn
- **Bàn cờ `6×6` (`A1–F6`):**
  - Hàng `1` và `6` là Vùng Hoàng Gia (`A` ở `y=0..1`, `B` ở `y=4..5`).
  - **4 ô Trung Tâm (`C3, D3, C4, D4`)** là **Vùng Tế Đàn (Altar Zone)**: mỗi quân tham gia chiếu đang đứng ở đây cộng `+1 Mult`.
- **Quân cờ mỗi phe (7 quân):**
  - `1 Vua` (`30 HP`, trần run `40 HP`, Base `3`): đi `1` ô mọi hướng. **Bất khả xâm phạm** (không thể bị ăn trực tiếp; chỉ nhận sát thương từ Chiếu Cộng Hưởng hoặc thẻ bài; tự đi vào ô bị chiếu vẫn hợp lệ).
  - `1 Hộ Vệ` (Base `5`): đi chéo tối đa `3` ô **HOẶC** nhảy chữ `L` như Mã.
  - `2 Kỵ Binh` (Base `4`): đi thẳng ngang/dọc tối đa `3` ô (không nhảy qua đầu quân khác trừ khi có thẻ/Ấn Triện).
  - `3 Tốt` (Base `2`): đi thẳng `1` ô, ăn chéo `1` ô; chạm hàng cuối lập tức **Thăng Hoa** thành `Hộ Vệ` và hồi `+5 HP` cho Vua (kết thúc hành động di chuyển ngay tại đó, bảo toàn Ấn Triện).
- **Thưởng Chiến Công:** Ăn được 1 quân thường của địch -> Vua hồi `+1 HP` (không vượt trần `40 HP`).

### 2.2. State Machine 4 Pha trong 1 Vòng Đấu

```text
[Pha 1: DRAW_MULLIGAN]
  ├─ Cả hai rút đủ 4 lá từ Command Deck riêng (20 lá; hết chồng rút -> xáo chồng bỏ).
  └─ Tùy chọn Lọc Bài (Mulligan): Bỏ úp 1 lá -> Hồi +1 HP (không rút bù).
         │
         ▼
[Pha 2: THE_ANTE (Đặt cược Sinh mệnh)]
  ├─ Đóng Tiền Sàn bắt buộc: Mỗi bên lấy 1 HP bỏ vào Bể Cược (Pot). Không đủ 1 HP -> THUA (Phá sản).
  ├─ Trần Cược (Max Bet): Vòng 1–2 = 3 HP | Vòng 3–4 = 5 HP | Vòng 5+ = All-in (No Limit).
  ├─ Người giữ Thẻ Quyền Tố hành động trước: Check (0 HP) hoặc Bet (1..MaxBet HP).
  └─ Phản ứng (tối đa 1 lần Raise/vòng):
       • Call -> Cả hai vào Pha 3 với đầy đủ quyền tấn công.
       • Raise -> Đẩy Pot lên (+1..MaxBet HP), đối thủ chọn Call hoặc Fold.
       • Fold -> Kẻ bỏ bài mất phần HP đã bỏ vào Pot và CẤM gây sát thương Chiếu vòng này;
                 Người thắng cược thu hồi phần HP chính mình từ Pot + nhận +2 HP thưởng từ Pot (phần dư bị đốt).
         │
         ▼
[Pha 3: ACTION_PHASE (Điều quân — 2 AP)]
  ├─ Người thắng cược (hoặc người giữ Thẻ Quyền Tố nếu ngang nhau) đi trọn 2 AP trước -> tới phe kia 2 AP.
  └─ Mỗi AP dùng để: Chơi 1 Command Card (0–2 AP) HOẶC Hành Quân Cơ Bản (1 AP, đi chuẩn không hiệu ứng).
         │
         ▼
[Pha 4: CHECK_RESOLUTION (Kết toán Chiếu Cộng Hưởng)]
  ├─ Tính sát thương đồng thời nếu Vua địch nằm trong tầm chiếu của >= 1 quân bạn:
  │     Damage = ceil( (∑BaseQuânChiếu + TổngPot + BonusBàiRelic) × (1 + ∑AddMult) × ∏xMult )
  ├─ Nếu cả hai Vua <= 0 HP cùng lúc -> Thắng theo ưu tiên: (1) Người tố cao hơn -> (2) Người giữ Thẻ Quyền Tố (sống với 1 HP).
  ├─ Nếu mất >= 10 HP từ đòn Chiếu Pha 4 mà vẫn sống -> Nhận 1 Underdog Token (vòng sau miễn phí 1 Call hoặc rút +1 lá).
  └─ Đốt sạch Pot, đổi Thẻ Quyền Tố sang phe còn lại -> Sang vòng mới.
```

---

## 3. Cấy ghép 3 Cơ chế Hỗ trợ từ Mẫu 1 (Biến Mẫu 2 thành Game PvE Sắc Bén)

### 3.1. Golden Rule Hierarchy & Bộ Xử Lý Xung Đột (Code-Ready từ 15 FAQ)
Engine cài đặt một tầng phân giải luật cố định (`RuleResolver`) tuân thủ tuyệt đối thứ tự ghi đè:
1. **Luật của Boss** *(cao nhất)*
2. **Thẻ Bài Lệnh Điều Quân**
3. **Vương Ấn (`Relic`)**
4. **Ấn Triện Quân Cờ (`Crest`)**
5. **Luật Cờ Cơ Bản** *(thấp nhất)*
- **Luật ngoại lệ tuyệt đối:** Hiệu ứng chứa ràng buộc phủ định (`"Không thể..."` / `"Cấm..."`) luôn thắng hiệu ứng cho phép (`"Được phép..."`).
- **Quy ước thời điểm đo tọa độ:** Mọi hiệu ứng kiểm tra vị trí như *Vùng Tế Đàn*, *Mũi Tên Biên Thùy (`A`/`F`)* hay *Vương Miện Tiên Phong (nửa sân địch)* được **đánh giá tại vị trí thực tế ở Pha 4**, theo ghế ngồi cố định của người chơi (quan trọng cho cú xoay bàn `90°` ở Boss 8).

### 3.2. AI Hybrid: "Boss Personality + Visible Tells HUD + Intent Arrow"
Thay vì để AI dùng một hàm `randf()` ẩn sau lưng để Bet/Raise/Fold, mỗi AI (thường, Elite và 8 Boss) chạy kiến trúc **2 lớp minh bạch**:
- **Lớp A — Betting Tell Engine (Pha 2):**
  - AI đánh giá điểm thế trận thật `board_threat_score(AI, Player)` và `pot_ev`, cộng với `bluff_rate` đặc trưng của Boss đó.
  - Mỗi Boss phát ra **Tells trực quan có thật** gắn với trạng thái bên trong (không lừa ngẫu nhiên vô nghĩa):
    - *Boss 1 (Kẻ Đào Mỏ):* Highlight nhẹ các con Tốt đang áp sát trước Vòng 3 và tố Max Bet khi chuẩn bị đập cuốc.
    - *Boss 2 (Người Chia Bài):* Hiển thị công khai **Open Ledger** đếm số lá *Di Chuyển / Chiến Thuật / Tâm Lý* còn lại trong bộ bài của bạn.
    - *Boss 3 (Kẻ Buôn Lậu):* Hiển thị chỉ báo *"Đang đưa quân vào Tế Đàn"* vs *"Bàn trống nhưng Tố cao (80% Bluff)"* để người chơi bắt bài cú bơm **Quỹ Đen (`15 HP`)**.
    - *Boss 4–8:* Mỗi Boss có Tell HUD riêng khớp 100% mô tả chiến thuật trong `DESIGN_2_SOVEREIGNS_ANTE.md`.
- **Lớp B — Tactical Action AI + Intent Warning (Pha 3):**
  - Mượn trực tiếp thuật toán chấm điểm **Greedy Intent** của Mẫu 1 để tìm chuỗi `2 AP` tối ưu cho AI.
  - Ngay từ cuối Pha 1/đầu Pha 2 (khi AI đi sau) hoặc khi AI đang chuẩn bị thế chiếu, UI hiển thị **khung cảnh báo tầm chiếu tiềm năng / quân chủ lực AI đang nhắm tới** giúp người chơi cân đo việc *Call hay Fold* bằng logic chứ không phải may rủi.

### 3.3. Bộ Nhận Diện Chiến Thuật Cờ Vua & Live Damage Calculator
Mượn máy quét của Mẫu 1 để nâng trải nghiệm UX trong Pha 3:
- **Live Combat Preview:** Khi người chơi hover vào 1 lá bài + ô đích dự kiến, HUD tự động chạy mô phỏng `CheckResolution` (trên bản sao state ẩn thông tin đối thủ) để hiện trước con số dự kiến nếu địch đứng yên: ví dụ `Dự kiến: (4 Kỵ Binh + 6 Pot) × 3 Mult = 30 DMG!`.
- **Mở rộng điều kiện chiến thuật cho Thẻ/Relic tương lai:** Engine hỗ trợ sẵn cờ `is_fork`, `is_pin`, `is_discovered_check` (đã xác nhận hợp lệ ở FAQ #6 của Mẫu 2 với thẻ *Hoán Đổi Vương Quyền*).

---

## 4. Nội Dung Đầy Đủ Được Bảo Toàn từ Mẫu 2

Phương án B giữ nguyên toàn bộ catalog đã cân bằng của [Mẫu 2](../DESIGN_2_SOVEREIGNS_ANTE.md):
- **20 Command Cards (`1–20`) + 5 Bản Nâng Cấp Tinh Hoa (`+` @ 35G):**
  - *Di chuyển (6):* Bước Nhảy Bóng Tối (`+`), Xung Kích Đột Phá, Vũ Điệu Song Trùng, Hành Quân Cưỡng Bức, Rút Lui Chiến Thuật (`0 AP`), Nước Cờ Lệch Pha.
  - *Chiến thuật (8):* Hoán Đổi Vương Quyền (`+`), Mệnh Lệnh Hy Sinh (`+`), Pháo Đài Sắt, Gọng Kìm Tử Thần, Ngòi Nổ Cờ Tướng (`+`), Thăng Hoa Khẩn Cấp (`2 AP`), Khóa Chân Kẻ Thù, Hồi Sinh Tàn Tro (`2 AP`).
  - *Tâm lý (6):* Lá Bài Úp Mặt (`+`), Cược Tất Tay Ảo (`0 AP`), Khiêu Khích Tối Thượng, Đọc Vị Hoàn Hảo, Mồi Nhử Vàng, Lật Ngửa Bài.
- **12 Vương Ấn Khởi Đầu (4 Trường phái — tối đa 4 ô, riêng `Vua Dị Giáo` 6 ô):**
  - *High-Stakes:* Ấn Ký Kẻ Liều Lĩnh, Cán Cân Vàng, Nhẫn Kẻ Tống Tiền.
  - *Positional:* Trái Tim Tế Đàn, Mũi Tên Biên Thùy, Vương Miện Tiên Phong.
  - *Swarm & Sacrifice:* Cờ Hiệu Nông Dân, Ấn Ký Gọng Kìm, Chén Thánh Huyết Tế.
  - *Mind-Game:* Mặt Nạ Vô Cảm, Gương Phản Chiếu, Khế Ước Bóng Tối.
- **4 Vị Vua Khởi Đầu + 1 Vua Ẩn:** *Vua Chiến Tranh (32 HP)*, *Vua Con Bạc (28 HP)*, *Vua Ảo Ảnh (30 HP)*, *Vua Huyết Tế (35 HP)*, và *Vua Dị Giáo (25 HP — mở khóa sau Boss 8)*.
- **3 Hồi — 8 Boss — 40 Tầng Ascent Lattice + 10 Sự Kiện Tâm Lý + Shop 3 Phân Khu (`Chợ Đen`, `Piece Foundry` 6 Ấn Triện, `Scribing Table`, `Loan Shark` IOU) + Economy Math (`130–160G` Act 1 Faucet vs `145G` Full Shop, trần `40 HP`).**

---

## 5. Kiến Trúc Godot 4.7+ (GDScript 2.0)

### 5.1. Điểm sống còn: Tách `AuthoritativeState` và `PublicMatchView` (Chống Rò Rỉ Thông Tin Ẩn)
Vì Phương án B có **nhiều thông tin bí mật** (tay bài `4` lá đối thủ, *Lá Bài Úp Mặt #15*, thẻ dự đoán của Boss 2, `15 HP` Quỹ Đen Boss 3, 2 quân úp của *Vua Ảo Ảnh*), kiến trúc bắt buộc áp dụng mẫu **Server-Authoritative Snapshot (ngay cả trong Single-Player)**:
```text
core/
├── rng/
│   └── seeded_rng.gd              # Tách stream rng: deck_shuffle, boss_decision, events, ui_ai
├── state/
│   ├── match_state.gd             # Authoritative state đầy đủ (chỉ Engine & AI controller của phe đó đọc)
│   ├── public_match_view.gd       # Filtered snapshot cho UI người chơi (che tay bài địch, ẩn lá úp)
│   ├── card_data.gd / relic_data.gd / crest_data.gd / sovereign_data.gd
│   └── run_state.gd               # 40-floor Ascent Lattice, FallenPool, HP carry-over, Blood Interest
├── rules/
│   ├── golden_rule_resolver.gd    # 5-tier priority + "Cannot overrides Can"
│   ├── round_state_machine.gd     # Phase 1 -> 2 -> 3 -> 4 transitions & validation
│   ├── betting_engine.gd          # Ante, MaxBet(3/5/inf), Raise cap, Fold recovery/burn, Underdog
│   ├── action_executor.gd         # 2 AP, Basic Move, Command Cards, Promotion, Blocked vs Capture
│   ├── damage_calculator.gd       # (Base + Pot + Bonus) × Mult, tie-breaker Chiếu Kép
│   └── tactics_detector.gd        # Check, Discovered Check, Fork, Pin (hỗ trợ HUD & Preview)
├── controllers/
│   ├── actor_controller.gd        # Base interface cho Player / AI / Future Hotseat-Net PvP
│   └── boss_ai_controller.gd      # Tells generator + Greedy-2AP search + Boss 1..8 behaviors
└── content/
    ├── card_catalog.gd            # 20 cards + 5 upgraded (+) + Pelt/Panic/IOU tokens
    ├── relic_catalog.gd           # 12 starter + 7 Boss Relics + Cursed Relics
    ├── sovereign_catalog.gd / boss_catalog.gd / event_catalog.gd
ui/
├── combat/                        # Bàn 6x6 (Altar highlight), Pot Chips, Betting Panel, Hand Tray, Tells HUD
└── campaign/                      # Ascent Lattice Fog Map, 3-Zone Shop, Events
tests/
├── unit/                          # Toàn bộ 15 FAQ edge cases + Economy + Hidden Info isolation
└── integration/                   # Giả lập trọn 1 vòng 4 pha, Hotseat parity, Boss 1..8 mechanics
```

---

## 6. Lộ Trình Phân Kỳ Triển Khai (Chống Ngợp Scope)

Thay vì code cả 40 tầng ngay từ đầu, Phương án B **bắt buộc chia làm 2 Giai đoạn tách biệt**:

### Giai đoạn I — Phase 1 Vertical Slice (Chứng minh độ vui cốt lõi trong 3–4 tuần)
- **Phạm vi khóa cứng:**
  - `RoundStateMachine` 4 pha đầy đủ + `GoldenRuleResolver` + `PublicMatchView` chống leak.
  - `2` Vị Vua (*Vua Chiến Tranh*, *Vua Con Bạc*).
  - `12/20` Command Cards trọng tâm (đủ cả 3 hệ Di chuyển / Chiến thuật / Tâm lý gồm *Lá Bài Úp Mặt #15* & *Hoán Đổi Vương Quyền #7*).
  - `8/12` Relics đại diện 4 trường phái.
  - **2 chế độ kiểm chứng:** `Hotseat 2 người` (tái dùng `ActorController` để test cảm giác Bluff người-với-người ngay trong Godot) **VÀ** `AI Act 1` (gồm *Boss 1 Kẻ Đào Mỏ* + *Boss 2 Người Chia Bài* với Tell HUD).
- **Cổng duyệt sang Giai đoạn II (4 Playtest Gates từ Mẫu 2):**
  1. Người chơi phân vân `>= 2–3` lần/ván giữa Call và Fold (nếu Call 100% -> điều chỉnh Pot damage/Max Bet).
  2. Có khoảnh khắc *"Aha! Combo"* nổ `>= 20 DMG` trong 1 pha Chiếu.
  3. Thời gian nghĩ trung bình `20–45s/lượt` (chưa quá `120s`).
  4. Tỷ lệ muốn chơi tiếp (`Rematch`) cao, không cảm thấy thua do AI gian lận mù thông tin.

### Giai đoạn II — Full Roguelike Campaign (2–3 tuần tiếp theo)
- Mở nốt `20` Command Cards + `5` nâng cấp `+`, đủ `12` Starter Relics + `4+1` Vị Vua.
- Mở đủ **8 Boss** (bao gồm **Quỹ Đen Boss 3**, **E-Card Boss 4**, **Da Thú Boss 5**, **Thiểu Số Boss 6**, **Gương Boss 7**, và **Xoay Bàn 90° + Sudden Death Boss 8**).
- Mở bản đồ **Ascent Lattice 40 tầng**, `Sương Mù Cược`, `Lãi Suất Máu`, `10 Sự Kiện Tâm Lý` và `Shop 3 Phân Khu` + `Loan Shark`.

### Bộ GUT Tests Bắt Buộc (`tests/`)
- `test_round_betting_rules.gd`: Kiểm chứng Max Bet (`3/5/inf`), Raise 1 lần/vòng, Fold burn/recovery (`+2 HP` cho thắng cược), Underdog Token chỉ tính sát thương Pha 4 (FAQ #10), trần `40 HP`.
- `test_15_faq_rulings.gd`: Test từng tình huống trong **15 FAQ của Mẫu 2** (Chiếu kép tie-breaker FAQ #1, cộng Mult trước nhân Mult FAQ #2, Mũi Tên Biên Thùy check ở Pha 4 FAQ #3, Giáp Nặng chặn Xung Kích Đột Phá FAQ #5, Hoán Đổi Vương Quyền tạo Chiếu Mở FAQ #6, Pháo Đài Sắt vs Hy Sinh & Cơn Sốt Vàng FAQ #7, Thăng Hoa giữa chuỗi FAQ #8, Cán Cân Vàng + Khế Ước Bóng Tối FAQ #12, v.v.).
- `test_hidden_info_isolation.gd`: Xác minh `PublicMatchView` hoàn toàn không chứa ID của *Lá Bài Úp Mặt*, lựa chọn ẩn của Boss 2/Boss 6, `15 HP` Quỹ Đen Boss 3, hay danh tính thật 2 quân úp của *Vua Ảo Ảnh* trước lúc lật.
- `test_boss_8_phases.gd`: Test xoay bàn `90°` giữ nguyên hệ quy chiếu ghế ngồi (FAQ #11) và chuyển tiếp Sudden Death `1 HP` (FAQ #15).

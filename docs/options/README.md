# Phương Án Triển Khai CHAOS BOARD (`docs/options/`)

Thư mục này chứa **2 bản thiết kế triển khai chi tiết (Implementation Blueprints)** được tổng hợp từ 2 tài liệu nền tảng:
- [Mẫu 1 — Crownbreaker: Debt & Gambit](../DESIGN_1_CROWNBREAKER.md)
- [Mẫu 2 — Sovereign's Ante](../DESIGN_2_SOVEREIGNS_ANTE.md)

Cả hai phương án đều tuân thủ nguyên tắc sống còn của dự án:
1. **Chỉ 1 Core Loop duy nhất trên bàn `6×6`:** Tuyệt đối không tái diễn cảnh trộn nhiều trò chơi rời rạc vào cùng một trận đấu.
2. **Làm 1 game chủ lực hoàn chỉnh (Single Flagship):** Không tách làm 2 dự án song song gây xé nguồn lực dev/art/balancing.
3. **Sẵn sàng cho Godot 4.7+ / GDScript 2.0 + GUT:** Tách biệt lớp logic thuần (`core/`) khỏi hiển thị (`ui/`), chạy hoàn toàn trên `SeededRNG` xác định và tương thích với bộ asset hiện có trong `assets/`.

---

## 1. Bảng So Sánh Trực Diện 2 Phương Án

| Tiêu chí | Phương án A — *Crownbreaker Hybrid* | Phương án B — *Sovereign's Ante Refined* |
| :--- | :--- | :--- |
| **Tài liệu chi tiết** | [OPTION_A_CROWNBREAKER_HYBRID.md](OPTION_A_CROWNBREAKER_HYBRID.md) | [OPTION_B_SOVEREIGNS_ANTE_REFINED.md](OPTION_B_SOVEREIGNS_ANTE_REFINED.md) |
| **Xương sống (Core Loop)** | Từ **Mẫu 1 (*Crownbreaker*)**: đi cờ trực tiếp trên bàn `6×6`, đạt **Chỉ tiêu điểm** trong `5–6` lượt nhờ combo chiến thuật (`Check / Fork / Pin / Discovery`) × `Material` × `Relics`. | Từ **Mẫu 2 (*Sovereign's Ante*)**: đối kháng **HP Vua = Vốn cược** (`30 HP`, trần `40 HP`), vòng đấu 4 pha (*Draw/Mulligan → The Ante đặt cược HP → 2 AP đánh Command Cards/đi quân → Check Resolution*). |
| **Tinh hoa cấy ghép** | Cấy từ **Mẫu 2**: Bản đồ `Ascent Lattice` + `Sương Mù Cược`, luật `Tử Trận`, `Lò Rèn Ấn Triện`, `Pre-Match Ante` (tăng cược đầu ải kiểu Kaiji), `10 Sự Kiện Tâm Lý`, `Loan Shark` và dàn `Boss` có cá tính riêng. | Cấy từ **Mẫu 1**: `AI Intent Arrow` (Pha 3), bộ nhận diện `Fork / Pin / Discovery` (hỗ trợ highlight + thưởng Relic/Thẻ mới), và kỷ luật cắt gọn `MVP Vertical Slice Act 1`. |
| **Điều kiện thắng/thua** | Vượt ngưỡng `Target Score` trước khi hết lượt (hoặc hết Run nếu thiếu điểm / mất Vua / hết quân). | Đưa HP Vua địch về `<= 0` (hoặc ép đối phương **Phá sản** không đủ `1 HP` tiền sàn ở Pha 2). |
| **Nhịp độ 1 lượt** | Rất nhanh (`15–30s/lượt`). Người chơi nhìn trực diện lên bàn cờ `6×6`, không có thẻ bài che mất nhịp. | Chậm và cân não hơn (`30–60s/lượt`). Phải cân nhắc cả bài trên tay (`4` lá), mức tố (`Ante/Raise/Fold`) lẫn vị trí trên bàn cờ. |
| **Chất "Anime đấu trí"** | Nằm ở tầng **quyết định rủi ro giữa trận & trước trận** (dám đánh đổi lượt/quân/máu lấy thưởng lớn, giữ quân `Thủy Tinh` khỏi vỡ vì `Tử Trận`). | Nằm trực tiếp trong **từng vòng đấu** (Tố/Theo/Bỏ bài, `Lá Bài Úp Mặt`, `Cược Tất Tay Ảo`, đọc `Tell` của Boss). |
| **Độ khó AI & Rủi ro Dev** | **Thấp–Trung bình:** Chỉ cần `Greedy Intent AI` vẽ mũi tên đỏ báo trước (`Into the Breach` style). Minh bạch 100%, không bị lỗi "AI bluff giả tạo". | **Cao:** Cần vừa `Board Tactical AI` (2 AP + thẻ bài) vừa `Betting + Tell AI` sao cho người chơi đọc vị có cơ sở mà không khai thác lỗ hổng AI quá dễ. |
| **Độ phức tạp UI/UX** | Gọn: Bàn `6×6` + Thanh Điểm nhảy số (`Chips × Mult`) + 5 ô Relic + Khung Pre-Match Gambit + Node Map. | Nhiều lớp hơn: Bàn `6×6` + `Pot` + UI Đặt Cược (`Check/Bet/Raise/Fold`) + Tay bài `4` lá + `2 AP` + `4` Relic + Thanh máu `2` Vua + `Tell HUD` + Node Map. |
| **Thời gian có Playtest Build** | **2–3 tuần** cho Core Combat + Shop/Foundry + Act 1. | **4–6 tuần** cho Vertical Slice Act 1 (do phải làm cả hệ thống bài, cược, và Boss 1–2 AI). |
| **Tương lai mở rộng PvP** | Khó hơn vì core thiết kế cho PvE Score-Chaser (`Target Score`). | Có thể mở rộng thành Hotseat / PvP Ranked tự nhiên (2 phe dùng chung 1 bộ luật đối xứng). |

---

## 2. Những Thứ Chủ Động Loại Khỏi Cả 2 Phương Án (Chống Scope Creep)

Để không tái lặp sai lầm nhồi cơ chế trước đây, cả Phương án A lẫn Phương án B đều **KHÔNG** đưa vào bản phát hành đầu:
- **Không làm mode PvP Bluff úp quân toàn bàn** (*Phantom Crown* / *Veiled Court*) hay **Hiến pháp 3 khe FIFO** (*Lawbreaker Chess*) hay **Thả quân Shogi 6×7** (*Samsara Shogi*) làm gameplay chính — mỗi ý tưởng đó là một game riêng khác hẳn. *(Tinh thần ẩn danh chỉ giữ tối đa ở cấp nội tại đơn lẻ như `Vua Ảo Ảnh` trong Phương án B).*
- **Không làm Netcode / Ranked Online / Cloud Save** trong giai đoạn MVP.
- **Không làm animation 3D nặng hay cốt truyện dài dòng:** Tập trung toàn bộ ngân sách cảm xúc vào số nhảy `Chips × Mult` / `HP Pot`, hiệu ứng âm thanh và phản hồi bàn cờ 2D sắc nét.

---

## 3. Tài Nguyên Hiện Có Trong Repo Tái Sử Dụng Được Ngay

Cả hai phương án đều tái sử dụng trực tiếp các asset đã giữ lại sau đợt dọn repo:
- **Quân cờ SVG (`assets/pieces/`):**
  - Bộ `assets/pieces/meridian_shaded/` (`wk/wq/wr/wb/wn/wp` và `bk/bq/br/bb/bn/bp`) cho phong cách tương phản rõ khối.
  - Bộ `assets/pieces/livius/` (`wk..wp`, `bk..bp`) để làm skin thay thế hoặc phân biệt phe/trạng thái.
- **Chỉ dấu bàn cờ (`assets/board/`):** `marker_selected.svg`, `marker_legal_move.svg`, `marker_capture.svg`.
- **Âm thanh SFX (`assets/audio/sfx/`):** 8 file Kenney CC0 (`piece_move.ogg`, `piece_capture.ogg`, `challenge_trigger.ogg`, `rule_reveal.ogg`, `tile_collapse.ogg`, `ui_select.ogg`, `ui_click.ogg`, `ui_hover.ogg`).
- **Key art (`assets/ui/key_art_banner.jpg`):** Banner cho màn hình tiêu đề / chọn chế độ.
- **Test Harness:** `GUT v9.7.1` (`addons/gut/`), `.gutconfig.json`, `.gdlintrc`, và CI (`.github/workflows/ci.yml`).

---

## 4. Gợi Ý Chốt Quyết Định Nhanh

- **Chọn [Phương án A (Crownbreaker Hybrid)](OPTION_A_CROWNBREAKER_HYBRID.md)** nếu mục tiêu số 1 của bạn là **một tựa game PvE cực cuốn kiểu *Balatro × Into the Breach*, ra bản chơi thử nhanh trong vài tuần, AI minh bạch không bug tâm lý, nhưng vẫn có chiều sâu *Tử Trận*, *Lò Rèn Ấn Triện*, *Bản đồ Sương Mù*, và *Đặt Cược Pre-Match*.**
- **Chọn [Phương án B (Sovereign's Ante Refined)](OPTION_B_SOVEREIGNS_ANTE_REFINED.md)** nếu mục tiêu số 1 của bạn là **trải nghiệm *HP làm chip cược + đánh bài Lệnh + tố/bỏ bài nghẹt thở kiểu Kaiji/Inscryption*, chấp nhận thời gian code dài hơn cho UI bài/cược và AI Tells để giữ trọn linh hồn của bản Rulebook hoàn chỉnh.**

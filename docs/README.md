# Tài liệu thiết kế CHAOS BOARD

Toàn bộ code và tài liệu thiết kế cũ (*Rulebreaker / Chaos Amalgam 6-trong-1*) đã được xóa để làm lại từ đầu dựa trên **2 bản thiết kế chuẩn** dưới đây:

1. **[Mẫu 1 — Crownbreaker: Debt & Gambit](DESIGN_1_CROWNBREAKER.md)** *(nguồn Gemini Share)*
   - **Trọng tâm chính (#1):** `Crownbreaker: Debt & Gambit` — PvE Roguelike giải đố bàn `6×6` kết hợp công thức nổ điểm kiểu *Balatro* (`Score = (Base + ∑Tactical + ∑FlatChips) × (1 + ∑AddMult) × ∏xMult`), 4 chất liệu quân (`NORMAL`, `GLASS`, `GOLD`, `STEEL`), `15` Relics chia theo 3 build, `3` Ante (`9` Blind), AI **Greedy Intent** hiện mũi tên đỏ kiểu *Into the Breach*.
   - **Mẫu phụ đi kèm trong tài liệu:** `#11 Phantom Crown` (PvP đi lậu + bắt bài *Pass / Call Bluff*) và `#6 Lawbreaker Chess` (PvP thanh Hiến Pháp 3 khe FIFO).

2. **[Mẫu 2 — Sovereign's Ante](DESIGN_2_SOVEREIGNS_ANTE.md)** *(nguồn Google Doc — Thiết Kế Board Game)*
   - **Trọng tâm chính (#1 — `81.5/90`):** `Sovereign's Ante` — Bàn `6×6` với `4` ô Tế Đàn (`C3, D3, C4, D4`), Vua `30 HP` (trần `40 HP`, bất khả xâm phạm trực tiếp), `4` pha mỗi vòng (*Draw/Mulligan → The Ante đặt cược HP → `2 AP` Action/Card → Check Resolution*), kèm trọn bộ:
     - **Official Print-and-Play Rulebook**
     - `20` Command Cards (Di chuyển / Chiến thuật / Tâm lý) & `12` Vương Ấn (Relics)
     - `4` Vị Vua khởi đầu (*Vua Chiến Tranh*, *Con Bạc*, *Ảo Ảnh*, *Huyết Tế*) + `1` Vua mở khóa (*Vua Dị Giáo*)
     - `8` Boss Roguelike Campaign theo 3 Hồi mang luật gian lận (*Kaiji / Liar Game / Inscryption*)
     - Bản đồ 40 tầng *Ascent Lattice*, `10` Sự kiện Tâm lý chiến, Chợ Đen / Lò Rèn / Bàn Khắc Chữ / Tín Dụng Đen, Cân bằng kinh tế và `15` phán quyết FAQ xử lý biên.
   - **Mẫu phụ đi kèm trong tài liệu:** `#3 Veiled Court` (`80.5/90`) và `#2 Samsara Shogi` (`76.5/90`).

## Phương án triển khai chi tiết (`docs/options/`)

Hai phương án kết hợp & tinh chỉnh sẵn sàng để chọn trước khi dựng code GDScript 2.0:

1. **[Tổng quan & So sánh 2 Phương án](options/README.md)**
2. **[Phương án A — Crownbreaker Hybrid](options/OPTION_A_CROWNBREAKER_HYBRID.md)**: Core combat *Crownbreaker* (nổ điểm 6×6 + Greedy Intent AI) cấy tầng Meta (*Tử Trận*, *Piece Foundry*, *Pre-Match Ante*, Bản đồ 3 Hồi, 10 Sự Kiện & Boss) từ *Sovereign's Ante*.
3. **[Phương án B — Sovereign's Ante Refined](options/OPTION_B_SOVEREIGNS_ANTE_REFINED.md)**: Giữ trọn rulebook 4 pha cược HP của *Sovereign's Ante*, cấy *AI Tells + Intent Overlay*, *Tactical Preview* và kỷ luật phân kỳ *MVP Act 1* từ *Crownbreaker*.

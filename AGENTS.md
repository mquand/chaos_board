# AGENTS.md — Hướng dẫn cho AI Agents trên CHAOS BOARD

Repository **CHAOS BOARD** đã được reset sạch khỏi toàn bộ code và tài liệu thiết kế cũ.

## 1. Nguồn chân lý hiện tại (Source of Truth)

Mọi thiết kế và triển khai mới phải xuất phát từ **2 tài liệu tham chiếu chính** và **thư mục phương án chi tiết**:
1. [docs/DESIGN_1_CROWNBREAKER.md](docs/DESIGN_1_CROWNBREAKER.md) — **Crownbreaker: Debt & Gambit** (+ *Phantom Crown*, *Lawbreaker Chess*).
2. [docs/DESIGN_2_SOVEREIGNS_ANTE.md](docs/DESIGN_2_SOVEREIGNS_ANTE.md) — **Sovereign's Ante** (+ *Veiled Court*, *Samsara Shogi*).
3. [docs/options/README.md](docs/options/README.md) — So sánh & chi tiết **Phương án A** ([OPTION_A_CROWNBREAKER_HYBRID.md](docs/options/OPTION_A_CROWNBREAKER_HYBRID.md)) và **Phương án B** ([OPTION_B_SOVEREIGNS_ANTE_REFINED.md](docs/options/OPTION_B_SOVEREIGNS_ANTE_REFINED.md)).
4. [docs/README.md](docs/README.md) — Chỉ mục tóm tắt.

## 2. Trạng thái Codebase & Quy tắc trước khi code

- **Stack:** Godot 4 (`4.7+`) + GDScript 2.0 (static typing, `gdformat` / `gdlint`, `GUT v9.7.1` trong `addons/gut/`).
- **Trạng thái hiện tại:** Chưa có code gameplay (đang chờ người dùng đọc 2 mẫu và chốt định hướng kiến trúc/MVP trước khi dựng code mới).
- **Cấm tái sử dụng tư duy "lẩu thập cẩm":** Chỉ dựng **1 core loop sạch sẽ** trên bàn `6×6` theo đúng mẫu người dùng chốt; không nhét lại các cơ chế rời rạc như Caro / Cá Ngựa / Cờ Vây / Shogi / TFT vào chung nếu thiết kế được chọn không yêu cầu.
- **Quy chuẩn kỹ thuật giữ lại:**
  - Tham khảo quy tắc GDScript tại [.agents/rules/chaos-board-gdscript.md](.agents/rules/chaos-board-gdscript.md) và các skill Godot 4 trong `.agents/skills/`.
  - Tách biệt rõ lớp logic thuần (`Engine / MatchState / Rules / Effects`) khỏi lớp hiển thị (`UI`), dùng `SeededRNG` cho mọi randomness trong gameplay, và luôn viết GUT test đi kèm khi triển khai code mới.
  - Kiểm thử qua `./scripts/run_tests.sh` (máy có Godot) hoặc `.github/workflows/ci.yml` (GitHub Actions).

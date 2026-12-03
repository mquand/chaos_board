# Asset Attribution & Inventory (`assets/`)

Asset nền dùng chung được giữ lại sau khi reset dự án về 2 mẫu thiết kế chuẩn (`docs/DESIGN_1_CROWNBREAKER.md` và `docs/DESIGN_2_SOVEREIGNS_ANTE.md`).

## 1. Quân cờ Chess (`assets/pieces/`)
- **Bộ `livius/` và `meridian_shaded/` (12 quân cờ chuẩn mỗi bộ: `wk, wq, wr, wb, wn, wp, bk, bq, br, bb, bn, bp`):**
  - **Nguồn:** `kmar/chess_svg_piece_sets` (Martin Sedlák, 2026) — https://github.com/kmar/chess_svg_piece_sets
  - **License:** CC0 / Public Domain (xem `LICENSE` trong từng thư mục con).
  - **Trạng thái:** READY (vector SVG sắc nét, sẵn sàng tái sử dụng cho bản mới).

## 2. Âm thanh (`assets/audio/sfx/`)
- **8 file SFX (`.ogg`):** `ui_click.ogg`, `ui_select.ogg`, `ui_hover.ogg`, `challenge_trigger.ogg`, `piece_move.ogg`, `piece_capture.ogg`, `rule_reveal.ogg`, `tile_collapse.ogg`.
- **Nguồn:** Kenney UI Sounds & Casino Sounds (qua `iwenzhou/kenney`).
- **License:** CC0 1.0 Universal (Public Domain).
- **Trạng thái:** READY.

## 3. Board Markers & Key Art (`assets/board/`, `assets/ui/`)
- `assets/board/marker_legal_move.svg`, `marker_capture.svg`, `marker_selected.svg`: vector SVG tạo nội bộ cho dự án.
- `assets/ui/key_art_banner.jpg`: Key Art dự án (nhân vật điều khiển Vua, lá bài con dấu & phán quyết trên bàn cờ nứt).

# Asset Attribution & Inventory (`assets/`)

Tuân thủ [30 — Production Asset Inventory Specification](../docs/specs/production/30-production-asset-inventory.md): mọi asset trong repo đều có nguồn gốc và license rõ ràng.

## 1. Quân cờ Chess (`assets/pieces/`)
- **Bộ `livius/` và `meridian_shaded/`:**
  - **Nguồn:** `kmar/chess_svg_piece_sets` (Martin Sedlák, 2026) — https://github.com/kmar/chess_svg_piece_sets
  - **License:** CC0 / Public Domain (xem `LICENSE` trong từng thư mục con).
  - **Trạng thái:** INTEGRATED (MVP Chess pieces, vector SVG sắc nét).

## 2. Âm thanh (`assets/audio/sfx/`)
- **8 file SFX (`.ogg`):** `ui_click.ogg`, `ui_select.ogg`, `ui_hover.ogg`, `challenge_trigger.ogg`, `piece_move.ogg`, `piece_capture.ogg`, `rule_reveal.ogg`, `tile_collapse.ogg`.
- **Nguồn:** Kenney UI Sounds & Casino Sounds (qua `iwenzhou/kenney`).
- **License:** CC0 1.0 Universal (Public Domain, không yêu cầu attribution bắt buộc nhưng vẫn ghi nhận).
- **Trạng thái:** INTEGRATED (MVP starter audio).

## 3. Board Markers, UI Badges & Boss Starter Portraits (`assets/board/`, `assets/ui/`, `assets/bosses/rulebreaker/`)
- **Tạo nội bộ cho CHAOS BOARD:**
  - `assets/board/*.svg`: `marker_legal_move.svg`, `marker_capture.svg`, `marker_selected.svg`, `tile_disappearing_warn.svg`, `tile_void.svg`.
  - `assets/ui/*.svg`: `badge_active_rule.svg`, `badge_boss_claim.svg`, `badge_clue.svg`, `token_challenge.svg`, `rule_backward_pawns.svg`, `rule_disappearing_tiles.svg`, `rule_fine_print.svg`.
  - `assets/ui/key_art_banner.jpg`: Key Art màn hình Title (*The Rulebreaker* & Chaos Board).
  - `assets/bosses/rulebreaker/*.svg`: `portrait_neutral.svg`, `portrait_bluff.svg`, `portrait_caught.svg` (starter vector portraits cho *The Rulebreaker* để playtest UI trước khi nâng cấp sang art thương mại).
- **License:** Thuộc bản quyền dự án CHAOS BOARD.
- **Trạng thái:** INTEGRATED (Prototype / Vertical Slice).

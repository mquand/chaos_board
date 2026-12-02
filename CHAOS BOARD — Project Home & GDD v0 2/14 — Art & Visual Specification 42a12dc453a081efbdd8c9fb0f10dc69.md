# 14 — Art & Visual Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Visual direction; requires concept art and in-engine validation

## 1. Mục tiêu nghệ thuật

Tạo nhận diện thị giác riêng cho CHAOS BOARD: chiến thuật bàn cờ rõ ràng kết hợp cảm giác hỗn loạn, mưu mẹo và hài hước có kiểm soát. Visual phải giúp đọc trạng thái trước khi tạo spectacle.

Nguyên tắc:

- Gameplay readability > decoration.
- Silhouette và animation giúp nhận diện quân.
- Active Rule, Hidden Rule, Boss Claim và Fake Clue có visual language khác nhau.
- Chaos quan trọng phải có telegraph.
- Không dùng hiệu ứng che mất legal move, threat hoặc trạng thái quân.
- Asset không được chứa thông tin gameplay trái quyền.

## 2. Art Direction

Định hướng đề xuất: stylized boardgame / tactical fantasy, hình khối rõ, tương phản tốt, chất liệu có cá tính. Tránh realism nặng khiến board khó đọc và tránh UI quá giống game cờ truyền thống.

Từ khóa: strategic, mischievous, readable, modular, tactile, controlled chaos.

## 3. Visual Hierarchy

1. Board và quân.
2. Legal action / threat / objective.
3. Active Rules và trạng thái gameplay.
4. Boss / encounter telegraph.
5. Background, particles và decoration.

Hiệu ứng không được lấn át lớp cao hơn. Mọi trạng thái critical phải có icon/shape/text, không chỉ dựa vào màu.

## 4. Board và Tile

Board cần hỗ trợ module khác nhau: square, hex, graph/path và intersection. Tile metadata có thể biểu diễn terrain, highlight, hazard, ownership, countdown và transform state.

Yêu cầu:

- Coordinate/selection highlight ổn định.
- Threat và legal target không nhầm nhau.
- Tile effect có marker và tooltip.
- Shifting Tile/Moving Wall hiển thị vùng, hướng và countdown.
- Teleport Gate hiển thị cặp liên kết.
- Board transform có before/after feedback.

## 5. Unit / Piece Art

Mỗi unit có:

- Silhouette phân biệt ở kích thước nhỏ.
- Team/ownership marker.
- State overlays: selected, threatened, sleeping, cursed, transformed, hidden/discovered.
- Idle, move, capture, hit, special ability và defeat animation khi phù hợp.

Không dùng skin/cosmetic để thay đổi silhouette hoặc tạo lợi thế đọc thông tin. Ownership change như Betrayal cần animation rõ và cập nhật marker tức thời.

## 6. Rule Visual System

Mỗi Rule tier có icon family riêng. Active Rule có trạng thái xác thực; Hidden Rule không lộ icon/tên trước khi discovery. Boss Claim dùng dấu hiệu nguồn Boss; Fake Clue có framing gây nghi ngờ nhưng không bị nhầm với System UI.

Rule trigger cần effect preview/telegraph phù hợp. Rule icon phải giữ nhận diện xuyên suốt Rulebook, board overlay, reward và replay.

## 7. Boss Art

Mỗi Boss có silhouette, palette, motif, portrait/expression set và phase transition riêng:

- Rulebreaker: văn bản bị gạch sửa, dấu đóng, mảnh luật.
- Lawyer: hợp đồng, con dấu, điều khoản nhỏ.
- Magician: màn che, gương, cổng dịch chuyển.
- Architect: hình học, bản vẽ, cơ cấu.
- Gambler: xúc xắc, cược, xác suất.
- Copycat: phản chiếu, mặt nạ, bản sao.

Motif chỉ là hướng concept, cần tránh phụ thuộc vào màu đơn lẻ hoặc chi tiết nhỏ.

## 8. Motion và VFX

Motion hierarchy: critical gameplay feedback > action feedback > ambient motion.

Các loại:

- Move/capture confirmation.
- Rule activation/deactivation.
- Challenge verdict.
- Board transformation.
- Boss phase change.
- Reward reveal.

Mọi animation có thể skip hoặc giảm motion khi phù hợp. Không dùng screen shake/flash mạnh làm mất khả năng đọc. Animation không được điều khiển gameplay timing trừ mechanic đã định nghĩa.

## 9. Camera và Layout

Camera phải giữ board trong vùng đọc được; zoom/pan không che objective hoặc status. Board aspect ratio và side panel cần test ở 16:9, 16:10 và cửa sổ resize. Không dùng camera motion tự động gây mất định hướng trong turn-based play.

## 10. Asset Pipeline

Mỗi asset có asset_id, source file, export format, resolution/scale variants, pivot/anchor, import settings, license/source, owner, version và fallback. Asset naming theo namespace nhất quán.

Pipeline: concept → review silhouette/readability → production → import → in-engine validation → performance check → approval.

## 11. Performance và Technical Constraints

Ưu tiên atlas/batching khi phù hợp, giới hạn particle density, texture memory budget theo target hardware và tránh overdraw lớn. UI scale phải giữ nét. Shader/VFX cần fallback nếu platform không hỗ trợ.

## 12. Acceptance Criteria

- [ ]  Quân nhận diện được ở kích thước gameplay.
- [ ]  Legal move/threat/objective không bị VFX che.
- [ ]  Active Rule/Boss Claim/Fake Clue phân biệt.
- [ ]  Hidden Rule không leak qua asset.
- [ ]  Board hazard có telegraph.
- [ ]  Cosmetic không ảnh hưởng gameplay readability.
- [ ]  Motion có reduce/skip path.
- [ ]  Asset có metadata/license/fallback.
- [ ]  Performance được profile trong scene thực.

## 13. Open Questions

- Final art style và target age rating.
- 2D, 2.5D hay 3D presentation.
- Animation budget theo piece và Boss.
- Platform-specific texture/particle budgets.
# 17 — Accessibility & Localization Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Requirements baseline; validate with users and target platforms

## 1. Mục tiêu

Giúp người chơi tiếp cận gameplay và nội dung ở nhiều khả năng thị giác, thính giác, vận động, nhận thức và ngôn ngữ. Accessibility là yêu cầu sản phẩm, không chỉ là polish cuối dự án.

## 2. Accessibility Principles

- Không truyền thông tin quan trọng bằng một giác quan duy nhất.
- Người chơi có đủ thời gian đọc/ra quyết định trong turn-based gameplay, trừ mechanic được định nghĩa rõ.
- Cho phép tùy chỉnh motion, contrast, text và input.
- Không dùng màu sắc làm tín hiệu duy nhất.
- UI phải có focus order và keyboard navigation.
- Nội dung gameplay phải ngắn, nhất quán và có glossary.

## 3. Visual Accessibility

- UI scale và text scale.
- High contrast mode.
- Colorblind-safe palette và redundant markers.
- Không dùng flashing/strobing mạnh.
- Giảm particle, screen shake, camera motion.
- Phân biệt quân bằng silhouette, icon và marker.
- Text không đặt trên nền thiếu tương phản.
- Không chỉ dựa vào màu cho owner, threat, selection hay Rule tier.

## 4. Motor/Input Accessibility

- Remappable controls.
- Keyboard navigation.
- Click target đủ lớn.
- Không yêu cầu thao tác kéo chính xác nếu có phương án click/select.
- Confirm/cancel rõ ràng.
- Animation có thể skip.
- Không có QTE bắt buộc trong core strategy loop.

## 5. Cognitive Accessibility

- Progressive disclosure: thông tin cơ bản trước, advanced detail theo nhu cầu.
- Glossary và Rule Inspector.
- Dùng cùng thuật ngữ xuyên suốt.
- Preview/telegraph cho thay đổi quan trọng.
- Action rejection có reason cụ thể.
- Challenge panel giải thích claim, cost và outcome.
- Hạn chế thông tin cạnh tranh trên một màn hình.
- Cho phép pause ở single-player khi không phá mechanic.

## 6. Audio Accessibility

- Subtitle.
- Volume controls riêng.
- Visual equivalent cho cue gameplay.
- Không yêu cầu nghe audio để nhận biết turn, threat hoặc Challenge result.
- Subtitle có speaker label và không che board.

## 7. Localization Architecture

Tất cả player-facing strings dùng stable localization keys, không hardcode trong gameplay logic. Hỗ trợ:

- Locale fallback.
- Placeholder arguments.
- Pluralization.
- Number/date formatting.
- Text expansion.
- Font fallback.
- Right-to-left readiness nếu có kế hoạch hỗ trợ.

## 8. Language Policy

Ngôn ngữ phát triển gốc có thể là English hoặc Vietnamese theo quyết định production; cần chọn canonical source language và workflow review. Không trộn mechanical terminology tùy tiện giữa các ngôn ngữ.

Glossary thống nhất cho: Rule, Variant Rule, Chaos Rule, Hidden Rule, False Claim, Fake Clue, Illegal Action Proposal, Challenge, Rule Slot, Rule Budget, Effect, Trigger, Commit và Abort.

## 9. Translation Workflow

Source copy → lock terminology → translation → linguistic QA → in-context review → gameplay meaning review → build validation → release.

Mechanical text cần reviewer hiểu gameplay. Boss dialogue được phép có sắc thái riêng nhưng không làm sai claim semantics. Placeholder không được dịch hoặc xóa sai.

## 10. Font và Layout

Test text expansion, line wrapping, truncation, font glyph coverage, fallback fonts, scaling và mixed-script strings. Không đặt text trong image nếu cần localization.

## 11. Accessibility QA

Test keyboard-only flow, screen reader feasibility theo platform, high contrast, colorblind simulation, reduced motion, large text, subtitles, localization overflow và input remapping. Thu thập feedback từ người dùng có nhu cầu tiếp cận khác nhau khi có thể.

## 12. Acceptance Criteria

- [ ]  Mọi gameplay signal critical có ít nhất hai hình thức biểu đạt.
- [ ]  Colorblind-safe indicators.
- [ ]  UI/text scaling.
- [ ]  Remappable controls và keyboard navigation.
- [ ]  Reduce motion và skip animation.
- [ ]  Subtitles và audio sliders.
- [ ]  Stable localization keys.
- [ ]  Glossary được duy trì.
- [ ]  UI test với text expansion.
- [ ]  Mechanical translation được review.

## 13. Open Questions

- Ngôn ngữ launch và canonical source language.
- Screen reader support theo engine/platform.
- RTL support có thuộc launch scope không.
- Accessibility test cohort và acceptance thresholds.
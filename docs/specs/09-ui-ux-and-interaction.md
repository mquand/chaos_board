# 09 — UI/UX & Interaction Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Design specification; requires prototype validation

## 1. Mục tiêu và nguyên tắc

Thiết kế trải nghiệm giúp người chơi đọc được trạng thái chiến thuật, hiểu Rule đang tác động, nhận biết thông tin ẩn và dùng Challenge mà không quá tải.

- Board là vùng thị giác ưu tiên.
- Phân biệt rõ Active Rule, Hidden Rule, Boss Claim và Fake Clue.
- Không dùng màu sắc làm tín hiệu duy nhất; kết hợp icon, nhãn, pattern và tooltip.
- Chaos có tell/cảnh báo trước khi gây thay đổi quan trọng.
- UI không quyết định legality; chỉ hiển thị kết quả authoritative từ Core/Rule Engine.
- Pending state phải khác committed state.

## 2. Phạm vi màn hình

1. Main Menu và Profile.
2. Mode Select.
3. Chaos Run Map.
4. Match Screen.
5. Rulebook / Rule Inspector.
6. Challenge Panel.
7. Boss Dialogue / Proposal Panel.
8. Reward, Shop, Workshop, Rest.
9. Rule Collection / Loadout.
10. Settings và Replay.

MVP ưu tiên PC desktop, chuột và bàn phím. Responsive ở mức không vỡ layout; controller/mobile chưa phải cam kết MVP.

## 3. Match Screen

Bố cục đề xuất:

- Center: board chiếm diện tích lớn nhất.
- Top: lượt hiện tại, người chơi/Boss, objective, timer nếu mode cần.
- Left rail: active rules, rule slots, rule budget và trạng thái hiệu ứng.
- Right rail: action history, Boss information và Challenge Resource.
- Bottom: action hints, contextual controls, confirm/cancel.
- Overlay: Challenge Window, discovery, reward và event quan trọng.

Thông tin luôn thấy: side đang đi, objective, Challenge Resource, Rule Slots/Budget, pending proposal/action và duration của effect.

## 4. Board Interaction

Input flow:

1. Chọn quân.
2. UI lấy legal/candidate actions từ Core.
3. Highlight action hợp lệ theo Ruleset hiện tại.
4. Chọn đích và lựa chọn phụ nếu cần.
5. Hiển thị preview/cảnh báo khi Core cung cấp projection hợp lệ.
6. Confirm nếu cần.
7. Gửi Action Request.
8. Chờ authoritative response.
9. Render committed state hoặc rejection reason.

UI không tự suy luận legality. Animation chỉ là presentation; skip animation không được làm thay đổi gameplay state. Không gửi action mới khi state chưa sẵn sàng.

Visual language:

- Move thường, capture và special action có marker riêng.
- Rule-modified move chỉ rõ Rule nguồn.
- Illegal action rejection có lý do ngắn gọn.
- Pending action không được trình bày như đã commit.

## 5. Rule Inspector

Rule Card hiển thị tên, tier, mô tả, trigger, phạm vi tác động, duration, stack behavior, compatibility, source và visibility.

Ba nhãn bắt buộc:

- **Active Rule:** Engine xác nhận đang active.
- **Boss Claim:** nội dung Boss tuyên bố, chưa được Engine xác nhận.
- **Clue:** thông tin gợi ý, có thể incomplete hoặc misleading.

Không tiết lộ Hidden Rule/hidden clause khi người chơi chưa có quyền biết. Priority/conflict details có thể dành cho advanced/debug view.

## 6. Challenge UX

Panel phải thể hiện:

- Claim/proposal cụ thể có thể Challenge.
- Deadline/window.
- Challenge Resource cost.
- Hệ quả theo policy.
- Nút Challenge và lựa chọn tiếp tục tương ứng.

Không tạo cảm giác Challenge quyết định action illegal có được commit hay không. Engine luôn từ chối action illegal. Sau Challenge, hiển thị verdict, evidence được phép tiết lộ, resource delta và match log.

## 7. Boss Dialogue và Fake Information

Boss dialogue phải khác System message. Fake Clue có visual language riêng. System verdict có nhãn hệ thống cố định. Không dùng chung icon/màu cho Boss nói và Engine xác nhận. Misinformation phải có counterplay hoặc cách kiểm chứng.

## 8. Chaos Telegraphy

Với Shifting Tiles, Moving Wall, Gravity Zone và Teleport Gate:

- Báo trước vùng chịu ảnh hưởng.
- Cho biết thời điểm trigger.
- Preview chỉ hiển thị khi Core cung cấp projection đáng tin cậy.
- Sau trigger, highlight thay đổi và hỗ trợ “What changed?”.
- Không hứa trước kết quả chưa xác định.

## 9. Run, Shop và Loadout

Run Map hiển thị node type, difficulty band, đường đi hợp lệ, node đã khám phá và Boss cuối khu vực. Không tiết lộ nội dung hidden chưa khám phá.

Loadout hiển thị riêng:

- Rule Slots: số Rule được trang bị.
- Rule Budget: tổng cost được phép dùng.

Không cho confirm loadout vượt giới hạn; hiển thị conflict/compatibility trước khi vào node.

Shop/Workshop phải hiển thị giá, effect, điều kiện và xác nhận mua. Không dùng dark pattern hoặc timer giả.

## 10. Accessibility

MVP tối thiểu:

- Remappable keyboard shortcuts.
- UI/text scale.
- Colorblind-safe indicators.
- Toggle screen shake, flashes và particles.
- Reduce motion.
- Subtitles.
- High contrast mode.
- Tooltip/label cho hành động quan trọng.
- Tránh reaction timer ngắn nếu không phải mechanic chủ đích.

## 11. UI State Model

Các state presentation gồm Idle, UnitSelected, ActionTargeting, SecondaryChoice, ActionPreview, ActionSubmitting, ActionRejected, ChallengeWindow, BossProposalPending, Resolving và MatchEnded.

UI state không phải gameplay state. Transition dựa trên input hoặc event chính thức; khi authoritative state đổi, UI phải reconcile selection/highlights.

## 12. Analytics và Acceptance Criteria

Có thể đo tổng hợp: Rule Inspector usage, Challenge comprehension, rejected action rate, thời gian phản hồi claim, quit rate và Rule thường bị hiểu sai. Thu thập dữ liệu cần thiết, có thông báo và tuân thủ privacy policy.

- [ ]  Legal moves lấy từ Core.
- [ ]  Không có UI path commit action trực tiếp.
- [ ]  Active Rule, Boss Claim và Clue phân biệt rõ.
- [ ]  Pending khác committed.
- [ ]  Challenge cost/deadline/outcome rõ.
- [ ]  Chaos có tell phù hợp.
- [ ]  Slots và Budget hiển thị riêng.
- [ ]  Skip animation không đổi kết quả.
- [ ]  Accessibility cơ bản hoạt động.

## 13. Open Questions

- Kích thước board/side panel trên 16:9 và 16:10.
- Controller support trong Early Access.
- Mức preview cho từng nhóm effect.
- Spectator layout cho Boss Arena/Local Duel.
# 18 — Tutorial & Onboarding Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Learning design; validate through usability playtests

## 1. Mục tiêu

Đưa người chơi từ hiểu boardgame cơ bản đến nắm được Rule manipulation, Challenge và Boss bluff mà không dồn quá nhiều khái niệm cùng lúc.

Tutorial phải dạy qua hành động. Không yêu cầu người chơi đọc toàn bộ tài liệu trước khi chơi.

## 2. Learning Principles

- Teach one new concept at a time.
- Explain → demonstrate → practice → feedback.
- Cho phép thử lại và xem giải thích.
- Không phạt nặng khi người chơi đang học.
- Dùng đúng Rule Engine và action pipeline của gameplay thật.
- Không tạo tutorial-only legality khác với game chính.
- Tutorial state không được làm sai replay/state invariants.

## 3. Onboarding Sequence

### Step 1 — Board Basics

Chọn quân, xem legal moves, di chuyển, capture và kết thúc lượt.

### Step 2 — Base Rules

Mục tiêu trận, check/threat, điều kiện thắng/thua cơ bản của Chess module.

### Step 3 — Active Rules

Giới thiệu Base/Variant/Chaos tiers; cho người chơi thấy một Rule thay đổi candidate actions thế nào.

### Step 4 — Hidden Rule

Giải thích khác biệt giữa Rule đang active nhưng hidden và Rule chưa tồn tại. Dạy cách thu thập clue/discovery mà không lộ toàn bộ mechanic ngay.

### Step 5 — Boss Claim

Boss đưa ra một claim. UI chỉ rõ đây là lời Boss, không phải Engine verdict.

### Step 6 — Challenge

Người chơi Challenge một claim có truth source rõ. Giải thích cost, deadline, verdict và consequence. Sau đó cho một tình huống không Challenge để chứng minh Engine vẫn chặn illegal action.

### Step 7 — Rule Loadout

Dạy Rule Slots và Rule Budget là hai giới hạn khác nhau.

### Step 8 — Chaos Run

Giới thiệu node map, reward, shop/workshop/rest, currency và Boss node.

## 4. Tutorial Encounter Design

Mỗi encounter chỉ nên dạy một mechanic chính và tối đa một mechanic phụ. Board setup phải tạo cơ hội nhìn thấy mechanic; tránh trường hợp người chơi có thể thắng mà không tương tác với nội dung được dạy.

Encounter data gồm tutorial_id, learning_objective, prerequisite, setup_state, allowed_actions, hint_sequence, success_condition, retry_policy, skip_policy và completion_flag.

## 5. Hint System

Hint có nhiều cấp:

1. Nudge: chỉ hướng chú ý.
2. Explain: nói rõ mechanic liên quan.
3. Suggest: đề xuất action có thể thử.
4. Walkthrough: hướng dẫn từng bước.

Không tự chọn action thay người chơi nếu chưa bật walkthrough. Hint dựa trên state được phép quan sát, không leak Hidden Rule.

## 6. Challenge Teaching

Tutorial cần làm rõ:

- Claim nào có thể Challenge.
- Challenge window và deadline.
- Resource cost.
- Verdict đến từ truth verification.
- Engine legality độc lập với việc người chơi Challenge hay không.
- Failed Challenge không mất turn trong MVP; resource penalty theo policy.

Không dạy rằng Challenge là nút “cho phép/từ chối” một nước đi.

## 7. Failure và Retry

Khi sai, chỉ ra rule/reason liên quan và cho phép undo/retry nếu encounter cho phép. Không làm người chơi tưởng action illegal đã commit. Tutorial reset phải khôi phục deterministic setup.

## 8. Skip và Reference

Cho phép skip tutorial và mở lại từ Help/Rulebook. Skip không khóa nội dung cốt lõi hoặc tạo lợi thế meta bất công. Có quick reference cho controls, Rule tiers, Challenge, Slots/Budget và Run map.

## 9. Onboarding Metrics

Đo:

- Completion rate từng lesson.
- Time to first successful action.
- Retry count.
- Hint usage.
- Skip rate.
- Challenge comprehension quiz/task success.
- Tỷ lệ nhầm Boss Claim với Engine Rule.
- Tỷ lệ nhầm Rule Slots với Rule Budget.
- Drop-off point.

Không xem completion rate đơn lẻ là bằng chứng người chơi đã hiểu.

## 10. Adaptive Guidance

Có thể giảm hint khi người chơi thực hiện đúng nhiều lần và tăng hướng dẫn khi lặp lỗi. Adaptation chỉ dùng observable actions và không được thay đổi gameplay rules hoặc difficulty âm thầm.

## 11. Tutorial QA

- Tutorial action qua cùng Core pipeline.
- Hidden info permission được giữ.
- Challenge lesson có cả true/false claim cases.
- Illegal action không commit khi bỏ qua Challenge.
- Retry/reset deterministic.
- Skip/resume không làm hỏng progression.
- Localization và accessibility được test.
- Người chơi có thể mở lại glossary/reference.

## 12. Acceptance Criteria

- [ ]  Người mới hoàn thành board basics không cần đọc tài liệu ngoài.
- [ ]  Người chơi phân biệt Active Rule, Hidden Rule và Boss Claim.
- [ ]  Người chơi hiểu Challenge không quyết định legality.
- [ ]  Người chơi hiểu Slots vs Budget.
- [ ]  Có skip, retry và replay lesson.
- [ ]  Tutorial dùng gameplay pipeline thật.
- [ ]  Hint không leak hidden information.
- [ ]  Metrics đo comprehension, không chỉ completion.
- [ ]  Tutorial không tạo state/replay inconsistency.

## 13. Open Questions

- Tutorial có bắt buộc trước Chaos Run không.
- Có dùng Chess knowledge check trước khi vào game không.
- Voice-over hay text-first.
- Tutorial riêng cho từng game module hay shared onboarding + module lessons.
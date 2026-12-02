# 16 — Narrative & Worldbuilding Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Narrative framework; story canon chưa khóa

## 1. Narrative Purpose

Narrative giải thích vì sao luật chơi có thể bị sửa, vì sao Boss có thể nói dối và vì sao người chơi phải phân biệt lời tuyên bố với luật thực sự. Cốt truyện phục vụ gameplay, không được làm mờ tính minh bạch của Rule Engine.

## 2. Core Premise

CHAOS BOARD là một đấu trường nơi các ván cờ là những cuộc tranh chấp quyền định nghĩa luật. Các Boss tìm cách bẻ cong cách người chơi hiểu trận đấu; người chơi thu thập, kết hợp và phản biện Rules để giành quyền kiểm soát.

Tagline: “The rules are part of the battlefield.”

Đây là premise định hướng, chưa phải canon chi tiết.

## 3. Worldbuilding Principles

- Luật là vật thể/quyền lực có thể thu thập, sửa đổi và tranh chấp.
- Mỗi game board/module là một hệ thống có logic riêng.
- Chaos không phải vô nghĩa; nó có nguồn gốc, điều kiện và counterplay.
- Boss có động cơ và phương pháp riêng.
- Người chơi được phép nghi ngờ nhân vật, nhưng không phải nghi ngờ kết quả xác thực của Engine.

## 4. Player Role

Người chơi là một Challenger/Rule Seeker bước vào các đấu trường để giành quyền kiểm soát bộ luật. Danh tính, nguồn gốc và động cơ cuối cùng để mở cho narrative design; không mặc định player avatar có lời thoại cố định.

## 5. Boss Narrative Profiles

### The Rulebreaker

Tin rằng người kiểm soát cách diễn giải luật mới là người chiến thắng. Dùng lời nói dối, đề xuất mập mờ và Fine Print. Chủ đề: trust vs verification.

### The Lawyer

Xem mọi trận đấu là hợp đồng. Dùng điều khoản, debt và auction. Chủ đề: consent, obligation và loophole. Điều khoản bắt buộc phải được hiển thị trước confirmation.

### The Magician

Dùng ảo ảnh, identity và teleport. Chủ đề: perception vs evidence. Fake Clue không được giả làm Engine truth.

### The Architect

Muốn biến board thành một cấu trúc có thể viết lại. Dùng geometry và hazard. Chủ đề: order vs adaptation.

### The Gambler

Tin rằng mọi thứ đều có thể đặt cược. Dùng variance, debt và risk. Chủ đề: probability vs control.

### The Copycat

Sao chép và đảo ngược chiến thuật của đối thủ. Chủ đề: originality vs imitation.

## 6. Narrative Delivery

- Environmental storytelling trong board/background.
- Boss dialogue ngắn, có mục đích.
- Rule descriptions chứa flavor text tách khỏi mechanical definition.
- Unlock dossiers và Boss Intel.
- Event text ở node/Run.
- Optional lore log.

Flavor text không được thay thế mechanical text. Mechanical description phải là nguồn thông tin gameplay rõ ràng.

## 7. Dialogue System

Mỗi line có dialogue_id, speaker_id, context, localization key, trigger condition, priority, interruptibility và reveal policy.

Boss có thể bluff trong dialogue, nhưng mỗi claim gameplay phải gắn truth source/verifier. System message không dùng cùng speaker identity với Boss. Dialogue không được sửa state.

## 8. Narrative State và Branching

Narrative flags chỉ lưu lựa chọn/knowledge/unlock được phép. Không dùng narrative flags để bypass Rule Engine. Branching MVP nên nhẹ: dialogue variants, dossier unlocks và encounter variants. Tránh tạo nhiều ending trước khi core loop ổn định.

## 9. Tone

Tactical, mischievous, clever, slightly absurd; hài hước đến từ sự tự tin của Boss và những tình huống luật bị xoắn, không từ việc làm người chơi mất khả năng hiểu game.

## 10. Content Safety và Rating

Tránh nội dung gây sốc không cần thiết. Xác định rating target trước khi sản xuất narrative/voice. Dialogue localization phải giữ đúng sắc thái nhưng không được biến lời Boss thành System confirmation.

## 11. Acceptance Criteria

- [ ]  Mỗi Boss có động cơ, motif và voice riêng.
- [ ]  Mechanical text tách khỏi flavor text.
- [ ]  Boss claim có truth source.
- [ ]  System và Boss có identity khác.
- [ ]  Dialogue không mutate Match State.
- [ ]  Narrative flags không bypass Core.
- [ ]  Lore optional không chặn gameplay.
- [ ]  Localization không làm sai nghĩa gameplay.

## 12. Open Questions

- Canon name cho thế giới/đấu trường.
- Player avatar có danh tính hay để người chơi tự nhập vai.
- Narrative arc chính và final antagonist.
- Mức độ story content trong MVP.
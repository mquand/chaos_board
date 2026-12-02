# 06 — Troll & Boss Gameplay Specification

> Trạng thái: Bản phục dựng từ thiết kế đã lưu; cần khóa reward/penalty và information permissions.
> 

# Troll design framework

Mỗi troll interaction phải có Intent, Tell, Risk, Counterplay và Resolution. Bốn chiều: Game/Boss troll player; rules bị thao túng; player troll opponent; board/world chaos.

# Core concepts

- Hidden Rule: rule thật, active nhưng chưa lộ.
- False Claim: phát biểu sai về rule hoặc action.
- Fake Clue: thông tin đánh lạc hướng, không mutate Match State.
- Illegal Action Proposal: action pending cần Engine xác minh; không phải committed action.
- Challenge: yêu cầu kiểm tra claim/proposal, không quyết định legality.

# Proposal Track

Boss Proposal → Engine Truth Verification → Challenge Window → Resolve Proposal → Reward/Penalty. Nếu illegal, Engine từ chối bất kể player có Challenge hay không. Nếu player không Challenge, chỉ mất cơ hội nhận reward. Challenge không đưa action sai vào Match State.

# Challenge economy

Failed Challenge tiêu hao Challenge Resource; không mất turn trong MVP vì quá punitive. Thành công nhận reward theo mode; cần định nghĩa refund, cooldown, target scope và simultaneous windows.

# Boss AI

Scripted behavior + heuristics + personality parameters + behavior memory. Không dùng LLM/AI Model trong gameplay. Memory chỉ dùng dữ liệu Boss có quyền quan sát; không đọc hidden player state trái phép.

# Boss profiles

- The Rulebreaker: False Claim, Illegal Proposal, Fine Print; dạy Challenge.
- The Lawyer: Contract, hidden clauses, debt, auction; điều khoản bắt buộc hiển thị trước khi confirm.
- The Magician: Hidden identity, teleport, decoys; cần tell/counterplay.
- The Architect: Moving walls, shifting tiles, gravity/board geometry.
- The Gambler: Bets, debt, seeded chance; xác suất minh bạch theo mode.
- The Copycat: Copy, Steal, Mimic, Reverse; target và duration phải rõ.

# Adaptive heuristics

Nếu player Challenge nhiều, Boss tăng dùng luật thật với cách trình bày mơ hồ; nếu player capture nhiều, chọn Betrayal trap; nếu player thủ lâu, tăng board pressure; nếu player lặp combo, phá một thành phần combo. Chỉ dựa trên hành vi quan sát được.

# Fairness & tests

Clue ladder: Tell → Pattern → Test → Reveal. Không dùng hidden rule hoàn toàn không thể phát hiện trong trận chiến thuật chính. Test illegal proposal challenged/not challenged, false/true claim, fake clue non-mutation, Boss memory permissions, contract disclosure, challenge resource depletion, simultaneous claims, troll loops và replay audit.
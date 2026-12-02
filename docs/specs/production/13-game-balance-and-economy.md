# 13 — Game Balance & Economy Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Balance framework; mọi con số là hypothesis cần playtest

## 1. Mục tiêu

Cân bằng chiến thuật, Chaos Rules, Boss, economy và progression. Strategy là nền tảng; Chaos xuất hiện ở thời điểm có chủ đích. Rule mạnh cần cost, điều kiện, rủi ro hoặc counterplay. Boss khó nhờ policy/encounter design, không gian lận.

## 2. Balance Dimensions

1. Tactical: giá trị quân, action, vị trí, objective.
2. Rule: sức mạnh, uptime, linh hoạt, combo.
3. Information: hidden rule, bluff, clue.
4. Boss: difficulty, phase, resource, telegraph.
5. Run: node sequence, recovery, reward pacing.
6. Economy: currency sources/sinks, price, unlock pacing.
7. Meta: permanent unlocks và power creep.

## 3. Rule Power Model

Đánh giá theo vector, không dùng một power score duy nhất:

- Tactical impact.
- Activation frequency và reliability.
- Flexibility.
- Counterplay availability.
- Information advantage.
- Combo potential.
- Cognitive load.
- Variance/swinginess.
- Risk transferred to owner/opponent.

Review cả standalone lẫn interaction. Cost không thay thế playtest.

## 4. Rule Slots và Rule Budget

Hai giới hạn độc lập:

- Rule Slots: số Rule tối đa được trang bị.
- Rule Budget: tổng budget cost tối đa.

Ví dụ loadout 3 Slots, Budget 5: Rule cost 5 chiếm 1 Slot nhưng dùng hết Budget; không thể trang bị thêm Rule có cost dương. Không gọi budget cost là slot cost.

## 5. Rule Tier và Cost

Base Rules là nền tảng, không tính vào Chaos loadout trừ khi mode quy định. Variant/Chaos có cost theo mode.

Cost factors: impact, uptime, reliability, combo potential, counterplay, complexity và risk. Mode-specific cost phải được khai báo rõ.

## 6. Encounter và Boss Balance

Difficulty kết hợp opponent policy, rule pool, starting position, objective complexity, board hazards, resources, telegraph clarity và recovery.

Boss cần baseline tactical strength, special ability budget, bluff budget/cooldown, phase thresholds, counterplay windows, telegraph quality và reward value.

Boss identity:

- Rulebreaker: claim/proposal, Fine Print.
- Lawyer: contract, debt, auction.
- Magician: hidden identity, teleport, decoy.
- Architect: board geometry/hazard.
- Gambler: risk, bet, variance.
- Copycat: mimic, steal, reverse.

Không dồn mọi mechanic mạnh vào cùng encounter.

## 7. Challenge Economy

Challenge là core mechanic; failed Challenge tiêu hao Challenge Resource, không mất lượt trong MVP. Outcome/reward phải rõ theo policy. Có nguồn hồi phục hữu hạn và resource cap/window rules để chống spam.

Theo dõi attempt rate, correct/incorrect ratio, resource starvation, perceived fairness và tỷ lệ bỏ qua Challenge khi nghi ngờ.

## 8. Economy

MVP tối đa hai currency chính:

- Run currency: kiếm/tiêu trong một Run, reset khi Run kết thúc.
- Meta currency: giữ qua Run để unlock lâu dài.

Mỗi currency có source/sink ledger. Sources: encounter/node/objective rewards. Sinks: shop/workshop/unlocks đúng loại currency. Tránh grind bắt buộc và random reward thiếu minh bạch. Không có paid gacha trong MVP.

## 9. Reward Pacing và Rest

Reward tạo lựa chọn: Rule, Artifact, currency, Intel/clue, permanent unlock hoặc recovery.

MVP chưa có HP/lives system; không dùng Healing như thể có health pool. Rest có thể:

- Recover Challenge Resource.
- Remove debuff.
- Repair Artifact.
- Reduce run penalty.
- Refresh Artifact charge.

Run thất bại ở mandatory encounter thì kết thúc Run; mọi recovery phải nêu rõ resource được phục hồi.

## 10. Run Length và Pacing

Target thử nghiệm ban đầu: 30–45 phút/Run, 3 Areas × 4–6 nodes. Đây là hypothesis, không phải cam kết.

Đo thời gian theo node, thời gian suy nghĩ/trận, quit rate theo area, completion rate, reward rate, số Rule active và cognitive load.

## 11. Meta Progression

Permanent unlocks ưu tiên mở rộng lựa chọn: Rule collection, Artifact pool, Boss intel, boards/themes, node/encounter types và cosmetics.

Nếu có permanent power upgrades, kiểm tra power creep và grind barrier với người chơi mới.

## 12. Metrics

Theo dõi theo build, seed, mode, difficulty và content version:

- Win/loss/abandon rate.
- Run completion và Boss win rate.
- Rule/Artifact pick rate và win rate.
- Rule combo frequency.
- Challenge usage/success.
- Currency earned/spent/leftover.
- Shop purchase và node choice rate.
- Encounter duration.
- Player-reported fairness/comprehension.

Không kết luận Rule overpowered chỉ từ win rate; cần xét selection bias, skill, encounter mix và sample size.

## 13. Balance Review Workflow

Xác định metric/problem → hypothesis → replay/reproduction → phân loại bug/UX/balance/pacing → thay đổi có kiểm soát → regression/simulation → playtest → cohort comparison → decision log → theo dõi side effects.

Thay đổi ảnh hưởng legality phải đi qua Rule Engine và QA specs.

## 14. Initial Tuning Hypotheses

Các giá trị khởi điểm:

- Strategy/Chaos feel: khoảng 70–80% chiến thuật, 20–30% Chaos/investigation.
- Chaos Run: 30–45 phút.
- 3 Areas × 4–6 nodes.
- Tối đa hai currency MVP.
- Failed Challenge mất resource, không mất turn.
- Rule Slots và Rule Budget độc lập.

Không marketing các target này như cam kết trước playtest.

## 15. Acceptance Criteria

- [ ]  Mỗi Rule MVP có balance review.
- [ ]  Slots/Budget tính riêng.
- [ ]  Boss có threat budget và counterplay.
- [ ]  Challenge không bị phạt quá nặng.
- [ ]  Currency có source/sink rõ.
- [ ]  Rest không giả định HP.
- [ ]  Run pacing có metrics.
- [ ]  Balance changes có replay/regression evidence.
- [ ]  Meta progression không tạo power creep mất kiểm soát.
- [ ]  Mọi target số được gắn nhãn hypothesis.

## 16. Open Questions

- Baseline cost scale cho Rule Budget.
- Target win rate theo difficulty/skill band.
- Có cần soft catch-up cho Run đang thua.
- Reward variance và duplicate protection.
- Telemetry retention/privacy trước public playtest.
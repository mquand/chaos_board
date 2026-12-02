# 10 — AI & Bot Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Design specification; strength requires benchmark and playtest

## 1. Mục tiêu

Định nghĩa Bot chơi boardgame và Boss decision system. Dùng deterministic heuristics, scripted behavior và personality parameters; không dùng LLM hoặc AI Model cho gameplay decision.

Nguyên tắc:

- AI chỉ chọn trong legal candidates từ Game Module/Rule Engine.
- AI không mutate Match State.
- Boss chỉ biết thông tin được cấp quyền.
- Randomness dùng seeded RNG với domain riêng.
- Cùng state, seed, config và version phải tái tạo được quyết định.

## 2. Phân loại

1. Board Bot: chọn action trong trận.
2. Boss Tactical AI: chọn action/ability.
3. Boss Social/Troll AI: claim, bluff, clue và proposal.
4. Run Director: chọn node/event trong giới hạn.
5. Difficulty Director: chọn profile đã thiết kế, không âm thầm sửa luật.

## 3. Bot MVP Pipeline

1. Nhận immutable state/observation snapshot.
2. Lấy legal candidates.
3. Lọc theo permission và objective.
4. Tính feature.
5. Chấm điểm heuristic.
6. Áp dụng personality weights.
7. Chọn action cao điểm.
8. Tie-break bằng seeded RNG nếu cần.
9. Gửi Action Request.
10. Chờ authoritative validation/commit.

Nếu không có legal action, xử lý theo Game Module; không tự tạo action.

## 4. Heuristic Evaluation

Các feature cơ bản:

- Material value.
- Piece safety và exposure.
- Capture gain/loss.
- Mobility.
- King safety/check threat.
- Promotion potential.
- Objective progress.
- Board control.
- Rule interaction value.
- Effect risk/cost.
- Turn tempo.
- Challenge Resource value.
- Future trigger exposure.

Score là tổng trọng số feature. Trọng số được version hóa và lưu trong replay metadata. Rule có trigger chain/board transformation cần adapter; thiếu adapter thì đánh giá conservative.

## 5. Search Strategy

MVP dùng legal action generation, one-ply heuristic và optional shallow lookahead khi simulation an toàn. Chưa yêu cầu Minimax/MCTS.

Giai đoạn sau có thể cân nhắc iterative deepening, beam search và transposition cache. State hash phải bao gồm toàn bộ gameplay-relevant state và Rule runtime. Stockfish không phải lời giải tổng quát cho Chess bị sửa bởi arbitrary Chaos Rules.

## 6. Chaos-aware Evaluation

Rule metadata cần mô tả affected action families, trigger, target types, duration, predictability, risk class và visibility.

Ví dụ:

- Backward Pawns: đánh giá backward move candidates.
- Shifting Tiles: tính rủi ro vị trí bị di chuyển theo countdown.
- Betrayal: định giá capture có nguy cơ đổi ownership.
- Fine Print: chỉ dùng hidden clause nếu policy cho phép AI biết.
- Teleport Gate: tính mobility/threat qua cổng.

Rule adapter cung cấp feature hook có kiểm soát; không chạy code tùy ý từ content data.

## 7. Difficulty Profiles

Độ khó điều chỉnh qua candidate ranking, evaluation weights, lookahead budget, error rate có kiểm soát, tactical horizon và resource usage.

- Easy: ưu tiên material/safety, ít lookahead.
- Normal: cân bằng material, mobility, objective.
- Hard: nhận diện tactic và Rule interaction tốt hơn.
- Expert: budget search cao, khai thác combo/counterplay.

Không tăng độ khó bằng illegal moves, hidden information trái quyền, RNG gian lận, bỏ qua validation hoặc tự thêm tài nguyên. Tên difficulty không phải cam kết Elo.

## 8. Boss Personality và Behavior Memory

Tham số: aggression, risk tolerance, deception frequency, rule complexity preference, challenge bait preference, resource conservation và adaptation rate.

Memory chỉ lưu hành vi quan sát công khai: loại action người chơi thường chọn, tần suất Challenge, combo công khai, xu hướng tấn công/phòng thủ. Không suy luận hidden state chưa được bộc lộ.

## 9. Bluff và Proposal Policy

Boss có thể chọn claim đúng/sai, Illegal Action Proposal, Fake Clue và trap có tell. Mỗi claim phải có claim ID và truth source bất biến để Challenge adjudication kiểm chứng. Fake Clue không mutate Match State.

Giới hạn spam bằng cooldown, resource, phase budget hoặc diminishing returns. Proposal dùng Proposal Track riêng, không đi qua ordinary Action pipeline.

## 10. Run Director

Sinh graph có đường đi đến Boss, quota node hợp lệ, encounter pacing và không soft-lock. Lưu seed, graph và director decisions. Không điều chỉnh dựa trên hidden data không được phép.

## 11. Determinism, Performance và Testing

Mỗi decision có ID, policy version, candidate count, top scores và selected action trong debug log. Có hard budget. Không để wall-clock làm thay đổi replay. Background thread chỉ nhận immutable snapshot và trả kết quả qua queue/signal an toàn.

Tests:

- Legal action compliance 100%.
- Determinism theo seed/state/config.
- Information permission.
- Chess benchmark positions.
- Chaos Rule interaction suite.
- Boss behavior distribution.
- Challenge/bluff fairness.
- Decision latency p50/p95.

## 12. Acceptance Criteria

- [ ]  Bot chỉ chọn legal candidates.
- [ ]  Không mutate Match State.
- [ ]  Không dùng LLM/AI Model trong gameplay.
- [ ]  Seed/config/version tái tạo quyết định.
- [ ]  Boss information access được test.
- [ ]  Bluff có truth source.
- [ ]  Fake Clue không đổi gameplay state.
- [ ]  Difficulty dựa trên policy/budget.
- [ ]  Rule MVP có evaluator adapter hoặc fallback rõ.

## 13. Open Questions

- Tích hợp thư viện Chess move generation/evaluation hay tự viết adapter.
- Search budget theo difficulty.
- Personality cho game module ngoài Chess.
- Khi nào shallow search an toàn với trigger chain/transaction simulation.
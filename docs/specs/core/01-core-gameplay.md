# 01 — Core Gameplay Specification

> Trạng thái: Bản phục dựng từ quyết định thiết kế đã lưu; cần đối chiếu bản gốc trước khi khóa.
> 

# Mục tiêu

Định nghĩa vòng đời trận đấu, Match State, lượt, action pipeline, objective, event và replay độc lập với game nền. CHAOS CORE điều phối; Game Module cung cấp luật nền và candidate; Rule Engine xử lý luật mở rộng.

# Nguyên tắc bất biến

- Boss được phép bluff; Rule Engine không được nói dối.
- Illegal action không mutate authoritative Match State.
- Fake Clue không mutate Match State.
- Challenge không quyết định legality; Engine luôn tự xác thực.
- Final Validation không thể bị bypass.
- Gameplay deterministic, có seed và replay.
- UI, Boss AI và Event Bus không được sửa Match State trực tiếp.

# Match State

Gồm match/module IDs và versions, board state, pieces/units, current actor, turn index, active/hidden rules, discovery state, resources, objectives, pending proposals, challenge state, RNG state, phase, state version và replay cursor. Presentation State tách biệt và không dùng để xác thực.

# Match lifecycle

SETUP → BRIEFING → MATCH_START → TURN_START → ACTION_WINDOW → RESOLUTION → TURN_END → OBJECTIVE_CHECK → MATCH_END. Challenge Window, Boss Proposal Window và Chaos Event có điều kiện vào/ra rõ ràng.

# Action pipeline

1. Action Request
2. Permission Check
3. Candidate Generation (Base Game)
4. Variant Transformation
5. Chaos Transformation
6. Conflict Resolution
7. Effective Ruleset Final Validation
8. Challenge Gate nếu có pending proposal/claim
9. Transaction staging
10. Effect processing
11. Post-effect validation
12. Commit hoặc abort
13. Publish committed events
14. Objective check
15. Replay log

# Proposal Track riêng

Boss Proposal → Truth Verification → Challenge Window → Resolve Proposal → Reward/Penalty. Proposal không đi qua action pipeline thông thường và không mutate Match State.

# Transaction & events

Stage action và toàn bộ effect chain trên staged state/deep copy. Validate state sau cùng; chỉ commit nguyên tử khi hợp lệ. Abort bỏ toàn bộ staged changes. Chỉ publish gameplay events sau commit. Effect Queue có thứ tự deterministic, giới hạn chain depth và trigger count, chống loop.

# Objective & replay

Game Module cung cấp objective evaluator. Replay ghi module/rule versions, seed, action payload, actor, state hashes, triggered effects, validation, challenge outcomes và RNG outcomes.

# Acceptance criteria

Action invalid không commit; failed transaction không để lại side effect; event không phát trước commit; cùng seed và action log cho cùng state hashes; Boss proposal không thể thay đổi bàn cờ trước xác minh.
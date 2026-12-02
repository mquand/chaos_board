# 21 — Detailed Technical Implementation Plan

**Version:** 0.1 · Draft · Dựa trên tài liệu 08 và roadmap 19.

## 1. Purpose

Chuyển kiến trúc CHAOS BOARD thành thứ tự triển khai kỹ thuật. Đây là implementation blueprint, chưa phải task estimate hoặc lịch cam kết.

## 2. Implementation Principles

- Chess Module là consumer đầu tiên của Core, không nhúng luật Chess vào Core.
- Authoritative Match State chỉ được thay đổi qua transaction commit.
- Final Validation và post-effect validation là bắt buộc.
- Rule Definition immutable; Rule Instance giữ runtime state.
- Seeded RNG có domain tách biệt; không dùng random toàn cục cho gameplay.
- UI, Boss và event listeners không được mutate Match State.
- Ưu tiên implementation đơn giản, đo trước khi tối ưu.

## 3. Build Sequence

### Phase A — Foundation

Project skeleton; typed IDs/enums; logging; test harness; state serialization; module interfaces; CI baseline.

### Phase B — Chess

Board coordinates; pieces; side-to-move; pseudo-legal candidates; attack map; legal move filtering; castling; en passant; promotion; check/mate/draw; fixtures.

### Phase C — Action & Rule Engine

Action request/result; candidate pipeline; rule registry; conditions; transformations; priority/conflict; effective ruleset; final validation.

### Phase D — Transaction & Effects

Staged state; effect queue; deterministic ordering; loop/depth protection; post-effect validation; atomic commit/abort; post-commit events.

### Phase E — Chaos Vertical Slice

Rule instances; lifecycle; selected rule pack; interaction tests; Rule Inspector; telegraphing; history and diagnostics.

### Phase F — Challenge & Boss

Claim/proposal records; truth verifier; proposal track; challenge window; costs/rewards; Boss policy; information permissions.

### Phase G — Bot & UX

Legal candidate consumer; heuristic scoring; personality parameters; match UI; rule panel; challenge UI; settings.

### Phase H — Run & Persistence

Run graph; node resolution; rewards; slots/budget; artifacts; save/load; migration; replay.

## 4. Module Implementation Contract

Mỗi module phải có:

- Public interface và ownership of state.
- Inputs/outputs, failure behavior.
- Determinism requirements.
- Versioning/serialization rules.
- Unit and integration tests.
- Forbidden dependencies.

## 5. Technical Spikes

Thực hiện spike trước khi commit kiến trúc cho:

- Chess move generation/reference comparison.
- Godot resource/data-driven Rule authoring.
- Deep-copy staged state cost.
- Bot response time on representative Chaos positions.
- Save/replay schema evolution.

Spike phải có câu hỏi, prototype, measured result và decision; không biến spike thành production code mặc định.

## 6. Definition of Implementation Ready

Spec rõ; dependency resolved; data contract stable; acceptance criteria testable; risk reviewed; owner/estimate được team xác nhận.

## 7. Exit Criteria

- [ ]  Mỗi phase có deliverables/test gates.
- [ ]  Không có module ownership mơ hồ.
- [ ]  Critical spikes được thực hiện trước quyết định rủi ro cao.
- [ ]  Implementation tasks liên kết về spec.
- [ ]  Chưa gán deadline/effort/owner khi chưa xác nhận.
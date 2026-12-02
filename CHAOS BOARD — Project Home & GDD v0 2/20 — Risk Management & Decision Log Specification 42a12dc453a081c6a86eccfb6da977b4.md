# 20 — Risk Management & Decision Log Specification

**Version:** 0.1 · Draft

## 1. Purpose

Thiết lập một nguồn theo dõi rủi ro, giả định, vấn đề và quyết định ảnh hưởng đến CHAOS BOARD. Tài liệu này bổ sung Risk Register ở 19 bằng quy trình vận hành và lịch sử quyết định.

## 2. Risk Record

Mỗi rủi ro cần có:

- ID ổn định, title, description và category.
- Cause, likelihood, impact, exposure.
- Affected milestone/modules/specifications.
- Early warning indicator.
- Mitigation, contingency và residual risk.
- Status: OPEN, MITIGATING, ACCEPTED, CLOSED, MATERIALIZED.
- Owner và review date chỉ điền khi được phân công.

Dùng thang likelihood/impact 1–5; score = likelihood × impact. Đây là công cụ ưu tiên, không thay thế đánh giá chuyên môn.

## 3. Risk Categories

Gameplay correctness; Rule interaction complexity; architecture; AI/Bot quality; performance; UX/readability; save/replay compatibility; production capacity; licensing; platform/store compliance; security; schedule/scope.

## 4. Decision Record (ADR)

Mỗi quyết định ghi:

- ADR ID, title, status: PROPOSED, ACCEPTED, SUPERSEDED, REJECTED.
- Context/problem.
- Decision và rationale.
- Alternatives considered.
- Consequences/trade-offs.
- Affected specs, code modules, data schemas.
- Date and decision participants khi có dữ liệu.

Không tự chuyển proposal thành accepted. Quyết định mới thay thế ADR cũ phải liên kết ngược và giải thích migration.

## 5. Review Process

- Rà soát risk ở mỗi milestone gate.
- Rủi ro materialized chuyển thành issue/incident.
- Risk score cao cần mitigation hoặc explicit acceptance.
- Mỗi scope/architecture change phải kiểm tra risk và ADR liên quan.
- Đóng risk cần bằng chứng, không chỉ vì đã quá lâu không được cập nhật.

## 6. Initial Risk Candidates

R-001 Rule interaction explosion; R-002 Chess legality defect; R-003 nondeterministic replay; R-004 hidden information leak; R-005 bot quality under modified rules; R-006 run soft-lock/economy exploit; R-007 save migration failure; R-008 scope creep; R-009 content licensing gap; R-010 UI information overload.

Các mục trên là candidate risks, chưa phải đánh giá likelihood/impact đã xác nhận.

## 7. Acceptance Criteria

- [ ]  Risk và ADR có ID ổn định.
- [ ]  Status và ownership không bị suy đoán.
- [ ]  Quyết định có rationale và consequences.
- [ ]  Thay đổi có impact analysis.
- [ ]  Risk review gắn với milestone gates.
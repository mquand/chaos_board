# 29 — Live Operations & Post-Launch Support Specification

**Version:** 0.1 · Draft · Phạm vi sau phát hành

## 1. Purpose

Duy trì chất lượng sau launch thông qua triage, patch, telemetry tối thiểu và quy trình hỗ trợ người chơi.

## 2. Support Categories

Crash/blocker; save/progression loss; gameplay correctness; balance; content defect; compatibility; accessibility; account/store entitlement; feedback/feature request.

## 3. Severity

S0: data loss/security/critical widespread outage.
S1: progression blocker, game-breaking exploit hoặc crash phổ biến.
S2: major feature broken, workaround tồn tại.
S3: minor defect/polish.
Severity phải dựa trên impact và phạm vi thực tế.

## 4. Telemetry Principles

Thu thập tối thiểu, mục đích rõ, privacy-reviewed, retention có policy, consent/platform requirements được tuân thủ. Event candidates: crash, load/save failure, tutorial completion, run completion, match abandonment và feature usage aggregate. Không gửi hidden rules hoặc nội dung riêng tư ngoài nhu cầu hợp pháp đã xác định.

## 5. Patch Pipeline

Report → triage → reproduce → assign → fix → regression test → QA build → release approval → deploy → monitor. Critical hotfix có quy trình rút gọn nhưng không bỏ validation.

## 6. Community Feedback

Phân loại bug, balance feedback, usability và feature requests. Không xem vote hoặc review đơn lẻ là bằng chứng cân bằng. Ghi lại decision và phản hồi thay đổi đáng kể.

## 7. Content Updates

Mỗi update có manifest version, compatibility, migration note, test matrix và rollback. Không thay đổi Rule semantics của replay cũ mà không có version policy.

## 8. Support Operations

Có support channel, response expectations, known issues page và escalation path khi team/ownership được xác định.

## 9. Acceptance Criteria

- [ ]  Severity và triage flow rõ.
- [ ]  Telemetry có privacy review.
- [ ]  Patch có regression/release gate.
- [ ]  Content update có version compatibility.
- [ ]  Feedback được phân loại và lưu decision.
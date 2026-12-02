# 25 — Security & Anti-Cheat Specification

**Version:** 0.1 · Draft · MVP ưu tiên single-player integrity

## 1. Threat Model

Tài sản cần bảo vệ: authoritative match state, rule definitions, hidden information, RNG/replay integrity, progression/save, entitlement và build pipeline. Đối thủ giả định có thể sửa local save, gửi action giả, inspect client memory hoặc replay request cũ.

## 2. Trust Boundaries

- UI/player input là untrusted.
- Boss dialogue/claims là content, không phải truth source.
- Client-side validation hỗ trợ UX nhưng không phải authority cho online.
- Rule Engine và transaction coordinator là authority trong local match.
- Online PvP tương lai cần server-authoritative state và validation.

## 3. Gameplay Integrity

- Mọi action đi qua permission, candidate generation, transformation và final validation.
- Illegal action không commit, kể cả không có Challenge.
- Boss không được mutate state bằng dialogue.
- Fake Clue không mutate Match State.
- RNG gameplay đi qua seeded service, domain separation.
- Replay/state hash dùng phát hiện divergence, không xem là biện pháp chống sửa client tuyệt đối.

## 4. Hidden Information

Dùng permission-filtered view models. UI/Boss chỉ nhận thông tin được phép. Không serialize hidden rule vào public UI payload/log/telemetry. Debug tools có quyền riêng và không bật trong release.

## 5. Save & Progression

Local save có thể bị sửa; không hứa chống cheat tuyệt đối ở single-player. Validate schema, ranges, IDs và reward transitions. Nếu có leaderboard/online economy, server phải xác minh kết quả và entitlement.

## 6. Content & Script Safety

MVP content data-driven, không thực thi arbitrary downloaded code. Validate rule schema, effect allowlist, recursion/depth, resource limits và references. Mod support nếu có cần sandbox/threat review riêng.

## 7. Account, Entitlement & DLC

Không lưu access token trong save/log. Verify entitlement qua platform-approved mechanism; không tin cờ unlock từ client. Graceful handling khi offline hoặc platform unavailable theo policy được chọn.

## 8. Build Pipeline Security

Least privilege; protected branches; secret store; signed artifacts; dependency/license review; restrict release permissions.

## 9. Incident Response

Ghi nhận severity, affected versions, reproduction, exploit impact, mitigation, communication và patch verification. Không thu thập dữ liệu nhạy cảm ngoài mục đích.

## 10. Future Online Requirements

Server-authoritative action validation; anti-replay nonce/sequence; rate limiting; matchmaking/session validation; reconnect policy; server-side RNG; audit logs; privacy and abuse handling.

## 11. Acceptance Criteria

- [ ]  Threat model được review.
- [ ]  Hidden data không leak qua public view/log.
- [ ]  Final validation không bypass.
- [ ]  Content schema fail-closed.
- [ ]  Secrets được bảo vệ trong pipeline.
- [ ]  Online security được đánh dấu out-of-scope cho MVP, không giả định client là trusted.
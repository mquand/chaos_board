# 28 — Release & Distribution Specification

**Version:** 0.1 · Draft

## 1. Purpose

Quy định quy trình chuẩn bị, đóng gói, kiểm thử và phát hành CHAOS BOARD trên các storefront/platform được lựa chọn.

## 2. Release Channels

Development, internal QA, closed playtest, public demo/EA nếu được chọn, release candidate và production. Mỗi channel có version, access policy, telemetry policy và rollback path.

## 3. Store Readiness

Store page assets, description, feature list, screenshots/trailer, supported languages, system requirements, content rating, accessibility statements, privacy policy, EULA/terms khi cần và support contact.

## 4. Release Candidate

RC phải:

- Build từ tagged commit.
- Có version và content manifest cố định.
- Pass release test suite.
- Có signed/package integrity checks nếu platform yêu cầu.
- Có changelog, known issues và rollback plan.
- Không chứa debug-only tools/secrets.

## 5. Release Checklist

- [ ]  Platform requirements/certification kiểm tra.
- [ ]  Store metadata và assets duyệt.
- [ ]  Licensing/IP review hoàn tất.
- [ ]  Save migration/recovery tests pass.
- [ ]  Fresh install/update/uninstall smoke tests.
- [ ]  Input, display, audio và localization smoke tests.
- [ ]  Crash reporting/privacy settings đúng.
- [ ]  Support/FAQ/known issues sẵn sàng.
- [ ]  Release build và rollback artifact lưu trữ.

## 6. Rollback & Hotfix

Xác định điều kiện rollback, build trước đó, save compatibility và communication. Hotfix cần reproduce issue, regression test, severity assessment và release approval.

## 7. Launch Operations

Theo dõi crash rate, launch failures, save errors, progression blockers, review/feedback themes và support volume. Không phản ứng với một chỉ số đơn lẻ nếu chưa kiểm chứng.

## 8. Acceptance Criteria

- [ ]  Platform/store được xác định.
- [ ]  RC reproducible và traceable.
- [ ]  Checklist release có evidence.
- [ ]  Rollback/hotfix process được diễn tập.
- [ ]  Store assets/legal requirements hoàn tất.
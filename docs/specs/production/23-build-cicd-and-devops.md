# 23 — Build, CI/CD & DevOps Specification

**Version:** 0.1 · Draft

## 1. Purpose

Chuẩn hóa cách phát triển, kiểm thử, đóng gói và phân phối build CHAOS BOARD. CI provider và target platform sẽ được chọn theo hạ tầng thực tế.

## 2. Repository Workflow

- Protect main branch; merge qua review.
- Feature branches ngắn hạn; commit có nội dung rõ.
- Pull request phải liên kết issue/spec và test evidence.
- Không commit secret, signing key hoặc dữ liệu cá nhân.
- Dùng CODEOWNERS/reviewer khi team structure đã xác định.

## 3. CI Pipeline

1. Checkout và xác định version.
2. Import/validate Godot project.
3. Static checks và formatting/lint.
4. Unit tests.
5. Integration/regression tests.
6. Content/schema validation.
7. Build headless và platform export.
8. Archive artifacts, logs và test reports.

Pipeline phải fail khi critical invariant hoặc required test fail.

## 4. Build Types

- Development: debug tools, verbose logs.
- CI: reproducible test/build.
- QA: gần release, telemetry/logging phù hợp.
- Release: production configuration, symbols/artifacts được quản lý riêng.

## 5. Versioning

Dùng semantic versioning cho app khi phù hợp; content pack và save schema có version riêng. Build metadata lưu commit SHA, engine version, build number, content manifest hash và build configuration.

## 6. Secrets & Signing

Secrets chỉ lưu trong secure CI secret store. Tách credentials theo môi trường; giới hạn quyền; rotate/revoke khi nghi ngờ lộ. Signing certificate/private key không nằm trong repository.

## 7. Artifact Management

Lưu binary, debug symbols, test report, changelog và manifest. Quy định retention theo chi phí và nhu cầu điều tra; không tự đặt thời hạn khi chưa có chính sách.

## 8. Release Automation

Release candidate phải qua gate QA, version freeze, content validation, signing, smoke test và rollback plan. Không auto-publish production chỉ vì CI xanh.

## 9. Observability

Build logs không chứa secrets. Crash reports cần version/platform/build ID và consent/privacy review trước khi thu thập dữ liệu người dùng.

## 10. Acceptance Criteria

- [ ]  CI chạy được trên PR.
- [ ]  Test failure chặn merge/release theo severity.
- [ ]  Build có thể truy ngược commit và content version.
- [ ]  Secrets không nằm trong repo/log.
- [ ]  Release artifact được lưu và kiểm chứng.
- [ ]  Có documented rollback procedure.
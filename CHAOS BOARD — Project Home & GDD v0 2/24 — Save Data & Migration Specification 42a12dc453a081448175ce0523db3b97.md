# 24 — Save Data & Migration Specification

**Version:** 0.1 · Draft

## 1. Purpose

Đảm bảo save, run state, unlocks và replay tồn tại ổn định qua các phiên bản game/content.

## 2. Data Domains

- Profile: settings, unlocks, meta progression.
- Run Save: seed, node graph, current node, resources, loadout, run flags.
- Match Save: module ID/version, state, active rules/instances, turn and action context.
- Replay: initial snapshot, actions, challenge events, RNG outcomes or deterministic RNG references, version metadata, state hashes.
- Content Manifest: IDs và versions cần để load save.

## 3. Schema Requirements

Mỗi file có format_version, schema_version, app_version, content_manifest_version, created_at, updated_at và payload. Thời gian dùng UTC ISO 8601. Stable IDs không phụ thuộc display name/localized text.

## 4. Atomic Save

- Serialize snapshot vào temporary file.
- Flush/validate dữ liệu.
- Replace active save atomically khi platform hỗ trợ.
- Giữ backup hợp lý.
- Nếu save mới hỏng, không overwrite backup bằng dữ liệu lỗi.

## 5. Migration

Migration theo chuỗi version có thứ tự: N → N+1. Mỗi migration:

- Deterministic và idempotent nếu có thể.
- Validate input/output.
- Có backup/rollback strategy.
- Có fixture cho legacy save.
- Không âm thầm xóa unlock hoặc reward.

Nếu thiếu DLC/content cần thiết, hiển thị trạng thái và policy rõ; không tự thay đổi luật của replay.

## 6. Replay Determinism

Replay phải ghi module/rule versions, seed, RNG domain/state policy, action sequence, challenge decisions và state hashes. Hash mismatch cần chỉ ra sequence đầu tiên lệch. Không dùng replay cũ để thực thi logic mới mà không có compatibility policy.

## 7. Corruption & Recovery

Phát hiện checksum/parse/version failure; giữ file gốc để diagnostic; thử backup; thông báo người chơi rõ ràng. Không tự reset progression khi chưa có xác nhận.

## 8. Privacy & Storage

Không lưu dữ liệu cá nhân không cần thiết. Local save có thể bị sửa; gameplay authority trong online mode tương lai phải ở server.

## 9. Test Matrix

Fresh install; save/load round trip; interrupted write; corrupt file; old schema migration; missing content; duplicate reward prevention; replay same-version; replay mismatch; backup recovery.

## 10. Acceptance Criteria

- [ ]  Save atomic hoặc có safe fallback.
- [ ]  Schema version rõ.
- [ ]  Migration có fixtures và tests.
- [ ]  Corrupt save không phá backup.
- [ ]  Replay metadata đủ tái tạo/debug.
- [ ]  Không mất progression âm thầm.
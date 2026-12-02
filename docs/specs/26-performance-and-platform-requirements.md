# 26 — Performance & Platform Requirements Specification

**Version:** 0.1 · Draft

## 1. Purpose

Định nghĩa cách chọn target platform, đo hiệu năng và đặt budget có căn cứ. Các con số cụ thể phải được chốt sau khi xác định platform/hardware và có profiling baseline.

## 2. Platform Matrix

Theo dõi OS, architecture, minimum/target hardware, resolution, input methods, GPU/API, memory, storage, storefront và certification constraints. Chưa mặc định Windows/Steam là platform duy nhất.

## 3. Performance Budgets

Đặt budget riêng cho:

- Frame time và frame pacing.
- Startup, scene transition và load/save latency.
- CPU/GPU/memory.
- Board rendering, VFX và animation.
- Bot decision latency.
- Rule evaluation và effect-chain processing.
- Replay reconstruction và content loading.

Mỗi budget cần target device, test scene, percentile/measurement method và owner sau khi được phân công.

## 4. Profiling Scenarios

Empty Chess match; maximum supported board complexity; high-trigger Rule chain; Boss turn; Bot worst-case candidate set; full Run map; save/load; low-end hardware; accessibility effects disabled.

## 5. Optimization Policy

Profile trước khi tối ưu. Ưu tiên algorithmic complexity và allocation hotspots. Không hy sinh determinism hoặc validation correctness để đổi lấy tốc độ. Cache phải có invalidation policy khi state/rules thay đổi.

## 6. Scalability & Limits

Đặt giới hạn cho board size, active rules, candidate count, effect depth, trigger count, replay length và content pack size. Giới hạn phải được validate và có user-facing failure rõ.

## 7. Accessibility & Thermal Considerations

Reduced motion/effects; scalable UI; low-power mode nếu platform hỗ trợ; tránh VFX liên tục gây quá tải.

## 8. Acceptance Criteria

- [ ]  Target platforms được phê duyệt.
- [ ]  Baseline được đo trên hardware đại diện.
- [ ]  Critical scenarios có performance tests.
- [ ]  Budgets có cách đo và ngưỡng rõ.
- [ ]  Limit và fallback được định nghĩa.
- [ ]  Không tối ưu bằng cách bỏ qua gameplay validation.
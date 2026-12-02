# 27 — Monetization & DLC Specification

**Version:** 0.1 · Draft · Product proposal, chưa phải quyết định giá bán

## 1. Product Model

Định hướng hiện tại: một CHAOS BOARD base game, mở rộng bằng DLC/content packs. CHAOS CORE giữ độc lập về kiến trúc; DLC đăng ký content qua API/manifest, không sửa trực tiếp Core.

## 2. Base Game Value

Base game cần là trải nghiệm hoàn chỉnh: Chess, Rule Engine, một tập Chaos Rules đủ đa dạng, Boss/Challenge, basic Chaos Run, Bot, Rule Collection và replay cơ bản.

Không khóa các chức năng cốt lõi cần thiết để game chơi được vào DLC.

## 3. DLC Content

Có thể gồm Rule Pack, Boss Pack, campaign/run content, artifacts, puzzles, boards/cosmetics hoặc game module expansion. Mỗi pack cần mô tả nội dung, dependency, compatibility, entitlement và save behavior.

## 4. Entitlement Flow

- Store/platform xác nhận entitlement.
- Game tạo entitlement state qua platform adapter.
- Content manifest kiểm tra quyền trước khi load nội dung trả phí.
- Missing entitlement phải có thông báo và policy cho save chứa content đó.
- Không tin cờ entitlement tự khai báo từ local save.

## 5. Content Manifest

Manifest gồm pack_id, version, content IDs, required_core_version, dependencies, conflicts, schema_version, localization/assets references và checksum/signature metadata nếu phù hợp.

## 6. Fairness & Balance

Không bán advantage bắt buộc trong competitive mode. Nếu DLC thêm Rule/Boss ảnh hưởng gameplay, cần xác định availability trong matchmaking/duel và compatibility policy. Cosmetics không che readability.

## 7. Pricing & Store Policy

Giá, bundle, regional pricing, refund, tax và platform policy cần nghiên cứu theo thị trường/store tại thời điểm phát hành. Tài liệu này không gán giá.

## 8. Analytics

Đo hiệu quả DLC ở mức aggregate và privacy-reviewed. Không thu thập hidden information hoặc dữ liệu cá nhân không cần thiết.

## 9. Acceptance Criteria

- [ ]  Base game có giá trị độc lập.
- [ ]  DLC chỉ đăng ký content qua contract.
- [ ]  Entitlement được xác minh qua platform.
- [ ]  Missing content/save behavior rõ.
- [ ]  Không có pay-to-win mặc định.
- [ ]  Pricing và store policy được xác minh trước phát hành.
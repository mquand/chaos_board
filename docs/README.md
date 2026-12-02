# Tài liệu CHAOS BOARD — Chỉ mục & Thứ tự đọc

Để tránh quá tải khi phát triển, bộ tài liệu được chia thành **4 lớp** theo thứ tự ưu tiên thực thi:

---

## 1. Tài liệu khóa phạm vi thực thi (Đọc đầu tiên)
- [MVP_LOCK.md](MVP_LOCK.md) — **Nguồn chuẩn để code Phase 1 (Vertical Slice):** phạm vi khóa cứng, 3 Chaos Rules mẫu, 1 Boss (*The Rulebreaker*), bảng cân bằng Challenge Economy và 3 cột mốc thi công.
- [DEMO_VISION.md](DEMO_VISION.md) — **Định hướng nâng cấp Public Demo:** 5 trụ cột tạo độ cuốn, Juice, Show Don't Tell & UI Tricks.

## 2. Tổng quan dự án (Tầm nhìn gốc)
- [GDD.md](GDD.md) — Game Design Document v0.2 (bức tranh tổng thể dài hạn).

## 3. Đặc tả kỹ thuật & thiết kế chi tiết (`docs/specs/`)

### A. Lõi kỹ thuật & Gameplay (`specs/core/`) — Tham chiếu trực tiếp khi code
| File | Vai trò |
| :--- | :--- |
| [01 — Core Gameplay](specs/core/01-core-gameplay.md) | Vòng đời trận, Match State, Action Pipeline, Transaction |
| [02 — Chess Module](specs/core/02-chess-module.md) | Hợp đồng và test suite của module Chess |
| [03 — Rule Engine](specs/core/03-rule-engine.md) | 3 tầng luật, priority, stacking, conflict & trigger |
| [04 — Chaos Rule Library](specs/core/04-chaos-rule-library.md) | Phân loại và đặc tả các luật mẫu |
| [05 — Chaos & Hybrid Gameplay](specs/core/05-chaos-and-hybrid-gameplay.md) | Quy tắc ghép module bổ trợ *(Hậu MVP)* |
| [06 — Troll & Boss Gameplay](specs/core/06-troll-and-boss-gameplay.md) | Proposal Track, Challenge, Boss profiles |
| [07 — Game Mode & Roguelite](specs/core/07-game-mode-and-roguelite-progression.md) | Chaos Run, Slots/Budget, Economy *(Hậu Vertical Slice)* |
| [08 — Technical Architecture](specs/core/08-technical-architecture.md) | Kiến trúc Godot 4, ranh giới sở hữu state |
| [09 — UI/UX & Interaction](specs/core/09-ui-ux-and-interaction.md) | Bố cục Match Screen, Rule Inspector, Challenge UX |
| [10 — AI & Bot](specs/core/10-ai-and-bot.md) | Heuristic Bot, Boss behavior & memory permissions |
| [11 — Content & Data](specs/core/11-content-and-data.md) | Quy ước ID, Schema, Canonical Enums, Validation |
| [12 — QA & Testing](specs/core/12-qa-testing-and-validation.md) | Critical invariants, test pyramid, release gates |
| [21 — Detailed Tech Plan](specs/core/21-detailed-technical-implementation-plan.md) | Trình tự dựng code Phase A–H |
| [22 — API & Module Contract](specs/core/22-api-and-module-contract.md) | Public contracts giữa Core, Module, Rule Engine, UI |
| [32 — Cross-Document Audit](specs/core/32-cross-document-technical-audit.md) | Các chốt chuẩn kỹ thuật P0/P1 & Ownership Matrix |

### B. Sản xuất mở rộng (`specs/production/`) — Dùng từ giai đoạn mở rộng Single-player
- [13 — Game Balance & Economy](specs/production/13-game-balance-and-economy.md)
- [14 — Art & Visual](specs/production/14-art-and-visual.md)
- [15 — Audio](specs/production/15-audio.md)
- [16 — Narrative & Worldbuilding](specs/production/16-narrative-and-worldbuilding.md)
- [17 — Accessibility & Localization](specs/production/17-accessibility-and-localization.md)
- [18 — Tutorial & Onboarding](specs/production/18-tutorial-and-onboarding.md)
- [19 — Production Roadmap](specs/production/19-production-roadmap-and-milestone.md)
- [20 — Risk Management & ADR](specs/production/20-risk-management-and-decision-log.md)
- [23 — Build, CI/CD & DevOps](specs/production/23-build-cicd-and-devops.md)
- [24 — Save Data & Migration](specs/production/24-save-data-and-migration.md)
- [25 — Security & Anti-Cheat](specs/production/25-security-and-anti-cheat.md)
- [26 — Performance & Platform](specs/production/26-performance-and-platform-requirements.md)
- [30 — Asset Inventory](specs/production/30-production-asset-inventory.md)
- [31 — Test Plan & Case Catalog](specs/production/31-test-plan-and-test-case-catalog.md)

### C. Tạm hoãn (`specs/deferred/`) — Ngoài phạm vi phát triển hiện tại
- [27 — Monetization & DLC](specs/deferred/27-monetization-and-dlc.md)
- [28 — Release & Distribution](specs/deferred/28-release-and-distribution.md)
- [29 — Live Operations](specs/deferred/29-live-operations-and-post-launch-support.md)

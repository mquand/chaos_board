# chaos_board

**CHAOS BOARD** — *The rules are part of the battlefield.*

Game chiến thuật bàn cờ kết hợp Roguelite, thao túng luật và mind-game (PC, Godot 4 + GDScript).

## Tài liệu thiết kế

- **[MVP Lock & Vertical Slice Contract](docs/MVP_LOCK.md)** — **Nguồn chuẩn triển khai Phase 1** (Chess + 3 Chaos Rules + *The Rulebreaker* + Challenge Economy + 3 cột mốc build).
- [Chỉ mục tài liệu (`docs/README.md`)](docs/README.md) — Phân tầng toàn bộ 32 file đặc tả thành `core/`, `production/` và `deferred/`.
- [Game Design Document (GDD v0.2)](docs/GDD.md) — Tầm nhìn tổng thể dài hạn.

### Đặc tả kỹ thuật cốt lõi (`docs/specs/core/`)
- [01 — Core Gameplay](docs/specs/core/01-core-gameplay.md) | [02 — Chess Module](docs/specs/core/02-chess-module.md) | [03 — Rule Engine](docs/specs/core/03-rule-engine.md)
- [04 — Chaos Rule Library](docs/specs/core/04-chaos-rule-library.md) | [06 — Troll & Boss](docs/specs/core/06-troll-and-boss-gameplay.md) | [08 — Technical Architecture](docs/specs/core/08-technical-architecture.md)
- [11 — Content & Data](docs/specs/core/11-content-and-data.md) | [21 — Implementation Plan](docs/specs/core/21-detailed-technical-implementation-plan.md) | [22 — API & Module Contract](docs/specs/core/22-api-and-module-contract.md)
- [32 — Cross-Document Technical Audit](docs/specs/core/32-cross-document-technical-audit.md)

## Cấu trúc thư mục

```text
chaos_board/
├── project.godot          # Godot 4 project config
├── docs/                  # Tài liệu thiết kế (ignored by Godot via .gdignore)
│   ├── MVP_LOCK.md        # Phạm vi khóa cứng Phase 1 (Vertical Slice)
│   ├── README.md          # Chỉ mục & thứ tự đọc tài liệu
│   ├── GDD.md             # Tầm nhìn tổng thể v0.2
│   └── specs/
│       ├── core/          # Lõi kỹ thuật & gameplay (01–12, 21, 22, 32)
│       ├── production/    # Sản xuất mở rộng (13–20, 23–26, 30, 31)
│       └── deferred/      # Tạm hoãn hậu MVP (27–29)
├── core/                  # CHAOS CORE (foundation, board, units, actions, rules, transactions, events)
├── modules/               # Game Modules (chess/)
├── content/               # Data-driven content (rules/, bosses/, artifacts/)
├── systems/               # Systems (challenge/, progression/, replay/, save/)
├── ui/                    # Presentation layer
└── tests/                 # unit/, integration/, fixtures/
```

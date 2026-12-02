# chaos_board

**CHAOS BOARD** — *The rules are part of the battlefield.*

Game chiến thuật bàn cờ kết hợp Roguelite, thao túng luật và mind-game (PC, Godot 4 + GDScript).

## Tài liệu thiết kế

- [Game Design Document (GDD v0.2)](docs/GDD.md)
- [Bộ đặc tả chi tiết (01–32)](docs/specs/)
  - [01 — Core Gameplay](docs/specs/01-core-gameplay.md)
  - [02 — Chess Module](docs/specs/02-chess-module.md)
  - [03 — Rule Engine](docs/specs/03-rule-engine.md)
  - [04 — Chaos Rule Library](docs/specs/04-chaos-rule-library.md)
  - [08 — Technical Architecture](docs/specs/08-technical-architecture.md)
  - [11 — Content & Data](docs/specs/11-content-and-data.md)
  - [21 — Detailed Technical Implementation Plan](docs/specs/21-detailed-technical-implementation-plan.md)
  - [22 — API & Module Contract](docs/specs/22-api-and-module-contract.md)
  - [32 — Cross-Document Technical Audit](docs/specs/32-cross-document-technical-audit.md)

## Cấu trúc thư mục

```text
chaos_board/
├── project.godot          # Godot 4 project config
├── docs/                  # Tài liệu thiết kế (bị bỏ qua khi Godot import qua .gdignore)
│   ├── GDD.md
│   └── specs/             # 32 file đặc tả (01–32)
├── core/                  # CHAOS CORE (độc lập với UI và từng game cụ thể)
│   ├── foundation/        # IDs, enums, result/error, seeded RNG, serialization, logging
│   ├── board/             # Board topology & tile state
│   ├── units/             # Piece/unit identity, owner, controller, status
│   ├── actions/           # Action requests, candidates, validation
│   ├── rules/             # Rule registry, lifecycle, transforms, conflict resolver
│   ├── transactions/      # Staged state, effect queue, atomic commit/abort
│   └── events/            # Post-commit immutable events & event bus
├── modules/               # Game Modules (không hardcode trong Core)
│   └── chess/             # Chess Module (Base Game đầu tiên)
├── content/               # Data-driven content definitions
│   ├── rules/             # Variant & Chaos Rules
│   ├── bosses/            # Boss profiles, claims, proposals
│   └── artifacts/         # Artifact definitions
├── systems/               # Game systems ngoài lõi action
│   ├── challenge/         # Proposal track, truth verification, challenge window
│   ├── progression/       # Chaos Run map, slots/budget, economy, unlocks
│   ├── replay/            # Deterministic replay & state hash verification
│   └── save/              # Atomic save, backup & version migration
├── ui/                    # Presentation layer (không mutate Match State)
└── tests/                 # Unit, integration, contract & fixture tests
    ├── unit/
    ├── integration/
    └── fixtures/
```

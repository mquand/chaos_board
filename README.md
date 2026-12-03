# chaos_board

**CHAOS BOARD** — Dự án game chiến thuật bàn cờ `6×6` kết hợp Roguelite, nổ hệ số combo và đấu trí tâm lý (Godot 4 + GDScript).

> **Trạng thái hiện tại:** Toàn bộ code và thiết kế cũ đã được xóa sạch để làm mới hoàn toàn, lấy **2 mẫu thiết kế** trong `docs/` làm nền tảng chính.

## 2 Bản Thiết Kế Nền Tảng & 2 Phương Án Triển Khai

- **[docs/DESIGN_1_CROWNBREAKER.md](docs/DESIGN_1_CROWNBREAKER.md)** — **Crownbreaker: Debt & Gambit** (PvE *Balatro × Chess × Into the Breach*) + *Phantom Crown* & *Lawbreaker Chess*.
- **[docs/DESIGN_2_SOVEREIGNS_ANTE.md](docs/DESIGN_2_SOVEREIGNS_ANTE.md)** — **Sovereign's Ante** (Rulebook hoàn chỉnh, *Ante đặt cược HP*, `20` thẻ Lệnh, `12` Relics, `4+1` Vua, `8` Boss Roguelike, Map 40 tầng, `10` Sự kiện tâm lý, Chợ Đen / Lò Rèn, `15` FAQ) + *Veiled Court* & *Samsara Shogi*.
- **[docs/options/](docs/options/README.md)** — Phân tích & thiết kế chi tiết 2 phương án kết hợp sẵn sàng để chốt code:
  - **[Phương án A — Crownbreaker Hybrid](docs/options/OPTION_A_CROWNBREAKER_HYBRID.md)**
  - **[Phương án B — Sovereign's Ante Refined](docs/options/OPTION_B_SOVEREIGNS_ANTE_REFINED.md)**
- **[docs/README.md](docs/README.md)** — Tóm tắt & chỉ mục đọc nhanh.

## Cấu trúc hiện tại

```text
chaos_board/
├── project.godot          # Cấu hình Godot 4.7+ (trống scene gameplay, giữ sẵn plugin GUT)
├── docs/                  # 2 mẫu thiết kế chuẩn & 2 phương án chi tiết (ignored by Godot via .gdignore)
│   ├── README.md
│   ├── DESIGN_1_CROWNBREAKER.md
│   ├── DESIGN_2_SOVEREIGNS_ANTE.md
│   └── options/
│       ├── README.md
│       ├── OPTION_A_CROWNBREAKER_HYBRID.md
│       └── OPTION_B_SOVEREIGNS_ANTE_REFINED.md
├── assets/                # Asset dùng chung đã giữ lại (quân cờ SVG CC0, SFX Kenney CC0, key art)
├── addons/gut/            # GUT v9.7.1 test framework
└── scripts/               # Helper scripts
```

# 05 — Chaos & Hybrid Gameplay Specification

> Trạng thái: Bản phục dựng từ thiết kế đã lưu; cần rà soát adapter rules trước khi khóa.
> 

# Composition model

Match = 1 Base Game + 0–2 Supporting Modules + Variant Rules + Chaos Rules + Objective + Boss Profile (nếu PvE) + Seed + Difficulty. MVP giới hạn 1 Base Game và tối đa 1 module bổ trợ.

# Base Game vs Supporting Module

Base Game sở hữu cấu trúc board, unit/action semantics và objective chính. Supporting Module chỉ thêm capability có ranh giới rõ (reserve deployment, territory, walls, track, hidden identity...). Không âm thầm thay thế toàn bộ luật nền.

# Module contract

Module khai báo id/version, capabilities provided/required, state schema, action hooks, event hooks, effects, serialization, compatibility constraints và automated tests. Adapter chuyển đổi dữ liệu giữa module và Core; không cho module sửa state module khác trực tiếp.

# Adapter principles

Một nguồn authoritative cho mỗi phần state; mapping action rõ ràng và replayable; conflict qua Rule Engine; capability mismatch chặn config trước match start; module lifecycle/save schema có version.

# Reference combinations

- Chess + Shogi Reserve: quân bị bắt vào reserve; định nghĩa drop squares, turn cost, promotion, ownership và anti-drop constraints.
- Chess + Ludo Track: track quản lý reinforcement entry; Chess vẫn quyết định combat movement.
- Chess + Go Territory: territory control tạo bonus/objective phụ; không mơ hồ quyền sở hữu ô.
- Xiangqi + Quoridor Walls: walls thay đổi đường đi; quy định cannon screen interaction và palace/river constraints.

# Shogi adapter cautions

Phải xử lý Nifu, Pawn Drop Mate restriction theo ruleset, dead-rank drops, promotion zones và hand ownership. Không mô phỏng Shogi bằng reserve đơn giản rồi bỏ ràng buộc.

# MVP & tests

Không triển khai Hybrid trước khi Chess Core + Rule Engine + Challenge ổn định. Prototype một module nhỏ. Test compatibility matrix, invalid config, state ownership, cross-module effects, event ordering, serialization, replay determinism, rollback và objective resolution.
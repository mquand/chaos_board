# 07 — Game Mode & Roguelite Progression Specification

> Trạng thái: Bản phục dựng từ thiết kế đã lưu; cần playtest economy, run length và reward curves.
> 

# Mode priority

1. Chaos Run (primary)
2. Boss Arena
3. Rule Mystery
4. Puzzle Mode
5. Custom Chaos
6. Local Duel
7. Online PvP (later, server-authoritative)
8. Grand Tournament (later)

# Chaos Run structure

Định hướng 3 Areas × 4–6 Nodes, target 30–45 phút để playtest. Node types: Standard Match, Troll Encounter, Rule Trial, Mystery, Shop, Workshop, Rest, Elite, Boss. Map phải cho phép planning, có đường tới Boss và tránh dead-end ngoài ý muốn.

# Run state

run_id, seed, area, node graph, current node, encounters cleared, run currency, challenge resource, equipped rules, rule slots, rule budget, artifacts/charges, debuffs, rewards, boss intel và run history.

# Loadout & economy

Phân biệt Rule Slot (số rule tối đa) với Rule Budget (tổng balance cost). Ví dụ 3 slots và budget 5: rule cost 5 chiếm một slot nhưng không còn budget cho rule khác. Tối đa hai currency trong MVP: run currency và meta currency. Không paid gacha trong MVP.

# Rest & defeat

Mandatory encounter defeat kết thúc Run. Không thêm HP/lives chỉ để hợp thức hóa Healing. Rest MVP: hồi Challenge Resource, gỡ debuff, sửa Artifact, giảm run penalty hoặc refresh Artifact charge.

# Node behavior

Shop bán rule/artifact có giá rõ; Workshop sửa build hoặc fuse theo công thức deterministic; Mystery cung cấp clue/risk; Elite tăng độ khó và reward; Boss kiểm tra build/mastery. Node hiển thị loại thử thách, risk và reward preview phù hợp.

# Meta progression

Permanent unlocks: rules, artifacts, pieces, boss intel, boards và cosmetics. Meta progression mở rộng lựa chọn, không tạo power gap phá fairness PvP. Run resources reset khi run kết thúc; permanent unlocks persist.

# Save & metrics

Lưu seed, map generation version, node outcomes, reward rolls, rule loadout, boss phases và replay references. Save versioned, atomic, backup/migration. Theo dõi run completion/duration, node choice, resource starvation, rule pick rates, boss win rates, abandon point và challenge usage.
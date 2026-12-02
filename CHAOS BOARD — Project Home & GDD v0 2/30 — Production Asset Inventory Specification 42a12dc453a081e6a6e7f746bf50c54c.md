# 30 — Production Asset Inventory Specification

**Version:** 0.1 · Draft · Asset inventory template

## 1. Purpose

Theo dõi mọi asset cần sản xuất, tích hợp và phát hành; tránh thất lạc file, thiếu license hoặc asset chưa đạt yêu cầu.

## 2. Asset Categories

Board/tile; pieces; Boss portraits/models; UI icons; rule symbols; VFX; animation; backgrounds; music; SFX; voice; fonts; localization; trailer/store media; tutorial illustrations.

## 3. Asset Record

Mỗi asset gồm:

- Asset ID ổn định.
- Name/description/category.
- Linked specification/feature.
- Source file path và runtime import path.
- Format, dimensions/duration, size.
- Owner/vendor chỉ khi được phân công.
- Status: NEEDED, BRIEFED, IN_PRODUCTION, REVIEW, APPROVED, INTEGRATED, DEPRECATED.
- License/source/attribution.
- Localization variants.
- Platform variants.
- Dependencies và fallback.
- Review evidence/version.

## 4. Naming & Folder Policy

Dùng stable snake_case IDs, không nhúng localized display text vào ID. Folder tách source, exports, runtime imports và reference. Không overwrite source đã approved mà không version/change note.

## 5. Quality Gates

Visual readability; silhouette; contrast; animation timing; audio loudness/mix; file size; compression; platform compatibility; localization; accessibility; license approval.

## 6. Production Workflow

Brief → reference → creation → internal review → revision → approval → export/import → in-game validation → archive. Asset chỉ chuyển APPROVED khi có reviewer evidence.

## 7. Rights & Provenance

Ghi nguồn, creator, license, purchase/permission evidence và attribution requirement. Không đưa asset chưa rõ quyền vào release build.

## 8. Acceptance Criteria

- [ ]  Mọi release asset có ID và source.
- [ ]  License/provenance được ghi.
- [ ]  Status phản ánh đúng thực tế.
- [ ]  Runtime path và fallback được kiểm tra.
- [ ]  Asset quality được review trong game, không chỉ trong file viewer.
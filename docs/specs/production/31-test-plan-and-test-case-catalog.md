# 31 — Test Plan & Test Case Catalog

**Version:** 0.1 · Draft · Companion to 12 — QA, Testing & Validation

## 1. Purpose

Chuyển chiến lược QA thành test catalog có thể triển khai tự động và chạy thủ công. Tài liệu 12 định nghĩa QA framework; tài liệu này định nghĩa cách tổ chức test cases.

## 2. Test Case Schema

- Test ID, title, linked requirement/spec.
- Type: UNIT, INTEGRATION, SYSTEM, REGRESSION, PROPERTY, PLAYTEST, PERFORMANCE, SECURITY.
- Preconditions/fixture.
- Steps or generated input.
- Expected result.
- State invariants checked.
- Priority/severity.
- Automation status.
- Evidence, build/version và result.

## 3. Test Suites

### Core & Chess

Initial position; legal move generation; check; checkmate; stalemate; castling rights; castling through check; en passant availability/expiry; promotion choices; draw claims and automatic draws; serialization fixtures.

### Action & Rule Engine

Candidate transformation; permission; priority; conflict; rule activation/expiry; final validation; unsupported capability; deterministic ordering.

### Transaction & Effects

Valid commit; invalid abort; effect chain; loop guard; post-effect invalidation; no partial state; events only after commit; stale state version.

### Chaos Interactions

Pairwise high-risk interactions; stacking; duration; ownership changes; board topology changes; King safety; contradictory transformations; hidden clause.

### Challenge & Boss

Truth verification; correct/incorrect challenge; proposal track; illegal proposal never commits; Fake Clue no state mutation; Boss permission filtering; reward/resource policy.

### Bot

Legal output; no action when terminal; deterministic seeded choice; timeout/fallback; difficulty profile; no hidden information access.

### Run & Economy

Reachable Boss path; node resolution; reward exactly once; slot/budget limits; Rest effect; defeat; save/resume; economy ledger invariants.

### UI & Accessibility

Input flows; rejection feedback; rule visibility; colorblind modes; keyboard navigation; reduced motion; scaling; localization overflow.

### Persistence & Release

Round trip; interrupted save; corruption; backup recovery; migration; replay hash; fresh install; update install; uninstall behavior.

## 4. Property-Based & Fuzz Tests

Generate action sequences and rule combinations within declared limits. Assert: invalid action never commits; state invariants always hold; RNG deterministic for same seed/input/version; effect queue terminates; serialization round-trips.

## 5. Regression Policy

Mọi bug đã xác nhận phải có regression test trước hoặc cùng bản sửa, trừ emergency hotfix có waiver được ghi lại. Test IDs ổn định; không xóa test chỉ vì đang fail.

## 6. Test Data

Lưu fixtures versioned: board positions, rule packs, run seeds, replay files, corrupt save samples. Không dùng production user data làm fixture nếu chưa được privacy-approved.

## 7. Release Gates

Critical suite pass; no open S0/S1; flaky tests được triage; test evidence gắn build; manual playtest sign-off theo scope release.

## 8. Acceptance Criteria

- [ ]  Test cases liên kết requirement.
- [ ]  Critical invariants có automated coverage.
- [ ]  Regression test cho bug đã sửa.
- [ ]  Fixtures versioned và reproducible.
- [ ]  Release gate có bằng chứng.
- [ ]  Manual playtest có protocol và ghi nhận kết quả.
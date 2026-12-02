# 19 — Production Roadmap & Milestone Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Proposed production plan; dates, staffing and estimates are not committed

## 1. Mục tiêu

Chuyển bộ tài liệu thiết kế 01–18 thành lộ trình triển khai có thứ tự, dependency, deliverables và tiêu chí nghiệm thu. Roadmap ưu tiên kiểm chứng core gameplay sớm, giảm rủi ro kiến trúc và tránh sản xuất lượng lớn content trước khi Rule Engine đủ ổn định.

Nguyên tắc:

- Chess là Game Module đầu tiên để chứng minh Core.
- Vertical slice trước khi mở rộng content.
- Gameplay correctness và deterministic replay quan trọng hơn số lượng Rule.
- Không xây hệ thống production-scale khi MVP chưa chứng minh nhu cầu.
- Mỗi milestone phải có exit criteria rõ.
- Không đặt ngày hoàn thành, owner hoặc effort khi chưa có dữ liệu team/capacity.

## 2. Phạm vi sản phẩm mục tiêu

### MVP / First Playable

- Godot 4 project và Core architecture tối thiểu.
- Chess Module chuẩn, gồm edge cases thiết yếu.
- Base Rules + một tập Chaos Rules được chọn lọc.
- Rule Engine với candidate transformation, conflict handling, final validation và transaction.
- Một Boss đại diện cho bluff/Challenge.
- Basic bot.
- Match UI, Rule Inspector và Challenge UI.
- Một Chaos Run ngắn hoặc một chuỗi encounter tuyến tính để kiểm chứng loop.
- Save/load và deterministic replay cơ bản.
- QA automation cho critical invariants.

### Post-MVP

- Mở rộng Rule Library và Boss roster.
- Full Chaos Run map, Shop, Workshop, Rest và meta progression.
- Art/audio polish và narrative content mở rộng.
- Additional game modules.
- DLC/content pack pipeline hoàn chỉnh.
- Local Duel và các mode bổ sung.

Online PvP, Grand Tournament, mod support và standalone Party Mayhem không thuộc MVP mặc định; cần quyết định scope riêng.

## 3. Dependency Map

Thứ tự phụ thuộc chính:

1. Core contracts, state model và Chess rules.
2. Action pipeline và Rule Engine.
3. Transaction, effects, determinism và replay.
4. Rule Library MVP và interaction tests.
5. Match UI, Rule Inspector và Challenge flow.
6. Bot/Boss behavior.
7. Run progression và economy.
8. Art/audio/narrative integration.
9. Accessibility/localization validation.
10. Release hardening.

UI prototype và art exploration có thể chạy song song với Core, nhưng không được tự định nghĩa gameplay legality. Content authoring có thể chuẩn bị song song, nhưng chỉ được tích hợp khi schema/validation contract ổn định.

## 4. Milestone 0 — Project Foundation

**Mục tiêu:** Tạo nền tảng build/test và khóa các contract tối thiểu.

Deliverables:

- Godot 4 project structure.
- Git repository workflow, branch/PR convention và CI baseline.
- Coding conventions, error/logging conventions.
- Core/Game Module interface draft.
- Match State serialization format.
- Stable ID và enum convention.
- ADR/decision log cho các quyết định kiến trúc quan trọng.

Exit criteria:

- [ ]  Project chạy được trên target development environment.
- [ ]  CI build/import và chạy test tối thiểu.
- [ ]  Module boundary được mô tả và review.
- [ ]  Enum/ID naming thống nhất.
- [ ]  Không có gameplay logic phụ thuộc trực tiếp vào UI.

## 5. Milestone 1 — Chess Module Foundation

**Mục tiêu:** Có Chess implementation đúng trước khi thêm Chaos.

Deliverables:

- Board, piece, side-to-move và Chess state.
- Legal action generation và base validation.
- Check, checkmate, stalemate.
- Castling, en passant và promotion.
- Draw claim/automatic draw handling theo tài liệu 02.
- Serialization và known-position fixtures.

Exit criteria:

- [ ]  Chess test suite trọng yếu pass.
- [ ]  Differential validation với implementation/reference chuẩn ở position không có Chaos.
- [ ]  Illegal Chess action không thể commit.
- [ ]  Save/load round-trip giữ nguyên state.
- [ ]  Edge cases có regression fixtures.

## 6. Milestone 2 — Rule Engine Core

**Mục tiêu:** Cho phép áp dụng Rule theo pipeline xác định mà không phá base game.

Deliverables:

- Rule Definition immutable và Rule Instance runtime.
- Rule registry và schema validation cơ bản.
- Base/Variant/Chaos tiers.
- Candidate transformation.
- Priority ordering và conflict resolution.
- Effective Ruleset Final Validation.
- Trigger/effect queue tối thiểu.
- Transaction staging, post-effect validation, commit/abort.
- Event publication sau commit.

Exit criteria:

- [ ]  Final Validation không thể bị bypass.
- [ ]  Aborted action không đổi authoritative state.
- [ ]  Effect ordering deterministic.
- [ ]  Trigger loop/depth guard hoạt động.
- [ ]  Event không publish trước commit.
- [ ]  Rule conflict có kết quả xác định và được test.

## 7. Milestone 3 — Chaos Gameplay Vertical Slice

**Mục tiêu:** Chứng minh một trận Chess có Rule thay đổi gameplay thực sự.

Deliverables:

- Bộ Chaos Rules nhỏ, chọn theo độ đa dạng mechanic thay vì số lượng.
- Rule lifecycle: activate, trigger, expire.
- Rule Inspector.
- Board indicators/telegraph cho effect.
- Action history và rejection reasons.
- Rule interaction tests cho các cặp high-risk.

Exit criteria:

- [ ]  Ít nhất một Rule thay đổi candidate action.
- [ ]  Ít nhất một Rule có trigger/effect.
- [ ]  Ít nhất một Rule có duration hoặc state runtime.
- [ ]  UI phản ánh authoritative state.
- [ ]  Không có illegal action commit.
- [ ]  Các interaction đã chọn có regression tests.

## 8. Milestone 4 — Challenge & First Boss

**Mục tiêu:** Chứng minh vòng bluff, verification và counterplay.

Deliverables:

- Claim record và truth source/verifier.
- Proposal Track tách khỏi ordinary Action pipeline.
- Challenge window, resource cost và resolution.
- Fake Clue presentation không mutate Match State.
- Boss Rulebreaker prototype.
- Scripted behavior + heuristic policy.
- Boss information permission tests.

Exit criteria:

- [ ]  Engine verdict không phụ thuộc người chơi có Challenge hay không.
- [ ]  Illegal proposal không thể mutate state.
- [ ]  Claim đúng/sai được adjudicate chính xác.
- [ ]  Boss không truy cập hidden data trái quyền.
- [ ]  Người chơi hiểu khác biệt Boss Claim và Engine Rule qua playtest.
- [ ]  Failed Challenge áp dụng đúng resource policy, không mất lượt trong MVP.

## 9. Milestone 5 — Bot & Match UX

**Mục tiêu:** Có thể chơi một trận hoàn chỉnh mà không cần developer console.

Deliverables:

- Legal candidate Bot.
- Heuristic evaluation baseline.
- Difficulty profiles ban đầu.
- Match Screen, selection, legal moves, confirm/reject.
- Rule/Challenge panels.
- Settings cơ bản và input remapping tối thiểu.
- Replay/debug view cho developer.

Exit criteria:

- [ ]  Bot chỉ chọn legal candidates.
- [ ]  Bot decision deterministic theo seed/config/version.
- [ ]  Người chơi hoàn thành trận qua UI.
- [ ]  Rule và Challenge information hiển thị đúng.
- [ ]  UI không tự quyết định legality.
- [ ]  Performance baseline được ghi nhận.

## 10. Milestone 6 — Roguelite Run Slice

**Mục tiêu:** Kiểm chứng meta-loop giữa các trận.

Deliverables:

- Run state và seeded node graph.
- Node types tối thiểu: Standard, Shop/Reward, Rest, Boss.
- Run currency và meta currency nếu cần cho prototype.
- Rule Slots và Rule Budget.
- Artifact framework tối thiểu.
- Reward, defeat, completion và reset flow.
- Save/load Run.

Exit criteria:

- [ ]  Luôn có đường hợp lệ đến Boss.
- [ ]  Run defeat xử lý nhất quán.
- [ ]  Slots và Budget được tính riêng.
- [ ]  Rest không phụ thuộc HP system chưa tồn tại.
- [ ]  Economy có source/sink ledger.
- [ ]  Run seed tái tạo map/reward decisions.
- [ ]  Save/load không tạo duplicate reward hoặc mất progression.

## 11. Milestone 7 — Content, Art, Audio & Narrative Production

**Mục tiêu:** Mở rộng content sau khi pipeline đã chứng minh được.

Deliverables:

- Content manifest/schema và validator.
- Rule/Boss/Artifact authoring templates.
- Art direction, board/piece/Boss assets.
- Audio event catalog và music/SFX baseline.
- Narrative dialogue keys và Boss dossiers.
- Localization pipeline.
- Asset metadata, licensing và fallback.

Exit criteria:

- [ ]  Content pack lỗi critical bị từ chối.
- [ ]  Content tham chiếu không bị dangling IDs.
- [ ]  Asset có nguồn/license metadata.
- [ ]  Gameplay text tách khỏi flavor text.
- [ ]  Audio cue gameplay có visual equivalent.
- [ ]  Localization không làm vỡ UI.
- [ ]  Cosmetic không làm giảm gameplay readability.

## 12. Milestone 8 — Tutorial, Accessibility & Usability

**Mục tiêu:** Người mới hiểu core loop mà không cần người phát triển giải thích trực tiếp.

Deliverables:

- Board basics lesson.
- Active Rule/Hidden Rule/Boss Claim distinction.
- Challenge lesson.
- Rule Slots vs Budget lesson.
- Chaos Run onboarding.
- Accessibility settings.
- Keyboard-only và colorblind/reduced-motion QA.

Exit criteria:

- [ ]  Người chơi mới hoàn thành onboarding task.
- [ ]  Người chơi phân biệt Boss Claim với Engine verdict.
- [ ]  Người chơi hiểu Challenge không quyết định legality.
- [ ]  Người chơi hiểu Slots và Budget.
- [ ]  Tutorial dùng cùng gameplay pipeline.
- [ ]  Skip/retry/resume không làm hỏng progression.
- [ ]  Accessibility checklist MVP pass.

## 13. Milestone 9 — Alpha, Beta & Release Candidate

**Alpha focus:** Core loop hoàn chỉnh, content hạn chế, internal/external playtest có kiểm soát.

**Beta focus:** Balance, usability, performance, compatibility, save migration và content completeness.

**Release Candidate focus:** Không còn blocker, build reproducible, release checklist và rollback plan.

Release gates:

- Không còn S0/S1.
- Critical invariants pass.
- Replay/save/migration tests pass.
- High-risk Rule interactions được kiểm thử.
- Không có known progression soft-lock.
- Performance đạt budgets đã đo và thống nhất.
- Legal/content/licensing review hoàn tất.
- Tutorial/accessibility baseline đạt.
- Build/version/content manifest được đóng băng cho RC.

## 14. Workstreams và Parallelism

Các workstream có thể chạy song song khi interface ổn định:

- Core & Game Module.
- Rule Engine & Content Tools.
- UI/UX.
- AI/Boss.
- Progression/Economy.
- Art/Animation.
- Audio.
- Narrative/Localization.
- QA/Automation.

Không cho phép parallel work tạo ra nhiều nguồn chân lý cho gameplay state, enum hoặc Rule schema. Thay đổi contract phải có version/change note và cập nhật consumer/tests.

## 15. Risk Register

| Risk | Tác động | Giảm thiểu |
| --- | --- | --- |
| Rule interactions bùng nổ | Bug, khó balance | Risk-tiering, pairwise/high-risk matrix, fail-closed validation |
| Chess correctness sai | Mất niềm tin | Reference tests, fixtures, differential testing |
| Scope creep | Trễ MVP | Freeze MVP scope, defer online/extra modules |
| Bot yếu với Chaos | Trải nghiệm kém | Rule adapters, benchmark, conservative fallback |
| Hidden info leak | Hỏng bluff mechanic | Permission model, UI/API tests |
| Run soft-lock/economy exploit | Mất progression | Graph validation, ledger, property tests |
| Content schema thay đổi | Save/replay incompatibility | Versioning, migrations, manifest hashes |
| UI quá tải thông tin | Người chơi không hiểu | Progressive disclosure, usability tests |
| Art/VFX che gameplay | Sai quyết định | Readability review, reduced effects |
| Performance suy giảm | UX kém | Profiling theo milestone, budget theo target hardware |

## 16. Scope Control

MVP không mặc định bao gồm:

- Online PvP/server authority.
- Grand Tournament.
- Mod marketplace.
- Nhiều game module ngoài Chess.
- Custom rule editor đầy đủ.
- Minimax/MCTS hoặc AI phức tạp.
- Full voice acting.
- Nhiều ending/narrative branching.
- Paid gacha.

Mọi yêu cầu thêm phải ghi scope, dependency, risk và tác động tới milestone; không tự động đưa vào MVP.

## 17. Definition of Done

Một feature chỉ được xem là Done khi:

- Spec/acceptance criteria được cập nhật.
- Implementation nằm đúng module boundary.
- Unit/integration/regression tests pass.
- Không phá invariant hoặc replay determinism.
- UI feedback và error path tồn tại nếu feature có UI.
- Logs/debug data đủ để điều tra.
- Accessibility/localization impact được xem xét.
- Content/save version được cập nhật khi cần.
- Reviewer/owner được chỉ định trong project tracker thực tế.

## 18. Roadmap Tracking Template

Mỗi task trong tracker nên có:

- Task ID và title.
- Milestone/workstream.
- Description và linked spec.
- Dependencies.
- Priority.
- Estimate (chỉ sau khi team estimate).
- Owner (chỉ khi được phân công).
- Status: BACKLOG, READY, IN_PROGRESS, BLOCKED, REVIEW, DONE.
- Acceptance criteria.
- Test evidence.
- Risk/decision links.

Không gán owner, deadline hoặc estimate mặc định khi chưa có xác nhận.

## 19. Quyết định cần chốt trước khi lập lịch

1. Team size và vai trò thực tế.
2. Target platform và minimum hardware.
3. MVP release target: internal prototype, demo hay commercial Early Access.
4. Scope chính xác của MVP content.
5. Có cần vertical slice demo deadline cố định không.
6. CI/build distribution setup.
7. Budget và asset production capacity.

## 20. Acceptance Criteria

- [ ]  Milestones có deliverables và exit criteria.
- [ ]  Dependencies được xác định.
- [ ]  MVP và post-MVP tách rõ.
- [ ]  QA gates tích hợp trong roadmap.
- [ ]  Risk register có mitigation.
- [ ]  Definition of Done thống nhất.
- [ ]  Không bịa deadline, estimate hoặc owner.
- [ ]  Roadmap có thể chuyển thành project tracker mà không cần diễn giải lại.

## 21. Related Specifications

01 Core Gameplay; 02 Chess Module; 03 Rule Engine; 04 Chaos Rule Library; 05 Chaos & Hybrid Gameplay; 06 Troll & Boss; 07 Game Mode & Roguelite Progression; 08 Technical Architecture; 09 UI/UX; 10 AI & Bot; 11 Content & Data; 12 QA & Testing; 13 Game Balance & Economy; 14 Art & Visual; 15 Audio; 16 Narrative; 17 Accessibility & Localization; 18 Tutorial & Onboarding.
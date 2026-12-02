# 15 — Audio Specification

**Project:** CHAOS BOARD
**Version:** 0.1 — Draft
**Status:** Audio direction; requires implementation and mix tests

## 1. Mục tiêu

Audio hỗ trợ đọc trạng thái, phản hồi hành động và xây dựng cá tính Boss. Âm thanh không được là nguồn thông tin duy nhất cho gameplay-critical event.

## 2. Audio Pillars

- Clear feedback: người chơi nghe được action thành công/bị từ chối.
- Strategic tension: nhạc hỗ trợ tập trung và nhịp encounter.
- Controlled chaos: Rule trigger và board transformation có motif dễ nhận biết.
- Character: mỗi Boss có sound identity.
- Accessibility: mọi tín hiệu quan trọng có visual/text equivalent.

## 3. Audio Categories

1. UI: hover, focus, confirm, cancel, error.
2. Board: select, move, capture, special action.
3. Rule: activate, expire, trigger, conflict.
4. Challenge: claim, open window, success, failure, timeout.
5. Boss: dialogue, ability, phase transition.
6. Run: node enter, reward, shop, rest, boss clear, run end.
7. Ambience/music: menu, match, boss, map, shop.

## 4. Sound Identity

Mỗi Rule family có motif ngắn, không gây nhầm lẫn giữa tier hoặc trạng thái. Boss có motif riêng; phase transition phải nổi bật nhưng không quá lớn.

Audio cue của Hidden Rule không được tiết lộ mechanic trước khi người chơi có quyền biết. Fake Clue có thể có presentation riêng nhưng không được giả mạo System verdict bằng âm thanh.

## 5. Music System

Đề xuất adaptive layers theo state: exploration, standard match, tension, boss phase, reward và aftermath. Chuyển layer không làm gián đoạn cue gameplay. Không tăng nhạc nền đến mức che SFX hoặc voice.

## 6. Voice và Dialogue

MVP có thể dùng text dialogue + limited vocalization. Nếu có voice:

- Mỗi line gắn dialogue key.
- Có subtitle và speaker identity.
- Có volume control riêng.
- Không để voice line trì hoãn authoritative result.
- Không dùng voice để truyền thông tin không có trong UI.

## 7. Mixing và Priority

Ưu tiên:

1. Critical gameplay cue.
2. Action confirmation/rejection.
3. Challenge verdict.
4. Boss ability/phase.
5. UI feedback.
6. Ambience/music.

Duck music khi critical cue/voice xuất hiện. Tránh clipping và loudness jump giữa menu, match và cutscene.

## 8. Accessibility

Có master, music, SFX, voice sliders; mute; dynamic range option nếu cần; mono compatibility; subtitle/caption cho cue quan trọng; visual equivalent cho gameplay signals. Không bắt buộc nghe audio để phản ứng đúng.

## 9. Technical Data

Audio event ID ổn định, bus routing, priority, concurrency cap, cooldown, spatial mode, variation set, localization key và fallback. Random variation dùng seeded hoặc non-gameplay RNG tùy loại; không tác động gameplay RNG.

## 10. Production Pipeline

Audio brief → prototype cue → gameplay readability review → mix → implementation → device test → loudness check → localization → approval.

## 11. Acceptance Criteria

- [ ]  Critical gameplay event có visual equivalent.
- [ ]  Cue không tiết lộ Hidden Rule trái quyền.
- [ ]  Music không che gameplay SFX.
- [ ]  Volume controls độc lập.
- [ ]  Dialogue có subtitle.
- [ ]  Không có loudness spike/clipping.
- [ ]  Audio không thay đổi gameplay state.
- [ ]  Audio event IDs có metadata và fallback.

## 12. Open Questions

- Original score hay licensed music.
- Voice acting scope và ngôn ngữ.
- Target loudness/platform requirements.
- Spatial audio có cần cho MVP không.
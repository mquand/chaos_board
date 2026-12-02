# 02 — Chess Module Specification

> Trạng thái: Bản phục dựng từ phạm vi và quyết định đã lưu; cần đối chiếu bản gốc trước khi khóa.
> 

# Trách nhiệm module

Chess Module sở hữu luật cờ vua chuẩn và cung cấp contract cho CHAOS CORE. Core không hardcode Chess. Chaos/Variant rules đăng ký qua Rule Engine.

# Board & state

Board 8×8. Piece gồm id, side, type, square, moved state và metadata. Chess state gồm side to move, castling rights, en-passant target, halfmove clock, fullmove number, promotion state và repetition history.

# Legal move generation

Hỗ trợ Pawn, Knight, Bishop, Rook, Queen, King; normal move, capture, double pawn push, en passant, castling và promotion. Candidate generation có thể sinh pseudo-legal moves, nhưng final validation phải loại mọi nước khiến King của bên đi bị check.

# Special rules

- Castling: King/Rook chưa di chuyển; đường đi trống; King không đang bị check, không đi qua ô bị tấn công và không kết thúc ở ô bị tấn công.
- En passant: chỉ khả dụng ngay sau double pawn push phù hợp; capture cập nhật đúng vị trí và vẫn kiểm tra King safety.
- Promotion: Pawn tới hàng cuối phải promote theo lựa chọn hợp lệ.
- Checkmate: đang check và không có legal move.
- Stalemate: không check và không có legal move.

# Draw conditions

Hỗ trợ claim draw do threefold repetition và 50-move rule; automatic draw do fivefold repetition và 75-move rule. Insufficient material/dead position theo ruleset được chọn. Checkmate ưu tiên hơn automatic 75-move draw nếu cùng xảy ra ở nước cuối.

# Integration contract

Chess Module cung cấp initial state, action candidates, base validation, apply base action, objective evaluation, capabilities, serialization/deserialization và test fixtures. Rule Engine không được bỏ qua King safety cuối cùng trừ khi mode định nghĩa rõ biến thể khác và có test riêng.

# Test suite

Legal moves từng quân; check/checkmate/stalemate; castling; en passant; promotion; pinned pieces; king safety sau capture; repetition; 50/75-move; insufficient material; serialization và replay determinism.

# Boundary

Chess Module chịu trách nhiệm luật Chess nền. CHAOS CORE chịu trách nhiệm rule layering, hidden rules, Challenge, Boss, effects, transactions, progression và replay orchestration.
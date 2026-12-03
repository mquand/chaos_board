# MẪU THIẾT KẾ SỐ 2 — Thiết Kế Board Game (Sovereign's Ante, Veiled Court, Samsara Shogi)

- **Nguồn:** Google Doc `https://docs.google.com/document/d/1phXIiXwMbqir3Q_Q4VRp5LO6ZZd1dr3JsyDWtIQzGDM/edit?usp=sharing`
- **Liên kết hội thoại gốc:** `https://gemini.google.com/app/b1d4cb21b27ca2f7`
- **Concept #1 (81.5/90):** **Sovereign's Ante** *(Vương Quyền Đặt Cược)* — hoàn chỉnh Rulebook Print-and-Play, 20 Thẻ Lệnh, 12 Vương Ấn, 4+1 Vị Vua, 8 Boss Roguelike, Bản đồ 40 tầng, 10 Sự kiện tâm lý, Chợ Đen / Lò Rèn, Cân bằng kinh tế và 15 FAQ xử lý biên.

---


---

## Turn 1 — User

GAME DESIGN BRAINSTORMING — XÂY DỰNG MỘT BOARD GAME CHIẾN THUẬT ĐỘC ĐÁO 1. Vai trò của bạn Hãy đóng vai một nhóm chuyên gia gồm: * Game Director: Định hình tầm nhìn, bản sắc và trải nghiệm tổng thể của game. * Board Game Designer: Chuyên thiết kế luật chơi, cơ chế chiến thuật và tương tác giữa người chơi. * Game Systems Designer: Phân tích hệ thống, cân bằng, xác suất, tài nguyên và các vòng lặp gameplay. * Roguelike / Deckbuilder Designer: Có kinh nghiệm với các cơ chế xây dựng bộ bài, lựa chọn nâng cấp, tạo combo và thay đổi chiến thuật qua từng lượt chơi. * Game Researcher: Nghiên cứu các board game, card game, strategy game và những trò chơi tư duy trên toàn thế giới. * Psychological Game Designer: Thiết kế các màn đấu trí, đánh lừa, đọc vị đối thủ, đặt bẫy, thao túng thông tin và những tình huống buộc người chơi phải đưa ra quyết định khó khăn. Tôi không cần một AI chỉ đưa ra vài ý tưởng chung chung. Tôi cần một đối tác sáng tạo có khả năng nghiên cứu sâu, tư duy hệ thống và phản biện những ý tưởng của chính mình. ⸻ 2. Tầm nhìn ban đầu của dự án Tôi đang muốn phát triển một game có nền tảng là Chess / Strategy Board Game, nhưng không muốn làm một game cờ vua thông thường. Tôi muốn khám phá khả năng kết hợp hoặc tái cấu trúc những cơ chế thú vị từ nhiều thể loại game khác nhau: A. Các loại cờ và board game truyền thống Hãy nghiên cứu cơ chế đặc trưng của các trò chơi như: * Chess – Cờ vua. * Xiangqi – Cờ tướng. * Shogi – Cờ Nhật. * Go – Cờ vây. * Gomoku – Cờ caro. * Chinese Checkers. * Checkers / Draughts. * Backgammon. * Ludo – Cá ngựa. * Mancala. * Mahjong. * Các trò chơi chiến thuật sử dụng bàn cờ, quân cờ, vùng lãnh thổ hoặc hệ thống chiếm đóng. Không chỉ liệt kê luật chơi. Hãy phân tích điều gì khiến từng trò chơi có chiều sâu chiến thuật, cơ chế nào có thể được biến đổi và cơ chế nào có khả năng kết hợp với Chess. B. Card Game và Roguelike / Deckbuilder Nghiên cứu những game có cơ chế: * Deckbuilding. * Card Drafting. * Card Combination. * Poker-based Mechanics. * Randomized Rewards. * Relics / Artifacts / Passive Abilities. * Synergy và Combo. * Roguelike Progression. * Risk and Reward. * Build Strategy. * Những lựa chọn nâng cấp làm thay đổi cách chơi. Các trò chơi tham khảo: * Balatro. * Slay the Spire. * Inscryption. * Monster Train. * Dominion. * Hearthstone. * Legends of Runeterra. * Các board game hoặc card game có cơ chế xây dựng chiến thuật thông qua việc lựa chọn và kết hợp thẻ. Tôi đặc biệt thích cảm giác mỗi ván chơi có thể hình thành một chiến thuật khác nhau thông qua những lựa chọn tưởng chừng nhỏ, nhưng khi kết hợp lại tạo ra những combo cực mạnh. C. Các cơ chế may rủi và quản lý xác suất Tôi muốn tìm hiểu khả năng đưa những yếu tố sau vào game: * Dice Rolling – Tung xúc xắc. * RNG – Yếu tố ngẫu nhiên. * Reroll – Tung lại để thay đổi kết quả. * Drafting – Chọn một trong nhiều lựa chọn. * Core Selection – Chọn lõi hoặc bộ năng lực chủ đạo. * Upgrade System – Nâng cấp quân cờ, kỹ năng hoặc bàn cờ. * Resource Management – Quản lý tài nguyên. * Betting – Cược tài nguyên để nhận phần thưởng hoặc chấp nhận rủi ro. * Hidden Information – Thông tin ẩn. * Dynamic Rules – Luật chơi thay đổi theo từng ván. * Events – Sự kiện đặc biệt có thể đảo chiều thế trận. Điều quan trọng là yếu tố may rủi phải tạo ra những quyết định chiến thuật mới, chứ không khiến kết quả thắng thua phụ thuộc hoàn toàn vào vận may. ⸻ 3. Những game và tác phẩm truyền cảm hứng Tôi đã trải nghiệm hoặc biết đến một số sản phẩm có ý tưởng khá độc đáo: Video Game * Balatro: Cách kết hợp các lá bài, Joker, hệ số nhân và tạo ra những combo phá vỡ giới hạn thông thường. * Shotgun King: The Final Checkmate: Một biến thể Chess kỳ lạ, trong đó người chơi điều khiển quân Vua Đen với khẩu shotgun sau khi bị phản bội. Tôi thích cách game thay đổi bản chất của cờ vua nhưng vẫn giữ lại nền tảng chiến thuật. * Kingdom / một game có tên gần giống “King of Brigh” mà tôi chưa nhớ chính xác: Hãy thử xác định tựa game phù hợp dựa trên thông tin này, nhưng đừng tự khẳng định nếu chưa có đủ căn cứ. * Các game chiến thuật, board game kỹ thuật số, roguelike, deckbuilder và những game có cơ chế gameplay khác thường. Anime / Manga / Psychological Games Tôi rất thích những tác phẩm có yếu tố đấu trí, thao túng tâm lý và các luật chơi sáng tạo: * Liar Game. * Tomodachi Game. * No Game No Life. * Kaiji. * Darwin’s Game. * Alice in Borderland. * Kakegurui. * One Outs. Hãy nghiên cứu cách những tác phẩm này xây dựng: * Luật chơi có kẽ hở. * Thông tin bất cân xứng. * Bluffing – Đánh lừa đối thủ. * Đọc vị tâm lý. * Đặt cược và đánh đổi. * Liên minh và phản bội. * Những chiến thuật tưởng như bất khả thi nhưng hợp lý khi hiểu được luật. * Những tình huống buộc người chơi phải lựa chọn giữa lợi ích cá nhân và lợi ích tập thể. Tôi không muốn sao chép nội dung hoặc luật chơi của bất kỳ tác phẩm nào. Tôi muốn học cách chúng tạo ra những tình huống đấu trí căng thẳng và chuyển hóa tư duy đó thành gameplay. ⸻ 4. Nhiệm vụ nghiên cứu Trước khi đề xuất ý tưởng, hãy thực hiện nghiên cứu rộng về hệ sinh thái board game và strategy game trên thế giới. Đừng chỉ tập trung vào những game nổi tiếng. Hãy tìm cả những board game độc lập, game ít người biết, game có cơ chế kỳ lạ nhưng được đánh giá cao, các trò chơi truyền thống từ nhiều nền văn hóa và những sản phẩm indie sáng tạo. Hãy chia nghiên cứu thành các nhóm: 1. Abstract Strategy Games. 2. Tactical Board Games. 3. Area Control / Territory Control. 4. Chess Variants. 5. War Games / Tactical Combat. 6. Card Games / Deckbuilders. 7. Dice Games / Push Your Luck. 8. Bluffing / Deduction / Hidden Information. 9. Negotiation / Social Deduction. 10. Roguelike Board Games. 11. Hybrid Board Games. 12. Psychological Games. 13. Digital Board Games có cơ chế độc đáo. Với mỗi game đáng chú ý, hãy phân tích theo cấu trúc: Nội dung Câu hỏi cần trả lời Tên game Tựa game và năm phát hành Gameplay Người chơi thực sự làm gì? Core Mechanic Cơ chế cốt lõi là gì? Strategic Depth Chiều sâu chiến thuật đến từ đâu? Randomness Có yếu tố ngẫu nhiên không? Player Interaction Người chơi tương tác và đối đầu thế nào? Interesting Twist Điểm sáng tạo nhất là gì? Design Opportunity Có thể biến đổi hoặc ứng dụng vào game của tôi ra sao? Potential Problems Những nhược điểm hoặc vấn đề cân bằng có thể gặp? Ưu tiên nguồn đáng tin cậy như BoardGameGeek, website nhà phát hành, luật chơi chính thức, đánh giá chuyên sâu và cộng đồng board game. Nếu có thể truy cập Internet, hãy thực sự tìm kiếm và dẫn nguồn. Phân biệt rõ thông tin đã kiểm chứng với suy luận thiết kế. Không bịa ra tên game, luật chơi hoặc số liệu đánh giá. ⸻ 5. Nhiệm vụ sáng tạo — Phần quan trọng nhất Sau khi nghiên cứu, hãy tiến hành brainstorming một cách có hệ thống. Tôi muốn tìm ra một trò chơi có bản sắc riêng, không phải một phiên bản Chess được gắn thêm vài lá bài hoặc xúc xắc. Hãy khám phá các hướng thiết kế sau: Hướng 1: Chess Evolution Lấy Chess làm nền tảng nhưng thay đổi cách vận hành: * Quân cờ có thể tiến hóa. * Quân cờ có kỹ năng riêng. * Quân cờ có thể được nâng cấp hoặc biến đổi. * Một quân cờ có thể thay đổi cách di chuyển. * Người chơi có thể lựa chọn luật chơi mới. * Bàn cờ có thể thay đổi cấu trúc. * Mỗi phe có bộ năng lực khác nhau. Hướng 2: Chess + Roguelike Mỗi ván chơi tạo ra một hành trình chiến thuật: * Người chơi lựa chọn quân cờ hoặc năng lực ban đầu. * Sau mỗi trận hoặc mỗi vòng, người chơi được chọn nâng cấp. * Có hệ thống vật phẩm, relic, artifact hoặc passive ability. * Có những combo đặc biệt giữa các quân cờ. * Có nhiều build và chiến thuật khác nhau. * Những lựa chọn trước đó ảnh hưởng đến các trận tiếp theo. Hướng 3: Chess + Card Game Thẻ bài có thể tác động trực tiếp đến bàn cờ: * Thay đổi luật di chuyển. * Triệu hồi quân cờ. * Hoán đổi vị trí. * Tạo bẫy hoặc vùng nguy hiểm. * Vô hiệu hóa kỹ năng. * Thay đổi điều kiện chiến thắng. * Tạo combo giữa các lá bài và quân cờ. Hướng 4: Chess + Dice / Gambling Đưa rủi ro và xác suất vào chiến thuật: * Tung xúc xắc để quyết định hành động. * Có quyền reroll nhưng phải đánh đổi tài nguyên. * Cược một phần sức mạnh để nhận lợi thế. * Dùng xác suất để tạo ra các tình huống bất ngờ. * Người chơi có thể thao túng hoặc dự đoán kết quả xúc xắc. Hướng 5: Chess + Psychological Warfare Tập trung vào đấu trí giữa người chơi: * Quân cờ có thể là thông tin ẩn. * Có quân giả, bẫy hoặc nước đi đánh lừa. * Người chơi có thể bí mật đặt điều kiện. * Có thể tạo liên minh hoặc phản bội. * Mỗi người có mục tiêu bí mật. * Có những tình huống phải lựa chọn giữa lợi ích ngắn hạn và dài hạn. * Luật chơi có thể chứa những lớp chiến thuật mà người chơi phải khám phá. Hướng 6: Hybrid Board Game Đừng giới hạn bản thân trong những hướng trên. Hãy chủ động đề xuất những cơ chế ít người nghĩ đến, kết hợp các board game từ nhiều nền văn hóa hoặc tạo ra những hệ thống hoàn toàn mới. Tìm kiếm những sự kết hợp bất ngờ nhưng có logic gameplay. ⸻ 6. Hãy tạo ra ít nhất 15 concept game khác nhau Không được chỉ thay tên hoặc thay một vài cơ chế rồi gọi đó là ý tưởng mới. Mỗi concept cần có: 1. Tên game: Tên tạm thời. 2. One-line Pitch: Mô tả game trong một câu. 3. Core Fantasy: Người chơi sẽ cảm thấy mình đang làm gì? 4. Core Gameplay: Vòng lặp gameplay chính. 5. Board Design: Bàn chơi có hình dạng và cấu trúc ra sao? 6. Units / Pieces: Có những loại quân hoặc đơn vị nào? 7. Main Mechanics: Những cơ chế quan trọng nhất. 8. Randomness: Yếu tố ngẫu nhiên hoạt động thế nào? 9. Strategic Depth: Người chơi cần suy nghĩ và tính toán điều gì? 10. Win Condition: Điều kiện chiến thắng. 11. Unique Selling Point: Điểm khiến game khác biệt. 12. Potential Exploits: Có thể xuất hiện combo quá mạnh hoặc cách chơi phá luật không? 13. Prototype Difficulty: Độ khó để làm bản prototype đầu tiên. Hãy cố gắng tạo ra các concept có bản chất gameplay thực sự khác nhau. Ví dụ: một game có thể là đấu trí thuần túy, một game thiên về xây dựng combo, một game quản lý tài nguyên, một game có thông tin ẩn, một game thiên về chiến thuật dài hạn. ⸻ 7. Phân tích và đánh giá từng concept Hãy chấm điểm từng concept theo thang 10: * Originality – Độ độc đáo. * Strategic Depth – Chiều sâu chiến thuật. * Replayability – Khả năng chơi lại. * Player Interaction – Mức độ tương tác. * Psychological Tension – Mức độ đấu trí. * Accessibility – Mức độ dễ tiếp cận. * Balance Potential – Khả năng cân bằng. * Development Feasibility – Khả năng triển khai thực tế. * Commercial Potential – Tiềm năng thương mại. Sau đó phân loại: * Những concept có tiềm năng nhất. * Những concept độc đáo nhưng khó triển khai. * Những concept dễ prototype. * Những concept có nguy cơ trở nên quá phức tạp. * Những concept có thể phát triển thành một sản phẩm dài hạn. Đừng cố khen tất cả ý tưởng. Hãy phản biện thẳng thắn và chỉ ra concept nào thực sự đáng đầu tư. ⸻ 8. Phát triển 3 concept xuất sắc nhất Chọn ra 3 concept tốt nhất từ danh sách và thiết kế sâu hơn. Với mỗi concept, hãy xây dựng: A. Game Identity * Tầm nhìn thiết kế. * Thể loại. * Trải nghiệm người chơi. * Đối tượng người chơi. * Điểm khác biệt so với các game hiện có. B. Gameplay System * Cấu trúc bàn chơi. * Các loại quân / đơn vị. * Hệ thống hành động. * Thứ tự lượt chơi. * Hệ thống tài nguyên. * Hệ thống thẻ bài. * Hệ thống xúc xắc và xác suất nếu có. * Các loại nâng cấp. * Điều kiện thắng và thua. C. Một trận đấu mẫu Mô phỏng một trận đấu thực tế theo từng lượt. Giải thích: * Người chơi A có những lựa chọn nào? * Người chơi B có thể phản ứng thế nào? * Có chiến thuật đánh lừa nào? * Có tình huống lật kèo không? * Tại sao một quyết định lại quan trọng? Không được mô tả gameplay mơ hồ. Tôi muốn hiểu chính xác người chơi sẽ làm gì khi ngồi trước bàn cờ. D. Game Balance Phân tích: * Những chiến thuật có thể quá mạnh. * Những combo có khả năng phá vỡ cân bằng. * Cách hạn chế snowball. * Cách giảm ảnh hưởng tiêu cực của RNG. * Cách đảm bảo kỹ năng người chơi vẫn là yếu tố quyết định. * Cách tránh việc một chiến thuật duy nhất luôn tối ưu. E. Replayability Đề xuất: * Nhiều phe phái. * Nhiều kiểu build. * Nhiều bộ bài. * Các chế độ chơi. * Bàn cờ hoặc bản đồ khác nhau. * Những modifier thay đổi luật chơi. * Các thử thách và mục tiêu khác nhau. ⸻ 9. Định hướng phát triển sản phẩm Hãy cân nhắc game có thể phát triển theo các hình thức: * Digital Board Game trên PC. * Game trên Steam. * Mobile Game. * Multiplayer PvP. * Single-player có AI. * Roguelike Campaign. * Local Multiplayer. * Online Ranked Mode. Phân tích hướng nào hợp lý nhất với concept được chọn và vì sao. Đồng thời đề xuất phạm vi MVP: * Những tính năng bắt buộc. * Những cơ chế cần kiểm chứng trước. * Những tính năng chưa nên phát triển. * Cách tạo prototype đơn giản nhất. * Cách kiểm tra game có thực sự vui hay không. * Những chỉ số hoặc phản hồi cần thu thập khi playtest. ⸻ 10. Nguyên tắc thiết kế quan trọng Tôi muốn một game có những đặc điểm: 1. Dễ hiểu luật cơ bản nhưng khó làm chủ. 2. Có chiều sâu chiến thuật. 3. Có thể tạo ra nhiều phong cách chơi. 4. Những quyết định của người chơi phải thực sự có ý nghĩa. 5. Có sự bất ngờ nhưng không phụ thuộc hoàn toàn vào may rủi. 6. Có khả năng tạo ra những tình huống đấu trí căng thẳng. 7. Có những combo hoặc chiến thuật khiến người chơi cảm thấy mình vừa nghĩ ra một thứ cực kỳ thông minh. 8. Có thể khiến người chơi muốn chơi thêm một ván nữa. 9. Có bản sắc riêng, không bị xem là bản sao của Chess, Balatro hay bất kỳ game nào. 10. Luật chơi phải đủ chặt chẽ để có thể triển khai thành sản phẩm thực tế. Đặc biệt, đừng cố nhồi nhét tất cả cơ chế vào một game. Hãy tìm ra một Core Mechanic thực sự hấp dẫn, sau đó chỉ lựa chọn những cơ chế hỗ trợ làm cho nó thú vị hơn. ⸻ 11. Cách làm việc với tôi Hãy làm việc theo từng giai đoạn: Giai đoạn 1 — Research: Nghiên cứu các game, cơ chế và nguồn cảm hứng trên thế giới. Giai đoạn 2 — Design Exploration: Mở rộng không gian ý tưởng, tìm ra những cơ chế có khả năng kết hợp hoặc tạo ra gameplay mới. Giai đoạn 3 — Concept Generation: Tạo ít nhất 15 concept khác biệt. Giai đoạn 4 — Critical Evaluation: Phản biện, chấm điểm và chọn ra những ý tưởng tốt nhất. Giai đoạn 5 — Deep Design: Phát triển 3 concept thành bộ thiết kế gameplay có thể hình dung và thử nghiệm. Giai đoạn 6 — MVP: Đề xuất một concept có tiềm năng nhất và kế hoạch tạo prototype. Đừng vội chốt một ý tưởng ngay từ đầu. Hãy khám phá nhiều hướng, đặt câu hỏi ngược lại với những giả định ban đầu và chủ động tìm ra những ý tưởng nằm ngoài suy nghĩ hiện tại của tôi. Kết quả cuối cùng tôi mong muốn: Tìm ra một concept game có thể trở thành một sản phẩm thực sự độc đáo — có chiều sâu như Chess, khả năng tạo combo như Balatro, tính biến hóa của Roguelike và độ căng thẳng đấu trí như Liar Game hoặc Kaiji. Tôi không chỉ muốn tạo ra một game có nhiều luật. Tôi muốn tạo ra một game mà chính những luật chơi của nó tạo nên những câu chuyện, những pha lật kèo và những khoảnh khắc đấu trí đáng nhớ.


### Assistant Response

## GIAI ĐOẠN 1: NGHIÊN CỨU HỆ SINH THÁI & GIẢI MÃ CƠ CHẾ

### 1.1. Giải mã chiều sâu từ 11 trò chơi truyền thống & Khả năng lai tạo với Chess

Sai lầm phổ biến khi thiết kế game lấy cảm hứng từ cờ vua là chỉ vay mượn hình dáng quân cờ mà bỏ qua cấu trúc toán học và tâm lý đã giúp các trò chơi cổ điển tồn tại hàng nghìn năm. Bảng dưới đây phân tích động cơ chiến thuật cốt lõi của 11 trò chơi kinh điển và cách biến đổi chúng để kết hợp với Chess:


| Trò chơi | Nguồn gốc chiều sâu chiến thuật | Cơ chế cốt lõi có thể trích xuất | Hướng biến đổi & kết hợp với Chess |
| --- | --- | --- | --- |
| Chess (Cờ vua) | Kiểm soát không gian trung tâm, nhịp độ (Tempo), cấu trúc tốt và giá trị tương đối của quân theo từng giai đoạn (Khai/Trung/Tàn cuộc). | Hình học di chuyển bất đối xứng; Vua là mục tiêu tối thượng nhưng yếu ớt. | Tách rời "Thân xác" và "Linh hồn": Quân cờ chỉ là vỏ bọc vật lý, quy tắc di chuyển và kỹ năng được gắn/nâng cấp động qua từng lượt. |
| Xiangqi (Cờ tướng) | Tương tác tầm xa bị chặn/mở (Pháo cần ngòi), địa hình chia cắt (Sông, Cung) tạo ra vùng cấm và vùng thăng cấp. | Screen/Mount (Ngòi): Một quân mượn quân khác làm bàn đạp để tấn công hoặc kích hoạt năng lực. | Thêm cơ chế Ngòi Cộng Hưởng: Một số quân hoặc thẻ phép chỉ kích hoạt khi có đúng 1 quân (ta hoặc địch) nằm trên đường thẳng nối tới mục tiêu. |
| Shogi (Cờ Nhật) | Drop Rule (Thả quân): Quân bị bắt không biến mất mà đổi phe và quay lại bàn cờ. Nhịp độ luôn leo thang, triệt tiêu thế hòa cờ tàn cuộc. | Tái chế tài nguyên từ chính tổn thất của đối phương; Thăng cấp (Promotion) linh hoạt khi vào 3 hàng cuối. | Quân bị ăn biến thành thẻ bài/nguyên liệu trên tay người ăn, buộc người chơi cân nhắc giữa việc ăn quân ngay hay giữ thế trận để tránh cấp vũ khí cho địch. |
| Go (Cờ vây) | Cân bằng giữa Ảnh hưởng tầm xa (Influence) và Lãnh thổ thực tế (Territory); nguyên lý "Khí" (Liberties) và hy sinh cục bộ để thắng toàn cục. | Bao vây để triệt tiêu "hơi thở" thay vì ăn trực tiếp từng quân đơn lẻ. | Vùng ảnh hưởng (Aura/Control): Quân cờ tạo ra vùng kiểm soát xung quanh; quân địch bị vây kín 4 hướng sẽ bị "ngạt thở" (tê liệt hoặc đổi phe) mà không cần ăn trực tiếp. |
| Gomoku (Cờ caro) | Tạo ra các mối đe dọa kép (Nước đôi - Double Threats) buộc đối phương phải đỡ một phía và thua phía còn lại. | Thắng bằng đội hình hình học (thẳng hàng, tam giác, ngũ giác) thay vì tiêu diệt quân. | Điều kiện thắng phụ (Alt-Win): Ngoài chiếu hết, xếp được 3–4 quân theo hình thái chòm sao đặc biệt sẽ kích hoạt đòn sát thương trực tiếp lên Vua. |
| Chinese Checkers | Tạo chuỗi cầu nối (Chain Hopping) để một quân đi xuyên suốt bàn cờ chỉ trong một lượt duy nhất. | Chuyển động cộng hưởng: Mượn vị trí của cả quân ta lẫn quân địch làm bàn đạp nhảy qua liên tiếp. | Cho phép quân cờ nhảy qua đầu quân khác để cộng dồn khoảng cách hoặc nhân hệ số sát thương theo số lần nhảy (giống cơ chế nhân điểm trong Balatro). |
| Checkers / Draughts | Ép buộc ăn quân (Forced Capture): Khi có cơ hội ăn, người chơi bắt buộc phải ăn. Tạo ra các cái bẫy "mời ăn" để ép địch tự phá vỡ đội hình. | Luật cưỡng chế (Compulsion): Biến lợi thế tấn công thành điểm yếu chí mạng khi bị dụ vào bẫy. | Tạo trạng thái/bùa chú "Khiêu khích" (Taunt): Ép quân đối phương bắt buộc phải tấn công quân mồi nhử trong lượt kế tiếp, phá vỡ tuyến phòng thủ của Vua. |
| Backgammon | Quản lý rủi ro xác suất (2 xúc xắc), tạo "tường chặn" (Primes) và quyết định thời điểm chuyển trạng thái từ chạy đua (Racing) sang đánh chặn (Holding). | Doubling Cube (Xúc xắc nhân đôi cược): Bất kỳ lúc nào cũng có thể thách thức tăng gấp đôi điểm cược; đối thủ phải nhận hoặc bỏ cuộc ngay. | Đưa Khối Cược Nhân Đôi vào giữa ván cờ: Người chơi chủ động tăng mức cược (sát thương lên Vua hoặc điểm danh vọng) khi nắm lợi thế tâm lý. |
| Ludo (Cá ngựa) | Xung đột giữa việc đưa quân mới ra sân (mở rộng lựa chọn) hay dồn điểm cho quân đang dẫn đầu (tăng tốc về đích). | Ô an toàn (Safe Zones) và cơ chế "đá về chuồng" làm mất toàn bộ tiến độ nâng cấp của đối thủ. | Thêm các Ô Thánh Địa trên bàn cờ (nơi quân không thể bị ăn) và đòn đánh "Trục xuất" đẩy quân địch về lại hàng xuất phát kèm mất toàn bộ nâng cấp. |
| Mancala | Cơ chế Gieo hạt (Sowing): Nhặt toàn bộ quân ở một ô và rải lần lượt sang các ô kế tiếp. Tính toán điểm rơi cuối cùng để nhận thêm lượt. | Số lượng quân tại một ô quyết định tầm di chuyển của chính ô đó. | Sức mạnh tỷ lệ thuận với số lượng: Ô cờ có thể xếp chồng nhiều quân (Stacking); số quân trong chồng quyết định tầm bước đi và hiệu ứng kích hoạt tại điểm đáp. |
| Mahjong (Mạt chược) | Thu thập bộ (Sets/Runs) từ nguồn tài nguyên chung (bài bốc) và bài đánh ra của đối thủ (Ăn/Chíu/Ù), cân bằng giữa tốc độ về đích và giá trị bộ bài. | Đọc bài qua rác (Discard Reading) và sự đánh đổi giữa mở bài (lộ chiến thuật) để đi nhanh hay giấu bài để nổ combo lớn. | Người chơi rút Gạch Mệnh Lệnh mỗi lượt; gạch đánh bỏ chính là lệnh đi quân trên bàn, đồng thời ghép đủ bộ trên tay sẽ kích hoạt đòn tấn công toàn bản đồ. |

### 1.2. Truy vết tựa game "King of Brigh" & Giải mã cơ chế tâm lý từ Anime/Manga

#### Xác định tựa game "King of Brigh"

- Thông tin kiểm chứng: Dựa trên mô tả của bạn (biến thể cờ vua kỳ lạ, tên gần giống "King of Brigh", có yếu tố bất thường), tựa game khớp nhất về cả ngữ âm lẫn thiết kế là King of the Bridge (phát hành năm 2024 bởi nhà phát triển độc lập Finn Schuermann). Trong game, người chơi phải đấu cờ vua với một gã Quỷ Khổng Lồ (Troll) giữ cầu. Gã sở hữu một cuốn sách luật dày cộp đầy những quy tắc phi lý và bí mật (ví dụ: quân Mã chỉ được đi nếu không bị Tốt nhìn thấy, hoặc một nước đi vi phạm luật ngầm sẽ bị trừng phạt). Người chơi phải suy luận ra các luật ngầm thông qua phản ứng của đối thủ, đồng thời có quyền tố cáo (Call out) khi đối thủ gian lận.
- (Lưu ý phụ: Một tựa game indie khác có chữ "King" mang phong cách Chess Roguelike là Ouroboros King [2023], tập trung vào xây dựng đội hình quân cờ dị biệt và di vật, nhưng xét về độ khớp ngữ âm và yếu tố "kỳ lạ" thì King of the Bridge là ứng viên chính xác nhất).
#### Chuyển hóa cơ chế tâm lý Anime/Manga thành hệ thống gameplay

- Liar Game & Tomodachi Game: Nguyên lý: Ảo giác tổng bằng không (Zero-sum illusion), Luật thiểu số (Minority Rule) và Nghịch lý Tù nhân (Prisoner's Dilemma). Chuyển hóa: Đầu mỗi vòng, hai người bí mật chọn một "Phe/Hệ tư tưởng" hoặc bỏ phiếu "Hòa bình / Phản bội". Nếu cả hai cùng chọn một nâng cấp phổ biến, cả hai đều bị phạt—ép người chơi phải suy luận tầng 2: "Đối thủ nghĩ mình sẽ chọn gì?".
- Kaiji & Kakegurui: Nguyên lý: Sự khan hiếm tài nguyên công khai (Restricted Rock-Paper-Scissors) và Đặt cược mạng sống (High-Stakes Ante). Chuyển hóa: Mỗi người có tổng cộng 10 "Thẻ Mệnh Lệnh" hiển thị công khai số lượng từng loại (4 Công, 4 Thủ, 2 Đột Biến). Càng về cuối ván, thông tin ẩn dần biến thành bài toán suy luận xác suất căng thẳng; đồng thời người chơi dùng chính HP của Vua để tố cược trước khi thực hiện nước đi quyết định.
- No Game No Life & One Outs: Nguyên lý: Kẽ hở luật chơi (Rule Loopholes) và Hợp đồng bất cân xứng (Asymmetric Risk Pricing). Chuyển hóa: Luật chơi không bất biến mà được lắp ghép từ các thẻ điều khoản trên bàn; người chơi tìm cách kết hợp 2 điều khoản tưởng chừng vô hại để tạo ra nước đi hợp pháp nhưng "phá vỡ lẽ thường". Hoặc người chơi tự đặt "Khế ước bất lợi" trước ván (ví dụ: Chấp nhận bỏ quân Hậu, đổi lại mỗi lần Tốt tiến lên 1 ô nhận +2 Vàng).
- Alice in Borderland & Darwin's Game: Nguyên lý: Thông tin bất đối xứng theo vai trò và Năng lực đặc thù có điều kiện kích hoạt khắc nghiệt. Chuyển hóa: Mỗi người chơi sở hữu một "Điều kiện thắng ẩn" hoặc một "Kỹ năng tối thượng" cực mạnh nhưng chỉ kích hoạt khi thỏa mãn một thế cờ oái oăm (ví dụ: Vua của bạn phải đứng ở trung tâm bàn cờ mà không có quân đồng minh nào bên cạnh).
### 1.3. Nghiên cứu 13 phân nhóm Board Game & Strategy Game toàn cầu

Dưới đây là phân tích các đại diện tiêu biểu (kết hợp giữa các kiệt tác được đánh giá cao trên BoardGameGeek và các game indie độc đáo) theo đúng 9 tiêu chí bạn yêu cầu:

#### Nhóm 1: Abstract Strategy Games (Chiến thuật trừu tượng)

- Tên game: Onitama (2014) & Hive (2001)
- Gameplay: Trong Onitama, hai người chơi điều khiển 1 Sư phụ và 4 Môn đệ trên bàn 5x5, dùng 2 thẻ bài di chuyển trên tay để đi quân rồi trao đổi thẻ đó qua một thẻ trung lập ở giữa bàn. Trong Hive, người chơi đặt và di chuyển các quân cờ hình lục giác (Côn trùng) mà không cần bàn cờ, miễn là toàn bộ quân cờ luôn tạo thành một khối liền mạch (One Hive Rule).
- Core Mechanic: Shared Action Economy (Vòng tuần hoàn 5 thẻ bài chung trong Onitama) và Connectivity Constraint (Ràng buộc kết nối khối trong Hive).
- Strategic Depth: Onitama buộc người chơi tính toán trước 3–4 lượt cả vị trí quân lẫn sự luân chuyển của 5 thẻ bài; Hive biến việc "khóa quân" (Pinning) thành vũ khí chính: bất kỳ quân nào nếu nhấc lên làm đứt gãy khối chung đều bị bất động.
- Randomness: Hive có 0% ngẫu nhiên; Onitama chỉ ngẫu nhiên lúc chia 5 thẻ bài đầu ván.
- Player Interaction: Trực diện và khốc liệt; mọi nước đi của bạn trực tiếp mở ra hoặc bóp nghẹt không gian của đối thủ.
- Interesting Twist: Không quân cờ nào trong Onitama có cách đi cố định; toàn bộ quy tắc di chuyển nằm ở 5 thẻ bài luân chuyển qua tay hai người.
- Design Opportunity: Thay thế hệ thống di chuyển cố định của Chess bằng một vòng tuần hoàn 5–7 "Thẻ Mệnh Lệnh" chung, hoặc áp dụng luật "Cắt đứt kết nối" của Hive để làm tê liệt các quân cờ đứng tách rời khỏi Vua.
- Potential Problems: Người chơi giỏi dễ rơi vào tình trạng tính toán quá sâu (Analysis Paralysis) ở các thế cờ tàn ít quân.
#### Nhóm 2: Tactical Board Games (Chiến thuật đội hình)

- Tên game: War Chest (2018)
- Gameplay: Hai người chơi (hoặc 2v2) draft 4 loại binh chủng (Kỵ binh, Cung thủ, Giáo binh, Trinh sát...), bỏ các đồng xu (chip) đại diện vào túi vải, bốc 3 đồng xu mỗi lượt để di chuyển, tấn công, tuyển quân hoặc kích hoạt kỹ năng đặc biệt.
- Core Mechanic: Bag-Building (Xây dựng túi chip) + Unit Asymmetry.
- Strategic Depth: Quản lý xác suất bốc chip từ túi, quyết định thời điểm "hy sinh" một đồng xu úp mặt để giành quyền đi trước (Initiative) hoặc tuyển thêm quân mới vào túi.
- Randomness: Input Randomness (bốc 3 chip ngẫu nhiên mỗi lượt, nhưng người chơi hoàn toàn kiểm soát tỷ lệ chip bên trong túi).
- Player Interaction: Tranh chấp các điểm kiểm soát (Control Points) trên bàn cờ lục giác; các binh chủng khắc chế chéo nhau cực mạnh.
- Interesting Twist: Dùng chính đồng xu binh chủng trong túi để trả chi phí hành động—muốn điều khiển Kỵ binh trên bàn thì phải bốc được đồng xu Kỵ binh từ túi.
- Design Opportunity: Thay vì mỗi lượt đi 1 quân bất kỳ như Chess, người chơi bốc 3 "Xu Quân Lệnh" từ túi và có thể nâng cấp/thêm bớt đồng xu trong túi qua các vòng đấu Roguelike.
- Potential Problems: Cảm giác ức chế nếu bốc phải 3 đồng xu vô dụng trong 2 lượt liên tiếp khi túi quá dày.
#### Nhóm 3: Area Control / Territory Control (Kiểm soát lãnh thổ)

- Tên game: Inis (2016)
- Gameplay: Người chơi draft 4 thẻ hành động mỗi vòng để di chuyển các bộ lạc, xây dựng thánh địa và giao tranh trên bản đồ được ghép dần từ các mảnh địa hình lục giác.
- Core Mechanic: Card Drafting + Multiple Win Conditions (3 điều kiện thắng song song).
- Strategic Depth: Cân bằng giữa việc mở rộng lãnh thổ, tập trung quân số hay thu thập thẻ Sử thi; biết thời điểm thỏa thuận ngừng bắn giữa trận đánh.
- Randomness: Thấp (chỉ ở việc xáo và chia bộ thẻ hành động mỗi vòng).
- Player Interaction: Cực cao—người chơi sắp đạt điều kiện thắng bắt buộc phải lấy "Thẻ Tuyên Bố" (Pretender Token) công khai ở đầu vòng, biến mình thành mục tiêu ngăn chặn của đối phương.
- Interesting Twist: Giao tranh trong Inis không bắt buộc đánh đến chết; hai bên có thể thương lượng ngừng chiến ngay giữa trận nếu thấy có lợi.
- Design Opportunity: Áp dụng cơ chế Tuyên Bố Chiếu Hết (Pretender Rule): Khi sắp đạt điều kiện thắng đặc biệt, bạn phải công bố trước 1 lượt, tạo ra cao trào tâm lý nghẹt thở cho đối thủ tìm cách phá giải.
- Potential Problems: Ở chế độ nhiều người chơi, dễ xảy ra tình trạng kéo dài ván đấu do người chơi liên tục phá thế thắng của nhau ở phút chót.
#### Nhóm 4: Chess Variants (Biến thể cờ vua)

- Tên game: Arimaa (2003) & Duck Chess (2016)
- Gameplay: Arimaa dùng bàn cờ vua 8x8 nhưng có 6 loài vật (Voi, Lạc đà, Ngựa, Chó, Mèo, Thỏ); mỗi lượt có 4 bước đi, quân lớn có thể "đẩy" hoặc "kéo" quân nhỏ. Duck Chess thêm một con Vịt cao su trung lập; sau mỗi nước đi cờ vua, người chơi đặt con Vịt vào một ô trống bất kỳ để chặn đường.
- Core Mechanic: Push/Pull Physics (Arimaa) và Dynamic Board Blocker (Duck Chess).
- Strategic Depth: Arimaa tạo ra chiến thuật đội hình (khóa chân quân địch bằng quân lớn, bẫy hố); Duck Chess biến việc chặn tầm nhìn/đường đi thành vũ khí phòng thủ lẫn tấn công.
- Randomness: Không có (0% RNG).
- Player Interaction: Tương tác không gian mật độ cực cao.
- Interesting Twist: Arimaa được thiết kế để con người dễ chơi nhưng AI rất khó tính toán do số lượng nhánh nước đi trong 1 lượt (4 bước nhỏ) lên tới hàng chục nghìn.
- Design Opportunity: Đưa vật thể trung lập (như Cột Đá, Hố Đen hoặc Con Vịt) vào bàn cờ để người chơi di chuyển mỗi lượt như một công cụ phá combo đối thủ.
- Potential Problems: Arimaa có độ khó tiếp cận cao và dễ gây mệt mỏi vì phải đếm từng bước nhỏ trong 1 lượt.
#### Nhóm 5: War Games / Tactical Combat (Chiến thuật đối kháng)

- Tên game: Into the Breach (2018 - Video game thiết kế chuẩn mực Board Game)
- Gameplay: Điều khiển 3 cỗ máy Mech trên lưới 8x8 bảo vệ các tòa nhà khỏi quái vật Vek. Mọi đòn đánh của kẻ địch đều hiển thị trước ý định (Telegraphing) trên bàn cờ.
- Core Mechanic: Deterministic Telegraphed Attacks + Displacement (Đẩy lùi/Chuyển vị).
- Strategic Depth: Giải đố chiến thuật hoàn hảo: Đẩy quái vật bắn nhầm vào đồng bọn, chặn hố sinh sản bằng chính thân xác Mech của mình.
- Randomness: Gần như bằng 0 trong chiến đấu (mọi kết quả sát thương và hướng đẩy đều biết trước 100%).
- Player Interaction: Đấu trí giữa việc bảo vệ tài nguyên (lưới điện thành phố) và hy sinh máu của đơn vị.
- Interesting Twist: Sát thương trực tiếp không quan trọng bằng thao túng vị trí (Positioning)—đẩy địch va vào nhau hoặc rơi xuống vực.
- Design Opportunity: Trang bị cho quân cờ các đòn "Húc/Đẩy" (Knockback) làm xô lệch đội hình đối phương thay vì chỉ ăn quân theo kiểu truyền thống.
- Potential Problems: Nếu áp dụng hoàn toàn vào PvP 2 người, việc biết trước mọi ý định của đối thủ có thể làm giảm yếu tố bất ngờ tâm lý.
#### Nhóm 6: Card Games / Deckbuilders (Xây dựng bộ bài)

- Tên game: Android: Netrunner (2012)
- Gameplay: Game đối kháng bất đối xứng giữa Tập đoàn (Corporation - đặt các lá bài úp mặt, giấu bẫy và mục tiêu ghi điểm) và Hacker (Runner - tích lũy tài nguyên và đột nhập vào các máy chủ của Tập đoàn).
- Core Mechanic: Asymmetric Information + Bluffing in Deckbuilding.
- Strategic Depth: Tập đoàn phải khiến một cái bẫy chết người trông giống hệt một mục tiêu ghi điểm giá trị để dụ Runner tự sát; Runner phải đọc vị cách đặt bài và lượng tiền của Tập đoàn.
- Randomness: Rút bài từ bộ bài tự xây dựng.
- Player Interaction: Đấu trí tâm lý đỉnh cao qua từng lần "đột nhập" (Run).
- Interesting Twist: Hai người chơi có luật chơi, tài nguyên và cách tương tác bàn chơi hoàn toàn khác nhau nhưng cân bằng kỳ lạ.
- Design Opportunity: Kết hợp bàn cờ với các ô/quân úp mặt: Người chơi đặt các thẻ "Kho Báu" hoặc "Bẫy" ẩn dưới các ô cờ; đối thủ phải đưa quân vào chiếm ô để lật mở.
- Potential Problems: Độ dốc học tập (Learning curve) rất cao vì người chơi phải hiểu luật của cả hai phe.
#### Nhóm 7: Dice Games / Push Your Luck (Xúc xắc & Đánh cược rủi ro)

- Tên game: The Castles of Burgundy (2011) & Dice Throne (2018)
- Gameplay: Castles of Burgundy dùng 2 xúc xắc để thực hiện hành động nhưng cho phép dùng "Công nhân" để chỉnh mặt xúc xắc (+/- 1). Dice Throne cho tung 5 xúc xắc (tối đa 3 lần reroll kiểu Yahtzee) để kích hoạt các kỹ năng tấn công.
- Core Mechanic: Dice Mitigation (Kiểm soát xúc xắc) & Yahtzee-style Combo Rolling.
- Strategic Depth: Không bao giờ có kết quả xúc xắc "vô dụng"—mọi mặt xúc xắc đều có cách chuyển hóa thành lợi thế nếu tính toán tài nguyên đủ tốt.
- Randomness: Output Randomness được kiểm soát chặt chẽ bằng tài nguyên chỉnh sửa.
- Player Interaction: Tranh giành tài nguyên trên bàn chung (Burgundy) hoặc dùng thẻ bài can thiệp vào xúc xắc của đối thủ đúng lúc họ vừa tung ra mặt đẹp (Dice Throne).
- Interesting Twist: Thẻ bài biến đổi xúc xắc của đối thủ tạo ra những pha lật kèo cực gắt ngay trong lượt của địch.
- Design Opportunity: Mỗi lượt tung 3 xúc xắc để cấp quyền di chuyển cho các nhóm quân (ví dụ: 1–2 đi Tốt, 3–4 đi Mã/Tượng, 5–6 đi Xe/Hậu), kèm tài nguyên để "bẻ" số xúc xắc.
- Potential Problems: Cảm giác ức chế nếu đối thủ liên tục dùng thẻ phá mặt xúc xắc đẹp của mình.
#### Nhóm 8: Bluffing / Deduction / Hidden Information (Đánh lừa & Suy luận)

- Tên game: Coup (2012) & Stratego (1946)
- Gameplay: Trong Coup, mỗi người có 2 lá bài úp mặt nhưng được quyền tuyên bố mình có bất kỳ nhân vật nào để dùng kỹ năng của họ—miễn là không ai dám hô "Nói dối!" (Challenge). Trong Stratego, hai đội quân xếp trận hình úp mặt và chỉ lật bài khi va chạm.
- Core Mechanic: Permitted Cheating (Nói dối hợp pháp) & Hidden Ranks (Cấp bậc ẩn).
- Strategic Depth: Đọc tần suất hành động, phản ứng tâm lý và xác suất lá bài còn lại trên bàn.
- Randomness: Chia bài ngẫu nhiên đầu ván (Coup) hoặc 0% ngẫu nhiên (Stratego).
- Player Interaction: Căng thẳng tâm lý 100%—mỗi hành động đều là một ván cược niềm tin.
- Interesting Twist: Trong Coup, bạn hoàn toàn có thể thắng mà không cần dùng đến năng lực thật của lá bài mình đang cầm.
- Design Opportunity: Cờ Vua Nói Dối: Quân cờ úp mặt; bạn có thể di chuyển một con Tốt theo đường chéo của Tượng. Nếu đối thủ tin, nước đi hợp lệ; nếu họ bắt bài và bạn nói dối, quân đó bị tiêu diệt!
- Potential Problems: Dễ bị chi phối bởi kỹ năng diễn xuất ngoài đời thực hơn là tư duy bàn cờ thuần túy.
#### Nhóm 9: Negotiation / Social Deduction (Đàm phán & Phản bội)

- Tên game: Dune (1979) & Cosmic Encounter (1977)
- Gameplay: Dune dùng hệ thống đấu giá bí mật để mua thẻ bài chiến đấu và cơ chế "Kẻ phản bội" ẩn giấu trong hàng ngũ tướng lĩnh. Cosmic Encounter có hơn 50 chủng tộc ngoài hành tinh, mỗi chủng tộc có năng lực phá vỡ trực tiếp một quy tắc cốt lõi của game.
- Core Mechanic: Simultaneous Secret Dial Combat + Traitor Cards (Dune) & Rule-Breaking Powers (Cosmic).
- Strategic Depth: Đọc vị lượng tài nguyên đối thủ sẵn sàng đốt cho một trận đánh sinh tử; biết khi nào nên liên minh và khi nào đâm sau lưng.
- Randomness: Rút bài ngẫu nhiên quyết định mục tiêu tấn công (Cosmic).
- Player Interaction: Đàm phán công khai, lừa lọc và tạo liên minh tạm thời.
- Interesting Twist: Trong Dune, một vị tướng mạnh nhất của bạn có thể là gián điệp của đối phương—khi đụng độ, đối thủ hô "Phản bội!" và thắng ngay lập tức.
- Design Opportunity: Áp dụng cơ chế Gián điệp ẩn vào Chess: Đầu ván mỗi người bí mật chọn 1 quân cờ của đối phương làm "Nội gián"; khi Vua của bạn bị quân đó chiếu, bạn có thể kích hoạt phản bội để biến quân đó thành của mình!
- Potential Problems: Các game thiên về đàm phán thường khó cân bằng cho thể thức 2 người chơi (1v1).
#### Nhóm 10: Roguelike Board Games (Board game Roguelike)

- Tên game: Mage Knight (2011) & Slay the Spire: The Board Game (2024)
- Gameplay: Mage Knight kết hợp deckbuilding, khám phá bản đồ lục giác và giải đố chiến đấu bằng toán học chính xác. Slay the Spire Board Game chuyển thể hệ thống relic, nâng cấp thẻ bài và combo số học sang dạng vật lý.
- Core Mechanic: Hand-Management Puzzle + Permanent Deck/Unit Evolution.
- Strategic Depth: Tối ưu hóa từng lá bài trên tay (mỗi lá có thể dùng để đi, đánh, chặn hoặc làm năng lượng) để vượt qua các thử thách tăng dần độ khó.
- Randomness: Input Randomness từ việc rút bài và mở bản đồ mới.
- Player Interaction: Chủ yếu là PvE hoặc cạnh tranh điểm số gián tiếp.
- Interesting Twist: Không có xúc xắc trong chiến đấu của Mage Knight—mọi trận đánh là một bài toán tối ưu hóa tài nguyên cực kỳ thỏa mãn.
- Design Opportunity: Thiết kế chiến dịch Roguelike 3 màn (Act 1–2–3): Giữa các ván cờ ngắn (bàn 6x6), người chơi vào cửa hàng mua Relic thay đổi luật và nâng cấp kỹ năng cho từng quân cờ.
- Potential Problems: Thời gian chơi một ván đầy đủ quá dài (3–4 tiếng) nếu không tinh gọn luật chơi.
#### Nhóm 11: Hybrid Board Games (Lai tạo đa cơ chế)

- Tên game: Dune: Imperium (2020)
- Gameplay: Kết hợp đặt công nhân (Worker Placement) với xây dựng bộ bài (Deckbuilding). Lá bài bạn chơi vừa quyết định ô nào trên bàn cờ bạn được đặt quân, vừa cung cấp tài nguyên mua bài và sức mạnh quân sự.
- Core Mechanic: Card-Driven Worker Placement.
- Strategic Depth: Hai dòng chảy chiến thuật đan xen: xây dựng động cơ bài (Engine) và tranh chấp quyền lực trực tiếp trên bản đồ.
- Randomness: Rút 5 lá bài mỗi vòng.
- Player Interaction: Cạnh tranh khốc liệt từng ô đặt quân trên bàn cờ và đấu trí tại khu vực Giao tranh (Conflict) cuối mỗi vòng.
- Interesting Twist: Sự kết hợp mượt mà giữa hai thể loại tưởng chừng tách biệt mà không gây cảm giác cồng kềnh.
- Design Opportunity: Lá bài trên tay không chỉ là phép thuật—mỗi lá bài mang biểu tượng của một loại quân cờ (Tốt, Mã, Xe...); muốn đi quân nào phải đánh lá bài có biểu tượng đó kèm hiệu ứng phụ của lá bài.
- Potential Problems: Nếu thiếu sự liên kết chặt chẽ giữa bài và bàn cờ, game sẽ bị chia làm hai nửa rời rạc.
#### Nhóm 12: Psychological Games (Đấu trí tâm lý thuần túy)

- Tên game: Skull (2011)
- Gameplay: Mỗi người có 3 thẻ Hoa và 1 thẻ Đầu lâu. Lần lượt đặt úp các thẻ chồng lên nhau, sau đó chuyển sang giai đoạn Đấu giá (Bidding): ai tự tin lật được nhiều thẻ nhất mà không chạm phải Đầu lâu sẽ thắng vòng.
- Core Mechanic: Reverse Auction / Push-Your-Luck Bluffing.
- Strategic Depth: Không có chữ nào trên thẻ bài, toàn bộ game nằm ở việc đọc tâm lý: đối thủ đặt thẻ úp nhanh như vậy là Hoa hay Đầu lâu để gài bẫy mình?
- Randomness: Bằng 0 (người chơi tự chọn thẻ để đặt).
- Player Interaction: Tâm lý chiến 100%, bẫy tâm lý chồng chéo.
- Interesting Twist: Chính người tự đặt Đầu lâu xuống bàn cũng có thể bị ép phải tự lật chồng bài của mình nếu không ai dám đấu giá cao hơn.
- Design Opportunity: Cơ chế "Đặt Bẫy Ngầm" (Minefield Chess): Mỗi người bí mật gài 2 quả bom dưới các ô trống trên bàn cờ; trước khi đi vào ô nghi ngờ, đối thủ có thể chọn "Dò mìn" hoặc đánh cược bước thẳng vào.
- Potential Problems: Giá trị chơi lại phụ thuộc nhiều vào nhóm bạn chơi cùng.
#### Nhóm 13: Digital Board Games có cơ chế độc đáo

- Tên game: Inscryption (2021), Pawnbarian (2021) & Faeria (2017)
- Gameplay:
  - Inscryption: Đánh bài theo làn (4 làn) với cơ chế Hiến tế máu (Blood Sacrifice), ghép kỹ năng từ lá này sang lá khác (Sigil Transfer) và cân bằng cán cân sát thương.
  - Pawnbarian: Chơi thẻ bài di chuyển của cờ vua (Tốt, Mã, Tượng...) trên bàn 5x5 để tiêu diệt quái vật, kết hợp các thẻ bài trong 1 lượt để tạo chuỗi combo liên hoàn.
  - Faeria: Đấu bài chiến thuật nhưng người chơi phải tự xây dựng mặt đất (Land tiles) nối từ thành trì của mình sang thành trì địch trước khi triệu hồi quân.
- Core Mechanic: Sigil Grafting (Inscryption), Combo Chess-Cards (Pawnbarian), Dynamic Board Construction (Faeria).
- Strategic Depth: Inscryption cho phép tạo ra những "quái vật" phá vỡ luật chơi qua việc ghép kỹ năng; Faeria biến địa hình thành tài nguyên chiến thuật quan trọng nhất.
- Randomness: Rút bài và chọn phần thưởng ngẫu nhiên.
- Player Interaction: Faeria có tương tác kiểm soát không gian cực cao; Inscryption tạo trải nghiệm đối đầu tâm lý với "Quản trò".
- Interesting Twist: Inscryption biến việc hy sinh quân mình (ăn thịt đồng loại) thành động cơ chính để triệu hồi quân mạnh.
- Design Opportunity: Kết hợp Sigil Grafting (ghép kỹ năng quân này sang quân khác) + Hiến tế quân cờ để triệu hồi quân cấp cao ngay trên bàn cờ vua.
- Potential Problems: Dễ xuất hiện các combo vô hạn (Infinite Loops) phá hỏng game nếu không giới hạn số lần kích hoạt mỗi lượt.
## GIAI ĐOẠN 2: MỞ RỘNG KHÔNG GIAN THIẾT KẾ & PHẢN BIỆN HỆ THỐNG

### Phản biện cốt lõi từ Game Systems Designer & Game Director

Cảnh báo về cái bẫy "Cộng dồn độ phức tạp" (Complexity Stacking): Nếu bạn giữ nguyên bàn cờ vua 64 ô (vốn đã có khoảng 10

120 biến thể nước đi), sau đó gắn thêm bộ bài 40 lá, thêm xúc xắc và kỹ năng riêng cho 16 quân, bộ não người chơi sẽ rơi vào trạng thái Tê liệt phân tích (Analysis Paralysis) ngay từ lượt thứ 3. Định luật Nén Bàn Cờ (Board Compression Law): Muốn đưa cơ chế Deckbuilding, Gambling hay Tâm lý chiến vào Chess, bạn bắt buộc phải thu nhỏ bàn cờ (xuống lưới 5x5, 6x6 hoặc 7x7) và giảm số lượng quân cờ xuống 6–10 quân/phe. Không gian nhỏ hơn sẽ ép giao tranh nổ ra ngay từ lượt 1–2 và giải phóng "băng thông não bộ" để người chơi tập trung vào các pha combo và đấu trí.

Dưới đây là 6 hướng khám phá mở rộng vượt ra ngoài lối mòn "Cờ vua gắn thêm lá bài":

#### Hướng 1: Chess Evolution (Tiến hóa & Biến dị hình học)

- Khung xương & Linh hồn (Chassis & Soul): Quân cờ trên bàn chỉ là những khối hình học trống rỗng. Người chơi gắn các "Lõi di chuyển" (Core) vào quân cờ. Một quân cờ có thể lắp tối đa 2 Lõi (ví dụ: Lõi Mã + Lõi Tốt = đi chữ L hoặc tiến 1 ô).
- Bàn cờ kiến tạo (Tectonic Board): Bàn cờ gồm 9 mảnh ghép 2x2 rời nhau. Thay vì đi quân, người chơi có thể dùng lượt để xoay hoặc trượt một mảnh bản đồ, kéo theo toàn bộ quân cờ đang đứng trên đó.
#### Hướng 2: Chess + Roguelike (Hành trình phá vỡ giới hạn)

- Cộng hưởng chuỗi ăn quân (Balatro-style Chain Multiplier): Vua không chết sau 1 đòn chiếu hết mà có thanh máu (ví dụ: 30 HP). Khi một quân cờ chiếu Vua sau khi thỏa mãn các điều kiện vị trí (ví dụ: đi qua ô trung tâm, có quân đồng minh yểm trợ), nó kích hoạt Chips (Điểm sát thương) × Mult (Hệ số nhân từ Relic) để tung ra những cú chiếu gây 20–60 sát thương.
#### Hướng 3: Chess + Card Game (Thao túng luật chơi trực tiếp)

- Lập trình Luật Tạm Thời (Rule-Stacking): Các lá bài là Điều Khoản Luật đặt lên 3 khe ở cạnh bàn cờ (ví dụ: Khe 1: Mọi quân đi thẳng được cộng thêm 1 bước; Khe 2: Quân Tốt không thể bị ăn từ phía trước). Khi đặt lá bài thứ 4, lá bài cũ nhất bị đẩy ra khỏi luật—tạo ra một dòng chảy quy tắc biến đổi liên tục.
#### Hướng 4: Chess + Dice / Gambling (Xác suất & Đánh cược tâm lý)

- Xúc Xắc Chung & Cược Máu Vua: Đầu lượt, cả hai cùng tung chung một bể 5 viên xúc xắc (Drafting Dice) như Castles of Burgundy kết hợp Kaiji. Người chơi lần lượt bốc xúc xắc để kích hoạt quân cờ tương ứng. Trước khi bốc, bạn có thể Đặt cược (Ante) một phần HP của Vua để khóa cứng một viên xúc xắc của đối thủ hoặc nhân đôi hiệu quả nước đi.
#### Hướng 5: Chess + Psychological Warfare (Thông tin bất đối xứng & Lừa lọc)

- Cờ Vua Nói Dối & Tuyên Bố Ngầm (Coup x Liar Game): Mọi quân cờ (trừ Vua) đều đeo mặt nạ (úp mặt). Khi di chuyển một quân theo cách đi của quân Hậu, bạn đang ngầm tuyên bố "Đây là Hậu của tôi". Đối thủ có 2 lựa chọn: Tin và tiếp tục chơi, hoặc hô "Bắt bài!". Nếu bạn nói dối, quân đó nổ tung; nếu bạn nói thật, đối thủ mất 1 quân chủ lực vì nghi ngờ sai.
#### Hướng 6: Hybrid Cross-Cultural (Lai tạo phi truyền thống)

- Mancala-Chess (Gieo hạt quân cờ): Quân cờ có thể xếp chồng lên nhau thành tháp (tối đa 4 quân). Khi di chuyển một tháp quân, bạn phải rải (gieo) từng quân một dọc theo đường đi qua từng ô cờ. Quân trên cùng của tháp quyết định hướng đi, và ô cuối cùng nơi viên quân cuối rơi xuống sẽ kích hoạt đòn tấn công.
## GIAI ĐOẠN 3: KHỞI TẠO 15 CONCEPT GAME ĐỘC LẬP

Mỗi concept dưới đây được thiết kế như một hệ thống cơ học hoàn chỉnh, khác biệt hoàn toàn về động cơ gameplay cốt lõi.

### Concept 1: SOVEREIGN'S ANTE (Vương Quyền Đặt Cược)

1. Tên game: Sovereign's Ante
2. One-line Pitch: Đấu cờ vua kết hợp cược tài nguyên kiểu Kaiji và hệ số nhân combo kiểu Balatro, nơi bạn đặt cược chính sinh mạng của quân Vua để kích hoạt những nước đi không tưởng.
3. Core Fantasy: Một tay cờ bạc thiên tài ngồi trước bàn cờ tử thần, bình thản đẩy toàn bộ chip sinh mạng vào giữa bàn để bẫy đối thủ vào một combo chiếu hết không lối thoát.
4. Core Gameplay: Hai bên đấu trên bàn 6x6. Mỗi vòng gồm 4 pha: Rút Bài → Đặt Cược HP (Ante/Raise/Fold) → Đi Quân bằng Thẻ Bài → Tính Sát Thương Chiếu Cộng Hưởng.
5. Board Design: Bàn cờ 6x6 chia làm 2 nửa lãnh thổ, ở giữa có "Bể Cược" (The Pot) chứa các đồng Xu Sinh Mệnh và 4 ô trung tâm gọi là Vùng Tế Đàn (cộng +1 Hệ số nhân khi tham gia chiếu).
6. Units / Pieces: Vua (30 HP thay vì chết ngay), 1 Hộ Vệ (đi như Mã/Tượng), 2 Kỵ Binh (đi như Xe), 3 Tốt.
7. Main Mechanics:
  - Mỗi lá bài mang một kiểu di chuyển và điều kiện cộng điểm (ví dụ: +8 Điểm nếu chiếu từ biên bàn cờ).
  - Trước khi đi quân, người chơi đặt cược 1–5 HP của Vua vào Pot. Đối thủ phải theo cược (Call), tố thêm (Raise) hoặc bỏ bài (Fold - mất quyền tấn công lượt đó).
  - Đòn chiếu tính sát thương theo công thức: `(Điểm quân chiếu + HP trong Pot) × Mult từ Relic`.

8. Randomness: Input Randomness từ bộ bài 20 lá (có thể nâng cấp/mua thêm giữa các hiệp đấu) + Relic thụ động.
9. Strategic Depth: Tính toán tỷ lệ rủi ro/lợi nhuận (EV): Liệu đối thủ đang tố cao vì họ thực sự có lá bài chiếu Vua gây 25 sát thương, hay chỉ đang bluff để ép mình rút lui khỏi trung tâm?
10. Win Condition: Đưa HP của Vua đối phương về 0, hoặc buộc đối phương phá sản (hết HP để đặt cược).
11. Unique Selling Point: Biến mỗi nước đi cờ vua thành một ván Poker tâm lý căng thẳng với hệ thống nhân sát thương combo cực đã.
12. Potential Exploits: Chiến thuật "All-in sớm" ở lượt 1–2 nếu rút được bộ bài mở màn quá đẹp; khắc phục bằng giới hạn mức cược tối đa tăng dần theo từng vòng (Cap theo Round).
13. Prototype Difficulty: Dễ (2/10). Chỉ cần 1 bàn cờ 6x6, quân cờ thường, 1 bộ bài tự viết tay và đồng xu đếm HP.
### Concept 2: SAMSARA SHOGI (Luân Hồi Cấy Ghép)

1. Tên game: Samsara Shogi
2. One-line Pitch: Cờ Nhật (Shogi) gặp gỡ cơ chế "cấy ghép kỹ năng" của Inscryption trong một chiến dịch Roguelike, nơi quân cờ tiến hóa bằng cách hấp thụ linh hồn kẻ bại trận.
3. Core Fantasy: Một bậc thầy thuật sĩ chiến trường thu thập từng mảnh xác và kỹ năng của quân địch để tạo ra những "quái vật cờ vua" độc nhất vô nhị.
4. Core Gameplay: Chiến dịch Roguelike qua 3 chương. Trong trận (bàn 6x7), ăn quân địch sẽ thu được quân đó về tay (luật thả quân của Shogi) HOẶC dùng nó làm nguyên liệu Hiến tế để ghép kỹ năng của nó vĩnh viễn vào một quân cờ của bạn.
5. Board Design: Bàn 6x7 với 2 ô Đàn Tế (Altar) ở trung tâm (C4, D4). Quân đứng trên Đàn Tế có thể thực hiện nghi thức ghép kỹ năng.
6. Units / Pieces: Các quân cờ khởi đầu yếu (Tốt, Giáo Binh, Kỵ Sĩ, Cung Thủ) nhưng có 3 Khe Ấn Ký (Sigil Slots) trống trên thân quân cờ.
7. Main Mechanics:
  - Grafting (Cấy ghép): Khi quân A đứng tại ô Đàn Tế, bạn có thể hiến tế quân B trên tay để chuyển Ấn Ký của B sang A (ví dụ: Đánh Lan, Bắn Tỉa 2 ô, Tái Sinh, Đột Kích đi tiếp sau khi ăn).
  - Drop Rule: Quân bị ăn không cấy ghép có thể thả lại xuống bàn như Shogi.
8. Randomness: Đội hình địch gặp phải và các Relic/Ấn ký xuất hiện trong cửa hàng giữa các màn chơi.
9. Strategic Depth: Quản lý tài nguyên sống: Nên thả quân địch xuống để tạo áp lực số lượng ngay lập tức, hay hy sinh nhịp độ để "nuôi" một siêu quân cờ gánh đội?
10. Win Condition: Chiếu hết Lãnh Chúa (Vua) của đối phương.
11. Unique Selling Point: Cảm giác tự tay "build" nên một quân Tốt có khả năng dịch chuyển tức thời, đánh lan và đi 2 bước liên tiếp—mỗi ván chơi tạo ra một đội quân không bao giờ lặp lại.
12. Potential Exploits: Tạo ra quân cờ bất tử (ví dụ: Tái sinh + Miễn nhiễm sát thương). Khắc phục bằng cơ chế Bất Ổn Linh Hồn: quân có từ 2 Ấn Ký trở lên sẽ tự phát nổ sau 3 lần kích hoạt combo.
13. Prototype Difficulty: Trung bình (4/10). Cần thẻ ghi chú/sticker dán lên quân cờ để theo dõi kỹ năng cấy ghép.
### Concept 3: VEILED COURT (Triều Đình Mặt Nạ)

1. Tên game: Veiled Court
2. One-line Pitch: Cờ vua thông tin ẩn kết hợp luật "nói dối hợp pháp" của Coup và Liar Game, nơi mọi quân cờ đều đeo mặt nạ và bạn có thể đi sai luật miễn là không bị bắt quả tang.
3. Core Fantasy: Một nhà ngoại giao xảo quyệt điều khiển gián điệp trong bóng tối, dùng những nước đi táo bạo giả danh tướng lĩnh để dọa đối thủ đầu hàng.
4. Core Gameplay: Mọi quân cờ (trừ Vua) được đặt úp mặt trong vỏ bọc giống hệt nhau, chỉ người sở hữu biết danh tính thật bên dưới. Khi đi quân, người chơi tuyên bố danh tính quân đó và thực hiện nước đi tương ứng. Đối thủ có quyền chấp nhận hoặc hô "Lật Mặt!" (Challenge).
5. Board Design: Bàn cờ 7x7 với 4 ô Thánh Đường Sự Thật ở trung tâm—quân kết thúc lượt trên ô này bắt buộc phải lật mặt công khai danh tính.
6. Units / Pieces: 1 Vua (lộ diện), 1 Hậu, 2 Xe, 2 Tượng, 2 Mã, 2 Tốt (tất cả 9 quân này đều ẩn danh trong vỏ bọc).
7. Main Mechanics:
  - Permitted Bluffing: Bạn có thể cầm một con Tốt và tuyên bố "Tôi đi Hậu" để lao thẳng 5 ô tới chiếu Vua địch.
  - Consequence of Challenge: Nếu đối thủ hô "Lật Mặt!" và bạn nói dối → quân Tốt của bạn bị loại bỏ ngay lập tức và bạn mất 1 Điểm Danh Dự. Nếu bạn nói thật → quân của bạn lật ngửa vĩnh viễn và đối thủ phải tự tiêu diệt 1 quân cờ của họ vì tội vu khống!
8. Randomness: Bằng 0 (người chơi tự sắp xếp đội hình bí mật đầu ván).
9. Strategic Depth: Theo dõi lịch sử di chuyển của từng quân cờ (Deduction): "Quân A ở lượt 2 đi chéo như Tượng, lượt 5 lại đi ngang như Xe—chắc chắn nó là Hậu, hoặc chủ nhân của nó đang bluff 2 lượt liên tiếp!"
10. Win Condition: Chiếu hết Vua đối phương bằng một quân đã lật mặt chứng minh danh tính thật, hoặc khiến đối phương mất toàn bộ 3 Điểm Danh Dự.
11. Unique Selling Point: Đưa sự căng thẳng nghẹt thở của Liar Game vào từng nước đi cờ vua mà không cần thêm bất kỳ lá bài hay xúc xắc nào.
12. Potential Exploits: Người chơi liều lĩnh bluff liên tục ở đầu game. Khắc phục bằng cơ chế: Mỗi người chỉ có 3 Huy Hiệu Nghi Ngờ (được hoàn trả nếu bắt bài đúng); dùng hết thì mất quyền bắt bài.
13. Prototype Difficulty: Cực dễ (1/10). Dùng quân cờ nhựa đặt trong nắp chai hoặc thẻ bài úp mặt để di chuyển.
### Concept 4: BABEL'S EDICT (Sắc Lệnh Tháp Babel)

1. Tên game: Babel's Edict
2. One-line Pitch: Lấy cảm hứng từ No Game No Life, người chơi không chỉ điều khiển quân cờ mà còn trực tiếp lập trình và sửa đổi luật chơi trên bàn cờ theo thời gian thực.
3. Core Fantasy: Hai vị thần trí tuệ đang viết lại định luật vật lý của thế giới ngay trong lúc giao chiến để bẫy đối thủ vào chính quy tắc của họ.
4. Core Gameplay: Bên cạnh bàn cờ 6x6 có Bảng Hiến Pháp gồm 4 khe luật. Mỗi lượt, người chơi chọn: (A) Đi 1 quân cờ, hoặc (B) Đặt 1 thẻ Luật mới vào Bảng Hiến Pháp (đẩy thẻ cũ nhất ra ngoài).
5. Board Design: Bàn 6x6 với các ô mang ký hiệu nguyên tố (Lửa, Nước, Đá, Gió) để tương tác với các thẻ Luật.
6. Units / Pieces: Bộ quân tinh gọn: 1 Vua, 1 Tướng (Xe+Tượng), 2 Kỵ Sĩ (Mã), 4 Lính (Tốt).
7. Main Mechanics:
  - Dynamic Rule Stack: Các thẻ luật áp dụng cho CẢ HAI bên (ví dụ: Quân đi trên ô Nước được đi thêm 1 bước, Không quân nào được phép ăn quân ở hàng ngang số 3, Quân Tốt đi giật lùi).
  - Rule Loophole Combo: Người chơi ghép 2–3 luật lại để tạo ra kẽ hở hợp pháp (ví dụ: Luật 1 cho phép quân Tốt nhảy qua đầu đồng đội + Luật 2 biến Tốt ở hàng cuối thành Hậu ngay lập tức).
8. Randomness: Rút bài từ bộ thẻ Luật chung (hoặc draft đầu ván).
9. Strategic Depth: Tư duy hệ thống bậc cao: Nhìn ra sự tương tác chéo giữa 4 điều luật đang hiệu lực để tìm ra nước đi "lách luật" mà đối thủ không ngờ tới.
10. Win Condition: Chiếu hết Vua đối phương dưới bộ luật đang hiện hành tại thời điểm chiếu.
11. Unique Selling Point: Luật chơi sống động—không có hai ván nào có cùng quy tắc, biến cảm giác "lách luật" trong No Game No Life thành cơ chế cốt lõi.
12. Potential Exploits: Hai thẻ luật mâu thuẫn trực tiếp gây treo game (Deadlock). Giải pháp: Quy tắc phân cấp ưu tiên (Luật mới đặt ở khe trên cùng luôn ghi đè luật cũ hơn).
13. Prototype Difficulty: Dễ (2/10). Bàn cờ 6x6 và 30 tấm thẻ giấy ghi luật.
### Concept 5: MANCALA SIEGE (Vây Thành Gieo Hạt)

1. Tên game: Mancala Siege
2. One-line Pitch: Lai tạo cơ chế "gieo hạt" của Mancala với chiến thuật chiếm đóng của Chess, nơi quân cờ xếp thành tháp và rải quân dọc đường đi để mở rộng tầm đánh.
3. Core Fantasy: Một đại tướng điều động các đạo quân hành quân thần tốc, để lại các chốt chặn dọc đường tiến quân để bao vây kinh thành địch.
4. Core Gameplay: Trên bàn 6x6, quân cờ có thể đứng chung một ô để tạo thành Đội Quân (Stack) tối đa 4 quân. Khi chọn một Đội Quân để di chuyển, bạn nhặt toàn bộ tháp quân lên và rải từng quân một vào các ô kế tiếp theo hướng đi của quân đứng trên đỉnh tháp.
5. Board Design: Bàn 6x6 với 2 Thành Trì (Vua cố định hoặc di chuyển chậm ở hàng cuối) và các điểm Tài Nguyên ở trung tâm.
6. Units / Pieces: Quân Đỏ (Hướng thẳng - Xe), Quân Xanh (Hướng chéo - Tượng), Quân Vàng (Nhảy chữ L - Mã), và Vua.
7. Main Mechanics:
  - Sowing Movement (Di chuyển kiểu Mancala): Một tháp gồm [Đỏ - Xanh - Vàng] sẽ đi 1 bước thẳng (theo Đỏ ở đỉnh, để lại Đỏ), sau đó 1 bước chéo (theo Xanh, để lại Xanh), và 1 bước chữ L (theo Vàng, hạ cánh tấn công).
  - Extra Turn: Nếu viên quân cuối cùng rơi vào ô Thành Trì của bạn hoặc ăn được quân địch, bạn được thưởng thêm 1 lượt đi phụ.
8. Randomness: Hoàn toàn không có (0% RNG)—thuần túy tính toán tổ hợp và không gian.
9. Strategic Depth: Lập trình chuỗi di chuyển đa hướng chỉ trong một lượt bằng cách sắp xếp thứ tự chồng quân từ lượt trước.
10. Win Condition: Đánh sập 3 điểm phòng thủ của Thành Trì địch hoặc hạ gục Vua địch bằng viên quân cuối cùng của một chuỗi gieo hạt.
11. Unique Selling Point: Cơ chế di chuyển chưa từng có trong bất kỳ biến thể cờ vua nào—biến việc xếp chồng quân cờ thành một cỗ máy lập trình quỹ đạo.
12. Potential Exploits: Chuỗi thưởng thêm lượt vô hạn (Infinite Extra Turns). Khắc phục: Giới hạn tối đa 1 lượt thưởng thêm mỗi vòng.
13. Prototype Difficulty: Dễ (3/10). Dùng các quân cờ dẹt có thể xếp chồng lên nhau (như chip poker hoặc quân cờ Hive
/Tak).

### Concept 6: CHRONO-TETHER (Dây Buộc Thời Gian)

1. Tên game: Chrono-Tether
2. One-line Pitch: Cờ vua du hành thời gian kết hợp lập trình hành động bí mật, nơi bạn đặt "Bóng Ma Tương Lai" lên bàn cờ trước khi nước đi thực sự xảy ra.
3. Core Fantasy: Hai nhà tiên tri đấu trí bằng cách nhìn thấy trước 2 lượt đi của nhau và cố gắng bẻ gãy dòng thời gian của đối phương.
4. Core Gameplay: Mỗi lượt gồm 2 bước: (1) Thực hiện nước đi đã được lập trình từ lượt trước; (2) Đặt một Tín Hiệu Tương Lai (Telegraph Token) cho nước đi của lượt kế tiếp.
5. Board Design: Bàn 6x6 có các "Vết Nứt Thời Gian" cho phép quân cờ quay ngược về vị trí của chính nó 2 lượt trước.
6. Units / Pieces: Các quân cờ phân theo Quán Tính (Inertia): Quân nặng (Xe, Hậu) phải báo trước hướng đi 1 lượt; quân nhẹ (Tốt, Mã) có thể đi tức thì không cần báo trước.
7. Main Mechanics:
  - Telegraphed Heavy Strikes: Bạn đặt một mũi tên hướng dẫn cho quân Xe ở lượt N; sang lượt N+1, quân Xe bắt buộc phải lao theo hướng đó, nghiền nát mọi thứ trên đường (kể cả quân mình nếu không kịp né).
  - Time Rewind Card: Bộ bài hỗ trợ cho phép tua ngược vị trí của 1 quân cờ về 2 lượt trước để né đòn hoặc bất ngờ chiếu tướng.
8. Randomness: Rút bài thao túng thời gian (tối đa 3 lá trên tay).
9. Strategic Depth: Đấu trí giữa tốc độ (quân nhẹ đi ngay) và sức hủy diệt (quân nặng báo trước để ép góc và phong tỏa không gian kiểu Into the Breach).
10. Win Condition: Chiếu hết Vua đối phương (Vua không thể chạy thoát khỏi quỹ đạo đã bị khóa).
11. Unique Selling Point: Loại bỏ cảm giác "bị đánh úp bất ngờ" của cờ vua thông thường, thay bằng sự căng thẳng khi thấy thảm họa đang lao tới và phải tìm cách bẻ lái nó.
12. Potential Exploits: Ghi nhớ vị trí 2 lượt trước có thể gây rối cho người chơi vật lý. Giải pháp: Dùng các thẻ đánh dấu "Bóng mờ" (Ghost token) đặt ngay tại vị trí cũ của quân cờ.
13. Prototype Difficulty: Trung bình (4/10). Cần token mũi tên chỉ hướng và token bóng mờ.
### Concept 7: MAHJONG DYNASTY (Vương Triều Mạt Chược)

1. Tên game: Mahjong Dynasty
2. One-line Pitch: Kết hợp cơ chế ghép bộ bài của Mahjong với bàn cờ Xiangqi (Cờ tướng), nơi các quân cờ chỉ bộc phát sức mạnh hủy diệt khi đứng đúng đội hình bộ bài trên tay bạn.
3. Core Fantasy: Một quân sư điều binh khiển tướng theo trận đồ bát quái, vừa giấu bài trên tay vừa dàn quân trên bàn để hô "Ù!" một đòn quét sạch chiến tuyến địch.
4. Core Gameplay: Người chơi có 1 bàn cờ 7x7 và một giá đỡ 7 quân gạch (Tiles) bí mật kiểu Mạt chược. Mỗi lượt bốc 1 gạch, đánh 1 gạch ra khu vực chung (để điều khiển quân cờ tương ứng trên bàn) và cố gắng ghép đủ bộ 2 Phỏm + 1 Cặp trên tay.
5. Board Design: Bàn 7x7 chia 3 chất (Vạn - Sách - Văn tương ứng với Bộ Binh - Kỵ Binh - Cung Thủ).
6. Units / Pieces: Quân cờ trên bàn được chia thành 3 binh chủng khớp với 3 chất của bộ gạch Mạt chược.
7. Main Mechanics:
  - Discard-to-Move: Gạch bạn đánh bỏ ra khỏi tay chính là mệnh lệnh di chuyển cho quân cờ cùng chất trên bàn. Đối thủ có thể "Ăn / Chíu" gạch bạn vừa bỏ để cướp lượt đi và hoàn thiện bộ bài của họ.
  - Mahjong Strike (Ù Trận Pháp): Khi ghép đủ bộ bài trên tay, toàn bộ quân cờ trên bàn có hình dạng khớp với bộ bài trên tay sẽ tung đòn tấn công diện rộng cùng lúc.
8. Randomness: Bốc gạch từ tường bài chung (nhưng có thể đọc bài qua đống gạch bỏ như Mạt chược).
9. Strategic Depth: Xung đột lợi ích liên tục: Giữ lá gạch này trên tay thì sắp "Ù", nhưng đánh nó ra thì mới cứu được quân Tướng đang bị vây trên bàn cờ.
10. Win Condition: Đạt đủ 3 lần "Ù Trận Pháp" gây sát thương lên kinh thành địch hoặc bắt sống Tướng địch.
11. Unique Selling Point: Hòa quyện hoàn hảo hai di sản trí tuệ Á Đông (Cờ Tướng + Mạt Chược) thành một thể thống nhất.
12. Potential Exploits: Ván đấu kéo dài nếu cả hai cùng thủ chặt không đánh gạch đẹp ra. Khắc phục: Giới hạn số gạch trong tường bài (khi hết gạch, ai kiểm soát nhiều ô trung tâm hơn sẽ thắng).
13. Prototype Difficulty: Trung bình (5/10). Có thể dùng ngay một bộ bài Mạt chược thật (tận dụng các quân gạch làm cả bài trên tay lẫn quân trên bàn).
### Concept 8: ALCHEMIST'S GRID (Bàn Cờ Giả Kim & Cộng Hưởng)

1. Tên game: Alchemist's Grid
2. One-line Pitch: Balatro trên bàn cờ chiến thuật—mỗi ô cờ và quân cờ mang thuộc tính nguyên tố, tạo ra các chuỗi phản ứng dây chuyền và nhân điểm combo theo cấp số nhân.
3. Core Fantasy: Một nhà giả kim biến bàn cờ thành phòng thí nghiệm bùng nổ, sắp đặt các quân cờ như những chất xúc tác để kích nổ một phản ứng dây chuyền quét sạch đối thủ.
4. Core Gameplay: Bàn cờ 6x6 có các ô nguyên tố (Dầu, Lửa, Băng, Sét). Quân cờ di chuyển sẽ để lại vệt nguyên tố hoặc kích nổ nguyên tố có sẵn.
5. Board Design: Bàn 6x6 thay đổi trạng thái từng ô theo thời gian thực (đặt thẻ/token nguyên tố lên ô).
6. Units / Pieces: 1 Vua Giả Kim (50 HP) và 5 Tượng Nhân (Golem) mang các lõi xúc tác khác nhau (Khuếch đại, Dẫn truyền, Phát nổ, Hút nam châm).
7. Main Mechanics:
  - Elemental Chain Reaction: Quân Golem Sét đi qua ô Nước sẽ truyền điện sang toàn bộ quân đứng trên các ô Nước liền kề; nếu chạm ô Dầu thì phát nổ diện rộng.
  - Joker Relics (Di vật Giả kim): Người chơi sở hữu tối đa 5 bình thuốc thụ động làm biến đổi quy tắc phản ứng (ví dụ: Mỗi lần kích nổ Lửa, cộng +5 Sát thương cho mọi quân Golem trong 2 lượt).
8. Randomness: Chọn bình thuốc/nâng cấp nguyên tố sau mỗi 3 lượt (Drafting 1 trong 3).
9. Strategic Depth: Thiết kế "đường dẫn năng lượng" trên bàn cờ—hy sinh một quân Golem mồi nhử đứng vào ô Nước để dẫn điện sang tận Vua địch ở góc đối diện.
10. Win Condition: Đưa thanh Sinh Lực của Vua đối phương (50 HP) về 0 thông qua các chuỗi combo sát thương.
11. Unique Selling Point: Cảm giác bùng nổ khi chứng kiến một nước đi nhỏ kích hoạt 6–7 hiệu ứng phản ứng dây chuyền liên hoàn trên bàn cờ.
12. Potential Exploits: Vòng lặp phản ứng vô hạn (Nước → Sét → Nước). Khắc phục: Mỗi ô nguyên tố chỉ kích hoạt tối đa 1 lần trong một lượt.
13. Prototype Difficulty: Khó (6/10). Cần nhiều token trạng thái ô cờ; làm trên bản digital/prototype máy tính sẽ mượt hơn bản giấy.
### Concept 9: PARASITE CROWN (Vương Miện Ký Sinh)

1. Tên game: Parasite Crown
2. One-line Pitch: Lấy cảm hứng từ Shotgun King, Vua của bạn không có quân đội—bạn là một thực thể ký sinh "nhập hồn" vào chính quân cờ của đối phương để tự hủy diệt nhau.
3. Core Fantasy: Một ký sinh trùng tâm linh luồn lách trong hàng ngũ kẻ thù, chiếm đoạt thân xác của quân Hậu địch để tàn sát đồng đội của chính nó trước khi nhảy sang vật chủ mới.
4. Core Gameplay: Trải nghiệm bất đối xứng (1v1 hoặc Roguelike): Người chơi A điều khiển một đội quân cờ vua hoàn chỉnh. Người chơi B chỉ có 1 Vua Ký Sinh duy nhất. Khi Vua Ký Sinh ăn một quân cờ của A, B chiếm quyền điều khiển quân đó trong 2 lượt và có thể nhảy tiếp sang quân khác.
5. Board Design: Bàn 7x7 với các "Vùng Thanh Tẩy" (Purge Zones) ở 4 góc—nếu A ép được Vua Ký Sinh vào vùng này, ký sinh trùng sẽ bị tiêu diệt.
6. Units / Pieces: Phe A có bộ quân cờ tiêu chuẩn (1 Vua, 1 Hậu, 2 Xe, 2 Mã, 4 Tốt). Phe B chỉ có 1 quân Vua Ký Sinh + bộ thẻ bài "Đột Biến" (Mutation Cards).
7. Main Mechanics:
  - Body-Hopping (Nhập xác): Vua Ký Sinh luôn mang hình dạng và cách di chuyển của quân cờ nó vừa ăn gần nhất. Nếu ăn Mã, nó đi như Mã; nếu ăn Xe, nó đi như Xe.
  - Ejection (Thoát xác khẩn cấp): Khi vật chủ sắp bị ăn, B có thể dùng bài để bắn Vua Ký Sinh sang một quân Tốt bên cạnh, để lại cái xác rỗng.
8. Randomness: Bộ bài Đột Biến của phe B và thẻ Phản Công của phe A.
9. Strategic Depth: Phe A phải dàn trận theo kiểu "bọc lót nhiều lớp" (không để quân mạnh đứng lẻ loi làm vật chủ cho B); Phe B phải tính toán chuỗi "leo thang vật chủ" (Tốt → Mã → Hậu → chiếu Vua A).
10. Win Condition: Phe B ăn được Vua của A; Phe A tiêu diệt được Vua Ký Sinh (khi nó đang không có vật chủ dự phòng) hoặc dồn nó vào Vùng Thanh Tẩy.
11. Unique Selling Point: Cơ chế bất đối xứng cực kỳ độc đáo, giữ nguyên DNA của Chess nhưng đảo ngược hoàn toàn mục tiêu bảo vệ quân đội.
12. Potential Exploits: Phe B ăn được Hậu quá sớm và càn quét cả bàn cờ. Khắc phục: Vật chủ càng mạnh thì "thời gian tồn tại" càng ngắn (Hậu tự hủy sau 1 lượt nếu không nhảy sang quân khác).
13. Prototype Difficulty: Cực dễ (2/10). Dùng 1 bộ cờ vua bình thường + 1 đồng xu đánh dấu vị trí Vua Ký Sinh đang nhập vào quân nào.
### Concept 10: DICEWRIGHT'S THRONE (Ngai Vàng Thợ Đúc Xúc Xắc)

1. Tên game: Dicewright's Throne
2. One-line Pitch: Quân cờ của bạn chính là những viên xúc xắc tùy biến (Quarriors x Chess), nơi mỗi lần di chuyển sẽ lật mặt xúc xắc và thay đổi năng lực của quân cờ ngay tại chỗ.
3. Core Fantasy: Một nghệ nhân cơ khí điều khiển những cỗ máy biến hình trên bàn cờ, tính toán từng cú lăn để mặt vũ khí tối thượng luôn hướng về phía kẻ thù.
4. Core Gameplay: Mỗi quân cờ là một viên xúc xắc 6 mặt. Mỗi lượt, người chơi có thể Tung xúc xắc để nhận năng lượng hành động, hoặc Lăn (Roll-Move) quân cờ trên bàn cờ sang ô liền kề—mặt ngửa lên trên sau khi lăn chính là kỹ năng và cách di chuyển mới của quân cờ đó.
5. Board Design: Bàn 6x6 có các "Bệ Rèn" (Anvil Tiles)—khi quân cờ dừng ở đây, người chơi được phép tháo lắp, thay đổi các mặt của viên xúc xắc đó (Upgrading faces).
6. Units / Pieces: 1 Vua và 5 Cỗ Máy Xúc Xắc (Mỗi viên có 6 mặt: Kiếm, Khiên, Tên Lửa, Nhảy Xa, Vàng, Sửa Chữa).
7. Main Mechanics:
  - Spatial Cube Rolling (Lăn hình học): Không phải may rủi thuần túy—nếu bạn lăn một viên xúc xắc sang trái 1 ô, bạn biết chính xác 100% mặt bên phải sẽ lật lên trên. Người chơi phải tính toán hình học không gian 3D để lăn đúng mặt tấn công vào vị trí địch.
  - Reroll Resource: Dùng Vàng kiếm được từ mặt xúc xắc để tung lại khi bị đối thủ ép vào thế bí.
8. Randomness: Chỉ có ngẫu nhiên khi "Tung tại chỗ"; việc "Lăn di chuyển" là hoàn toàn tính toán được bằng hình học không gian.
9. Strategic Depth: Kết hợp tư duy không gian 3D (nhớ 6 mặt của viên xúc xắc) với chiến thuật vị trí trên lưới 2D.
10. Win Condition: Hạ gục Vua đối phương bằng một cú lăn có mặt "Kiếm" hoặc "Tên Lửa" hướng thẳng vào Vua địch.
11. Unique Selling Point: Giải quyết bài toán "xúc xắc quá may rủi" bằng cách biến việc lăn xúc xắc thành một cơ chế di chuyển hình học có thể tính toán trước.
12. Potential Exploits: Người chơi khó nhớ mặt đáy của xúc xắc nếu không nhìn kỹ. Khắc phục: Quy chuẩn hóa bố cục 6 mặt cho từng loại quân (giống xúc xắc chuẩn luôn có tổng 2 mặt đối diện bằng 7).
13. Prototype Difficulty: Trung bình (5/10). Cần xúc xắc trắng và sticker dán 6 mặt.
### Concept 11: TERRA-FRACTURE (Vết Nứt Lãnh Thổ)

1. Tên game: Terra-Fracture
2. One-line Pitch: Cờ vua kết hợp xây dựng địa hình kiểu Faeria và luật vây khí của Go, nơi mặt đất dưới chân quân cờ bị đục thủng và dịch chuyển từng lượt.
3. Core Fantasy: Hai pháp sư địa chất xé toạc lục địa, dựng lên những dãy núi chặn đường kỵ binh và nhấn chìm đội hình đối phương xuống vực thẳm.
4. Core Gameplay: Bàn cờ bắt đầu chỉ là một khoảng không trống rỗng 7x7 với 2 hòn đảo nhỏ của hai Vua. Mỗi lượt có 2 điểm hành động: Xây thêm 1 ô đất nối liền lãnh thổ, Phá hủy 1 ô đất trống, hoặc Di chuyển quân cờ trên các ô đất đã xây.
5. Board Design: Lưới 7x7 rỗng, người chơi tự đặt các mảnh gạch địa hình (Đồng bằng, Rừng, Núi, Vực) để tạo hình bàn cờ độc nhất trong mỗi trận.
6. Units / Pieces: 1 Vua, 2 Kỵ Sĩ (nhảy qua 1 ô vực thẳm), 2 Cung Thủ (bắn xuyên vực thẳm), 3 Công Binh (xây/phá đất cực nhanh).
7. Main Mechanics:
  - Terrain Collapse (Sập đất): Nếu một nhóm ô đất bị cắt đứt khỏi hòn đảo chính chứa Vua (mất "khí" kết nối kiểu cờ vây Go), toàn bộ mảnh đất đó cùng mọi quân cờ đứng trên nó sẽ sụp đổ xuống vực.
8. Randomness: Rút ngẫu nhiên mảnh địa hình từ chồng gạch chung (hoặc draft đầu ván).
9. Strategic Depth: Không chỉ tính đường đi của quân cờ mà còn phải bảo vệ "mạch máu đất liền" nối với Vua để tránh bị cắt cầu sập cả đội hình.
10. Win Condition: Chiếu hết Vua đối phương, hoặc phá hủy toàn bộ ô đất xung quanh Vua địch khiến Vua không còn đường thoát.
11. Unique Selling Point: Bàn cờ không cố định—mỗi ván chơi tạo ra một kiến trúc chiến trường hoàn toàn mới do chính hai người chơi điêu khắc nên.
12. Potential Exploits: Chiến thuật "rùa rụt cổ" (tự phá hủy cầu nối quanh Vua mình để địch không qua được). Khắc phục: Vua bắt buộc phải có đường nối đất liền tới ít nhất 1 ô Trung Tâm bản đồ, nếu không sẽ mất máu mỗi lượt.
13. Prototype Difficulty: Dễ (3/10). Dùng các miếng bìa vuông nhiều màu đặt trên bàn caro.
### Concept 12: GLASS SYNDICATE (Liên Minh Thủy Tinh - 3 Người Chơi)

1. Tên game: Glass Syndicate
2. One-line Pitch: Cờ vua 3 người chơi lấy cảm hứng từ Tomodachi Game và Alice in Borderland, nơi bạn phải liên minh với một người để sống sót nhưng luôn phải chuẩn bị phản bội trước khi bị đâm sau lưng.
3. Core Fantasy: Ba kẻ bị giam trong một căn phòng kính, buộc phải bắt tay nhau tiêu diệt kẻ thứ ba nhưng ai cũng giấu một con dao sau lưng để độc chiếm chiến thắng.
4. Core Gameplay: Bàn cờ hình lục giác 3 cánh (3-player Chess). Mỗi người có 1 Vua và 6 quân. Trước mỗi vòng đấu, người chơi bí mật đặt Thẻ Cam Kết (Liên Minh với trái, Liên Minh với phải, hoặc Độc Tác).
5. Board Design: Bàn cờ lục giác chia làm 3 vùng xuất phát đối xứng và 1 "Vùng Giao Thoa" ở tâm.
6. Units / Pieces: Mỗi người có 1 Vua, 1 Sát Thủ (ăn chéo), 1 Hộ Vệ (bảo vệ quân đồng minh đứng cạnh), 1 Pháo Thủ, 3 Lính.
7. Main Mechanics:
  - Secret Pact & Betrayal (Mật ước & Phản bội): Nếu A và B cùng chọn Liên Minh với nhau, quân của A và B không thể ăn nhau và được dùng chung làm bàn đạp nhảy qua đầu nhau để hội đồng C. Tuy nhiên, nếu A chọn Liên Minh với B nhưng B chọn Độc Tác, B được quyền ăn ngay 1 quân của A miễn phí vì tội cả tin.
  - Shared Victory Trap: Nếu C bị loại, A và B không cùng thắng—trò chơi lập tức chuyển sang giai đoạn 1v1 sinh tử với toàn bộ vị trí quân đang đứng đan xen vào nhau.
8. Randomness: Bằng 0 (hoàn toàn là tâm lý chiến và lý thuyết trò chơi).
9. Strategic Depth: Cân bằng thế chân vạc: Không bao giờ được giúp đồng minh tạm thời trở nên quá mạnh, vì ngay khi người thứ ba ngã xuống, chính bạn sẽ bị đồng minh đó nuốt chửng.
10. Win Condition: Là người cuối cùng có Vua sống sót trên bàn cờ.
11. Unique Selling Point: Giải quyết triệt để vấn đề "Kingmaking" và "2 đánh 1 bất công" của cờ vua 3 người bằng cơ chế phản bội có thưởng phạt rõ ràng kiểu Tomodachi Game.
12. Potential Exploits: Hai người chơi ngoài đời thông đồng cố định từ đầu (Meta-gaming). Chỉ nên triển khai ở chế độ ghép trận ẩn danh (Ranked Online) hoặc giải đấu tính điểm cá nhân.
13. Prototype Difficulty: Trung bình (4/10). Cần bàn cờ lục giác 3 cánh và bộ thẻ chọn phe cho mỗi người.
### Concept 13: ECHOES OF THE VOID (Tiếng Vọng Hư Không - Fog of War Sonar)

1. Tên game: Echoes of the Void
2. One-line Pitch: Cờ vua trong bóng tối hoàn toàn (Battleship x Scotland Yard x Chess), nơi bạn không nhìn thấy quân địch mà phải dùng "Sóng Âm" để dò tìm và suy luận vị trí của chúng.
3. Core Fantasy: Một chỉ huy tàu ngầm săn mồi trong lòng đại dương tối đen, lắng nghe từng tiếng động nhỏ nhất để tung ra ngư lôi kết liễu đối thủ.
4. Core Gameplay: Hai người chơi ngồi đối diện có vách ngăn (hoặc màn hình riêng). Trên bàn cờ 7x7 của bạn chỉ hiển thị quân của mình. Mỗi lượt bạn đi 1 quân và thực hiện 1 hành động Quét Sonar hoặc Lắng Nghe.
5. Board Design: Bàn 7x7 chia tọa độ (A1–G7) với các ô "Địa Hình Gây Tiếng Động" (Sỏi đá, Nước, Rừng).
6. Units / Pieces: 1 Vua (phát ra nhịp tim mỗi 3 lượt), 1 Thợ Săn (tầm nhìn 1 ô xung quanh), 2 Trinh Sát (quét đường thẳng), 2 Sát Thủ (di chuyển không gây tiếng động).
7. Main Mechanics:
  - Acoustic Clues (Manh mối âm thanh): Khi đối thủ đi qua ô Nước hoặc Sỏi đá, họ bắt buộc phải thông báo "Có tiếng bước chân ở cột D" hoặc "Có tiếng nước bắn ở vùng 3x3 quanh ô E4".
  - Blind Strike (Đòn đánh mù): Bạn có thể phóng đòn tấn công vào một ô trong bóng tối; nếu trúng quân địch, nó bị tiêu diệt; nếu trượt, vị trí quân tấn công của bạn bị lộ hoàn toàn.
8. Randomness: Bằng 0 (thông tin ẩn tạo ra sự bất định tâm lý).
9. Strategic Depth: Suy luận logic ngược dòng (giống game Scotland Yard): Kết hợp các manh mối âm thanh qua từng lượt để khoanh vùng chính xác tọa độ Vua địch, đồng thời cố tình tạo tiếng động giả để đánh lạc hướng.
10. Win Condition: Bắn hạ hoặc ăn được Vua đối phương trong bóng tối.
11. Unique Selling Point: Tạo ra cảm giác rình rập, hồi hộp tột độ mà cờ vua thông tin mở không bao giờ có được.
12. Potential Exploits: Người chơi vô tình đi sai luật trong bóng tối (ở bản chơi vật lý). Do đó, concept này cực kỳ tỏa sáng ở phiên bản Digital / App (nơi máy tính làm trọng tài).
13. Prototype Difficulty: Dễ trên Digital / Khó trên giấy (6/10 trên giấy vì cần trọng tài thứ 3).
### Concept 14: ORACLE'S PENDULUM (Con Lắc Của Nhà Tiên Tri)

1. Tên game: Oracle's Pendulum
2. One-line Pitch: Cờ vua không chia lượt luân phiên cố định (Patchwork x Chess)—mỗi nước đi tiêu tốn một lượng "Thời Gian" khác nhau, cho phép bạn đi liên tiếp 2–3 nước nếu chấp nhận trả nợ thời gian cho đối thủ sau đó.
3. Core Fantasy: Một kiếm sĩ bậc thầy thao túng nhịp thở và tốc độ, tung ra một chuỗi liên hoàn 3 nhát chém chớp nhoáng trước khi đối thủ kịp nhúc nhích.
4. Core Gameplay: Không có khái niệm "Lượt của Trắng rồi tới Đen". Cạnh bàn cờ có một Thanh Thời Gian (Time Track) từ 0 đến 20. Ai có đồng xu đứng phía sau trên thanh thời gian sẽ được quyền hành động tiếp.
5. Board Design: Bàn cờ 6x6 tiêu chuẩn + Thanh Thời Gian 20 nấc chạy dọc bên cạnh.
6. Units / Pieces: Quân cờ phân theo chi phí thời gian: Tốt (tốn 1 Thời Gian), Mã/Tượng (tốn 3 Thời Gian), Xe (tốn 4 Thời Gian), Hậu (tốn 6 Thời Gian).
7. Main Mechanics:
  - Time-Cost Action Economy: Nếu bạn đang ở ô số 2 và đối thủ ở ô số 7, bạn có thể đi 2 nước Tốt liên tiếp (tốn 1 + 1 = 2 điểm, lên ô số 4) mà vẫn chưa tới lượt đối thủ. Ngược lại, nếu bạn dùng Hậu (tốn 6 điểm, nhảy lên ô số 8), đối thủ sẽ có một khoảng trống thời gian khổng lồ để phản công liên hoàn.
  - Time Milestones: Trên thanh thời gian có các mốc thưởng (Rút thẻ kỹ năng, Nâng cấp quân)—ai vượt qua mốc trước sẽ chiếm lấy phần thưởng.
8. Randomness: Các mốc thưởng trên thanh thời gian được xáo ngẫu nhiên đầu ván.
9. Strategic Depth: Quản lý nhịp độ (Tempo) ở mức độ toán học thuần túy: Tính toán chi phí thời gian để ép đối thủ rơi vào thế không đủ điểm hành động cứu Vua.
10. Win Condition: Chiếu hết Vua đối phương (Vua bị chiếu nhưng đối thủ cần quá nhiều điểm thời gian để thoát ra trước khi bạn tung đòn kết liễu).
11. Unique Selling Point: Phá vỡ quy tắc "1 nước đi mỗi lượt" bất di bất dịch của cờ vua hàng nghìn năm qua bằng hệ thống Time Track cực kỳ mượt mà.
12. Potential Exploits: Liên hoàn các nước Tốt giá rẻ để câu giờ. Khắc phục: Chi phí của cùng một loại quân tăng thêm +1 nếu dùng liên tiếp trong cùng một chuỗi lượt.
13. Prototype Difficulty: Cực dễ (1/10). Chỉ cần bàn cờ + 1 thước kẻ đánh số từ 1 đến 20 và 2 viên sỏi đếm thời gian.
### Concept 15: THE HERETIC'S GAMBIT (Ván Cược Kẻ Dị Giáo)

1. Tên game: The Heretic's Gambit
2. One-line Pitch: Lấy cảm hứng trực tiếp từ King of the Bridge và One Outs, mỗi người chơi bí mật soạn một "Điều Luật Cấm" cho riêng mình đầu ván—nếu lừa được đối thủ vi phạm điều luật bí mật của bạn, bạn được thưởng tài nguyên khổng lồ.
3. Core Fantasy: Hai kẻ lập dị đấu cờ trong một căn hầm bí mật, vừa phải giải mã bộ luật ngầm của kẻ địch qua từng phản ứng, vừa gài bẫy để địch tự bước vào vùng cấm.
4. Core Gameplay: Đầu ván, mỗi người draft bí mật 2 Thẻ Điều Luật Cấm (Taboo Cards) đặt úp trước mặt (ví dụ: Cấm đối thủ đi quân Mã vào hàng ngang số 4, Cấm đối thủ ăn quân bằng quân Xe). Bàn cờ 6x6 vận hành theo luật cờ vua cơ bản nhưng có thêm các điều luật bí mật này.
5. Board Design: Bàn 6x6 đánh số tọa độ rõ ràng để tham chiếu các điều luật.
6. Units / Pieces: Bộ quân cờ tinh gọn (1 Vua, 1 Hậu, 1 Xe, 2 Tượng, 2 Mã, 4 Tốt).
7. Main Mechanics:
  - Trap & Deduction (Gài bẫy & Suy luận): Khi đối thủ vô tình thực hiện một nước đi vi phạm Thẻ Điều Luật Cấm của bạn, bạn có quyền lật thẻ đó lên và hô "Phạm Luật!"—nước đi đó bị hủy bỏ, quân vi phạm bị giam cầm 2 lượt và bạn nhận được 1 Thẻ Quyền Năng.
  - Accusation (Tố cáo ngược): Nếu đối thủ đoán ra được Điều Luật Cấm của bạn trước khi mắc bẫy và tuyên bố chính xác nó, thẻ luật của bạn bị vô hiệu hóa vĩnh viễn và đối thủ được thưởng lượt đi kép.
8. Randomness: Chọn 2 trong 5 Thẻ Điều Luật Cấm ngẫu nhiên đầu ván.
9. Strategic Depth: Tâm lý chiến hai chiều: Bạn cố tình mở một đường tấn công cực ngon ăn dẫn thẳng vào ô cấm của mình để dụ địch; nhưng nếu lộ liễu quá, địch sẽ nhận ra ngay cái bẫy và đọc vị được điều luật của bạn.
10. Win Condition: Chiếu hết Vua đối phương, hoặc bắt đối phương vi phạm Điều Luật Cấm 3 lần.
11. Unique Selling Point: Tái hiện trọn vẹn cảm giác "dò mìn tâm lý" và "đọc vị quy tắc ngầm" của King of the Bridge và Liar Game trong một thể thức 1v1 cân bằng tuyệt đối.
12. Potential Exploits: Quá nhiều thẻ luật khiến việc đoán mò trở nên vô vọng. Giải pháp: Công khai Nhóm Luật (ví dụ: mặt sau thẻ ghi màu Đỏ = Luật liên quan đến Vị trí, màu Xanh = Luật liên quan đến Loại quân) để người chơi có cơ sở suy luận logic.
13. Prototype Difficulty: Cực dễ (1/10). Chỉ cần bàn cờ + 20 tấm thẻ giấy ghi các điều luật cấm.
## GIAI ĐOẠN 4: PHÂN TÍCH, CHẤM ĐIỂM & PHẢN BIỆN THẲNG THẮN

### 4.1. Bảng chấm điểm tổng hợp (Thang điểm 10)


| # | Tên Concept | Độc đáo (Orig) | Chiều sâu (Depth) | Chơi lại (Replay) | Tương tác (Inter) | Tâm lý (Psych) | Dễ hiểu (Access) | Cân bằng (Bal) | Khả thi (Feas) | Thương mại (Comm) | TỔNG (/90) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Sovereign's Ante | 9.0 | 9.0 | 9.5 | 9.5 | 10.0 | 8.0 | 8.0 | 9.0 | 9.5 | 81.5 |
| 3 | Veiled Court | 8.5 | 8.5 | 8.0 | 10.0 | 10.0 | 9.0 | 8.5 | 9.5 | 8.5 | 80.5 |
| 15 | The Heretic's Gambit | 9.0 | 8.0 | 8.5 | 9.0 | 9.5 | 8.5 | 7.5 | 9.5 | 8.5 | 78.0 |
| 2 | Samsara Shogi | 9.0 | 9.5 | 10.0 | 8.0 | 7.0 | 7.5 | 7.5 | 8.5 | 9.5 | 76.5 |
| 14 | Oracle's Pendulum | 8.5 | 9.0 | 8.0 | 9.0 | 7.5 | 8.5 | 8.5 | 9.5 | 8.0 | 76.5 |
| 9 | Parasite Crown | 9.0 | 8.0 | 8.0 | 9.0 | 8.0 | 8.5 | 6.5 | 9.0 | 8.0 | 74.0 |
| 4 | Babel's Edict | 9.0 | 8.5 | 9.0 | 8.5 | 8.0 | 7.0 | 6.5 | 8.5 | 8.0 | 73.0 |
| 5 | Mancala Siege | 9.5 | 9.0 | 7.5 | 8.5 | 6.5 | 6.5 | 8.5 | 8.5 | 7.0 | 71.5 |
| 12 | Glass Syndicate | 8.5 | 8.0 | 8.0 | 9.5 | 9.5 | 7.5 | 6.0 | 7.5 | 7.0 | 71.5 |
| 11 | Terra-Fracture | 8.0 | 8.5 | 8.5 | 8.5 | 7.0 | 7.5 | 7.5 | 8.0 | 7.5 | 71.0 |
| 13 | Echoes of the Void | 8.5 | 8.5 | 8.0 | 8.0 | 9.0 | 7.0 | 8.0 | 6.5 | 7.5 | 71.0 |
| 6 | Chrono-Tether | 8.5 | 9.0 | 8.0 | 8.5 | 8.0 | 6.0 | 7.5 | 7.5 | 7.5 | 70.5 |
| 7 | Mahjong Dynasty | 9.0 | 8.5 | 8.5 | 8.0 | 8.0 | 5.5 | 7.5 | 8.0 | 7.5 | 70.5 |
| 8 | Alchemist's Grid | 8.0 | 8.5 | 9.5 | 7.5 | 6.0 | 7.0 | 7.0 | 7.5 | 8.5 | 69.5 |
| 10 | Dicewright's Throne | 9.0 | 8.5 | 8.5 | 8.0 | 6.5 | 6.0 | 7.5 | 7.0 | 7.5 | 68.5 |

### 4.2. Phân loại chiến lược & Phản biện thẳng thắn

1. Những concept có tiềm năng nhất (Top Tier đáng đầu tư nhất):
  - #1 Sovereign's Ante (81.5/90): Hội tụ đủ 4 trụ cột bạn mong muốn: nền tảng bàn cờ chiến thuật, hệ số nhân combo kiểu Balatro, biến hóa bài/relic của Roguelike, và sự nghẹt thở của việc đặt cược mạng sống kiểu Kaiji.
  - #3 Veiled Court (80.5/90): Tinh gọn tuyệt đối, không cồng kềnh thành phần nhưng tạo ra mức độ đấu trí tâm lý và lừa lọc ngang ngửa Liar Game và Coup.
  - #2 Samsara Shogi (76.5/90): Cỗ máy Roguelike gây nghiện nhất cho chế độ chơi đơn/PvE nhờ cảm giác tự tay lai tạo kỹ năng quân cờ kiểu Inscryption. (Lưu ý: #15 The Heretic's Gambit cũng đạt 78.0 điểm và rất hợp làm game giải trí nhanh, nhưng chiều sâu chiến thuật dài hạn kém hơn 3 cái tên trên).
2. Những concept độc đáo nhưng khó triển khai hoặc kén người chơi:
  - #10 Dicewright's Throne & #5 Mancala Siege: Cơ chế hình học không gian (lăn xúc xắc 3D hoặc tính chuỗi gieo hạt) rất thông minh nhưng rào cản tiếp cận cao (Accessibility thấp). Người chơi phổ thông dễ nản vì não phải xử lý hình học không gian trước khi cảm nhận được cái hay của chiến thuật.
  - #13 Echoes of the Void: Gần như bất khả thi để chơi mượt trên bàn giấy vật lý vì cần người thứ 3 làm trọng tài ẩn; bắt buộc phải triển khai dưới dạng Digital App.
3. Những concept dễ prototype nhất (Làm xong trong 1 buổi chiều):
  - #3 Veiled Court, #14 Oracle's Pendulum, #15 The Heretic's Gambit, và #1 Sovereign's Ante. Tất cả đều dùng được ngay bộ cờ vua có sẵn kết hợp giấy note hoặc bài tây.
4. Những concept có nguy cơ trở nên quá phức tạp (Over-complexity Risk):
  - #7 Mahjong Dynasty: Bắt người chơi vừa giải bài toán bàn cờ 7x7 vừa tính xác suất 7–14 quân gạch Mạt chược sẽ đẩy thời gian suy nghĩ mỗi lượt lên quá cao.
  - #4 Babel's Edict: Khi 4 điều luật cùng thay đổi quy tắc di chuyển và điều kiện ăn quân, người chơi sẽ tốn quá nhiều năng lượng chỉ để kiểm tra xem nước đi của mình có hợp lệ hay không (Rule-checking fatigue).
5. Những concept có thể phát triển thành sản phẩm dài hạn (Live-Service / DLC / Franchise):
  - #1 Sovereign's Ante và #2 Samsara Shogi: Cả hai đều có cấu trúc mô-đun hoàn hảo để mở rộng nội dung vô tận (thêm Bộ bài mới, Vua/Tướng mới, Ấn ký mới, Boss mới) giống cách Balatro, Slay the Spire hay Inscryption vận hành.
## GIAI ĐOẠN 5: PHÁT TRIỂN CHUYÊN SÂU 3 CONCEPT XUẤT SẮC NHẤT

Ba concept được chọn đại diện cho 3 đỉnh cao khác nhau:

1. SOVEREIGN'S ANTE (Đỉnh cao kết hợp: Chess + Balatro Combos + Kaiji Gambling).
2. SAMSARA SHOGI (Đỉnh cao tiến hóa: Chess/Shogi + Inscryption Grafting + Roguelike).
3. VEILED COURT (Đỉnh cao tâm lý thuần túy: Chess + Coup/Liar Game Bluffing).
### CONCEPT 1: SOVEREIGN'S ANTE (Vương Quyền Đặt Cược)

#### A. Game Identity

- Tầm nhìn thiết kế: Biến mỗi nước đi trên bàn cờ thành một ván đấu trí đặt cược sinh tử, nơi kỹ năng tính toán thế trận của cờ vua hòa quyện với sự bùng nổ combo của Balatro và tâm lý bluffing của Kaiji.
- Thể loại: Tactical Chess-Battler / Roguelike Deckbuilder / Psychological Betting Game.
- Trải nghiệm người chơi: Hồi hộp khi tố cao với một thế cờ đang giăng bẫy; vỡ òa khi kết hợp 2 lá bài và 2 Relic để biến một con Tốt tầm thường thành đòn chiếu gây 64 sát thương kết liễu Vua địch.
- Đối tượng người chơi: Fan của Balatro, Inscryption, Shotgun King, người chơi cờ vua muốn tìm làn gió mới, và khán giả yêu thích các bộ truyện đấu trí (Kaiji, Liar Game, Kakegurui).
- Điểm khác biệt cốt lõi: Trong cờ vua truyền thống, chiếu hết là kết thúc nhị phân (0 hoặc 1). Ở đây, Vua có Sinh Lực (HP) và Chip Cược. Bạn thắng bằng cách dàn trận để tung ra những cú "Chiếu Tướng Cộng Hưởng" (Combo Check) có hệ số nhân sát thương khổng lồ, đồng thời dùng chính HP của Vua làm tiền cược trên bàn đàm phán.
#### B. Gameplay System

- Cấu trúc bàn chơi:
  - Lưới 6x6 (36 ô, cột A–F, hàng 1–6) giúp giao tranh nổ ra ngay từ lượt 2.
  - Hàng 1 và Hàng 6 là Vùng Hoàng Gia của hai phe.
  - 4 ô trung tâm (C3, D3, C4, D4) là Vùng Tế Đàn (High-Stakes Zone): Quân đứng ở đây nhận +1 Hệ số nhân (Mult) khi tham gia combo chiếu.
- Các loại quân / đơn vị:
  - Vua (Sovereign): Khởi đầu với 30 HP (vừa là máu, vừa là vốn đặt cược). Di chuyển 1 ô mọi hướng. Không thể bị ăn trực tiếp—chỉ nhận sát thương khi bị Chiếu (Check) cuối pha hành động.
  - Hộ Vệ (Warden - 1 quân): Di chuyển như Tượng hoặc Mã (tùy thẻ bài kích hoạt).
  - Kỵ Binh (Lancer - 2 quân): Di chuyển như Xe (tối đa 3 ô).
  - Tốt (Pawn - 3 quân): Đi thẳng 1 ô, ăn chéo 1 ô. Khi chạm hàng cuối địch, thăng cấp thành Hộ Vệ và hồi +5 HP cho Vua.
- Hệ thống hành động & Thứ tự lượt chơi:
  - Mỗi vòng đấu (Round) gồm 4 pha:
1. Pha Rút Bài (Draw): Cả hai rút lên đủ 4 lá bài từ bộ bài Lệnh Điều Quân (Command Deck) (20 lá).
2. Pha Đặt Cược (The Ante - Tâm lý chiến): Bắt đầu từ người đi trước, hai bên đặt cược từ 1 đến 5 HP của Vua vào Bể Cược (The Pot) ở cạnh bàn. Người chơi có 3 lựa chọn: Theo cược (Call), Tố thêm (Raise), hoặc Bỏ bài (Fold - bảo toàn HP đang có, chỉ mất phần đã cược trước đó, nhưng mất quyền tấn công trong lượt này).
3. Pha Hành Động (Action): Người thắng cược (hoặc cả hai lần lượt nếu Call) đánh tối đa 2 lá bài để di chuyển quân và kích hoạt hiệu ứng.
4. Pha Tính Sát Thương Chiếu (Combo Resolution): Nếu cuối pha hành động, Vua đối phương đang nằm trong tầm chiếu của một hoặc nhiều quân cờ của bạn, đòn Chiếu Cộng Hưởng kích hoạt:

   `Sát thương = (Điểm Cơ Bản của Quân Chiếu + Toàn bộ HP trong Bể Cược) × Hệ Số Nhân (Mult)`

- Hệ thống thẻ bài & Relic (Vương Ấn):
  - Thẻ Lệnh Điều Quân: Chia làm 3 nhóm: Thẻ Di Chuyển (ví dụ: Bước Nhảy Bóng Tối - cho phép Tốt nhảy qua 1 quân), Thẻ Chiến Thuật (ví dụ: Hoán Đổi Vị Trí - đổi chỗ 2 quân đồng minh), và Thẻ Tâm Lý (ví dụ: Lá Bài Úp - đặt úp 1 thẻ; nếu đối thủ Tố thêm, lật thẻ để nhân đôi sát thương).
  - Vương Ấn (Relics - tối đa 4 ô): Tạo ra các quy tắc cộng điểm kiểu Balatro. Ví dụ: Ấn Ký Gọng Kìm (×2 Mult nếu chiếu Vua bằng 2 quân cùng lúc); Ấn Ký Kẻ Liều Lĩnh (×2 Mult nếu HP Vua bạn dưới 10).
- Điều kiện thắng và thua:
  - Đưa HP của Vua đối phương về 0 (hoặc âm).
  - Nếu một người hết HP để theo cược bắt buộc (1 HP tối thiểu mỗi vòng), người đó thua vì "Phá sản vương quyền".
#### C. Một trận đấu mẫu (Tình huống thực tế giữa Người chơi A và Người chơi B)

- Bối cảnh (Lượt 4):
  - Người chơi A: Vua ở D1 còn 18 HP. Sở hữu Relic Ấn Ký Gọng Kìm (×2 Mult nếu chiếu Vua bằng 2 quân cùng lúc). Trên bàn có 1 Kỵ Binh ở C4 (Vùng Tế Đàn) và 1 Tốt ở E5. Trên tay cầm lá "Hoán Đổi Vị Trí" và "Đột Kích Chéo".
  - Người chơi B: Vua ở D6 còn 22 HP. Sở hữu Relic Giáp Phản Đòn (Giảm 4 sát thương nhận vào nếu B thắng pha Đặt Cược). Trên bàn có 1 Hộ Vệ đang nhắm thẳng đường chéo vào Vua của A ở D1.
- Diễn biến từng bước:
1. Pha Đặt Cược: A nhìn thấy thế cờ có thể dùng "Hoán Đổi Vị Trí" để đưa Kỵ Binh và Tốt cùng chiếu Vua B, kích hoạt Ấn Ký Gọng Kìm. Nhưng A giả vờ chau mày nhìn con Hộ Vệ của B đang dọa Vua mình, sau đó chỉ đặt cược nhẹ 2 HP (tỏ vẻ yếu thế, sợ bị B chiếu).
2. Tâm lý phản ứng của B: B thấy Vua A đang bị Hộ Vệ của mình nhắm trúng, lại thấy A cược dè dặt 2 HP. B nghĩ A không có bài giải vây nên quyết định Tố mạnh lên 5 HP để ép A phải bỏ bài (Fold) hoặc ăn trọn 5 HP cược nếu B chiếu được A.
3. Pha Lật Ngửa & Bẻ Kèo của A: A chọn Call (Theo đủ 5 HP)—đẩy tổng Bể Cược lên 10 HP. B bắt đầu nhận ra mình vừa tự tay bơm thêm 5 HP sát thương vào cái bẫy của A.
4. Pha Hành Động:
    - A chơi lá "Hoán Đổi Vị Trí": Đổi chỗ Vua của mình (D1) với con Tốt ở E5—vừa né được đường chiếu của Hộ Vệ B, vừa đẩy con Tốt áp sát Vua B ở D6.

    - A chơi tiếp lá "Đột Kích Chéo": Cho Kỵ Binh từ C4 trượt chéo lên D5 (tạo thành gọng kìm cùng con Tốt ở E5 cùng chiếu thẳng vào Vua B ở D6).

5. Pha Tính Sát Thương Chiếu:
    - Điểm cơ bản của Kỵ Binh (4) + Tốt (2) + Bể Cược (10) = 16 Điểm.

    - Hệ số nhân (Mult): ×1 (gốc) +1 (Kỵ Binh xuất phát từ Vùng Tế Đàn) ×2 (Ấn Ký Gọng Kìm) = ×4 Mult.

    - Tổng sát thương: 16×4=64 sát thương—thổi bay toàn bộ 22 HP của B trong một pha lật kèo ngoạn mục.

#### D. Game Balance (Cân bằng hệ thống)

- Chống chiến thuật All-in sớm: Giới hạn mức cược tối đa (Max Bet) tăng dần theo từng vòng: Vòng 1–2 tối đa 3 HP, Vòng 3–4 tối đa 5 HP, từ Vòng 5 trở đi mới được All-in (No Limit). Điều này đảm bảo ván đấu luôn có giai đoạn dàn trận chiến thuật trước khi bùng nổ.
- Hạn chế Snowball: Người bị mất máu sau một cú chiếu sẽ nhận được 1 Xu Bù Đắp (Underdog Token) cho phép rút thêm 1 lá bài hoặc miễn phí 1 lần đặt cược ở vòng sau.
- Kiểm soát RNG: Bộ bài chỉ có 20 lá và người chơi có quyền loại bỏ (Burn) 1 lá bài trên tay mỗi vòng để đổi lấy +1 HP, giúp người chơi luôn chủ động lọc bỏ bài rác và xây dựng đúng combo mình tính toán.
#### E. Replayability (Khả năng chơi lại)

- 6 Vị Vua (Sovereigns) với luật chơi riêng: Ví dụ: Vua Tham Lam (Bể cược luôn được cộng thêm 3 HP từ ngân hàng mỗi vòng), Vua Bóng Đêm (Được phép đặt úp 1 quân cờ trên bàn).
- Chiến dịch Roguelike 8 Ải (PvE): Đối đầu với các Boss mang luật tâm lý kiểu Kaiji (ví dụ: Tên Chủ Nợ luôn nhìn thấy 1 lá bài trên tay bạn; Nữ Hoàng Gương sao chép mọi Relic bạn đang sở hữu).
- Chế độ PvP Ranked & Draft: Hai người chơi draft chung từ một bể 12 Relic và 30 lá bài trước khi vào trận để triệt tiêu lợi thế "bộ bài mạnh hơn".
### CONCEPT 2: SAMSARA SHOGI (Luân Hồi Cấy Ghép)

#### A. Game Identity

- Tầm nhìn thiết kế: Kết hợp chiều sâu chiến thuật không bao giờ cạn tài nguyên của Shogi với cơ chế ghép ấn ký (Sigil Grafting) của Inscryption, biến mỗi ván cờ thành một cuộc tiến hóa sinh học trên bàn cờ.
- Thể loại: Roguelike Tactical Board Game / Unit-Evolution Strategy.
- Trải nghiệm người chơi: Cảm giác phấn khích của một nhà khoa học điên khi tự tay ghép năng lực của 3 quân cờ khác nhau vào một đơn vị duy nhất, tạo ra những chiến thuật dị biệt mà nhà phát triển cũng không lường hết.
- Đối tượng người chơi: Game thủ yêu thích Inscryption, Slay the Spire, Into the Breach, Fire Emblem và những người đam mê thể loại xây dựng đội hình (Build-crafting).
- Điểm khác biệt cốt lõi: Trong cờ vua, quân cờ bị ăn là biến mất mãi mãi. Trong Samsara Shogi, quân cờ bị ăn chính là nguyên liệu sống—bạn có thể thả nó xuống bàn để tăng quân số, hoặc hiến tế nó trên Đàn Tế để cấy ghép kỹ năng của nó sang quân cờ chủ lực của mình.
#### B. Gameplay System

- Cấu trúc bàn chơi:
  - Bàn cờ 6x7 (42 ô, cột A–F, hàng 1–7).
  - 2 hàng cuối mỗi bên là Vùng Thăng Hoa (Ascension Zone).
  - 2 ô trung tâm (C4, D4) là Đàn Tế Luân Hồi (Samsara Altars).
- Các loại quân / đơn vị:
  - Mỗi phe khởi đầu với 1 Lãnh Chúa (Vua) và 7 quân cơ bản (3 Tốt, 2 Giáo Binh, 1 Kỵ Sĩ, 1 Cung Thủ).
  - Mỗi quân cờ có 3 Khe Ấn Ký (Sigil Slots) trên thân quân cờ (hiển thị bằng các biểu tượng trực quan).
- Hệ thống hành động & Thứ tự lượt chơi:
  - Lượt luân phiên. Mỗi lượt người chơi thực hiện 1 Hành Động Chính (Di chuyển/Ăn quân, hoặc Thả một quân đã bắt được từ tay xuống ô trống) + 1 Hành Động Nghi Thức (Nếu có quân đứng trên Đàn Tế, có thể hiến tế 1 quân trên tay để ghép Ấn Ký của nó vào quân trên Đàn Tế).
- Hệ thống Ấn Ký (Sigils) & Tiến hóa:
  - Có hơn 40 loại Ấn Ký chia làm 3 hệ:
    - Hệ Di Chuyển: Tốc Biến (Dịch chuyển qua 1 ô vật cản), Đột Kích (Đi thêm 1 bước nếu vừa ăn quân), Lùi Bước (Được phép đi giật lùi).

    - Hệ Chiến Đấu: Đánh Lan (Tiêu diệt luôn quân địch đứng bên trái và phải mục tiêu), Đẩy Lùi (Húc địch văng lùi 1 ô thay vì ăn; nếu địch va vào tường hoặc quân khác thì cả hai cùng chết), Bắn Tỉa (Ăn quân cách 2 ô mà không cần di chuyển tới ô đó).

    - Hệ Tâm Linh: Tái Sinh (Khi bị ăn, quay trở lại ngay hàng xuất phát của chủ nhân thay vì rơi vào tay địch), Ký Sinh (Nếu bị ăn, làm tê liệt quân vừa ăn mình trong 1 lượt).

- Điều kiện thắng và thua:
  - Chiếu hết (Checkmate) Lãnh Chúa của đối phương.
#### C. Một trận đấu mẫu (Tình huống thực tế giữa Người chơi A và Người chơi B)

- Bối cảnh (Giữa trận):
  - Người chơi A đã nuôi một con Tốt đứng trên Đàn Tế (C4) và cấy ghép cho nó Ấn Ký Đánh Lan (từ một quân Kiếm Sĩ địch bị bắt) và Ấn Ký Đột Kích (đi tiếp sau khi ăn quân).
  - Người chơi B đang có một hàng phòng ngự dày đặc bảo vệ Lãnh Chúa ở D7, gồm 1 Giáo Binh ở C6, 1 Hộ Vệ ở D6 và 1 Cung Thủ ở E6. B vừa bắt được 1 quân Tốt của A và giữ trong tay.
- Diễn biến từng bước:
1. Lượt của B: B nhận thấy con Tốt biến dị của A ở C4 quá nguy hiểm nên thả quân Tốt vừa bắt được xuống ô C5 để chặn đường tiến của con Tốt biến dị, đồng thời dùng Cung Thủ ở E6 nhắm bắn vào C4 ở lượt sau.
2. Tính toán của A: Nếu A không làm gì, con Tốt chủ lực ở C4 sẽ bị Cung Thủ bắn hạ. Nhìn vào hàng rào 3 quân của B ở hàng ngang số 6 (C6 - D6 - E6), A phát hiện ra một chuỗi combo hoàn hảo.
3. Nước đi bùng nổ của A:
    - A dùng con Tốt biến dị ở C4 ăn quân Tốt chặn đường của B ở C5.

    - Nhờ Ấn Ký Đột Kích, con Tốt của A ngay lập tức nhận thêm 1 bước di chuyển miễn phí. A lao thẳng lên ăn quân Hộ Vệ ở D6 (ngay trước mặt Lãnh Chúa của B).

    - Ngay khoảnh khắc chạm D6, Ấn Ký Đánh Lan kích hoạt—quét sạch cả Giáo Binh ở C6 lẫn Cung Thủ ở E6 cùng một lúc.

    - Con Tốt của A đứng sừng sững tại D6, không còn bất kỳ quân bảo vệ nào xung quanh, chiếu thẳng vào Lãnh Chúa của B ở D7 trong thế chiếu hết không thể đỡ.

#### D. Game Balance (Cân bằng hệ thống)

- Chống "Siêu Quân Bất Tử": Khi một quân cờ sở hữu từ 2 Ấn Ký trở lên, nó mang trạng thái Bất Ổn Linh Hồn (Unstable)—mỗi lần kích hoạt combo Ấn Ký, nó tích tụ 1 điểm Quá Tải; chạm mốc 3 điểm Quá Tải, quân cờ tự phát nổ và trở về dạng Tốt nguyên bản.
- Chống thế trận bế tắc (Stalemate): Nhờ luật thả quân của Shogi, tổng số quân trên bàn cờ và trên tay hai người luôn được bảo toàn—ván đấu luôn tăng tốc về cuối thay vì cạn quân dẫn đến hòa cờ như Chess.
- Cân bằng đi trước/đi sau: Người đi sau được tặng sẵn 1 Linh Hồn Trung Lập trên tay ngay từ lượt 1 để có thể thả quân hoặc cấy ghép sớm hơn đối thủ 1 nhịp.
#### E. Replayability (Khả năng chơi lại)

- 5 Gia Tộc Khởi Đầu: Gia Tộc Cơ Giới (chuyên đẩy lùi và bẫy), Gia Tộc Huyết Tế (hy sinh quân mình để nhân đôi Ấn Ký), Gia Tộc Bóng Ma (chuyên dịch chuyển tức thời).
- Chế độ Đột Biến Bản Đồ (Roguelike Acts): Các bàn cờ có địa hình đặc biệt như Đầm Lầy Độc (quân đứng lâu 2 lượt bị mất Ấn Ký) hoặc Lò Rèn Cổ Đại (nhân đôi hiệu quả Ấn Ký đầu tiên).
- Thử Thách Giải Đố Hàng Ngày (Daily Puzzle): Cho sẵn một bàn cờ đang trong thế hiểm nghèo và một vài quân nguyên liệu trong tay, thách thức người chơi tìm ra chuỗi cấy ghép + di chuyển để chiếu hết trong đúng 1 lượt.
### CONCEPT 3: VEILED COURT (Triều Đình Mặt Nạ)

#### A. Game Identity

- Tầm nhìn thiết kế: Loại bỏ hoàn toàn sự rườm rà của thẻ bài hay xúc xắc để tạo ra một trò chơi đấu trí tâm lý tinh khiết—kết hợp sự sắc bén của Chess với nghệ thuật lừa lọc, đọc vị và bắt bài của Coup và Liar Game.
- Thể loại: Psychological Abstract Strategy / Bluffing & Deduction Board Game.
- Trải nghiệm người chơi: Tim đập thình thịch khi cầm một con Tốt tầm thường nhưng di chuyển nó ngang dọc như một quân Hậu để dọa chiếu Vua đối phương, nín thở chờ xem đối thủ có dám hô "Lật Mặt!" hay không.
- Đối tượng người chơi: Người yêu thích các trò chơi suy luận tâm lý (Coup, Avalon, Poker, Skull), fan của Liar Game, và những người chơi cờ muốn thử thách khả năng "đọc người" thay vì chỉ học thuộc khai cuộc.
- Điểm khác biệt cốt lõi: Sự bất đối xứng thông tin được đặt ngay trên những quân cờ hiển hiện trước mắt. Mọi nước đi đều có thể là thật, hoặc là một cú lừa ngoạn mục—và chính nỗi sợ bị phạt khi bắt bài sai sẽ bảo vệ những kẻ nói dối táo bạo nhất.
#### B. Gameplay System

- Cấu trúc bàn chơi:
  - Bàn cờ 7x7 (49 ô, cột A–G, hàng 1–7).
  - 4 ô Thánh Đường Sự Thật (Truth Shrines) đặt đối xứng tại (C3, E3, C5, E5): Bất kỳ quân cờ nào kết thúc lượt đi trên 4 ô này bắt buộc phải lật mặt công khai danh tính thật vĩnh viễn.
- Các loại quân / đơn vị:
  - Mỗi người chơi có 10 quân cờ:
    - 1 Vua (Lộ diện): Luôn đứng ngửa mặt, đi 1 ô mọi hướng.

    - 9 Quân Đeo Mặt Nạ (Úp mặt): Gồm 1 Hậu, 2 Xe, 2 Tượng, 2 Mã, 2 Tốt. Đầu ván, mỗi người bí mật tự sắp xếp 9 quân này vào 2 hàng cuối của mình (chỉ mình biết vị trí từng quân).

  - Mỗi người sở hữu 3 Huy Hiệu Nghi Ngờ (Doubt Tokens) và 3 Điểm Danh Dự (Honor).
- Hệ thống hành động & Cơ chế Nói Dối (Bluffing):
  - Bước 1 (Tuyên bố & Di chuyển): Người chơi chọn 1 quân úp mặt, tuyên bố danh tính của nó (ví dụ: "Tôi đi Mã" hoặc "Tôi đi Xe") và di chuyển quân đó theo đúng luật của danh tính vừa tuyên bố. (Nếu quân đó đã bị lật mặt công khai từ trước, nó chỉ được đi đúng danh tính thật).
  - Bước 2 (Phản ứng của đối thủ): Đối thủ có 2 lựa chọn:
    - Chấp nhận (Pass): Tin tưởng nước đi đó (hoặc chưa muốn tốn Huy Hiệu Nghi Ngờ) và tiếp tục lượt của mình.

    - Lật Mặt! (Challenge): Bỏ ra 1 Huy Hiệu Nghi Ngờ để yêu cầu kiểm tra danh tính thật của quân vừa đi:

    - Trường hợp 1 — Người đi quân nói dối: Quân cờ vừa đi lập tức bị tiêu diệt, người nói dối mất 1 Điểm Danh Dự, và người bắt bài nhận lại Huy Hiệu Nghi Ngờ của mình.

    - Trường hợp 2 — Người đi quân nói thật: Quân đó được lật ngửa công khai (trở thành quân thật không thể chối cãi), người bắt bài mất luôn Huy Hiệu Nghi Ngờ đó và phải tự chọn 1 quân cờ của mình để tiêu diệt vì tội vu khống.

- Cơ chế "Chiếu Thật" (True Check):
  - Bạn không thể thắng bằng một cú chiếu giả. Để chiếu hết Vua đối phương, quân tung đòn kết liễu bắt buộc phải lật mặt chứng minh danh tính thật của mình (ngay cả khi đối thủ không dám hô Lật Mặt).
- Điều kiện thắng và thua:
  - Chiếu hết Vua đối phương bằng quân cờ thật.
  - Hoặc khiến đối phương mất toàn bộ 3 Điểm Danh Dự vì bị bắt quả tang nói dối 3 lần.
#### C. Một trận đấu mẫu (Tình huống thực tế giữa Người chơi A và Người chơi B)

- Bối cảnh (Giữa trận):
  - Người chơi A đã mất quân Hậu thật từ sớm, nhưng vẫn còn giữ kín vị trí của 2 Xe và 2 Tốt ẩn danh. A còn 2 Điểm Danh Dự và 2 Huy Hiệu Nghi Ngờ.
  - Người chơi B có Vua đang ở D7 (được che chắn bởi 1 quân ẩn danh X ở C6 và 1 quân ẩn danh Y ở E6). B còn 3 Huy Hiệu Nghi Ngờ và đang rất tự tin vì biết A đã mất Hậu thật.
- Diễn biến từng bước:
1. Nước đi giăng bẫy của A: Ở lượt 6, A cầm một quân ẩn danh ở góc A2, tuyên bố "Tôi đi Tượng" và kéo chéo lên D5 (nhắm thẳng vào quân X của B ở C6). B nghĩ đây chỉ là một con Tượng bình thường nên không bắt bài.
2. Lượt của B: B dùng quân Y ở E6 đi ngang sang E4, tuyên bố "Tôi đi Xe". A nghi ngờ quân Y thực chất chỉ là Tốt đang cố mở đường cho Vua, nhưng A quyết định chưa bắt bài để giữ Huy Hiệu Nghi Ngờ cho pha quyết định.
3. Cú Bluff thế kỷ của A: Đến lượt 7, A cầm chính quân cờ ở D5 (lượt trước vừa đi chéo như Tượng) và kéo thẳng dọc lên ăn quân X ở C6, tuyên bố: "Tôi đi Hậu!".
4. Đấu trí tâm lý của B: B rơi vào hoảng loạn:
    - Suy luận 1: Quân ở D5 lượt trước đi chéo (Tượng), lượt này đi thẳng (Xe) → Trên lý thuyết chỉ có Hậu mới đi được cả hai kiểu đó.

    - Suy luận 2: Nhưng A vừa mất 1 con Hậu ở lượt 4 rồi. Trừ khi A đang cầm một con Tốt và nói dối trắng trợn 2 lượt liên tiếp (lượt trước giả làm Tượng, lượt này giả làm Hậu) để lừa mình.

    - Nếu B hô "Lật Mặt!" mà A thực sự giấu con Hậu thật (tức là con bị chết ở lượt 4 mới là con Hậu giả), B sẽ mất 1 quân chủ lực và thua ngay. Ngược lại, nếu B không bắt bài, A sẽ chiếu Vua B ở lượt sau.

5. Kết cục: B quyết định không dám bắt bài vì sợ A đã giấu Hậu thật từ đầu ván. Thực tế, quân ở D5 của A chỉ là một con Tốt. Nhờ cú bluff 2 bước hoàn hảo, A đã ăn miễn phí quân Xe thật của B ở C6 mà không tốn một giọt máu nào, mở toang đường cho quân Xe thật của A từ hàng dưới lao lên chiếu hết Vua B.
#### D. Game Balance (Cân bằng hệ thống)

- Giới hạn lạm dụng Bluff: Quy tắc "Chiếu hết bắt buộc phải lật mặt quân thật" và hình phạt mất Điểm Danh Dự khi bị bắt bài đảm bảo người chơi không thể thắng chỉ bằng cách nói dối bừa bãi; nói dối chỉ là công cụ để mở đường, dọa dẫm và bảo vệ quân thật.
- Cân bằng Huy Hiệu Nghi Ngờ: Việc hoàn trả Huy Hiệu khi bắt bài đúng giúp khuyến khích người chơi dũng cảm bóc trần những kẻ nói dối liều lĩnh, ngăn chặn tình trạng cả hai cùng nói dối vô tội vạ.
- 4 Ô Thánh Đường Sự Thật: Đóng vai trò kiểm soát không gian trung tâm—muốn chiếm giữ vị trí đẹp nhất bàn cờ thì phải chấp nhận lộ diện danh tính thật.
#### E. Replayability (Khả năng chơi lại)

- Bố trí đội hình tự do (Pre-game Setup Mindgame): Chỉ riêng việc sắp xếp 9 quân ẩn danh ở đầu ván đã tạo ra hàng trăm kịch bản tâm lý khác nhau (ví dụ: xếp Tốt ở hàng sau cùng giả làm Tướng, hoặc đẩy Hậu thật lên hàng đầu giả làm Tốt thí mạng).
- Chế độ "Hoàng Gia Biến Dị" (Draft Roles): Thay thế bộ quân chuẩn bằng các vai trò đặc biệt kiểu Avalon/Coup (ví dụ: Thích Khách - đi như Mã nhưng ăn quân không bị lật mặt ngay cả khi vào Thánh Đường; Gián Điệp - được quyền xem lén 1 quân của đối thủ khi đứng cạnh).
- Giải đấu Best-of-5 (Match Play): Khi đấu nhiều ván liên tiếp với cùng một đối thủ, yếu tố tâm lý tầng 2, tầng 3 bùng nổ: "Ván trước tôi đã nói dối ở nước đi này, ván này anh sẽ nghĩ tôi nói thật hay tiếp tục nói dối?".
## GIAI ĐOẠN 6: ĐỊNH HƯỚNG PHÁT TRIỂN SẢN PHẨM & KẾ HOẠCH MVP

### 6.1. Đề xuất lựa chọn Concept Số 1 để khởi động: SOVEREIGN'S ANTE

Tại sao chọn Sovereign's Ante làm sản phẩm chủ lực? Trong cả 15 concept, Sovereign's Ante là sản phẩm duy nhất giải quyết trọn vẹn cả hai bài toán thương mại lẫn sáng tạo: Tính gây nghiện đơn lẻ (Single-player Roguelike) để dễ phát hành trên Steam/Mobile mà không phụ thuộc vào lượng người chơi online ban đầu, và Tính đấu trí căng thẳng (PvP Mind-game) để tạo cộng đồng thi đấu và nội dung lan truyền tự nhiên trên YouTube/Twitch.

#### Phân tích nền tảng & Chế độ chơi tối ưu

1. Nền tảng khởi đầu — PC (Steam) trước, Mobile (iOS/Android) sau:
  - Các game chiến thuật/deckbuilder độc đáo (Balatro, Inscryption, Shotgun King) luôn bùng nổ từ cộng đồng PC/Steam nhờ các streamer dễ quay màn hình, dễ cập nhật bản vá cân bằng nhanh và dễ port sang Mobile sau khi đã chứng minh được doanh thu.
2. Chế độ chơi cốt lõi — Single-player Roguelike Campaign làm mũi nhọn, Online PvP làm chế độ mở rộng:
  - Một tựa game indie mới ra mắt nếu chỉ có PvP sẽ gặp rủi ro chết vì thiếu người tìm trận (Dead matchmaking). Chế độ Roguelike Campaign (đấu với các Boss AI mang luật tâm lý dị biệt như Kaiji
/Inscryption) giúp người chơi có thể thưởng thức game ngay lập tức bất kỳ lúc nào. Khi cộng đồng đủ lớn, chế độ PvP Ranked sẽ là bước tiến tiếp theo.

### 6.2. Phạm vi MVP (Minimum Viable Product) & Lộ trình kiểm chứng

Mục tiêu của MVP không phải là đồ họa đẹp hay nhiều nội dung, mà là chứng minh Core Loop (Cờ vua 6x6 + Đặt cược HP + Nhân sát thương Chiếu) thực sự gây nghiện.

#### 1. Các tính năng BẮT BUỘC phải có trong MVP (Must-Have)

- Bàn cờ 6x6 với 4 ô Vùng Tế Đàn ở trung tâm.
- 4 loại quân cơ bản (Vua 30 HP, Hộ Vệ, Kỵ Binh, Tốt).
- Hệ thống Đặt Cược HP (Ante / Call / Raise / Fold) với giới hạn cược tăng dần theo vòng.
- Bộ bài cơ bản 16 lá Lệnh Điều Quân (tập trung vào di chuyển, hoán đổi và đánh lừa).
- 8 Relic (Vương Ấn) đầu tiên có công thức nhân sát thương (Mult) rõ ràng để kiểm tra cảm giác tạo combo.
- 1 đối thủ AI cơ bản (hoặc chế độ chơi 2 người tại chỗ - Hotseat) để playtest liên tục.
#### 2. Những tính năng CHƯA NÊN phát triển ở giai đoạn này (Cut Scope)

- Hệ thống tài khoản, cửa hàng trang phục, bảng xếp hạng online.
- Hiệu ứng âm thanh, hoạt ảnh 3D phức tạp, cốt truyện dài dòng.
- Quá nhiều phe phái hoặc hơn 30 lá bài (gây loãng quá trình kiểm tra cân bằng).
#### 3. Cách tạo Prototype đơn giản nhất trong 48 giờ

- Ngày 1 (Paper Prototype - Bản giấy):
  - Vẽ lưới 6x6 lên giấy A4, tô đậm 4 ô trung tâm làm Vùng Tế Đàn.
  - Lấy quân cờ vua thật (1 Vua, 1 Tượng, 2 Xe, 3 Tốt mỗi bên).
  - Dùng 30 đồng xu (hoặc chip poker/hạt đậu) cho mỗi người để làm HP của Vua—khi đặt cược thì đẩy đồng xu vào giữa bàn.
  - Viết tay 16 lá bài lên các tấm thẻ trắng (flashcard) và 8 Relic lên giấy note dán ở cạnh bàn.
- Ngày 2 (Digital Prototype siêu tốc):
  - Đưa bộ thẻ và bàn cờ này lên Tabletop Simulator (hoặc viết một bản web 2D đơn giản bằng HTML/JS) để chơi thử qua Discord với 5–10 người bạn có gu chơi board game/card game.
#### 4. Quy trình kiểm chứng "Game có thực sự vui không?" & Chỉ số Playtest

Khi tổ chức 10–15 trận playtest đầu tiên, hãy quan sát và đo lường 4 chỉ số cốt lõi sau:


| Chỉ số / Câu hỏi kiểm chứng | Dấu hiệu thành công (Pass) | Dấu hiệu thất bại & Cách sửa (Fail & Fix) |
| --- | --- | --- |
| 1. Tỷ lệ kích hoạt tâm lý Bluff/Fold | Người chơi có ít nhất 2–3 lần phân vân giữa Theo cược hay Bỏ bài trong một ván; có những pha tố láo thành công. | Nếu cả hai luôn Call (theo cược) mọi lúc: Cược chưa đủ đau hoặc bài trên tay quá dễ đoán → Tăng sát thương cộng thêm từ Bể Cược và thêm bài úp mặt. |
| 2. Khoảnh khắc "Aha! Combo" | Người chơi thốt lên thích thú khi ghép được Relic + Vị trí quân để tung đòn chiếu từ 20 sát thương trở lên. | Nếu toàn bộ ván đấu chỉ là đánh rỉa 3–4 HP mỗi lượt: Hệ số nhân (Mult) của Relic quá yếu → Tăng mạnh hiệu quả của Relic khi thỏa mãn điều kiện khó. |
| 3. Thời gian suy nghĩ mỗi lượt (AP) | Trung bình 20 – 45 giây/lượt; một ván trọn vẹn kéo dài 10 – 15 phút. | Nếu mỗi lượt mất trên 2 phút suy nghĩ: Quá nhiều chữ trên thẻ bài hoặc bàn cờ quá rộng → Rút gọn mô tả bài xuống tối đa 1 dòng, giảm số bài trên tay từ 4 xuống 3. |
| 4. Chỉ số "Chơi thêm ván nữa" (Rematch Rate) | Sau khi kết thúc ván 1, người chơi thử chủ động đòi "Cho chơi lại ván nữa để thử kiểu build khác!" ngay lập tức. | Nếu người thua cảm thấy thua vì xui rủi bài xấu: Thêm cơ chế "Đổi bài đầu lượt" (Mulligan) và tăng khả năng lọc bài rác. |

Nếu bạn muốn đào sâu tiếp vào bộ 20 lá bài + 12 Relic khởi đầu hoàn chỉnh (kèm thông số chi tiết) cho Sovereign's Ante, hoặc muốn xây dựng luật chơi chi tiết dạng Rulebook để đem đi in test ngay, hãy cho tôi biết hướng bạn muốn triển khai tiếp theo.


---

## Turn 2 — User

có


### Assistant Response

## PHẦN 1: OFFICIAL PRINT-AND-PLAY RULEBOOK — SOVEREIGN'S ANTE

Tài liệu dưới đây được thiết kế chuẩn hóa để bạn có thể in ra, dùng kèm một bộ cờ vua thông thường + 60 đồng xu (chip) và bắt đầu chơi thử nghiệm (playtest) ngay lập tức.

### 1. Thành phần bộ game (Components)

- Bàn cờ 6x6 (36 ô): Đánh tọa độ cột A–F và hàng 1–6. Tô đậm 4 ô trung tâm (C3, D3, C4, D4) làm Vùng Tế Đàn (Altar Zone).
- Quân cờ mỗi phe (7 quân):
  - 1 Vua (Sovereign)
  - 1 Hộ Vệ (Warden) (dùng quân Tượng hoặc Mã)
  - 2 Kỵ Binh (Lancer) (dùng quân Xe)
  - 3 Tốt (Pawn)
- 60 Chip Sinh Lực (HP Chips): Mỗi người giữ 30 Chip trước mặt (vừa là máu của Vua, vừa là vốn đặt cược). Khu vực trống cạnh bàn cờ gọi là Bể Cược (The Pot).
- Bộ bài Lệnh Điều Quân (Command Deck): 20 lá (mỗi người dùng 1 bộ 20 lá giống nhau để đảm bảo công bằng tuyệt đối).
- Bộ Vương Ấn (Relics): 12 lá (tối đa mỗi người sở hữu 4 lá).
- 1 Thẻ Quyền Tố (First Bettor Token) & Xu Bù Đắp (Underdog Tokens).
### 2. Thiết lập trận đấu (Setup)

1. Xếp quân cờ:
  - Người chơi A (Hàng 1 & 2): Vua tại D1, Hộ Vệ tại C1, 2 Kỵ Binh tại B1 & E1, 3 Tốt tại C2, D2, E2.
  - Người chơi B (Hàng 6 & 5): Vua tại D6, Hộ Vệ tại C6, 2 Kỵ Binh tại B6 & E6, 3 Tốt tại C5, D5, E5.
2. Draft Vương Ấn (Relic Draft): Xáo bộ 12 Relic và lật ngửa 5 lá ra giữa bàn. Người chơi A chọn 1 lá → Người chơi B chọn 2 lá → Người chơi A chọn 1 lá (mỗi bên khởi đầu với 2 Relic; 1 lá dư bỏ ra ngoài).
3. Chuẩn bị bài & Chip: Mỗi bên nhận 30 Chip HP, xáo kỹ bộ 20 lá Lệnh Điều Quân và đặt úp bên phải. Tung đồng xu để quyết định ai cầm Thẻ Quyền Tố ở Vòng 1 (thẻ này sẽ luân phiên đổi chủ sau mỗi vòng).
### 3. Quy tắc di chuyển & Tương tác quân cờ

Trong Sovereign's Ante, quân cờ không tự di chuyển miễn phí. Trong lượt hành động của mình, bạn có 2 Điểm Năng Lượng (AP):

- Chơi 1 Thẻ Lệnh Điều Quân: Tốn số AP ghi trên thẻ (thường là 1 AP; thẻ Nhanh tốn 0 AP) để di chuyển quân theo chỉ dẫn và kích hoạt hiệu ứng.
- Hành Quân Cơ Bản (1 AP): Nếu không muốn đánh bài, bạn có thể trả 1 AP để di chuyển 1 quân bất kỳ theo luật chuẩn bên dưới (không có hiệu ứng phụ).
Luật di chuyển chuẩn của 4 loại quân:

- Vua (Sovereign): Đi 1 ô mọi hướng. Bất khả xâm phạm: Không quân nào được phép ăn trực tiếp Vua. Vua chỉ mất HP thông qua Chiếu Cộng Hưởng cuối vòng hoặc sát thương trực tiếp từ thẻ bài.
- Hộ Vệ (Warden): Đi chéo tối đa 3 ô HOẶC nhảy chữ L (như Mã). Mỗi lần kích hoạt, bạn tự chọn 1 trong 2 kiểu di chuyển.
- Kỵ Binh (Lancer): Đi thẳng ngang hoặc dọc tối đa 3 ô. Không thể nhảy qua đầu quân khác (trừ khi có thẻ bài hỗ trợ).
- Tốt (Pawn): Đi thẳng về phía trước 1 ô (không ăn thẳng), ăn chéo phía trước 1 ô. Khi chạm hàng cuối sân địch (Hàng 6 với A, Hàng 1 với B), Tốt lập tức Thăng Hoa: biến thành Hộ Vệ và hồi +5 HP cho Vua.
Thưởng Chiến Công: Bất kỳ khi nào quân của bạn ăn được một quân thường của địch (Hộ Vệ, Kỵ Binh, Tốt), quân địch bị loại khỏi bàn và Vua của bạn hồi ngay +1 HP từ ngân hàng.

### 4. Cấu trúc 1 Vòng Đấu (4 Pha tuần tự)

#### Pha 1: Rút Bài & Lọc Bài (Draw & Mulligan)

1. Cả hai rút bài từ bộ bài riêng cho đến khi có đủ 4 lá trên tay (nếu hết bài rút, xáo lại chồng bài bỏ).
2. Lọc Bài (Tùy chọn): Mỗi người được phép bỏ úp tối đa 1 lá trên tay vào chồng bài bỏ để hồi ngay +1 HP cho Vua (không được rút bù lá mới).
#### Pha 2: Đặt Cược Sinh Mệnh (The Ante)

1. Kiểm tra Giới Hạn Cược (Max Bet):
  - Vòng 1 – 2: Tối đa 3 HP.
  - Vòng 3 – 4: Tối đa 5 HP.
  - Từ Vòng 5 trở đi: Không giới hạn (All-in).
2. Tiền Sàn (Ante): Cả hai bắt buộc lấy 1 HP từ Vua bỏ vào Bể Cược (The Pot).
3. Vòng Tố Cược: Người cầm Thẻ Quyền Tố đi trước, có thể Kiểm Tra (Check — 0 HP) hoặc Tố (Bet — từ 1 đến Max Bet HP). Người còn lại chọn 1 trong 3 phản ứng:
  - Theo Cược (Call): Bỏ vào Pot số HP bằng đối thủ. Cả hai bước vào Pha 3 với đầy đủ quyền tấn công.
  - Tố Thêm (Raise): Bỏ vào Pot số HP bằng đối thủ cộng thêm từ 1 đến Max Bet HP (mỗi vòng chỉ được Raise tối đa 1 lần). Người đầu tiên phải chọn Call hoặc Fold.
  - Bỏ Bài (Fold): Chịu mất toàn bộ số HP mình đã bỏ vào Pot. Người thắng cược thu hồi lại toàn bộ số HP của chính họ từ Pot về Vua, đồng thời nhận thêm +2 HP từ phần cược của kẻ thua (phần HP còn lại trong Pot bị tiêu hủy khỏi ván đấu). Hình phạt Fold: Người bỏ bài không được phép gây sát thương Chiếu trong vòng này (chỉ được di chuyển phòng thủ).
#### Pha 3: Điều Quân & Tạo Combo (Action Phase)

- Người thắng cược ở Pha 2 (hoặc người cầm Thẻ Quyền Tố nếu hai bên Call ngang nhau) thực hiện toàn bộ 2 AP của mình trước, sau đó đến lượt người còn lại thực hiện 2 AP.
- Bạn không thể kết thúc lượt khi Vua của mình đang bị chiếu nếu bạn có cách giải vây; nếu không thể hoặc cố tình không giải vây, bạn vẫn tiếp tục sang Pha 4 và hứng trọn đòn chiếu.
#### Pha 4: Kết Toán Chiếu Cộng Hưởng (Check Resolution)

1. Kiểm tra tầm chiếu: Nếu Vua của đối phương đang nằm trong tầm tấn công hợp lệ của ít nhất 1 quân cờ của bạn, đòn Chiếu Cộng Hưởng kích hoạt. (Nếu cả hai Vua cùng bị chiếu, sát thương tính đồng thời).
2. Công thức tính sát thương:
  `Sát Thương = (∑ Điểm Cơ Bản Quân Chiếu + Tổng HP trong Bể Cược + Bonus Bài/Relic) × Tổng Mult`

  - Điểm Cơ Bản của quân tham gia chiếu: Tốt = 2 | Vua = 3 | Kỵ Binh = 4 | Hộ Vệ = 5.
  - Hệ số nhân (Mult) khởi điểm: ×1. Mỗi quân tham gia chiếu đang đứng trong Vùng Tế Đàn (4 ô giữa) cộng thêm +1 Mult. Sau đó cộng/nhân tiếp với các Relic thỏa mãn điều kiện.
3. Dọn bàn & Bù đắp:
  - Trừ HP của Vua bị chiếu. Toàn bộ chip trong Bể Cược bị xóa bỏ (tiêu hao cho đòn đánh).
  - Luật Bù Đắp (Underdog Rule): Nếu một người chơi mất từ 10 HP trở lên trong Pha 4 mà vẫn sống sót, họ nhận 1 Xu Bù Đắp (dùng ở vòng sau để miễn phí 1 lần Call hoặc rút thêm 1 lá bài).
  - Chuyển Thẻ Quyền Tố sang người chơi kia và bắt đầu vòng mới.
### 5. Điều kiện Thắng & Thua

- Thắng bằng Hủy Diệt: Đưa HP của Vua đối phương về 0 (hoặc âm).
- Thắng bằng Phá Sản: Đối phương không còn đủ HP để đóng tiền sàn bắt buộc (1 HP) ở đầu Pha 2.
## PHẦN 2: BỘ 20 LÁ BÀI LỆNH ĐIỀU QUÂN (COMMAND DECK)


| # | Tên lá bài | AP | Hệ | Hiệu ứng & Cơ chế Combo |
| --- | --- | --- | --- | --- |
| 1 | Bước Nhảy Bóng Tối | 1 | Di chuyển | Di chuyển 1 Tốt tối đa 2 ô thẳng (được nhảy qua 1 quân). Nếu dừng ở Vùng Tế Đàn, nhận +3 Điểm Cơ Bản vòng này. |
| 2 | Xung Kích Đột Phá | 1 | Di chuyển | Di chuyển 1 Kỵ Binh tối đa 4 ô thẳng. Nếu ăn được quân địch trên đường đi, hồi lại ngay 1 AP. |
| 3 | Vũ Điệu Song Trùng | 1 | Di chuyển | Di chuyển 1 Hộ Vệ theo đường chéo, sau đó ngay lập tức nhảy thêm 1 bước chữ L (không được ăn quân ở bước nhảy thứ 2). |
| 4 | Hành Quân Cưỡng Bức | 1 | Di chuyển | Di chuyển đồng thời 2 quân Tốt khác nhau, mỗi quân tiến 1 ô. |
| 5 | Rút Lui Chiến Thuật | 0 | Di chuyển | (Thẻ Nhanh) Kéo 1 quân bất kỳ của bạn lùi về phía hàng nhà tối đa 2 ô. Nếu chọn Vua, hồi +2 HP. |
| 6 | Nước Cờ Lệch Pha | 1 | Di chuyển | Chọn 1 quân đã di chuyển trong vòng này; cho phép nó thực hiện thêm 1 bước đi cơ bản của Tốt (tiến 1 ô hoặc ăn chéo 1 ô). |
| 7 | Hoán Đổi Vương Quyền | 1 | Chiến thuật | Đổi chỗ Vua của bạn với bất kỳ quân đồng minh nào. Không thể dùng để trực tiếp chiếu Vua địch, nhưng nhận +1 Mult vòng này. |
| 8 | Mệnh Lệnh Hy Sinh | 1 | Chiến thuật | Tự tiêu diệt 1 Tốt của bạn trên bàn cờ để gây ngay 4 sát thương trực tiếp lên Vua địch và rút 1 lá bài. |
| 9 | Pháo Đài Sắt | 1 | Chiến thuật | Chọn 1 quân đồng minh; quân đó không thể bị ăn cho đến hết vòng này và được tính như đang đứng trong Vùng Tế Đàn (+1 Mult). |
| 10 | Gọng Kìm Tử Thần | 1 | Chiến thuật | Di chuyển 1 quân bất kỳ 1 ô. Nếu cuối vòng bạn chiếu Vua địch bằng từ 2 quân trở lên, nhận thêm +6 Điểm Cơ Bản. |
| 11 | Ngòi Nổ Cờ Tướng | 1 | Chiến thuật | Chọn 1 Kỵ Binh; trong vòng này nó có thể chiếu và ăn quân địch bằng cách nhảy qua đúng 1 quân bất kỳ (ta hoặc địch) làm ngòi. |
| 12 | Thăng Hoa Khẩn Cấp | 2 | Chiến thuật | Biến ngay 1 Tốt đang đứng ở nửa sân đối phương (Hàng 4–6 với A, Hàng 1–3 với B) thành Hộ Vệ. |
| 13 | Khóa Chân Kẻ Thù | 1 | Chiến thuật | Chọn 1 quân thường của địch; quân đó không thể di chuyển hoặc tham gia chiếu trong vòng này. |
| 14 | Hồi Sinh Tàn Tro | 2 | Chiến thuật | Triệu hồi lại 1 Kỵ Binh hoặc Hộ Vệ đã bị ăn vào một ô trống bất kỳ ở hàng xuất phát của bạn. |
| 15 | Lá Bài Úp Mặt | 1 | Tâm lý | Đặt úp lá này xuống bàn. Khi kết toán chiếu, lật bài: nếu đối thủ từng Tố (Raise) ở Pha 2, nhận ×2 Mult; nếu không, nhận +2 Điểm Cơ Bản. |
| 16 | Cược Tất Tay Ảo | 0 | Tâm lý | (Thẻ Nhanh — chỉ chơi nếu bạn đã Call ở Pha 2) Bỏ thêm 2 HP từ Vua vào Pot; đối thủ phải tự bỏ 1 lá trên tay hoặc chịu thêm +5 Điểm Cơ Bản khi bị chiếu. |
| 17 | Khiêu Khích Tối Thượng | 1 | Tâm lý | Chọn 1 quân địch; trong lượt đối thủ, nếu quân đó có thể ăn được quân vừa kích hoạt của bạn, đối thủ bắt buộc phải ăn. Nếu bị ăn, bạn nhận ×2 Mult vòng này. |
| 18 | Đọc Vị Hoàn Hảo | 1 | Tâm lý | Nhìn toàn bộ bài trên tay đối thủ và chỉ định 1 lá; đối thủ không được phép chơi lá đó trong vòng này. |
| 19 | Mồi Nhử Vàng | 1 | Tâm lý | Bỏ 2 HP từ ngân hàng vào Pot. Nếu đối thủ ăn bất kỳ quân nào của bạn trong vòng này, bạn cướp toàn bộ số HP đó về cho Vua mình. |
| 20 | Lật Ngửa Bài | 1 | Tâm lý | Ngửa toàn bộ bài trên tay cho đối thủ xem. Với mỗi lá hệ Di Chuyển đang cầm trên tay, nhận +3 Điểm Cơ Bản cho đòn chiếu vòng này. |

## PHẦN 3: BỘ 12 VƯƠNG ẤN KHỞI ĐẦU (RELICS)

12 Vương Ấn được chia thành 4 trường phái chiến thuật để người chơi tự do kết hợp tạo ra các "cỗ máy combo":

### Nhóm A: Trường phái Đánh Cược Sinh Tử (High-Stakes)

1. Ấn Ký Kẻ Liều Lĩnh: Nếu HP của Vua bạn bằng hoặc thấp hơn 12 HP, mọi đòn chiếu của bạn nhận ×2 Mult.
2. Cán Cân Vàng: Mỗi khi bạn Tố (Raise) tối đa mức cược của vòng, ngân hàng tự động bỏ thêm +6 HP vào Bể Cược.
3. Nhẫn Kẻ Tống Tiền: Khi đối thủ Bỏ Bài (Fold) ở Pha 2, đối thủ mất thêm 2 HP trực tiếp và bạn được rút thêm 1 lá bài ở đầu vòng sau.
### Nhóm B: Trường phái Kiểm Soát Không Gian (Positional)

4. Trái Tim Tế Đàn: Quân cờ của bạn đứng trong Vùng Tế Đàn cộng +2 Mult khi tham gia chiếu (thay vì +1 Mult như mặc định).
5. Mũi Tên Biên Thùy: Nếu quân tung đòn chiếu xuất phát từ hai cột ngoài cùng (Cột A hoặc Cột F), nhận +8 Điểm Cơ Bản và +1 Mult.
6. Vương Miện Tiên Phong: Nếu Vua của bạn đứng ở nửa sân đối phương (Hàng 4–6 với A, Hàng 1–3 với B), mọi đòn chiếu của bạn nhận ×1.5 Mult (làm tròn lên).
### Nhóm C: Trường phái Đội Hình & Hy Sinh (Swarm & Sacrifice)

7. Cờ Hiệu Nông Dân: Mỗi quân Tốt của bạn còn sống trên bàn cờ cộng thêm +3 Điểm Cơ Bản khi bạn chiếu Vua địch.
8. Ấn Ký Gọng Kìm: Nếu Vua đối phương bị chiếu bởi từ 2 quân trở lên cùng lúc, nhân đôi tổng hệ số nhân (×2 Total Mult).
9. Chén Thánh Huyết Tế: Mỗi khi 1 quân đồng minh của bạn bị ăn trong vòng, nhận +1.5 Mult cho cú chiếu của bạn ở cuối vòng đó.
### Nhóm D: Trường phái Thao Túng Tâm Lý & Bài (Mind-Game)

10. Mặt Nạ Vô Cảm: Mỗi lá bài bạn giữ lại trên tay (không sử dụng) khi kết thúc Pha Hành Động cộng thêm +4 Điểm Cơ Bản và +0.5 Mult.
11. Gương Phản Chiếu: Nếu hai bên đặt cược số HP bằng nhau ngay từ đầu (không ai Raise ở Pha 2), nhận +7 Điểm Cơ Bản.
12. Khế Ước Bóng Tối: Giới hạn cược tối đa (Max Bet) của riêng bạn luôn cao hơn quy định của vòng +2 HP.
## PHẦN 4: 4 VỊ VUA KHỞI ĐẦU (PLAYABLE SOVEREIGNS)

Để tăng tối đa giá trị chơi lại ngay trong đợt test đầu tiên, mỗi người chơi có thể chọn 1 trong 4 Vị Vua mang nội tại bất đối xứng:


| Tên Vị Vua | HP Gốc | Năng lực Nội tại (Passive Ability) |
| --- | --- | --- |
| Vua Chiến Tranh | 32 HP | Mỗi khi quân của bạn ăn được quân địch, nhận +2 Điểm Cơ Bản vĩnh viễn cho mọi đòn chiếu về sau (cộng dồn tối đa +10). |
| Vua Con Bạc | 28 HP | Tiền sàn (Ante 1 HP) của bạn mỗi vòng được ngân hàng trả hộ. Ngoài ra, 1 lần/ván bạn được phép đổi lại 1 Relic đang có lấy 1 Relic ngẫu nhiên khác. |
| Vua Ảo Ảnh | 30 HP | Đầu ván, bạn được đặt úp mặt (dùng vỏ bọc giống nhau) 1 Hộ Vệ và 1 Tốt; đối thủ không biết đâu là Hộ Vệ thật cho đến khi quân đó di chuyển hoặc giao tranh. |
| Vua Huyết Tế | 35 HP | Tối đa 1 lần mỗi vòng trong Pha Hành Động, bạn có thể tự trả 3 HP của Vua để nhận ngay +1 AP thực hiện thêm nước đi. |

## PHẦN 5: BẢNG TRA CỨU NHANH KHI PLAYTEST (CHEAT SHEET)

- Thứ tự 1 vòng: Rút đủ 4 bài (được bỏ 1 lá hồi +1 HP) → Nộp 1 HP tiền sàn + Tố cược → Đánh bài/Đi quân (2 AP) → Tính sát thương Chiếu.
- Điểm cơ bản quân chiếu: Tốt (2) | Vua (3) | Kỵ Binh (4) | Hộ Vệ (5).
- Hệ số nhân (Mult): Mặc định ×1 + 1 cho mỗi quân chiếu đứng ở 4 ô trung tâm (C3, D3, C4, D4) + Hiệu ứng Relic & Thẻ bài.
- Thứ tự tính toán: Cộng toàn bộ Điểm Cơ Bản + HP trong Bể Cược trước, sau đó mới nhân với tổng Mult.

---

## Turn 3 — User

Hãy thiết kế chi tiết 8 Boss cho chế độ Roguelike Campaign của Sovereign's Ante, mỗi Boss sở hữu một quy tắc gian lận hoặc bẫy tâm lý độc đáo lấy cảm hứng từ Kaiji, Liar Game và Inscryption.

### Assistant Response

Cấu trúc chiến dịch Roguelike của Sovereign's Ante được chia thành 3 Hồi (Acts) với tổng cộng 8 Boss. Mỗi Boss không chỉ mạnh hơn về chỉ số mà còn áp đặt một luật gian lận công khai hoặc bẫy tâm lý ngầm buộc người chơi phải thay đổi hoàn toàn cách đặt cược và dàn quân.

## TỔNG QUAN LỘ TRÌNH CHIẾN DỊCH (3 ACTS)

| Hồi (Act) | Boss | Cảm hứng chủ đạo | Bài kiểm tra kỹ năng người chơi |
| --- | --- | --- | --- |
| Hồi 1: Tầng Hầm Con Nợ | 1. Kẻ Đào Mỏ Mù Lòa | Inscryption (Prospector) | Biến địa hình bất lợi thành đòn bẩy. |
| Hồi 1: Tầng Hầm Con Nợ | 2. Người Chia Bài Bị Bịt Mắt | Kaiji (Restricted RPS) | Đọc xác suất bài & phá bẫy bắt bài. |
| Hồi 1: Tầng Hầm Con Nợ | 3. Kẻ Buôn Lậu Biên Giới | Liar Game (Contraband) | Phân biệt cược thật và cược ảo (Bluff). |
| Hồi 2: Sòng Bạc Tầng Trung | 4. Nữ Bá Tước E-Card | Kaiji (E-Card) | Đánh bất đối xứng (Quân yếu diệt Vua). |
| Hồi 2: Sòng Bạc Tầng Trung | 5. Thợ Thuộc Da Chiến Trường | Inscryption (Trapper/Trader) | Quản lý rác trên tay & nhịp độ ăn quân. |
| Hồi 2: Sòng Bạc Tầng Trung | 6. Trọng Tài Thiểu Số | Liar Game (Minority Rule) | Suy luận tâm lý tầng 2 (Level-2 Mindgame). |
| Hồi 3: Đỉnh Tháp Vô Luật | 7. Nữ Hoàng Gương | Kakegurui / Liar Game | Khắc chế chính bộ Relic của bản thân. |
| Hồi 3: Đỉnh Tháp Vô Luật | 8. Quản Trò Vô Diện | Inscryption + No Game No Life | Thích nghi khi luật & bàn cờ biến dạng liên tục. |

## HỒI 1: TẦNG HẦM CON NỢ (THE DEBT CELLARS)

### Boss 1: Kẻ Đào Mỏ Mù Lòa (The Blind Prospector)

- Cảm hứng: Inscryption (Trùm Prospector biến quân cờ thành vàng) & Kaiji (Cạm bẫy môi trường).
- Chỉ số & Đội hình: 35 HP | Relic khởi đầu: Trái Tim Tế Đàn (Quân đứng ở Vùng Tế Đàn cộng +2 Mult). Đội hình chuẩn nhưng thay 1 Kỵ Binh bằng 2 Tốt bổ sung.
- Luật Gian Lận — "Cơn Sốt Vàng" (Gold Rush):
  - Ngay khi kết thúc Vòng 3 (hoặc lần đầu tiên HP của Boss giảm xuống bằng hoặc dưới 18 HP), Boss vung cuốc đập xuống bàn cờ: Tất cả quân Tốt của cả hai phe đang đứng trên bàn lập tức biến thành Khối Vàng (Gold Nuggets).
  - Đặc tính Khối Vàng: Không thể di chuyển, không thể bị ăn bởi đòn thường. Tuy nhiên, nếu một quân cờ của bạn thực hiện đòn Chiếu trong khi đứng cạnh ít nhất 1 Khối Vàng, đòn chiếu đó được cộng thêm +5 Điểm Cơ Bản cho mỗi Khối Vàng liền kề.
- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - Ở Vòng 1–2, Boss luôn tìm cách đẩy Tốt vào sâu phần sân của bạn rồi Tố tối đa (Max Bet) ở Vòng 3 để dụ bạn ăn Tốt của hắn. Nếu bạn ham ăn Tốt, bạn sẽ làm mất nguồn tạo Khối Vàng và mở toang đường cho Hộ Vệ của Boss.
- Kẽ hở & Cách khai thác:
  - Hãy dùng bài di chuyển (Hành Quân Cưỡng Bức, Bước Nhảy Bóng Tối) để đưa 2–3 quân Tốt của chính bạn áp sát xung quanh Vua của Boss ở Vòng 2–3. Khi "Cơn Sốt Vàng" kích hoạt, Vua của Boss sẽ bị nhốt cứng trong lồng Khối Vàng do chính hắn tạo ra, giúp Kỵ Binh của bạn dễ dàng chiếu từ xa với mức cộng thêm +10 đến +15 Điểm Cơ Bản!
- Boss Relic nhận được: Cuốc Chim Hoàng Kim — Mỗi quân cờ bị chặn đường bởi quân đồng minh khi thực hiện đòn chiếu cộng thêm +4 Điểm Cơ Bản.
### Boss 2: Người Chia Bài Bị Bịt Mắt (The Restricted Dealer)

- Cảm hứng: Kaiji (Trò chơi Oẳn Tù Tì Hạn Chế — Restricted Rock-Paper-Scissors).
- Chỉ số & Đội hình: 38 HP | Relic khởi đầu: Mặt Nạ Vô Cảm (+4 Điểm Cơ Bản và +0.5 Mult cho mỗi lá bài giữ lại trên tay).
- Luật Gian Lận — "Sổ Cái Minh Bạch" (Open Ledger):
  - Bộ bài 20 lá của cả hai bên được hiển thị công khai số lượng từng hệ còn lại trong chồng bài rút (Hệ Di Chuyển, Hệ Chiến Thuật, Hệ Tâm Lý).
  - Bẫy Tâm Lý — "Đọc Vị Tuyệt Đối" (Hard Read): Đầu Pha Hành Động, Boss bí mật đặt 1 thẻ dự đoán úp xuống bàn ghi tên một hệ bài (Di Chuyển / Chiến Thuật / Tâm Lý). Khi bạn đánh lá bài đầu tiên trong vòng, nếu trùng với hệ bài Boss đã đoán, lá bài của bạn bị hủy bỏ hoàn toàn (vẫn mất AP) và Boss cướp ngay 2 HP từ Bể Cược về cho Vua mình!
- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - AI của Boss tính toán xác suất thuần túy: nếu trong bộ bài rút của bạn chỉ còn nhiều lá Di Chuyển, Boss sẽ đoán Di Chuyển. Nếu Vua của Boss đang bị đe dọa chiếu trực tiếp, Boss luôn đoán Chiến Thuật để chặn các lá hoán đổi hoặc tăng sát thương.
- Kẽ hở & Cách khai thác:
  - Sử dụng lá bài 0 AP (Rút Lui Chiến Thuật hoặc Cược Tất Tay Ảo) làm "mồi nhử" đánh ra đầu tiên để kích hoạt bẫy đoán của Boss, sau đó mới tung lá bài combo chính của bạn. Hoặc dùng tính năng Lọc Bài (Mulligan) ở Pha 1 để cố tình bỏ đi một lá bài thuộc hệ mà Boss đang kỳ vọng, bẻ gãy bài toán xác suất của AI.
- Boss Relic nhận được: Con Mắt Thống Kê — Đầu mỗi Pha Đặt Cược, bạn được nhìn thấy ngẫu nhiên 2 lá bài trên tay đối thủ.
### Boss 3: Kẻ Buôn Lậu Biên Giới (The Contraband Smuggler)

- Cảm hứng: Liar Game (Trò chơi Buôn Lậu — Contraband Game).
- Chỉ số & Đội hình: 40 HP (chia làm 25 HP Công Khai + 15 HP Quỹ Đen giấu kín).
- Luật Gian Lận — "Ngân Khố Kép" (Double Ledger):
  - Bạn chỉ nhìn thấy thanh máu 25 HP Công Khai của Boss. Ở Pha Đặt Cược, ngay cả khi Boss chỉ đặt cược 1 HP công khai, sau khi bạn chọn Theo Cược (Call), Boss có quyền bơm lén từ 1 đến 5 HP từ Quỹ Đen vào Bể Cược (làm tăng vọt sát thương nếu Boss chiếu được bạn).
  - Ngược lại, nếu bạn Bỏ Bài (Fold), Quỹ Đen của Boss không bị tiêu hao và tiếp tục tích lũy.
- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - Khi Boss thực sự chuẩn bị bơm Quỹ Đen để tung đòn kết liễu, hắn sẽ ưu tiên đưa quân vào Vùng Tế Đàn ở vòng trước đó. Nếu trên bàn cờ Boss không có quân nào áp sát được tầm chiếu trong vòng 1 lượt, 80% các pha tố cao của hắn chỉ là đòn tâm lý (Bluff) để ép bạn Fold.
- Kẽ hở & Cách khai thác:
  - Mỗi đồng HP từ Quỹ Đen bơm vào Bể Cược đều bị tiêu hủy sau Pha Kết Toán nếu Boss không chiếu được bạn! Vì vậy, hãy giữ lại lá bài phòng thủ (Pháo Đài Sắt hoặc Khóa Chân Kẻ Thù), tự tin Call các cú cược lớn của Boss rồi chặn đứng đường chiếu của hắn—khiến Boss tự đốt sạch 15 HP Quỹ Đen của chính mình.
- Boss Relic nhận được: Vali Hai Đáy — Mỗi vòng một lần, bạn có thể bí mật giấu tối đa 3 HP vào Bể Cược; số HP này chỉ lộ diện và cộng vào sát thương nếu bạn chiếu được Vua địch.
## HỒI 2: SÒNG BẠC TẦNG TRUNG (THE HIGH-STAKES PARLOR)

### Boss 4: Nữ Bá Tước E-Card (Countess of the E-Card)

- Cảm hứng: Kaiji (Trò chơi E-Card: Hoàng Đế vs. Nô Lệ).
- Chỉ số & Đội hình: 55 HP | Đội hình bất đối xứng: Boss có 1 Vua + 3 Hộ Vệ + 2 Kỵ Binh (không có Tốt). Bạn bước vào trận với đội hình bị biến đổi tạm thời: 1 Vua + 1 Hộ Vệ + 5 Tốt (không có Kỵ Binh).
- Luật Gian Lận — "Luật Giai Cấp" (Caste Rule):
  - Mọi đòn chiếu từ quân cao cấp của bạn (Hộ Vệ, Vua) lên Boss bị giảm 50% sát thương (làm tròn xuống).
  - Quy tắc Nô Lệ Phản Kháng: Nếu một quân Tốt của bạn tham gia chiếu Vua của Boss, toàn bộ đòn chiếu đó bỏ qua giảm sát thương và nhận ngay ×4 Mult!
  - Bẫy tâm lý: Boss sở hữu lá bài đặc quyền Án Tử Hình—nếu Boss ăn được cả 5 quân Tốt của bạn, bạn thua ngay lập tức bất kể Vua còn bao nhiêu HP.
- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - Boss sẽ phớt lờ Vua của bạn và dồn toàn lực săn lùng từng quân Tốt. Nữ Bá Tước luôn Tố tối đa (Max Bet) mỗi khi có một quân Tốt của bạn đứng đơn độc không có quân bọc lót.
- Kẽ hở & Cách khai thác:
  - Đừng dàn hàng ngang cho Tốt tiến lên đều. Hãy giữ 3–4 quân Tốt co cụm quanh Vua để bảo vệ lẫn nhau, chỉ đẩy 1 quân Tốt duy nhất làm mồi nhử, sau đó dùng lá Hoán Đổi Vương Quyền hoặc Bước Nhảy Bóng Tối để dịch chuyển một con Tốt khác bất ngờ áp sát chiếu Vua Boss với hệ số nhân khổng lồ.
- Boss Relic nhận được: Xiềng Xích Nô Lệ — Quân Tốt của bạn nhận +6 Điểm Cơ Bản khi chiếu Vua địch, nhưng không còn khả năng Thăng Hoa ở hàng cuối.
### Boss 5: Thợ Thuộc Da Chiến Trường (The Battlefield Skinner)

- Cảm hứng: Inscryption (Trùm Trapper & Trader — Bẫy thú và Đổi da).
- Chỉ số & Đội hình: 45 HP | Relic khởi đầu: Chén Thánh Huyết Tế (+1.5 Mult mỗi khi có quân bị ăn trong vòng).
- Luật Gian Lận — "Phiên Chợ Thuộc Da" (Pelt Market):
  - Bất kỳ khi nào Boss ăn một quân cờ của bạn (hoặc bạn tự hiến tế quân bằng lá Mệnh Lệnh Hy Sinh), Boss không hồi 1 HP mà nhét 1 lá bài Da Thú (Pelt) vào chồng bài bỏ của bạn.
  - Lá bài Da Thú: Tốn 1 AP để bỏ khỏi tay, hoàn toàn vô dụng khi đánh ra, làm nghẽn bài rút của bạn.
  - Bẫy Đỉnh Điểm (Vòng 4): Đầu Pha Hành Động của Vòng 4, Boss mở "Phiên Chợ": Boss đếm tổng số lá Da Thú đang nằm trên tay và trong bộ bài của bạn. Với mỗi 2 lá Da Thú, Boss tịch thu vĩnh viễn 1 Relic của bạn (trong suốt trận đó) và triệu hồi thêm 1 Kỵ Binh lên bàn!
- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - Ở 3 vòng đầu, Boss không hề quan tâm đến việc chiếu Vua bạn—hắn chỉ tìm cách đổi quân (Trade pieces) liên tục để nhồi thật nhiều Da Thú vào bộ bài của bạn trước Vòng 4.
- Kẽ hở & Cách khai thác:
  - Có 2 cách phá giải hoàn toàn:
1. Lối đánh "Không Tì Vết": Dùng các lá Rút Lui Chiến Thuật, Pháo Đài Sắt và Khóa Chân Kẻ Thù để không mất bất kỳ quân nào trong 3 vòng đầu, biến Phiên Chợ Vòng 4 của Boss thành vô nghĩa.
2. Khai thác luật Mulligan: Nhớ rằng ở Pha 1 mỗi vòng, bạn được quyền bỏ úp 1 lá bài trên tay để hồi +1 HP! Bạn có thể dùng chính các lá Da Thú làm nguyên liệu hồi máu miễn phí cho Vua của mình.
- Boss Relic nhận được: Dao Lột Da — Mỗi khi bạn ăn quân địch, nhận 1 lá Da Thú đặc biệt (0 AP: Rút 2 lá bài và cộng +3 Điểm Cơ Bản vòng này).
### Boss 6: Trọng Tài Thiểu Số (The Minority Arbiter)

- Cảm hứng: Liar Game (Trò chơi Thiểu Số — Minority Rule).
- Chỉ số & Đội hình: 48 HP | Relic khởi đầu: Gương Phản Chiếu (+7 Điểm Cơ Bản nếu hai bên đặt cược bằng nhau).
- Luật Gian Lận — "Phán Quyết Thiểu Số" (Minority Verdict):
  - Bàn cờ 6x6 được chia làm 3 khu vực dọc: Cánh Trái (Cột A–B), Trung Lộ (Cột C–D), và Cánh Phải (Cột E–F).
  - Đầu Pha Hành Động mỗi vòng, cả bạn và Boss cùng bí mật chọn 1 trong 3 khu vực đó rồi lật mở đồng thời:
    - Nếu bạn chọn trùng khu vực với Boss (Đa số): Tất cả quân cờ của bạn đang đứng trong khu vực đó bị đóng băng (không thể di chuyển hay tham gia chiếu trong vòng này).

    - Nếu bạn chọn khác khu vực với Boss (Thiểu số): Tất cả quân cờ của bạn ở khu vực đó nhận +3 Điểm Cơ Bản và không thể bị ăn trong vòng này! (Bản thân quân cờ của Boss không bao giờ bị đóng băng).

- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - Trọng Tài Thiểu Số vận hành theo tâm lý tầng 2: Ở Vòng 1, hắn luôn chọn khu vực có nhiều quân của bạn nhất để đóng băng bạn. Từ Vòng 2 trở đi, nếu bạn vừa bị đóng băng ở khu vực nào, hắn sẽ đoán bạn chuyển sang khu vực khác nên hắn sẽ chọn khu vực mới đó!
- Kẽ hở & Cách khai thác:
  - Đừng dàn quân vào một cánh duy nhất. Hãy đặt quân chủ lực ở Trung Lộ (Cột C–D) (nơi hưởng Vùng Tế Đàn) nhưng sử dụng các lá bài di chuyển tầm xa (Xung Kích Đột Phá, Vũ Điệu Song Trùng) xuất phát từ Cánh Trái/Phải lao vào Trung Lộ sau khi pha chọn khu vực đã kết thúc—vì luật đóng băng chỉ kiểm tra vị trí quân tại thời điểm lật thẻ chọn khu vực!
- Boss Relic nhận được: Ấn Ký Kẻ Độc Hành — Nếu bạn chỉ có đúng 1 quân cờ đứng ở nửa sân đối phương khi chiếu Vua, nhận ×2 Mult.
## HỒI 3: ĐỈNH THÁP VÔ LUẬT (THE LAWLESS APEX)

### Boss 7: Nữ Hoàng Gương Phản Chiếu (The Mirror Sovereign)

- Cảm hứng: Kakegurui & Liar Game (Đấu trí phản chiếu sức mạnh bản thân).
- Chỉ số & Đội hình: 50 HP | Đội hình sao chép y hệt đội hình hiện tại của bạn.
- Luật Gian Lận — "Định Luật Đối Xứng Tuyệt Đối" (Law of Symmetry):
  - Boss khởi đầu với 0 Relic, nhưng sở hữu nội tại: Sao chép toàn bộ Relic bạn đang mang trên người (kể cả hiệu ứng nâng cấp).
  - Bẫy Đặt Cược: Trong Pha Đặt Cược, bất kể bạn đặt bao nhiêu HP vào Bể Cược, Boss lập tức đặt theo bằng đúng số đó bằng chip từ ngân hàng (không trừ vào HP Vua của Boss). Nếu bạn Fold, Boss cướp thẳng số HP bạn vừa cược!
- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - Vì không bao giờ mất máu khi theo cược, Nữ Hoàng Gương không bao giờ Fold. Tuy nhiên, AI của Boss bị ràng buộc bởi tính đối xứng: hắn luôn cố gắng di chuyển quân cờ vào ô đối xứng tâm với quân cờ bạn vừa đi.
- Kẽ hở & Cách khai thác:
  - Đây là bài kiểm tra khả năng hiểu sâu bộ Relic của chính bạn:
    - Nếu bạn cầm Cờ Hiệu Nông Dân (+3 Điểm cho mỗi Tốt sống), hãy dùng lá Mệnh Lệnh Hy Sinh tiêu diệt Tốt của mình để giảm sát thương của cả hai, hoặc dồn toàn lực tiêu diệt Tốt của Boss trước.

    - Nếu bạn cầm Vương Miện Tiên Phong (×1.5 Mult khi Vua sang sân địch), hãy giữ Vua của bạn ở sân nhà và ép Vua Boss lùi sâu về hàng 6 để vô hiệu hóa Relic của Boss trong khi bạn vẫn giữ nguyên sức mạnh từ các Relic khác!

    - Trong Pha Đặt Cược, khi thấy Boss sắp chiếu được bạn, chỉ đặt cược 1 HP để Bể Cược nhỏ nhất có thể; chỉ tung All-in khi bạn đã tính toán chắc chắn một cú chiếu kết liễu trong lượt của mình.

- Boss Relic nhận được: Mảnh Gương Vỡ — Sao chép hiệu ứng của Relic nằm ở ô ngoài cùng bên trái của bạn.
### Boss 8: Quản Trò Vô Diện (The Faceless Game Master — Final Boss)

- Cảm hứng: Inscryption (Trùm cuối Leshy thao túng luật chơi) & No Game No Life (Trò chơi tối thượng thay đổi quy tắc liên tục).
- Chỉ số & Đội hình: 65 HP (chia làm 3 Giai Đoạn Biến Đổi) | Relic khởi đầu: Khế Ước Bóng Tối (Max Bet luôn cao hơn +2 HP) và Ấn Ký Gọng Kìm (×2 Mult khi chiếu bằng 2 quân).
- Luật Gian Lận — "Sổ Luật Sống" (The Living Rulebook): Quản Trò Vô Diện thay đổi luật chơi của cả bàn cờ mỗi khi HP của hắn tụt qua các ngưỡng sinh tử:
  - Giai Đoạn 1 (65 HP → 40 HP) — Luật Cấm Lặp Lại:
    - Bạn không được phép di chuyển cùng một loại quân (ví dụ: Kỵ Binh) trong 2 vòng liên tiếp, và không được chơi 2 lá bài cùng hệ trong cùng một vòng. Vi phạm sẽ bị trừ ngay 4 HP trực tiếp vào Vua.

  - Giai Đoạn 2 (39 HP → 15 HP) — Xoay Chuyển Thực Tại:
    - Cuối mỗi vòng đấu, Quản Trò Vô Diện cầm cả bàn cờ xoay 90 độ theo chiều kim đồng hồ! Toàn bộ hàng ngang biến thành cột dọc, Vùng Tế Đàn giữ nguyên ở tâm, và hướng tiến của toàn bộ quân Tốt trên bàn bị đổi hướng theo chiều xoay mới!

  - Giai Đoạn 3 (Dưới 15 HP) — Ván Cược Sinh Tử (Final Ante):
    - Ngay khi HP của Boss giảm xuống dưới 15 HP, Quản Trò Vô Diện dừng trận đấu, đổ toàn bộ số HP còn lại của cả hai Vua vào Bể Cược, đưa cả bạn và Boss về trạng thái 1 HP duy nhất (Sudden Death)!

    - Hắn rút 3 lá bài mới, hồi phục toàn bộ quân cờ đã bị ăn của hắn về hàng xuất phát và tuyên bố: "Chỉ còn một vòng duy nhất. Ai chiếu được Vua đối phương trước sẽ sống sót!"

- Hành vi AI & Dấu hiệu đọc vị (Tells):
  - Ở Giai Đoạn 2, Boss luôn tính toán nước đi dựa trên vị trí bàn cờ sau khi xoay 90 độ, nghĩa là hắn sẽ đặt quân Kỵ Binh ở những vị trí tưởng chừng vô hại ở vòng hiện tại, nhưng ngay khi bàn cờ xoay, quân Kỵ Binh đó sẽ thẳng hàng chiếu thẳng vào Vua bạn!
- Kẽ hở & Cách khai thác:
  - Ở Giai Đoạn 2: Đừng nhìn bàn cờ theo chiều thẳng đứng—hãy xoay góc nhìn 90 độ trước khi kết thúc lượt để đặt Vua của bạn vào điểm mù sau khi bàn cờ xoay.
  - Ở Giai Đoạn 3 (Sudden Death): Đừng vội đẩy Boss xuống dưới 15 HP nếu trên tay bạn đang hết bài di chuyển! Hãy cố tình giữ Boss ở mức 16–18 HP, tích trữ sẵn trên tay lá Hoán Đổi Vương Quyền + 1 lá Tấn Công/Di Chuyển và 1 Xu Bù Đắp, sau đó mới tung đòn đẩy Boss vào Giai Đoạn 3 để bạn có đủ công cụ chiếu ngay trong 1 lượt sinh tử cuối cùng!
- Phần thưởng chiến thắng Chiến Dịch: Mở khóa nhân vật ẩn Vua Dị Giáo (The Heretic Sovereign) — Khởi đầu với 25 HP nhưng được phép mang tối đa 6 Relic và nhìn thấy trước 1 nước đi của đối thủ.

---

## Turn 4 — User

Hãy thiết kế chi tiết hệ thống bản đồ nhánh (Slay the Spire style), 10 Sự Kiện Ngẫu Nhiên mang màu sắc tâm lý chiến kiểu Kaiji/Liar Game và cơ chế Cửa Hàng nâng cấp bài/quân cờ giữa các trận đấu Boss trong Sovereign's Ante.


### Assistant Response

## 1. HỆ THỐNG BẢN ĐỒ NHÁNH — "SƠ ĐỒ TẦNG THÁP" (THE ASCENT LATTICE)

Khác với Slay the Spire nơi người chơi nhìn thấy toàn bộ bản đồ từ đầu đến cuối, bản đồ của Sovereign's Ante được thiết kế dựa trên nguyên lý Thông tin bất đối xứng và Áp lực lãi suất lấy cảm hứng từ Kaiji.

### 1.1. Cấu trúc Hành trình (3 Hồi — 40 Tầng)

- Hồi 1 (Tầng 1–12): Tầng Hầm Con Nợ — Củng cố bộ bài khởi đầu, chạm trán Boss 1, 2 hoặc 3.
- Hồi 2 (Tầng 13–26): Sòng Bạc Tầng Trung — Hoàn thiện combo Relic và nâng cấp quân cờ, chạm trán Boss 4, 5 hoặc 6.
- Hồi 3 (Tầng 27–40): Đỉnh Tháp Vô Luật — Đấu với Nữ Hoàng Gương (Tầng 33) và trùm cuối Quản Trò Vô Diện (Tầng 40).
### 1.2. Hai cơ chế độc bản trên bản đồ

1. Sương Mù Cược (Fog of Stakes): Bạn chỉ nhìn thấy rõ loại ô của 3 tầng kế tiếp; từ tầng thứ 4 trở đi chỉ hiển thị dưới dạng dấu chấm hỏi mờ. Tại bất kỳ ngã rẽ nào, bạn có thể trả 2 HP của Vua hoặc 10 Vàng để "Soi Bài Tương Lai", làm lộ diện toàn bộ nhánh đường 6 tầng phía trước.
2. Đồng Hồ Lãi Suất Máu (Blood Interest Tracker):
  - HP của Vua được bảo lưu liên tục qua các trận đấu (không tự hồi đầy sau mỗi trận).
  - Mỗi hồi có một Ngưỡng Lượt An Toàn (ví dụ: Hồi 1 là 14 tầng). Nếu bạn đi đường vòng quá nhiều ô an toàn hoặc kéo dài số vòng đấu trong trận quá lâu, Lãi Suất Máu sẽ tăng lên: Tiền sàn bắt buộc (Ante) ở đầu mọi trận đấu tiếp theo tăng từ 1 HP lên 2 HP (và tối đa 3 HP).
### 1.3. Bảy loại ô trên bản đồ (Node Types)


| Biểu tượng | Tên ô | Chức năng & Cơ chế gameplay | Phần thưởng tiêu chuẩn |
| --- | --- | --- | --- |
| ⚔️ | Giao Tranh Thường | Đấu với tay chơi AI tiêu chuẩn sở hữu 1 biến thể nhỏ (ví dụ: Kẻ Gác Cổng luôn bắt đầu với 1 Tốt đứng sẵn trong Vùng Tế Đàn). | 15–25 Vàng + Chọn 1 trong 3 Thẻ Lệnh Điều Quân. |
| 💀 | Sòng Bạc Tinh Anh | Đấu với các Tay Chơi Khét Tiếng (Elites). Giới hạn cược tối đa (Max Bet) luôn cao hơn quy định +2 HP và có 1 Relic riêng. | 35–45 Vàng + 1 Vương Ấn (Relic) + Thẻ Bài Nâng Cấp. |
| ❓ | Sự Kiện Tâm Lý | Kích hoạt ngẫu nhiên 1 trong 10 tình huống đấu trí sinh tử (chi tiết ở Phần 2). | Tùy thuộc vào quyết định và khả năng đọc vị của người chơi. |
| 💰 | Chợ Đen & Lò Rèn | Mua bài, mua Relic, đốt bài rác, rèn Ấn Triện lên quân cờ hoặc vay nặng lãi. | Tiêu tốn Vàng hoặc HP để tối ưu hóa sức mạnh. |
| 🔥 | Trạm Dưỡng Quân | Chọn 1 trong 3 hành động: Hồi Phục (+30% Max HP cho Vua), Chiêu Hồn (Hồi sinh tối đa 2 quân cờ đã tử trận), hoặc Nâng Cấp Bài (Nâng cấp 1 lá bài bất kỳ). | Duy trì tài nguyên sống và độ ổn định bộ bài. |
| 📦 | Rương Báu Bị Khóa | Nhận miễn phí 1 Vương Ấn (Relic) nhưng bắt buộc phải chọn kèm 1 Thẻ Lời Nguyền vào bộ bài hoặc giảm vĩnh viễn -3 Max HP. | Tăng đột biến sức mạnh combo đi kèm rủi ro dài hạn. |
| 👑 | Ải Trùm (Boss) | Đối đầu với 1 trong 8 Boss mang luật gian lận đặc trưng. | 60 Vàng + 1 Boss Relic + Hồi phục 50% HP đã mất của Vua. |

Quy tắc Tử Trận (Fallen Pieces): Trong chế độ Roguelike, nếu một quân cờ thường (Hộ Vệ, Kỵ Binh, Tốt) bị địch ăn trong trận, nó chuyển sang trạng thái Tử Trận và sẽ vắng mặt ở trận tiếp theo cho đến khi bạn hồi sinh nó tại Trạm Dưỡng Quân hoặc Lò Rèn. Điều này buộc người chơi phải cân nhắc kỹ trước khi thí quân để lấy tempo.

## 2. MƯỜI SỰ KIỆN NGẪU NHIÊN TÂM LÝ CHIẾN (PSYCHOLOGICAL EVENTS)

Mỗi sự kiện đều được thiết kế theo cấu trúc lý thuyết trò chơi (Game Theory), đẩy người chơi vào thế tiến thoái lưỡng nan giữa lòng tham, nỗi sợ và khả năng đọc vị đối thủ.

### Sự kiện 1: Chiếc Hộp Của Kẻ Tham Lam (The Pandora Box)

- Cảm hứng: Liar Game (Trò chơi Buôn Lậu & Đảo Thiên Đường).
- Bối cảnh: Một gã đeo mặt nạ đặt hai chiếc hộp (Vàng và Đen) lên bàn. Bạn và gã cùng bí mật chọn Mở Hộp hoặc Khóa Hộp, sau đó lật thẻ đồng thời:
  - Cả hai cùng Mở: Hệ thống thưởng cho mỗi bên +20 Vàng.
  - Bạn Mở — Gã Khóa: Gã cướp toàn bộ phần thưởng (+40 Vàng), bạn bị phạt -5 HP.
  - Bạn Khóa — Gã Mở: Bạn cướp trọn +40 Vàng, gã tay trắng.
  - Cả hai cùng Khóa: Không ai nhận được vàng, cả hai mất -2 HP phí thời gian.
- Manh mối đọc vị: Trước khi chọn, gã nói một câu thoại tiết lộ xu hướng AI (ví dụ: nếu gã đang thiếu tiền, 75% gã sẽ chọn Khóa để lừa bạn; nếu gã cười lớn và đặt tay lên hộp Vàng, 70% gã chọn Mở để dụ bạn Khóa vào vòng lặp sau).
### Sự kiện 2: Cân Đong Sinh Mệnh (The Flesh Scale)

- Cảm hứng: Kaiji (Đánh cược bằng chính cơ thể).
- Bối cảnh: Một chiếc cân đồng đặt giữa phòng. Đĩa cân bên trái đặt sẵn một chiếc rương chứa Relic, đĩa bên phải trống rỗng.
- Lựa chọn: Bạn có thể cắt vĩnh viễn Max HP của Vua để đặt lên đĩa cân (tối đa 3 lần trong sự kiện này):
  - Lần 1 (-3 Max HP): Nhận ngẫu nhiên 1 Relic Thường.
  - Lần 2 (-4 Max HP nữa): Nhận ngẫu nhiên 1 Relic Hiếm.
  - Lần 3 (-5 Max HP nữa): Được tự chọn 1 trong 3 Relic Huyền Thoại, nhưng HP hiện tại của Vua bị giảm xuống còn 50% Max HP mới.
  - Rời đi: Không mất gì.
- Ý nghĩa chiến thuật: Cắt Max HP đồng nghĩa với việc thu hẹp vĩnh viễn lượng "vốn" bạn có thể dùng để tố cược trong các trận Boss sau này.
### Sự kiện 3: Khế Ước Của Tay Ném Bóng Bẩn (Asymmetric Contract)

- Cảm hứng: One Outs (Hợp đồng lương bất cân xứng).
- Bối cảnh: Một tay môi giới mặc vest trắng đưa ra bản hợp đồng ràng buộc cho trận đấu kế tiếp của bạn.
- Lựa chọn:
  - Ký Khế Ước "Độc Hành": Trận tới bạn bị khóa toàn bộ quân Kỵ Binh (không được xuất trận) và khởi đầu với -5 HP. Phần thưởng nếu thắng: Nhận ngay +90 Vàng và +1 Relic. Hình phạt nếu bị chiếu dù chỉ 1 lần trong trận: Mất vĩnh viễn 1 Relic đang mang.
  - Ký Khế Ước "Tất Tay": Trận tới bạn bắt buộc phải Tố tối đa (Max Bet) ở mọi vòng đấu (cấm Fold và cấm Check). Phần thưởng nếu thắng: Nâng cấp miễn phí 2 lá bài bất kỳ.
  - Xé Hợp Đồng: Bỏ qua sự kiện an toàn.
### Sự kiện 4: Ổ Đạn Của Nữ Bá Tước (The Six-Chamber Ante)

- Cảm hứng: Kakegurui (Đánh cược với xác suất chết chóc).
- Bối cảnh: Một quý tộc đặt khẩu súng lục ổ quay 6 viên lên bàn, nạp vào 1 viên đạn thật và xoay ổ đạn.
- Cơ chế Push Your Luck: Bạn có thể bóp cò bao nhiêu lần tùy thích trước khi dừng lại (không xoay lại ổ đạn sau mỗi phát):
  - Phát 1 sống sót (5/6): Nhận +25 Vàng.
  - Phát 2 sống sót (4/5): Nhận thêm +35 Vàng.
  - Phát 3 sống sót (3/4): Nhận +1 Relic ngẫu nhiên.
  - Phát 4 sống sót (2/3): Hồi đầy 100% HP Vua và nâng cấp 1 quân cờ.
  - Nếu trúng đạn (1/6 → 1/2): Mất toàn bộ phần thưởng tích lũy trong sự kiện, Vua chịu 14 sát thương xuyên giáp (không thể làm chết Vua nếu HP ≤14, đưa Vua về còn 1 HP) và sự kiện lập tức kết thúc.
### Sự kiện 5: Bẫy Axit 15 Giây (The Acid Timer)

- Cảm hứng: Alice in Borderland (Trò chơi trí tuệ dưới áp lực thời gian thực).
- Bối cảnh: Cửa phòng khóa chặt, một ống axit bắt đầu nhỏ giọt phía trên Vua của bạn. Trên bàn bày sẵn một thế cờ tàn 6x6.
- Cơ chế: Bạn có 15 giây thời gian thực (hoặc 1 lần chỉ định duy nhất) để tìm ra nước đi Chiếu Tướng hợp lệ duy nhất trên bàn cờ:
  - Giải đúng trong 15 giây: Vua an toàn, nhận +45 Vàng và 1 Thẻ Tâm Lý hiếm.
  - Giải sai hoặc hết giờ: Vua mất 7 HP và bạn bị nhét 1 lá bài Lời Nguyền Hoảng Loạn (1 AP: Không có tác dụng, tự hủy khi hết trận) vào bộ bài.
  - Đập vỡ đồng hồ (Bỏ chạy): Mất 4 HP ngay lập tức để thoát ra an toàn mà không cần giải đố.
### Sự kiện 6: Phiên Đấu Giá Mù (The Sealed-Bid Auction)

- Cảm hứng: Liar Game & Lý thuyết đấu giá trả tiền cho cả người thua (All-Pay Auction).
- Bối cảnh: Một chiếc Vương Ấn Huyền Thoại được đặt trên bục đấu giá. Đối thủ của bạn là một bóng ma ẩn danh đang sở hữu ngẫu nhiên từ 15 đến 55 Vàng.
- Luật đấu giá tàn nhẫn: Bạn và bóng ma cùng bí mật chọn mức giá đặt cược (từ 0 đến toàn bộ số Vàng bạn có):
  - Người đặt giá cao hơn sẽ nhận được Vương Ấn và mất số Vàng đã đặt.
  - Cạm bẫy: Người đặt giá thấp hơn vẫn bị trừ 50% số Vàng đã đặt mà không nhận được gì!
  - Nếu bạn đặt 0 Vàng, bạn đứng ngoài cuộc chơi an toàn.
### Sự kiện 7: Đấu Trường Nhân Bản (The Doppelgänger Wager)

- Cảm hứng: Darwin's Game (Đánh cược năng lực sinh tồn).
- Bối cảnh: Một tấm gương hắc ám hiện ra, yêu cầu bạn chọn 1 quân cờ đang sống trong đội hình (Hộ Vệ, Kỵ Binh hoặc Tốt) để bước vào gương đấu tay đôi với bản sao của chính nó.
- Cơ chế: Tỷ lệ thắng của quân cờ được tính dựa trên số lượng lá bài cùng hệ đang có trong bộ bài của bạn (mỗi lá tương ứng +8% tỷ lệ thắng, cơ bản 40%):
  - Nếu thắng: Bạn nhận được một bản sao vĩnh viễn của quân cờ đó vào đội hình (ví dụ: sở hữu 2 Hộ Vệ cùng lúc!).
  - Nếu thua: Quân cờ đó bị bản sao nuốt chửng và xóa vĩnh viễn khỏi đội hình của bạn.
  - Từ chối bước vào: Mất 10 Vàng phí mở cửa.
### Sự kiện 8: Bữa Tiệc Của Kẻ Phản Bội (The Judas Banquet)

- Cảm hứng: Tomodachi Game (Bài kiểm tra lòng tin nhóm).
- Bối cảnh: Ba kẻ lạ mặt bị còng tay mời bạn góp vốn để mở khóa chiếc rương kho báu ở giữa bàn.
- Lựa chọn:
  - Góp Vốn (20 Vàng hoặc 6 HP): Hệ thống tráo 4 lá bài úp mặt gồm 3 lá Hợp Tác và 1 lá Phản Bội, sau đó bạn rút 1 lá:
    - Rút trúng Hợp Tác (75%): Nhận lại gấp đôi vốn (40 Vàng hoặc +12 HP) + 1 lần Xóa Bài miễn phí.

    - Rút trúng Phản Bội (25%): Mất trắng vốn góp và nhận lời nguyền Nghi Kỵ (không được dùng thẻ 0 AP ở trận tiếp theo).

  - Mua Chuộc Ngầm (+10 Vàng phụ phí): Bạn bí mật hối lộ tên chia bài để rút bớt 1 lá Phản Bội khỏi bàn (tăng tỷ lệ thành công lên 100%, nhưng giảm lợi nhuận ròng).
### Sự kiện 9: Con Xúc Xắc Bị Đẽo Góc (Underground Chinchiro)

- Cảm hứng: Kaiji (Ván xúc xắc Chinchiro dưới hầm lao động).
- Bối cảnh: Một tên cai ngục rủ bạn đổ 3 viên xúc xắc trong chiếc bát sứ.
- Lựa chọn:
  - Chơi Sòng Phẳng (Cược 20 Vàng): Tỷ lệ thắng 45%. Thắng nhận +45 Vàng; thua mất 20 Vàng.
  - Dùng Xúc Xắc Gian Lận 4-5-6 (Cược 30 Vàng): Tỷ lệ thắng nhảy vọt lên 85% (thắng ăn +70 Vàng). Tuy nhiên, có 15% xác suất bị tên cai ngục phát hiện gian lận: hắn lập tức tịch thu toàn bộ Vàng trên người bạn và chặt đứt một ngón tay của Vua (giảm -1 AP tối đa trong suốt trận đấu tiếp theo!).
### Sự kiện 10: Tiệm Cầm Đồ Ký Ức (The Memory Pawnshop)

- Cảm hứng: Inscryption & No Game No Life (Đánh đổi quy tắc lấy sức mạnh).
- Bối cảnh: Một lão mù ngồi sau quầy cầm đồ, thu mua những kỹ năng và tài nguyên chiến thuật của bạn.
- Lựa chọn:
  - Bán Vương Ấn: Đổi 1 Relic đang sở hữu lấy +65 Vàng ngay lập tức.
  - Cầm Cố Binh Chủng: Chấp nhận khóa không sử dụng một loại quân (ví dụ: Hộ Vệ) trong 2 trận tiếp theo để nhận ngay 1 Ấn Triện Quân Cờ cao cấp miễn phí.
  - Chuộc Lại Ký Ức (30 Vàng): Hồi sinh toàn bộ quân cờ đã tử trận và xóa 1 Thẻ Lời Nguyền khỏi bộ bài.
## 3. CƠ CHẾ CỬA HÀNG & HỆ THỐNG NÂNG CẤP (BLACK MARKET & ROYAL FORGE)

Cửa hàng xuất hiện 1–2 lần mỗi Hồi và luôn có mặt trước ải Boss cuối Hồi. Để tạo ra chiều sâu chiến thuật, Cửa hàng không chỉ bán bài mà chia làm 3 phân khu tương tác trực tiếp với cả Bộ Bài lẫn Bàn Cờ.

### 3.1. Phân khu 1: Quầy Chợ Đen (Thẻ Bài, Vương Ấn & Đốt Bài)

- Kệ Thẻ Lệnh (4 lá): Bán 4 lá bài Lệnh Điều Quân ngẫu nhiên (giá 20–35 Vàng). Luôn có ngẫu nhiên 1 lá được gắn nhãn Giảm Giá 50%.
- Kệ Vương Ấn (3 lá):
  - 1 Relic Thường (45 Vàng).
  - 1 Relic Hiếm (75 Vàng).
  - 1 Relic Bị Nguyền Rủa (30 Vàng — Giá rẻ bất ngờ): Mang lại sức mạnh phá vỡ giới hạn nhưng kèm điều kiện khắc nghiệt (ví dụ: Vương Miện Điên Loạn: Nhân ×3 Mult mọi đòn chiếu, nhưng Vua của bạn không bao giờ được phép di chuyển).
- Lò Hỏa Thiêu (Card Removal): Đốt bỏ vĩnh viễn 1 lá bài khỏi bộ bài để tinh gọn combo. Giá khởi điểm là 25 Vàng, tăng thêm +15 Vàng sau mỗi lần sử dụng trong suốt hành trình.
### 3.2. Phân khu 2: Lò Rèn Quân Cờ (Piece Foundry — Nâng cấp Vật lý)

Đây là cơ chế kết nối trực tiếp yếu tố Roguelike với các quân cờ trên bàn. Mỗi quân cờ cụ thể trong đội hình của bạn (ví dụ: con Tốt ở cột D hoặc Kỵ Binh cánh trái) có 1 Khe Ấn Triện (Crest Slot) để khắc vĩnh viễn một nâng cấp sau:


| Tên Ấn Triện | Giá | Hiệu ứng vĩnh viễn trên quân cờ được khắc |
| --- | --- | --- |
| Ấn Triện Tiên Phong | 35 Vàng | Khi bắt đầu trận đấu, quân này được đặt tiến lên trước 1 hàng (chiếm ưu thế không gian ngay lượt 1). |
| Ấn Triện Giáp Nặng | 40 Vàng | Lần đầu tiên quân này bị tấn công trong mỗi trận, nó chặn đứng đòn ăn quân và đẩy lùi quân địch về vị trí cũ. |
| Ấn Triện Tế Đàn | 45 Vàng | Quân này luôn được tính là đang đứng trong Vùng Tế Đàn (+1 Mult) bất kể vị trí thực tế trên bàn cờ. |
| Ấn Triện Sát Thủ | 50 Vàng | Khi quân này ăn quân địch, Vua hồi +3 HP (thay vì +1 HP) và bạn rút ngay 1 lá bài. |
| Ấn Triện Hư Không | 55 Vàng | Quân này được phép đi xuyên qua tối đa 1 quân đồng minh nằm trên đường di chuyển của nó. |
| Ấn Triện Cảm Tử | 30 Vàng | Khi quân này bị địch ăn, nó tự động đẩy +4 HP từ ngân hàng vào Bể Cược hiện tại. |

- Dịch vụ Tái Chiêu Mộ (25 Vàng): Hồi sinh 1 quân cờ đã tử trận từ các ván trước.
### 3.3. Phân khu 3: Bàn Khắc Chữ (The Scribing Table — Nâng cấp Thẻ Bài)

Người chơi có thể trả 35 Vàng để nâng cấp một lá bài trong bộ bài lên phiên bản Tinh Hoa (+) với các bước nhảy vọt về cơ chế:


| Thẻ gốc | Phiên bản Tinh Hoa (+) | Giá trị chiến thuật mang lại |
| --- | --- | --- |
| Bước Nhảy Bóng Tối (1 AP) | Bước Nhảy Bóng Tối+ (0 AP) | Biến thành Thẻ Nhanh miễn phí AP, cho phép mở combo mà không tốn lượt hành động. |
| Lá Bài Úp Mặt (1 AP) | Lá Bài Úp Mặt+ (1 AP) | Nếu đối thủ Raise, nhận ×2.5 Mult; ngay cả khi đối thủ không Raise vẫn nhận +5 Điểm Cơ Bản. |
| Hoán Đổi Vương Quyền (1 AP) | Hoán Đổi Vương Quyền+ (1 AP) | Đổi chỗ Vua với quân đồng minh, được phép trực tiếp chiếu Vua địch và nhận +1 Mult. |
| Mệnh Lệnh Hy Sinh (1 AP) | Mệnh Lệnh Hy Sinh+ (1 AP) | Hiến tế 1 Tốt để gây 6 sát thương trực tiếp lên Vua địch, rút 1 lá bài và không tính là Tử Trận. |
| Ngòi Nổ Cờ Tướng (1 AP) | Ngòi Nổ Cờ Tướng+ (1 AP) | Kỵ Binh có thể nhảy qua tối đa 2 quân làm ngòi và cộng thêm +4 Điểm Cơ Bản. |

### 3.4. Cơ chế "Tín Dụng Đen" (Loan Shark — Đậm chất Kaiji)

Nếu người chơi thiếu tiền mua một món đồ quyết định trong Cửa Hàng, Chủ Quầy cho phép thực hiện Vay Nóng:

- Quyền lợi: Nhận ngay +45 Vàng tiền mặt tại chỗ (tối đa 1 lần mỗi Cửa Hàng).
- Hệ quả: Bộ bài của bạn bị nhét vĩnh viễn 1 lá bài Lời Nguyền Giấy Ghi Nợ (IOU) (Không thể đốt bỏ bằng Lò Hỏa Thiêu; mỗi khi rút lá này lên tay ở đầu vòng, Vua của bạn tự động mất 2 HP nộp thẳng vào Bể Cược của đối thủ!).
## 4. CÂN BẰNG KINH TẾ META-GAME (ECONOMY & PACING MATH)

Để đảm bảo hệ thống bản đồ, sự kiện và cửa hàng vận hành chặt chẽ mà không bị lạm phát sức mạnh (Power Creep), các thông số được neo theo khung toán học sau:

1. Kiểm soát dòng tiền (Gold Sink vs. Gold Faucet):
  - Tổng thu nhập trung bình của người chơi trong Hồi 1 (gồm 4 trận thường, 1 trận Tinh Anh và phần thưởng Boss) rơi vào khoảng 130 – 160 Vàng.
  - Một lần ghé Cửa Hàng đầy đủ (mua 1 Relic Hiếm 75 Vàng + 1 Ấn Triện Quân Cờ 45 Vàng + Đốt 1 lá bài 25 Vàng) tiêu tốn 145 Vàng.
  - Kết quả thiết kế: Người chơi không bao giờ đủ tiền mua sạch Cửa Hàng, buộc phải đưa ra lựa chọn định hình lối chơi rõ rệt: dồn tiền xây dựng cỗ máy Relic, tinh gọn bộ bài tạo combo vô hạn, hay rèn một siêu quân cờ gánh đội.
2. Chống lạm phát Sinh Lực (HP Cap):
  - Vì HP của Vua chính là lượng sát thương tiềm năng khi All-in vào Bể Cược, Max HP của Vua được khóa trần tối đa ở mức 40 HP (kể cả khi có Relic tăng máu). Điều này ngăn chặn việc người chơi tích trữ 80–100 HP ở cuối game rồi thắng Boss chỉ bằng cách "lấy tiền đè người" mà bỏ qua chiến thuật bàn cờ.
3. Cân bằng rủi ro Sự Kiện (EV Calibration):
  - Mọi sự kiện có yếu tố xác suất (Ổ Đạn Nữ Bá Tước, Xúc Xắc Chinchiro, Bữa Tiệc Phản Bội) đều được tính toán sao cho Giá trị kỳ vọng (Expected Value - EV) của lựa chọn mạo hiểm cao hơn lựa chọn an toàn khoảng 15–20%, nhưng kèm theo rủi ro phá vỡ nhịp độ (mất HP vốn cược hoặc dính bài Lời Nguyền). Người chơi giỏi sẽ chỉ mạo hiểm khi đang dẫn trước về tài nguyên, hoặc khi bị dồn vào chân tường buộc phải lật kèo.

---

## Turn 5 — User

Hãy liệt kê và giải quyết 15 tình huống biên và tranh cãi luật chơi (Edge Cases & FAQ) dễ xảy ra nhất khi kết hợp thẻ bài, Ấn Triện quân cờ, Relic và luật của 8 Boss trong Sovereign's Ante.

### Assistant Response

NGUYÊN TẮC TỐI THƯỢNG KHI XỬ LÝ TRANH CHẤP (GOLDEN RULE HIERARCHY): Khi hai quy tắc mâu thuẫn trực tiếp với nhau, thứ tự ưu tiên ghi đè từ cao xuống thấp luôn là: 1. Luật của Boss → 2. Thẻ Bài Lệnh Điều Quân → 3. Vương Ấn (Relic) → 4. Ấn Triện Quân Cờ (Crest) → 5. Luật Cờ Cơ Bản. (Ngoại lệ duy nhất: Hiệu ứng mang từ khóa "Không thể..." luôn thắng hiệu ứng mang từ khóa "Được phép...").

## NHÓM 1: THỨ TỰ GIẢI QUYẾT & TOÁN HỌC SÁT THƯƠNG

### 1. Chiếu Tướng Kép (Cả hai Vua cùng bị chiếu ở Pha 4)

- Tình huống: Sau khi cả hai hoàn thành Pha Hành Động, Vua của A và Vua của B đều đang nằm trong tầm chiếu của quân đối phương, và sát thương tính toán đủ để đưa cả hai về 0 HP (hoặc âm) cùng lúc. Ai thắng?
- Phán quyết chính thức: Sát thương ở Pha 4 luôn được trừ đồng thời. Nếu cả hai Vua cùng về <= 0 HP sau khi trừ sát thương, người thắng cuộc được xác định theo thứ tự ưu tiên:
1. Người tố cao hơn ở Pha Đặt Cược (nếu có bên tố thêm).
2. Nếu hai bên cược bằng nhau, người đang giữ Thẻ Quyền Tố (First Bettor Token) trong vòng đó sẽ giành chiến thắng với 1 HP còn sót lại (Quy tắc Quyền Ưu Tiên Đòn Quyết Định).
- Lý do thiết kế: Loại bỏ hoàn toàn kết quả Hòa (Draw) gây cụt hứng trong chế độ Roguelike, đồng thời biến Thẻ Quyền Tố thành một tài nguyên chiến thuật thực sự để người chơi tính toán thời điểm "đổi mạng".
### 2. Thứ tự cộng và nhân Hệ Số Nhân (Additive vs. Multiplicative Mult)

- Tình huống: Người chơi có 1 quân chiếu đứng ở Vùng Tế Đàn (+1 Mult), cầm trên tay 2 lá bài với Relic Mặt Nạ Vô Cảm (+0.5 Mult mỗi lá = +1 Mult), đồng thời kích hoạt Ấn Ký Kẻ Liều Lĩnh (×2 Mult khi HP <= 12) và Ấn Ký Gọng Kìm (×2 Total Mult). Công thức nhân theo thứ tự nào?
- Phán quyết chính thức: Mọi hiệu ứng +Mult (cộng thêm) luôn được tính trước, sau đó mới nhân lần lượt với các hiệu ứng ×Mult (nhân hệ số). Kết quả sát thương cuối cùng luôn làm tròn lên số nguyên gần nhất.
  - Ví dụ chuẩn: Khởi điểm 1 Mult + 1 (Tế Đàn) + 1 (Mặt Nạ) = 3 Mult. Sau đó nhân ×2 (Kẻ Liều Lĩnh) = 6 Mult, rồi nhân ×2 (Gọng Kìm) = 12 Mult.
- Lý do thiết kế: Giữ đúng chuẩn toán học của Balatro, giúp người chơi dễ nhẩm sát thương trước khi quyết định All-in ở Pha Đặt Cược.
### 3. Mũi Tên Biên Thùy kiểm tra vị trí bắt đầu hay vị trí kết thúc?

- Tình huống: Relic Mũi Tên Biên Thùy ghi: "Nếu quân tung đòn chiếu xuất phát từ Cột A hoặc Cột F, nhận +8 Điểm Cơ Bản và +1 Mult". Điều này tính dựa trên vị trí quân cờ lúc bắt đầu vòng hay lúc tung đòn chiếu ở Pha 4?
- Phán quyết chính thức: Tính tại vị trí quân cờ đang đứng ở Pha 4 (thời điểm đường chiếu được xác lập). Nếu quân cờ xuất phát từ Cột A nhưng di chuyển vào Cột C để chiếu Vua, Relic này không kích hoạt. Ngược lại, nếu nó di chuyển từ Cột C ra Cột A và chiếu Vua từ biên bàn cờ, Relic có kích hoạt.
- Lý do thiết kế: Tránh việc phải ghi nhớ lịch sử tọa độ của từng quân cờ qua nhiều bước di chuyển trong một lượt, giúp bản chơi vật lý vận hành mượt mà không cần ghi chép.
### 4. Tự đưa Vua vào tầm chiếu hoặc cố tình không giải chiếu

- Tình huống: Người chơi A có thể di chuyển Vua để thoát khỏi đường chiếu của B, nhưng A cố tình giữ Vua đứng yên (hoặc đi vào ô bị chiếu) để dồn 2 AP cho việc tấn công ngược lại Vua B. Nước đi này có hợp lệ không?
- Phán quyết chính thức: Hoàn toàn hợp lệ. Khác với cờ vua cổ điển cấm nước đi tự sát, trong Sovereign's Ante, Vua không bị ăn trực tiếp mà chỉ mất HP ở Pha 4. Người chơi được tự do chấp nhận ăn sát thương chiếu để đổi lấy nhịp độ tấn công hoặc cố tình hạ HP của mình xuống ngưỡng <= 12 HP nhằm kích hoạt Ấn Ký Kẻ Liều Lĩnh.
- Lý do thiết kế: Mở khóa lối chơi "lấy máu đổi sát thương" (Risk-Reward), tạo nên những pha lật kèo nghẹt thở khi Vua chỉ còn 1–2 HP.
## NHÓM 2: TƯƠNG TÁC THẺ BÀI & ẤN TRIỆN QUÂN CỜ

### 5. Ấn Triện Giáp Nặng chặn đòn trước Xung Kích Đột Phá & Ấn Triện Sát Thủ

- Tình huống: Kỵ Binh của A dùng thẻ Xung Kích Đột Phá (hồi 1 AP nếu ăn được quân địch) tấn công một quân của B đang mang Ấn Triện Giáp Nặng (chặn đứng lần tấn công đầu tiên và đẩy lùi kẻ địch). A có được hồi 1 AP không? Quân có Ấn Triện Sát Thủ có được kích hoạt hiệu ứng không?
- Phán quyết chính thức: Không. Ấn Triện Giáp Nặng biến đòn tấn công thành trạng thái Bị Chặn (Blocked)—không có quân nào bị loại khỏi bàn cờ nên không tính là Ăn Quân (Capture). Quân tấn công bị đẩy lùi về ô xuất phát, không hồi AP, không kích hoạt Ấn Triện Sát Thủ hay Chén Thánh Huyết Tế, và lớp giáp của quân phòng thủ bị vỡ cho đến hết trận.
- Lý do thiết kế: Đảm bảo giá trị phòng ngự của Ấn Triện Giáp Nặng trước các lá bài càn quét diện rộng.
### 6. Hoán Đổi Vương Quyền tạo ra "Chiếu Mở" (Discovered Check)

- Tình huống: Thẻ Hoán Đổi Vương Quyền (#7) ghi: "Đổi chỗ Vua của bạn với bất kỳ quân đồng minh nào. Không thể dùng để trực tiếp chiếu Vua địch". Nếu A đổi chỗ Vua với một con Tốt đang đứng chắn trước mặt Kỵ Binh của A, làm lộ đường cho Kỵ Binh chiếu thẳng vào Vua B, nước đi này có hợp lệ không?
- Phán quyết chính thức: Hoàn toàn hợp lệ. Cụm từ "trực tiếp chiếu" chỉ cấm việc bản thân Vua hoặc quân đồng minh vừa được hoán đổi vị trí trực tiếp tạo ra tầm chiếu mới lên Vua địch. Việc mở đường cho một quân cờ thứ 3 đang phục kích sẵn phía sau (Chiếu mở) được công nhận hợp lệ và vẫn nhận trọn vẹn +1 Mult của thẻ bài.
- Lý do thiết kế: Thưởng cho tư duy sắp đặt đội hình nhiều lớp từ các vòng trước, biến Hoán Đổi Vương Quyền thành công cụ tạo combo cao cấp.
### 7. Pháo Đài Sắt đối đầu Mệnh Lệnh Hy Sinh & Cơn Sốt Vàng (Boss 1)

- Tình huống: Một quân Tốt được buff thẻ Pháo Đài Sắt (#9 — "không thể bị ăn cho đến hết vòng này"). Chủ nhân của nó có thể dùng thẻ Mệnh Lệnh Hy Sinh (#8) để tự tiêu diệt chính con Tốt đó không? Và Boss 1 (Kẻ Đào Mỏ) có thể biến con Tốt đó thành Khối Vàng ở cuối Vòng 3 không?
- Phán quyết chính thức: Cả hai đều CÓ. Từ khóa "không thể bị ăn" chỉ bảo vệ quân cờ trước đòn tấn công trực tiếp của quân địch. Hiệu ứng tự hiến tế từ chủ nhân (Mệnh Lệnh Hy Sinh) hoặc hiệu ứng biến đổi môi trường toàn bản đồ của Boss (Cơn Sốt Vàng) không phải là đòn ăn quân nên vẫn thực thi bình thường.
- Lý do thiết kế: Giữ sự tách bạch rõ ràng giữa các khái niệm Ăn quân (Capture), Hiến tế (Sacrifice) và Biến đổi (Transform).
### 8. Thăng Hoa Tốt giữa chuỗi di chuyển đa bước & Bảo toàn Ấn Triện

- Tình huống: Một con Tốt mang Ấn Triện Hư Không dùng thẻ Nước Cờ Lệch Pha (#6) để tiến chạm hàng cuối sân địch (Hàng 6). Nó biến thành Hộ Vệ ngay lập tức hay cuối vòng? Nó có giữ lại Ấn Triện Hư Không không, và có được đi tiếp bước thứ 2 của Hộ Vệ không?
- Phán quyết chính thức:
1. Quá trình Thăng Hoa diễn ra ngay lập tức khoảnh khắc quân Tốt chạm hàng cuối, Vua hồi +5 HP ngay tại chỗ.
2. Ấn Triện trên thân quân cờ được bảo toàn vĩnh viễn khi thăng cấp thành Hộ Vệ.
3. Hành động di chuyển hiện tại của quân đó kết thúc ngay sau khi Thăng Hoa (không được đi tiếp thêm bước của Hộ Vệ trong cùng 1 thẻ bài), nhưng nó vẫn tham gia chiếu Vua địch ở Pha 4 với tư cách Hộ Vệ (5 Điểm Cơ Bản).
- Lý do thiết kế: Ngăn chặn tình trạng một quân Tốt vừa thăng cấp đã lao ngược lại càn quét bàn cờ trong cùng 1 AP, giữ nhịp độ cân bằng.
### 9. Lá Bài Úp Mặt trước Đọc Vị Hoàn Hảo (#18) & Boss 2 (Người Chia Bài)

- Tình huống: Thẻ Lá Bài Úp Mặt (#15) cho phép đặt úp xuống bàn và chỉ lật mở ở Pha 4. Khi người chơi đánh lá bài này xuống, Boss 2 (Người Chia Bài Bị Bịt Mắt) có thể bắt bài hệ Tâm Lý của nó không? Và thẻ Đọc Vị Hoàn Hảo (#18) có chỉ định cấm được lá này khi nhìn bài trên tay đối thủ không?
- Phán quyết chính thức: Có cho cả hai. Mặt lưng hoặc khung viền của mỗi lá bài luôn hiển thị công khai Hệ bài (Di Chuyển / Chiến Thuật / Tâm Lý) và Chi phí AP; chỉ có phần nội dung hiệu ứng chi tiết bị giấu kín khi đặt úp. Do đó, Boss 2 vẫn có thể bắt bài hệ Tâm Lý, và người chơi có thể dùng Lá Bài Úp Mặt để đánh lừa đối thủ rằng mình đang giấu một thẻ Tâm Lý khác.
- Lý do thiết kế: Đảm bảo tính minh bạch thông tin hệ thống trong khi vẫn giữ được yếu tố đánh lừa tâm lý.
## NHÓM 3: VƯƠNG ẤN & KINH TẾ ĐẶT CƯỢC

### 10. Máu mất do Bỏ Bài (Fold) & Nhẫn Kẻ Tống Tiền có kích hoạt Xu Bù Đắp không?

- Tình huống: Người chơi B bỏ bài (Fold) ở Pha 2 sau khi đã cược 5 HP, đồng thời người chơi A sở hữu Nhẫn Kẻ Tống Tiền khiến B mất thêm 2 HP trực tiếp. Ngoài ra, B cũng đang dính lời nguyền Giấy Ghi Nợ mất thêm 3 HP. Tổng cộng B mất 10 HP trong vòng này. B có nhận được Xu Bù Đắp (Underdog Token) ở cuối vòng không?
- Phán quyết chính thức: Không. Xu Bù Đắp chỉ kích hoạt duy nhất khi một người chơi mất từ 10 HP trở lên từ sát thương Chiếu Cộng Hưởng ở Pha 4. Máu mất do tự nguyện đặt cược, Fold, bài Lời Nguyền hoặc hiệu ứng đốt máu trực tiếp ngoài Pha 4 đều không được tính.
- Lý do thiết kế: Ngăn chặn việc người chơi cố tình tự đốt máu qua các lá bài/lời nguyền để "farm" Xu Bù Đắp miễn phí.
### 11. Vương Miện Tiên Phong khi Boss 8 (Quản Trò Vô Diện) xoay bàn cờ 90°

- Tình huống: Ở Giai Đoạn 2 của Boss 8, bàn cờ bị xoay 90 độ theo chiều kim đồng hồ mỗi cuối vòng. Lúc này, đâu được tính là "nửa sân đối phương" để kích hoạt Relic Vương Miện Tiên Phong (×1.5 Mult khi Vua đứng ở nửa sân địch) và hướng tiến của quân Tốt?
- Phán quyết chính thức: Hệ quy chiếu luôn cố định theo ghế ngồi của người chơi (Hàng 1–3 tính từ phía bạn là sân nhà; Hàng 4–6 là sân địch), bất kể bàn cờ bị xoay bao nhiêu lần. Sau khi bàn cờ xoay 90 độ, mọi quân Tốt của bạn vẫn luôn tiến thẳng về phía Hàng 6 trước mặt bạn.
- Lý do thiết kế: Tạo ra cơ chế "tái định vị chiến trường" cực kỳ thú vị: một quân Tốt bị kẹt ở góc phải sau khi bàn xoay 90 độ có thể bất ngờ nằm ngay sát hàng Thăng Hoa của đối thủ!
### 12. Cán Cân Vàng kết hợp với Khế Ước Bóng Tối

- Tình huống: Relic Cán Cân Vàng thưởng +6 HP từ ngân hàng vào Bể Cược mỗi khi bạn "Tố (Raise) tối đa mức cược của vòng". Trong khi đó, Relic Khế Ước Bóng Tối tăng giới hạn cược tối đa (Max Bet) của riêng bạn lên +2 HP so với quy định của vòng (ví dụ Vòng 1 từ 3 HP thành 5 HP). Bạn cần tố 3 HP hay 5 HP để kích hoạt Cán Cân Vàng?
- Phán quyết chính thức: Bạn bắt buộc phải tố đủ trần cược cá nhân của chính mình (5 HP). Nếu chỉ tố 3 HP, hệ thống coi đó là mức cược thường và Cán Cân Vàng không kích hoạt.
- Lý do thiết kế: Đảm bảo người chơi phải chấp nhận rủi ro tương xứng với trần cược mở rộng của bản thân để nhận khoản thưởng lớn từ ngân hàng.
## NHÓM 4: LUẬT ĐẶC BIỆT CỦA 8 BOSS

### 13. Boss 4 (Nữ Bá Tước E-Card) — Chiếu Gọng Kìm gồm cả Tốt lẫn Hộ Vệ

- Tình huống: Luật của Nữ Bá Tước E-Card quy định: "Đòn chiếu từ quân cao cấp bị giảm 50% sát thương; đòn chiếu có sự tham gia của Tốt bỏ qua giảm sát thương và nhận ×4 Mult". Nếu người chơi chiếu Nữ Bá Tước bằng 1 quân Tốt VÀ 1 quân Hộ Vệ cùng lúc, sát thương của Hộ Vệ có bị chia đôi không?
- Phán quyết chính thức: Không bị chia đôi. Chỉ cần có ít nhất 1 quân Tốt nằm trong tổ hợp quân đang chiếu Vua Boss, toàn bộ đòn Chiếu Cộng Hưởng đó được nâng cấp thành "Cuộc Nổi Dậy Của Nô Lệ": bỏ qua hoàn toàn hiệu ứng giảm 50% sát thương và áp dụng ×4 Mult lên tổng sát thương của cả tổ hợp (bao gồm cả điểm của Hộ Vệ và Bể Cược).
- Lý do thiết kế: Khuyến khích người chơi dàn đội hình phối hợp (Tốt dẫn đường + Hộ Vệ bọc hậu) thay vì chỉ đẩy một con Tốt đơn độc dễ bị Boss tiêu diệt.
### 14. Boss 5 (Thợ Thuộc Da Chiến Trường) — Dùng Da Thú để Lọc Bài & Dọn Dẹp Sau Trận

- Tình huống: Boss 5 nhét các lá Da Thú (Pelt) vô dụng vào chồng bài bỏ của người chơi mỗi khi ăn quân. Người chơi có được phép dùng lá Da Thú làm nguyên liệu Lọc Bài (Mulligan) ở đầu Pha 1 để hồi +1 HP không? Và sau khi đánh bại Boss 5, các lá Da Thú có nằm lại vĩnh viễn trong bộ bài ở Hồi 3 không?
- Phán quyết chính thức:
1. Được phép dùng để Mulligan: Da Thú là một lá bài hợp lệ khi rút lên tay, do đó bạn hoàn toàn có thể bỏ úp 1 lá Da Thú ở Pha 1 để hồi +1 HP cho Vua.
2. Tự hủy sau trận: Da Thú là bài trạng thái tạm thời (Battle Token), toàn bộ sẽ tự động biến mất khỏi bộ bài ngay khi trận đấu với Boss 5 kết thúc.
- Lý do thiết kế: Biến cơ chế nhồi rác của Boss thành một bài toán quản lý tay bài thú vị (giữ lại 1 lá để hồi máu hay đốt AP để dọn sạch trước Vòng 4) mà không làm hỏng bộ bài của người chơi ở Hồi 3.
### 15. Boss 8 Giai Đoạn 3 (Sudden Death 1 HP) & Tương tác với Relic / Xu Bù Đắp

- Tình huống: Khi Boss 8 (Quản Trò Vô Diện) tụt xuống dưới 15 HP, Giai Đoạn 3 kích hoạt ngay lập tức: toàn bộ HP còn lại của cả hai Vua bị đổ hết vào Bể Cược, đưa cả hai về 1 HP và bước vào 1 vòng sinh tử duy nhất. Lúc này:
1. Relic Ấn Ký Kẻ Liều Lĩnh (<= 12 HP -> ×2 Mult) có tự động kích hoạt không?
2. Xu Bù Đắp (Underdog Token) và Thẻ Quyền Tố hoạt động thế nào?
- Phán quyết chính thức:
1. Ấn Ký Kẻ Liều Lĩnh tự động kích hoạt (×2 Mult) cho người chơi vì HP hiện tại là 1 HP <= 12 HP.
2. Giai Đoạn 3 bỏ qua Pha Đặt Cược (vì cả hai chỉ còn 1 HP và toàn bộ vốn đã nằm trong Bể Cược). Người chơi bắt đầu Pha Hành Động với đầy đủ 2 AP (nhưng không được dùng các hiệu ứng tự trừ HP như nội tại của Vua Huyết Tế vì Vua chỉ còn 1 HP). Nếu người chơi có Xu Bù Đắp, có thể tiêu hao nó để rút thêm 1 lá bài cho lượt cuối cùng.
- Lý do thiết kế: Đảm bảo màn kết thúc chiến dịch diễn ra trơn tru, kịch tính đến giây cuối cùng mà không bị kẹt bởi các điều kiện chi phí HP.

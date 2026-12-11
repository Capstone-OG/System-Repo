- # Kịch bản thuyết trình Slide (Slide 0 – Slide 7\)

- Tổng thời lượng trình bày slide: **8.5 phút** (trong khung bảo vệ 45 phút: 23 phút trình bày \+ demo, 22 phút hỏi đáp).  
- 

- ## Phần 1 — Mở đầu, bối cảnh và 3 vấn đề cốt lõi (Nhân · 2.5 phút)

- ### Slide 0 — Trang bìa và mục lục (20 giây)

- "Kính chào Quý Thầy Cô. Em là Mai Thành Nhân, đại diện nhóm **GFA26SE44** gồm Phạm Tấn Lộc (nhóm trưởng), Trần Thái Thịnh, Nguyễn Duy Khôi và em, dưới sự hướng dẫn của thầy Nguyễn Trọng Tài."  
- "Hôm nay nhóm xin trình bày báo cáo Defense 1.1 cho **V-Eval** — Hệ thống cá nhân hóa lộ trình học và luyện thi Đánh giá năng lực tích hợp AI. Bài trình bày gồm 8 phần từ bối cảnh, giải pháp,những tính năng đặc trưng , kiến trúc , tác nhân cho đến phần demo trực tiếp , kết luận và cuối cùng là Q\&A."  
- 

- ### Slide 1 — Bối cảnh đề tài (1 phút)

- "V-Eval phục vụ kỳ thi Đánh giá năng lực của ĐHQG-HCM với cấu trúc đề bài **V-ACT** bao gồm 120 câu hỏi trong vòng 150 phút,trên thang điểm 1200 trên 4 miền năng lực).Hệ thống  Phục vụ học sinh THPT (trọng tâm Lớp 12\) chuẩn bị thi ĐGNL và phụ huynh cùng đội ngũ vận hành tại các trung tâm luyện thi đa cơ sở . 

- ### Slide 2 — Hiện trạng và 3 vấn đề cốt lõi (1 phút 10 giây)

- "Từ thực tế ôn luyện hiện nay, nhóm nhận diện **3 vấn đề cốt lõi**:"  
- **Vấn đề thứ nhất – Lộ trình cào bằng:** Học sinh có năng lực và mục tiêu khác nhau nhưng lại học chung một chương trình, dẫn đến lãng phí thời gian và bỏ sót những kiến thức còn yếu.  
- **Vấn đề thứ hai – Đánh giá thiếu chiều sâu:** Việc chỉ dựa vào số câu đúng, sai chưa phản ánh được mức độ thành thạo thực sự của học sinh, dễ dẫn đến tình trạng học vẹt hoặc đoán mò  
- **Vấn đề thứ ba là dữ liệu học online và offline chưa đồng bộ**, khiến việc xếp lớp, chia nhóm còn mang tính cảm tính và khó phát hiện sớm học sinh có nguy cơ không đạt điểm mục tiêu. .  
    
- **Chuyển tiếp:** *"*Những vấn đề trên khiến học sinh ôn luyện kém hiệu quả, đồng thời giảng viên khó can thiệp kịp thời. Để giải quyết những vấn đề này, em xin mời bạn Lộc trình bày về giải pháp và các tính năng cốt lõi của V-Eval *."*  
- 

- ## Phần 2 — Giải pháp đề xuất và 6 nhóm tính năng cốt lõi (Lộc · 2.5 phút)

- ### Slide 3 — Giải pháp đề xuất (1 phút)

- "Để giải quyết trực diện 3 vấn đề trên, V-Eval triển khai **3 trụ cột khép kín**:"  
- •  **Cá nhân hóa lộ trình theo năng lực thực (gỡ vấn đề 1):** Chẩn đoán đầu vào bằng **2PL IRT**, sinh lộ trình **DAG 4 tầng** lược bỏ kỹ năng đã vững và điều chỉnh độ khó theo vùng **ZPD** cùng độ làm chủ **BKT**.  
- •  **Gia sư Socratic AI và ôn tập có chu kỳ (gỡ vấn đề 2):** Gợi mở từng bước bám sát SGK GDPT 2018 qua **GraphRAG** với kiểm định 2 lớp chặn lộ đáp án, kết hợp **Sổ tay lỗi sai SM-2** và ưu tiên dạng bài **Knapsack ROI**.  
- •  **Đồng bộ vận hành đa cơ sở (gỡ vấn đề 3):** Xếp lớp **Ma trận 4×3**, chia nhóm vi mô **K-Means**, chặn trùng lịch, hậu kiểm thi thử qua webcam, **Cảnh báo sớm 3 tầng** và thu học phí **PayOS VietQR**.  
- "Toàn bộ phạm vi bản v1.0 cho 6 vai trò trên Web và ứng dụng di động đã hoàn thiện; các phần nâng cao như tự hiệu chỉnh 3PL IRT, luyện ngoại tuyến trên di động và mở rộng sang kỳ thi HSA/TSA nằm trong hướng phát triển tiếp theo."  
- Dạ, em là Lộc. Tiếp nối 3 vấn đề bạn Nhân vừa nêu, nhóm em giải quyết bằng 3 trụ cột, mỗi trụ cột gỡ đúng một vấn đề.  
- Thứ nhất, để không còn lộ trình cào bằng, hệ thống đo năng lực đầu vào bằng mô hình 2PL IRT, tức là xét cả đặc điểm từng câu hỏi chứ không chỉ đếm số câu đúng. Phần nào bạn đã vững thì lộ trình tự bỏ qua.  
- Thứ hai, để học sâu hơn, khi bí đã có Gia sư AI dựa trên sách giáo khoa, chỉ gợi ý từng bước chứ không đưa sẵn đáp án. Câu làm sai thì được hẹn ngày ôn lại.  
- Thứ ba, để phát hiện sớm, dữ liệu tự học được nối với lớp học tại cơ sở. Hệ thống gom các bạn cùng điểm yếu thành nhóm nhỏ, và cảnh báo khi có bạn nguy cơ hụt mục tiêu.  
- Ở defense 1.1, nhóm đã hoàn thiện phạm vi cho 6 vai trò trên Web, kèm ứng dụng di động cho học sinh và phụ huynh. Các phần nâng cao nhóm xin trình bày ở hướng phát triển. Sau đây là cách 3 trụ cột này thành tính năng cụ thể ạ."

- ### Slide 4 — 6 nhóm tính năng cốt lõi (1.5 phút)

- "6 nhóm tính năng cốt lõi nối thành một vòng khép kín theo hành trình của một học sinh:"  
- •  **1\. Chẩn đoán 2PL IRT và lộ trình DAG:** Thi đầu vào 30 câu/45 phút → biểu đồ Radar 4 miền → dựng lộ trình 4 tầng bỏ qua phần đã vững.  
- •  **2\. Chu trình P-L-A-R, ZPD và Sổ tay SM-2:** Học 4 bước (*Preview → Learn → Apply → Reflect*), chọn câu vừa sức, cập nhật BKT theo thời gian thực, câu sai tự động vào Sổ tay SM-2.  
- •  **3\. Gia sư Socratic AI và cách ly câu lỗi:** Gợi mở theo SGK có 2 lớp chặn lộ đáp án; câu lỗi được báo ngay để cách ly và đổi câu tương đương.  
- •  **4\. Thi thử 120 câu giám sát và dự báo 95% SEM \+ Knapsack:** Khóa toàn màn hình kèm chụp webcam → dự báo khoảng điểm tin cậy 95% và chỉ ra dạng bài tăng điểm nhanh nhất.  
- •  **5\. Bàn làm việc giảng viên, K-Means và cảnh báo 3 tầng:** Bản đồ nhiệt lớp học, gom nhóm 3–5 em giao phiếu bài tập, hậu kiểm bài thi nghi vấn và xử lý cảnh báo sớm.  
- •  **6\. Xếp lớp 4×3, chống trùng lịch và PayOS:** Phân 12 lớp chuẩn, xếp lịch không trùng phòng/giảng viên, điểm danh 4 trạng thái và thu học phí PayOS VietQR.  
- "Đứng sau toàn bộ hành trình này là **nền tảng học liệu**: Giám đốc học thuật nạp tệp PDF SGK hoặc đề thi, AI tự bóc tách để dựng khung DAG 4 tầng, duyệt rồi mới xuất bản."  
- **Chuyển tiếp:** *"Em xin mời Thịnh trình bày tổng quan kiến trúc kỹ thuật của hệ thống."*  
- "Em xin đi qua 6 nhóm tính năng theo đúng hành trình của một học sinh tại trung tâm.  
- Bắt đầu là **chẩn đoán và lộ trình**. Học sinh làm bài đầu vào 30 câu trong 45 phút, xem điểm mạnh yếu trên biểu đồ Radar 4 miền, rồi nhận lộ trình riêng. Lộ trình này dựa trên đồ thị DAG, nghĩa là sơ đồ kỹ năng nào cần học trước, kỹ năng nào học sau.  
- Có lộ trình rồi thì tới **học hằng ngày**. Mỗi chặng đi theo chu trình P-L-A-R, tức là xem trước, học, luyện tập và nhìn lại. Câu hỏi được chọn vừa sức, còn câu làm sai được lưu vào sổ tay để nhắc ôn đúng lúc.  
- Trong lúc học nếu bí, học sinh có thể dùng **Gia sư AI**. Gia sư bám sách giáo khoa và dẫn dắt để các em tự tìm ra lời giải. Gặp câu bị lỗi, các em báo ngay và được đổi câu tương đương.  
- Học được một thời gian, học sinh **thi thử đủ 120 câu**, có khóa toàn màn hình và chụp webcam. Kết quả không chỉ là một con số, mà là khoảng điểm dự báo với độ tin cậy 95%, kèm gợi ý nên ôn dạng nào trước để tăng điểm nhanh.  
- Phía trung tâm, **giảng viên** có bàn làm việc riêng để thấy lỗ hổng của cả lớp, chia nhóm nhỏ và can thiệp khi có cảnh báo.  
- Cuối cùng là **vận hành cơ sở**: xếp lớp, xếp lịch không trùng, điểm danh và thu học phí trực tuyến.  
- Đứng sau cả hành trình là kho học liệu do Giám đốc học thuật nạp từ tệp PDF, AI hỗ trợ bóc tách, con người duyệt rồi mới xuất bản.  
- Em xin mời Thịnh trình bày kiến trúc hệ thống ạ."

- ## Phần 3 — Tổng quan kiến trúc hệ thống (Thịnh · 1.0 phút)

- ### Slide 5 — Kiến trúc hệ thống 

- "Kiến trúc của V-Eval được tổ chức theo **4 thành phần chính** :"  
    
- •  **Phần giao diện:** Gồm 2 phần nhỏ là Ứng dụng Web phục vụ đủ 6 vai trò là nơi tương tác chính cho các vai trò chủ đạo và ứng dụng di động đồng hành dành cho Học sinh và Phụ huynh để nhận thông báo và xem biểu khoá lịch.  
    
- •  **Phần xử lý nghiệp vụ: gồm** Cổng điều phối **API Gateway** định tuyến vào **4 dịch vụ chính** (**Identity**, **Content**, **Practice**, **Ai\_Engine**) và dịch vụ **FastAPI RAG** chúng giao tiếp qua **REST**, **gRPC** và **SSE** (truyền phản hồi Gia sư AI theo thời gian thực).  
    
- •  **Phần dữ liệu:** **Supabase làm nơi lưu dữ liệu chính của hệ thống có tích hợp pgvector** và tách logic thành 4 miền dữ liệu riêng biệt   
    
- •  Phần **Dịch vụ bên thứ ba:** **Google Gemini API** (LLM & Embedding), **PayOS** (VietQR & IPN Webhook) và **Brevo SMTP** (gửi mã OTP và email cảnh báo).  
    
- *Trên nền kiến trúc đó, các tác nhân đảm nhiệm những chức năng gì, em xin mời Khôi tiếp tục trình bày."*  
- 

- ## Phần 4 — Tác nhân và 6 luồng nghiệp vụ chính (Khôi & Lộc · 2.5 phút)

- ### Slide 6 — Đến với Các tác nhân và chức năng chính (Khôi · 1 phút)

- "Hệ thống phân quyền thành **6 vai trò người dùng** cùng 3 tác nhân nền:"  
- •  Đầu tiên là **Học sinh:** Thi chẩn đoán và thi thử, học P-L-A-R, hỏi Gia sư AI, ôn sổ tay lỗi sai, xem dự báo điểm và đóng học phí.  
- •  Thứ 2 là **Phụ huynh:** Liên kết tài khoản con qua mã PIN, theo dõi tiến độ và ghi chú của giảng viên, xác nhận họp 3 bên và đóng học phí PayOS.  
- •  Thứ 3 là **Giảng viên:** Xem Bản đồ nhiệt lớp, chia nhóm giao bài, rà soát lộ trình, điểm danh, hậu kiểm thi thử và xử lý cảnh báo Cấp 1–2.  
- •  **Quản lý cơ sở:** Quản trị chi nhánh, xếp lớp, xếp lịch chống trùng, duyệt lộ trình cấp cơ sở và chủ trì họp 3 bên Cấp 3\.  
- •  **Giám đốc học thuật:** Quản trị khung DAG 4 tầng, nạp và xuất bản tài liệu cùng kho đề qua Studio biên soạn, kiểm duyệt AI và duyệt cuối lộ trình ngoại lệ.  
- •  **Quản trị viên hệ thống:** Phân quyền, quản lý cơ sở đào tạo, cấu hình hệ thống, đối soát PayOS và giám sát, sao lưu dữ liệu.  
- *Tác nhân nền:* **Khách vãng lai**, **Hệ thống AI** và **Cổng thanh toán PayOS**.  
- 

- ### Slide 7 — 6 luồng nghiệp vụ chính (Khôi & Lộc · 1.5 phút)

- "Sau đây nhóm em xin trình bày 6 luồng nghiệp vụ chính, đi theo đúng hành trình của một học sinh."

- ### **Luồng 1 – Chẩn đoán đầu vào (Khôi)**

| Bước | Ai làm | Câu nói (đọc nối liền) |
| ----- | ----- | ----- |
| 1 | Học sinh | "bắt đầu khi học sinh nộp bài chẩn đoán 30 câu," |
| 2 | Hệ thống | "ngay khi nhận bài, hệ thống rà các dấu hiệu khoanh lụi," |
| 3 | Hệ thống | "rà xong, các câu trả lời được đưa vào mô hình 2PL IRT để ước lượng năng lực." |
| 4 | Hệ thống | "Năng lực vừa ước lượng được lưu vào hồ sơ," |
| 5 | Học sinh | "và từ hồ sơ đó, học sinh nhìn thấy kết quả trên biểu đồ Radar 4 miền." |

### 

- ### **Luồng 2 – Thiết lập mục tiêu và kích hoạt lộ trình (Khôi)**

| Bước | Ai làm | Câu nói (đọc nối liền) |
| ----- | ----- | ----- |
| 1 | Học sinh, phụ huynh | "Khi học sinh biết được năng lực của mình rồi, học sinh đặt mục tiêu điểm và đóng học phí," |
| 2 | Hệ thống | "lúc này hệ thống kiểm tra đồ thị kỹ năng và xác thực giao dịch qua PayOS." |
| 3 | Hệ thống | "Khi cả hai đều hợp lệ, hệ thống sắp thứ tự kỹ năng, bỏ phần đã vững và xếp lớp cho học sinh," |
| 4 | Hệ thống, giảng viên | "nhờ đó lộ trình được kích hoạt, kèm theo ghi chú định hướng của giảng viên." |

- ### **Luồng 3 – Học và luyện thi (Lộc)**

- **Học hoặc thi thử → Kiểm tra điều kiện / giám sát → Chọn câu, cập nhật BKT → Mở chặng, nạp SM-2 hoặc gắn cờ → Gợi ý bài kế tiếp**  
- "Sau khi lộ trình được mở, học sinh bắt đầu bằng việc chọn học bài theo chặng hoặc làm một bài thi thử."  
- "Nếu chọn học, hệ thống sẽ kiểm tra xem bài giảng đã đủ điều kiện để vào chưa. Nếu chọn thi, hệ thống bật giám sát trong suốt thời gian làm bài."  
- "Khi học sinh luyện tập, hệ thống chọn câu hỏi vừa sức, và mỗi câu trả lời lại giúp cập nhật mức làm chủ kỹ năng."  
- "Từ đó hệ thống xử lý theo kết quả: đạt yêu cầu thì mở chặng tiếp theo, câu làm sai được đưa vào sổ tay để ôn lại, còn bài thi có dấu hiệu bất thường sẽ được gắn cờ."  
- "Cuối cùng, học sinh nhận được gợi ý bài nên học tiếp, và vòng học lại bắt đầu từ đó."

| Bước | Ai làm | Câu nói (đọc nối liền) |
| ----- | ----- | ----- |
| 1 | Học sinh | "Với lộ trình đã mở, học sinh có thể vào bài học hoặc vào thi thử," |
| 2 | Hệ thống | "nếu vào học, hệ thống kiểm tra điều kiện bài giảng, còn nếu thi thì bật giám sát." |
| 3 | Hệ thống | "Qua được bước đó, trong lúc luyện tập, câu hỏi được chọn vừa sức và mức làm chủ được cập nhật liên tục." |
| 4 | Hệ thống | "Dựa trên kết quả ấy, làm đạt thì mở chặng mới, làm sai thì lưu lại để ôn, còn bài thi bất thường thì bị gắn cờ," |
| 5 | Học sinh | "và cuối cùng hệ thống gợi ý cho học sinh bài nên học tiếp theo." |

- ### **Luồng 4 – Gia sư AI (Khôi)**

| Bước | Ai làm | Câu nói (đọc nối liền) |
| ----- | ----- | ----- |
| 1 | Học sinh | "Trong quá trình học, nếu gặp bài khó, học sinh gửi câu hỏi thắc mắc lên hệ thống,"  |
| 2 | Gia sư AI  | "hệ thống tiếp nhận và lọc kiểm duyệt nội dung câu hỏi đầu vào."  |
| 3 | Gia sư AI | "Với câu hỏi hợp lệ, Gia sư AI truy xuất kiến thức từ sách giáo khoa và kiểm định câu trả lời qua 2 lớp."  |
| 4 | Hệ thống | "Sau đó, toàn bộ lịch sử hội thoại được lưu lại trên hệ thống,"  |
| 5 | Học sinh | "và các gợi ý tư duy được trả về từng bước theo thời gian thực để học sinh tự giải tiếp."  |

- ### **Luồng 5 – Phân nhóm và hỗ trợ trên lớp (Lộc)**

- **Thu thập dữ liệu, điểm danh → Kiểm tra phân quyền → Bản đồ nhiệt, K-Means → Lưu nhóm, phiếu bài tập → Đồng bộ Web, di động**  
- "Luồng 5 bắt đầu từ hai nguồn dữ liệu: kết quả làm bài của học sinh và phần điểm danh trên lớp."  
- "Khi giảng viên hoặc quản lý mở xem những dữ liệu này, hệ thống sẽ kiểm tra quyền trước, để mỗi người chỉ thấy đúng lớp và cơ sở của mình."  
- "Sau khi xác nhận quyền, hệ thống tổng hợp dữ liệu thành bản đồ nhiệt để thấy lớp đang yếu ở đâu, đồng thời gom các em có năng lực gần nhau thành từng cụm."  
- "Dựa trên các cụm đó, giảng viên lưu thành nhóm từ 3 đến 5 em và giao cho mỗi nhóm một phiếu bài tập phù hợp."  
- "Cuối cùng, thông tin nhóm và phiếu bài tập được đồng bộ lên Web và di động, nhờ vậy học sinh nhận được ngay phần việc của mình."

| Bước | Ai làm | Câu nói (đọc nối liền) |
| ----- | ----- | ----- |
| 1 | Học sinh, giảng viên | "Từ quá trình học đó, hệ thống thu thập kết quả làm bài cùng dữ liệu điểm danh," |
| 2 | Hệ thống | "khi giảng viên hoặc quản lý mở xem, hệ thống kiểm tra quyền theo lớp và cơ sở," |
| 3 | Hệ thống | "đúng quyền thì dữ liệu được tổng hợp thành bản đồ nhiệt và gom cụm bằng K-Means." |
| 4 | Giảng viên | "Dựa vào các cụm này, thầy cô lưu nhóm 3 đến 5 em kèm phiếu bài tập," |
| 5 | Hệ thống | "rồi nhóm và phiếu bài tập được đồng bộ lên Web và di động." |

- ### **Luồng 6 – Dự báo và cảnh báo sớm (Lộc)**

- **Sau thi hoặc quét định kỳ → Đối chiếu mục tiêu, giờ học → Tính 95% SEM, Knapsack →** Lưu toa, cảnh báo 3 tầng → Gửi cảnh báo, họp 3 bên  
- "Luồng 6 bắt đầu sau mỗi bài thi, hoặc khi đến đợt quét định kỳ."  
- "Lúc này, hệ thống đối chiếu mục tiêu điểm của học sinh với giờ học trong 7 ngày gần nhất."  
- "Từ kết quả đối chiếu đó, hệ thống tính khoảng điểm dự báo 95% và chọn phần kiến thức nên bù trước."  
- "Các gợi ý được lưu thành toa bù điểm, đi cùng cảnh báo theo 3 tầng tùy mức độ nguy cơ."  
- "Cuối cùng, cảnh báo được gửi đi, và với trường hợp nghiêm trọng, quản lý lập lịch họp 3 bên, nhờ vậy học sinh được hỗ trợ kịp thời."  
- 

| Bước | Ai làm | Câu nói (đọc nối liền) |
| ----- | ----- | ----- |
| 1 | Hệ thống | "Cuối cùng, sau mỗi bài thi hoặc đến kỳ quét định kỳ," |
| 2 | Hệ thống | "hệ thống đối chiếu mục tiêu điểm của học sinh với giờ học trong 7 ngày gần nhất," |
| 3 | Hệ thống | "từ kết quả đối chiếu, tính khoảng điểm dự báo 95% và dùng Knapsack chọn phần đáng bù nhất." |
| 4 | Hệ thống | "Những gợi ý đó được lưu thành toa bù điểm, đi cùng cảnh báo theo 3 tầng," |
| 5 | Quản lý, phụ huynh | "và nếu ở mức nghiêm trọng, cảnh báo được gửi đi để lập lịch họp 3 bên." |

- "Sau đây nhóm xin demo quy trình hoạt động đầy đủ trên hệ thống thực tế tại veval.io.vn."
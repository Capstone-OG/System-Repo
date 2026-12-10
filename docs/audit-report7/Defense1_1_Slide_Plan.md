# V-Eval — Nội Dung Slide Báo Cáo Defense 1.1 (FA26SE090 / GFA26SE44)

---

## Slide 0 — Trang Bìa & Mục Lục (Title / Team / Supervisor & Agenda)

### Nội dung hiển thị trên Slide Bìa

- **Header:** DEFENSE 1.1 — CAPSTONE PROJECT (FA26SE090)
- **Tên đề tài (English):** **AI-powered Personalized Learning Path Platform for Competency Assessment Exam Preparation**
- **Tên đề tài (Vietnamese):** **Hệ thống cá nhân hóa lộ trình học và luyện thi Đánh giá năng lực tích hợp AI**
- **Tên hệ thống:** **V-Eval** | **Mã nhóm:** **GFA26SE44**
- **Team Members:**
  - **Phạm Tấn Lộc** (SE184400) — Team Leader
  - **Trần Thái Thịnh** (SE182004) — Member
  - **Nguyễn Duy Khôi** (SE184910) — Member
  - **Mai Thành Nhân** (SE184916) — Member
- **Supervisor:** **Mr. Nguyễn Trọng Tài**

### Nội dung hiển thị trên Slide Agenda

1. **Context** (Bối cảnh đề tài)
2. **Existing Situation & Problems** (Hiện trạng & Vấn đề cốt lõi)
3. **Proposed Solution** (Giải pháp & Phạm vi thực hiện)
4. **Key Features** (6 nhóm tính năng cốt lõi)
5. **System Architecture** (Kiến trúc hệ thống)
6. **Actors & Their Functions** (Tác nhân & Chức năng)
7. **Main Flows & Live Demo** (Luồng nghiệp vụ chính & Demo trực tiếp)
8. **Conclusion & Q&A** (Kết luận, Giới hạn, Hướng phát triển & Hỏi đáp)

---

## Slide 1 — Bối Cảnh Đề Tài (1. Context — Brief Recap)

### Nội dung hiển thị trên Slide

- **Bối cảnh & Đối tượng sử dụng:**
  - **V-Eval** là nền tảng học tập thích ứng kết hợp quản lý học vụ đa cơ sở cho kỳ thi **Đánh giá Năng lực ĐHQG-HCM (V-ACT)** (120 câu / 150 phút / thang điểm 1200 trên 4 miền năng lực).
  - Phục vụ **học sinh THPT (trọng tâm Lớp 12) chuẩn bị thi ĐGNL và phụ huynh** (trên Web và ứng dụng Mobile đồng hành) cùng đội ngũ vận hành tại **các trung tâm luyện thi đa cơ sở** (Teacher, Academic Manager, Academic Director, Administrator).
- **Điểm hoàn thiện & chốt phạm vi kể từ Review 2:**
  - **Lộ trình kích hoạt ngay không chặn việc học & Duyệt cấu trúc 3 cấp:** Lộ trình AI tự động kích hoạt ngay sau bài thi đầu vào (kèm ghi chú định hướng của Giảng viên) để học sinh đã đóng học phí học tức thì; khi Giảng viên chỉnh sửa cấu trúc chặng học sẽ đi qua luồng duyệt 3 cấp (Teacher soạn nháp → Manager duyệt → Director duyệt → kích hoạt).
  - **Hoàn thiện vận hành cơ sở & Thanh toán tự động:** Tích hợp thu học phí tự động qua **PayOS VietQR**, xếp lớp đầu vào theo **Ma trận 4 Miền × 3 Bậc (12 lớp chuẩn)**, chia nhóm học tập vi mô 3–5 học sinh trong từng lớp bằng **K-Means**, và tự động chặn xếp trùng lịch phòng/giảng viên.

---

## Slide 2 — Hiện Trạng & Vấn Đề Cốt Lõi (2. Existing Situation & Problems — Pain Points)

### Nội dung hiển thị trên Slide

1. **Problem 1 — Lộ trình cào bằng & Điểm thô thiếu chiều sâu:** Các khóa luyện thi tuyến tính và cách chấm điểm thô không đo được năng lực thực tế của từng thí sinh và không lược bỏ được các kỹ năng học sinh đã nắm vững.
2. **Problem 2 — AI đại trà giải hộ đáp án & Ôn tập thiếu chu kỳ:** Các công cụ chatbot thông thường tiết lộ thẳng đáp án hoặc trả lời ngoài phạm vi SGK GDPT 2018, trong khi việc ghi chép câu sai thủ công không có lịch nhắc ôn tập tự động.
3. **Problem 3 — Vận hành trung tâm đa cơ sở rời rạc:** Các trung tâm xử lý thủ công việc xếp lớp đầu vào, xếp lịch phòng, hậu kiểm gian lận thi thử, đối soát học phí và phát hiện học sinh sa sút tiến độ.
4. **Impact (Tác động):** Học sinh mất nhiều thời gian ôn luyện dàn trải vào các phần đã biết hoặc quá sức, trong khi giảng viên và cơ sở không kịp thời phát hiện và can thiệp khi học sinh bị thâm hụt điểm so với mục tiêu.

---

## Slide 3 — Giải Pháp Đề Xuất (3. Proposed Solution — Our Approach)

### Nội dung hiển thị trên Slide

- **Giải pháp tổng thể:**
  - **V-Eval** cung cấp nền tảng ôn luyện khép kín kết hợp đo lường tâm trắc học (**2PL IRT, BKT, SM-2, Knapsack**) và gia sư **GraphRAG Socratic AI** với hệ thống vận hành lớp học đa cơ sở và thanh toán học phí **PayOS**.
- **3 trụ cột giải quyết trực tiếp 3 vấn đề hiện tại:**
  - **Cá nhân hóa lộ trình theo năng lực thực (Giải quyết Problem 1):** Chẩn đoán năng lực tiềm ẩn bằng mô hình **2PL IRT**, tự động sinh lộ trình **DAG 4 tầng** lược bỏ các kỹ năng học sinh đã nắm vững và điều chỉnh độ khó câu hỏi theo vùng **ZPD** cùng độ làm chủ **BKT**.
  - **Gia sư Socratic AI không giải hộ & Ôn tập có chu kỳ (Giải quyết Problem 2):** Hướng dẫn gợi mở từng bước bám sát SGK GDPT 2018 qua **GraphRAG** với bộ kiểm định 2 lớp chặn lộ đáp án, kết hợp **Sổ tay lỗi sai SM-2** và gợi ý dạng bài ưu tiên **Knapsack ROI**.
  - **Đồng bộ hóa vận hành trung tâm đa cơ sở (Giải quyết Problem 3):** Tự động xếp lớp đầu vào theo **Ma trận 4×3 (12 lớp)**, chia nhóm học tập vi mô 3–5 học sinh bằng **K-Means**, chặn xếp trùng lịch phòng/giảng viên, hậu kiểm thi thử qua webcam, quét **Cảnh báo sớm 3 tầng** và thu học phí tự động qua **PayOS VietQR**.
- **Phạm vi bản phát hành v1.0 vs. Hướng phát triển (Future Works):**
  - **Đã hoàn thiện (In Scope v1.0):** Web App cho đủ **6 vai trò**, **Companion Mobile App** (Student & Parent), Khung năng lực DAG 4 tầng & Studio biên soạn SGK/Đề thi, Thi chẩn đoán 30 câu & Thi thử có giám sát 120 câu, Học **P-L-A-R** + **Socratic AI Tutor**, Sổ tay lỗi sai **SM-2**, Dự báo điểm 95% & Toa thuốc **Knapsack**, Xếp lớp ma trận 12 lớp & Chia nhóm vi mô **K-Means**, Thời khóa biểu/Điểm danh, Cảnh báo sớm 3 tầng và Học phí **PayOS VietQR**.
  - **Hướng phát triển (Future Works):**
    1. **Theo dõi kết quả thi thật sau khóa học (Post-Exam Outcome Tracking):** Thu thập điểm thi V-ACT chính thức và nguyện vọng tham chiếu sau kỳ thi để thống kê mức tăng điểm thực tế của từng cơ sở.
    2. **Tự động hiệu chỉnh tham số câu hỏi theo mô hình 3PL IRT:** Cập nhật độ khó, độ phân biệt và hệ số đoán mò từ tập dữ liệu làm bài thực tế quy mô lớn.
    3. **Luyện tập ngoại tuyến trên Mobile & Giám sát sinh trắc học AI:** Hỗ trợ tải đề ôn tập offline trên ứng dụng di động và nhận diện hướng nhìn/khuôn mặt tự động khi thi thử.
    4. **Mở rộng đa nhà cung cấp LLM & Các kỳ thi quốc gia mới:** Tích hợp thêm các mô hình LLM dự phòng và mở rộng khung năng lực sang kỳ thi ĐGNL ĐHQG Hà Nội (HSA) và Đánh giá Tư duy (TSA).

---

## Slide 4 — Tính Năng Cốt Lõi (4. Key Features — Final Product Scope)

### Nội dung hiển thị trên Slide

*6 nhóm tính năng cốt lõi trong phạm vi v1.0 (Đã hoàn thành & sẵn sàng Demo trực tiếp)*

1. **Thi chẩn đoán 2PL IRT & Lộ trình DAG cá nhân hóa:** Đánh giá đầu vào 30 câu/45 phút, lập biểu đồ năng lực 4 miền và sinh lộ trình học 4 tầng tự động lược bỏ các kỹ năng học sinh đã nắm vững.
2. **Chu trình học P-L-A-R, Luyện tập thích ứng ZPD & Sổ tay SM-2:** Học 4 bước (Preview → Learn → Apply → Reflect) theo vùng độ khó phù hợp, cập nhật độ làm chủ BKT thời gian thực và nhắc ôn tập lỗi sai theo chu kỳ SM-2.
3. **Gia sư Socratic AI kiểm định 2 lớp & Cách ly câu hỏi lỗi:** Gợi mở từng bước bám sát SGK GDPT 2018 bằng GraphRAG, kiểm định 2 lớp chặn lộ đáp án và cho phép học sinh báo lỗi để cách ly câu hỏi lỗi tức thì.
4. **Thi thử V-ACT 120 câu có giám sát & Dự báo điểm 95% SEM + Knapsack:** Mô phỏng đề chuẩn 120 câu/150 phút khóa toàn màn hình kèm ảnh chụp webcam, dự báo khoảng điểm tin cậy 95% và gợi ý dạng bài ưu tiên theo chỉ số Knapsack ROI.
5. **Bàn làm việc Giảng viên, Chia nhóm K-Means & Cảnh báo sớm 3 tầng:** Theo dõi bản đồ nhiệt lớp học, gom nhóm học tập vi mô 3–5 học sinh bằng K-Means để giao phiếu bài tập, hậu kiểm bài thi nghi vấn, duyệt lộ trình 3 cấp và xử lý cảnh báo sớm.
6. **Xếp lớp Ma trận 4×3, Thời khóa biểu chống trùng lịch & Học phí PayOS:** Tự động phân lớp đầu vào theo ma trận 12 lớp, xếp lịch phòng chặn trùng giờ giảng viên, điểm danh 4 trạng thái và thu học phí qua PayOS VietQR.

*Nền tảng học liệu: Academic Director nạp SGK/đề thi PDF → AI bóc tách văn bản, công thức, hình học → dựng khung năng lực DAG 4 tầng → duyệt & xuất bản.*

### Speaker Notes (Thông số chi tiết Presenter nói miệng)

- **Nền tảng học liệu:** Toàn bộ 6 tính năng trên chạy dựa trên khung năng lực này. Giám đốc học thuật nạp tài liệu một lần, AI hỗ trợ bóc tách, và con người kiểm duyệt trước khi xuất bản.
- **Feature 1:** Câu trả lời quá nhanh dưới 5 giây bị giảm trọng số phân biệt về 0.1 để lọc khoanh lụi; khung năng lực gồm 4 tầng Domain → Chapter → Lesson → Pattern; kỹ năng đạt xác suất làm chủ ban đầu từ 85% trở lên được lược bỏ.
- **Feature 2:** Learn yêu cầu xem tối thiểu 80% video; Apply chọn câu hỏi trong vùng ZPD (xác suất đúng 60%–75%, sai 3 câu liên tiếp tự mở gói bổ trợ kiến thức nền); Reflect yêu cầu BKT từ 85% trở lên; SM-2 đánh dấu hoàn thành sau 3 lần ôn đúng liên tiếp.
- **Feature 3:** Truy xuất đoạn SGK có độ tương đồng từ 0.75 trở lên; khi bấm "Báo lỗi & Đổi câu", câu hỏi bị khóa cách ly khỏi ngân hàng phát đề tự động và đổi câu tương đương cùng dạng bài.
- **Feature 4:** Ảnh webcam nén WebP dưới 300 KB; chuyển tab quá 3 lần bị gắn cờ chờ giảng viên hậu kiểm.
- **Feature 5:** Bản đồ nhiệt tô đỏ kỹ năng dưới 50%; cảnh báo sớm Cấp 1 (Vàng — học dưới 6 giờ/7 ngày hoặc sẵn sàng dưới 60) và Cấp 2 (Lệch mục tiêu — từ 200 điểm) do Teacher xử lý; Cấp 3 (Đỏ — học dưới 2 giờ/7 ngày, sẵn sàng dưới 40, vắng không phép từ 2 buổi hoặc quá hạn 7 ngày) do Academic Manager chủ trì họp 3 bên.
- **Feature 6:** Sĩ số tối đa 20 học sinh/lớp (vượt thì tự tách lớp).

---

## Slide 5 — Tổng Quan Kiến Trúc Hệ Thống (5. System Architecture Overview — Final Design)

### Nội dung hiển thị trên Slide (4 dòng tóm tắt đặt cạnh hình Sơ đồ Kiến trúc)

- **Frontend Side:** **Web Client (React 19 SPA)** phục vụ đủ 6 vai trò và **Companion Mobile App (React Native)** dành cho Học sinh & Phụ huynh.
- **Backend Side:** **API Gateway (YARP)** điều phối tập trung vào **4 dịch vụ .NET 9** (Identity, Content, Practice, Ai_Engine) và **Python FastAPI RAG Service** giao tiếp qua REST, SSE và gRPC.
- **Data Layer:** **Supabase PostgreSQL 16 (tích hợp pgvector)** tổ chức thành **4 miền dữ liệu logic gồm 5 schema** (Identity, Content, Practice & Enrollment, AI Vector) cùng **Supabase Storage (CDN)**.
- **Third-party Services:** **Google Gemini API** (LLM & Embedding), **PayOS Payment Gateway** (VietQR & IPN Webhook), và **Brevo SMTP** (Email OTP & Cảnh báo học vụ).

### Speaker Notes (Lời thuyết minh theo sơ đồ kiến trúc)

- **API Gateway:** Là điểm vào duy nhất kiểm tra xác thực JWT, phân quyền theo 6 vai trò, giới hạn tần suất truy cập và chuyển tiếp luồng phản hồi thời gian thực SSE từ gia sư AI về trình duyệt.
- **Nhóm dịch vụ .NET 9 & Python FastAPI:**
  - **Identity_Service:** Quản lý tài khoản, phân quyền 6 vai trò, mã OTP qua Brevo SMTP, danh mục cơ sở và mã ghép cặp Phụ huynh – Học sinh.
  - **Content_Service:** Quản lý đồ thị khung năng lực DAG 4 tầng (kiểm tra không chu trình bằng thuật toán Tarjan), kho SGK GDPT 2018 và ngân hàng đề thi.
  - **Practice_Service:** Điều phối thi chẩn đoán/thi thử, tính xác suất 2PL IRT chọn câu hỏi thích ứng ZPD, cập nhật độ làm chủ BKT, chia nhóm vi mô 3–5 học sinh bằng K-Means, xếp lớp ma trận 4×3, lập lịch ôn tập SM-2, dự báo điểm 95% SEM & Knapsack, quản lý thời khóa biểu, quét cảnh báo sớm 3 tầng (gửi email qua Brevo SMTP) và xử lý thanh toán PayOS. Giao tiếp nội bộ tốc độ cao với Identity và Content qua giao thức nhị phân gRPC.
  - **RAG Service (Python FastAPI):** Ước lượng năng lực chẩn đoán ban đầu bằng thuật toán tối ưu Newton-Raphson (2PL IRT), truy xuất tri thức lai Hybrid GraphRAG trên kho vector 3072 chiều và kiểm định 2 lớp cho gia sư Socratic Tutor.
  - **Ai_Engine (.NET 9):** Bóc tách văn bản quang học Vision OCR, công thức Toán LaTeX và hình học từ file PDF đề thi/SGK, đồng thời tạo vector nhúng 768 chiều đánh chỉ mục HNSW.

---

## Slide 6 — Tác Nhân & Chức Năng Chính (6. Actors & Their Functions)

### Nội dung hiển thị trên Slide

| Actor | Key Functions (Chức năng chính trên hệ thống) |
| --- | --- |
| **1. Student** (Web & Mobile) | Thi chẩn đoán 30 câu & thi thử có giám sát 120 câu · Học lộ trình cá nhân hóa qua chu trình P-L-A-R & luyện tập ZPD · Hỏi gia sư Socratic AI (báo lỗi & đổi câu) · Ôn tập sổ tay SM-2 · Xem dự báo điểm 95% SEM, gợi ý Knapsack, lịch học & đóng học phí PayOS. |
| **2. Parent** (Web & Mobile) | Liên kết tài khoản con qua mã PIN 6 ký tự · Theo dõi chỉ số sẵn sàng, giờ học hằng tuần, biểu đồ năng lực 4 miền & ghi chú định hướng từ Giảng viên · Nhận cảnh báo sớm, xác nhận lịch họp 3 bên & đóng học phí cho con qua PayOS. |
| **3. Teacher** (Web) | Theo dõi bản đồ nhiệt năng lực lớp phụ trách · Xác nhận lộ trình kèm ghi chú định hướng hoặc gửi bản nháp chỉnh sửa cấu trúc · Chia nhóm học tập vi mô 3–5 học sinh bằng K-Means & giao phiếu bài tập · Điểm danh buổi học · Hậu kiểm bài thi bị gắn cờ nghi vấn · Xử lý cảnh báo Cấp 1–2 & đề xuất lời giải AI. |
| **4. Academic Manager** (Web — Cơ sở) | Cấu hình đợt học, khóa học & mức học phí cơ sở · Xếp lớp đầu vào theo Ma trận 4×3 (12 lớp chuẩn) · Phân công giảng viên & xếp lịch phòng chống trùng lịch · Phê duyệt lộ trình cấp cơ sở hoặc chuyển Giám đốc · Chủ trì họp 3 bên cho cảnh báo Cấp 3. |
| **5. Academic Director** (Web — Toàn hệ thống) | Quản trị đồ thị khung năng lực DAG 4 tầng · Nạp & xuất bản SGK chuẩn GDPT 2018 và ngân hàng đề thi 30 câu/120 câu qua Studio biên soạn · Kiểm duyệt tri thức Socratic AI, xử lý câu hỏi bị cách ly, phê duyệt cuối lộ trình ngoại lệ & giám sát chất lượng toàn hệ thống. |
| **6. Administrator** (Web — Hạ tầng) | Cấp phát tài khoản, phân quyền RBAC 6 vai trò & khóa/mở khóa người dùng · Quản lý danh mục cơ sở đào tạo · Cấu hình tham số hệ thống/AI, đối soát giao dịch PayOS, giám sát sức khỏe dịch vụ & sao lưu cơ sở dữ liệu. |
| **Guest / AI / PayOS** | **Guest:** Đăng ký tài khoản Học sinh/Phụ huynh & xác thực OTP Email · **AI System:** Tính toán 2PL IRT, BKT, SM-2, Knapsack, kiểm định GraphRAG & quét cảnh báo sớm · **PayOS Gateway:** Xử lý thanh toán VietQR & gửi thông báo IPN Webhook. |

---

## Slide 7 — Luồng Nghiệp Vụ Chính (7. Main Flows — 6 Business Core Flows)

### Nội dung hiển thị trên Slide

**Core Flow 1 — Chẩn đoán năng lực & Tạo hồ sơ học tập**  
Nộp bài chẩn đoán 30 câu → Kiểm tra thời gian, lọc khoanh lụi → Ước lượng năng lực 2PL IRT → Lưu hồ sơ năng lực → Hiển thị Radar 4 miền

**Core Flow 2 — Hoạch định lộ trình học cá nhân hóa**  
Đặt mục tiêu điểm & đóng học phí → Kiểm tra đồ thị DAG & xác thực PayOS → Sắp xếp topo, lược bỏ kỹ năng đã vững, xếp lớp 4×3 → Lưu lộ trình kích hoạt & danh sách lớp → Mở lộ trình kèm định hướng giảng viên

**Core Flow 3 — Học tập thích ứng & Gợi ý liên tục**  
Học P-L-A-R hoặc thi thử 120 câu → Kiểm tra điều kiện video & giám sát thi → Chọn câu vùng ZPD, tính BKT → Mở khóa chặng, nạp SM-2 hoặc gắn cờ bài thi → Gợi ý bài tiếp theo hoặc gói bổ trợ

**Core Flow 4 — Hỗ trợ học tập bằng Gia sư Socratic AI**  
Gửi câu hỏi hoặc báo lỗi đề → Lọc đầu vào / khóa câu hỏi lỗi → Truy xuất SGK GraphRAG & kiểm định 2 lớp → Lưu hội thoại / đổi câu tương đương → Truyền gợi ý từng bước qua SSE

**Core Flow 5 — Phân tích học tập & Giám sát tiến độ**  
Thu thập dữ liệu học & điểm danh → Kiểm tra phân quyền lớp/cơ sở → Tổng hợp bản đồ nhiệt & gom nhóm K-Means → Lưu nhóm vi mô 3–5 em & phiếu bài tập → Đồng bộ báo cáo lên Web và Mobile

**Core Flow 6 — Dự báo kết quả thi & Cảnh báo sớm**  
Hoàn thành bài thi hoặc chạy quét định kỳ → Đối chiếu điểm mục tiêu & giờ học 7 ngày → Tính khoảng điểm 95% SEM & Knapsack ROI → Lưu toa thuốc bù điểm & cảnh báo 3 tầng → Gửi cảnh báo & lập lịch họp 3 bên

### Speaker Notes (Chi tiết 5 bước của từng Core Flow khi thuyết trình)

- **Core Flow 1 (Chẩn đoán năng lực):** Học sinh làm đề 30 câu/45 phút → Hệ thống đánh dấu các câu làm dưới 5 giây để giảm trọng số phân biệt → RAG Service chạy thuật toán tối ưu Newton-Raphson (2PL IRT) tính năng lực tiềm ẩn → Lưu hồ sơ năng lực vào PostgreSQL → Trả về điểm quy đổi thang 1200 và biểu đồ Radar 4 miền.
- **Core Flow 2 (Hoạch định lộ trình & Xếp lớp):** Học sinh đặt điểm mục tiêu và đóng học phí qua PayOS VietQR (xác thực chữ ký HMAC-SHA256) → Hệ thống duyệt đồ thị khung năng lực DAG 4 tầng, tự động lược bỏ các kỹ năng đã đạt xác suất làm chủ từ 85% trở lên và phân lớp đầu vào theo Ma trận 4 Miền × 3 Bậc (12 lớp, tối đa 20 em/lớp) → Lưu lộ trình ở trạng thái kích hoạt ngay (Giảng viên đính kèm ghi chú định hướng hoặc tinh chỉnh cấu trúc qua luồng duyệt 3 cấp Teacher → Manager → Director).
- **Core Flow 3 (Học thích ứng P-L-A-R, SM-2 & Thi thử):** Học sinh học 4 bước Preview (3 câu) → Learn (xem tối thiểu 80% video) → Apply (chọn câu hỏi thích ứng trong vùng ZPD 60%–75%, cập nhật BKT thời gian thực; nếu sai 3 câu liên tiếp tự mở gói bổ trợ kiến thức nền; câu sai được đưa vào sổ tay ôn tập ngắt quãng SM-2) → Reflect (đạt BKT từ 85% để mở chặng kế tiếp). Khi thi thử 120 câu/150 phút, hệ thống khóa toàn màn hình, chụp ảnh webcam WebP dưới 300 KB và gắn cờ chờ hậu kiểm nếu chuyển tab quá 3 lần.
- **Core Flow 4 (Gia sư Socratic AI):** Học sinh hỏi bài trong lúc làm quiz → Kiểm tra giới hạn độ dài và từ khóa → Truy xuất đoạn văn bản SGK GDPT 2018 và bẫy tư duy qua Hybrid GraphRAG (độ tương đồng từ 0.75) → Đi qua bộ kiểm định 2 lớp (Regex + LLM Judge) đảm bảo tuyệt đối không tiết lộ đáp án trước khi stream SSE về màn hình. Nếu đề bài lỗi, nút "Báo lỗi & Đổi câu" khóa cách ly câu hỏi đó ngay và đổi câu tương đương cùng dạng bài.
- **Core Flow 5 (Phân tích học tập & Điều phối lớp học):** Thu thập thời lượng tự học, chuỗi ngày học (streak), điểm danh 4 trạng thái và kết quả bài làm → Tổng hợp Bản đồ nhiệt năng lực lớp học (tô đỏ các kỹ năng dưới 50%) → Giảng viên chạy thuật toán K-Means chia học sinh trong lớp thành các bàn/nhóm vi mô đồng nhất 3–5 em cùng lỗ hổng kiến thức để giao phiếu bài tập bổ trợ → Đồng bộ báo cáo lên cổng Web (Student, Teacher, Manager, Director) và ứng dụng Mobile (Student, Parent).
- **Core Flow 6 (Dự báo điểm 95% SEM, Knapsack & Cảnh báo sớm 3 tầng):** Sau mỗi bài thi hoặc chu kỳ quét ngầm, hệ thống tính khoảng điểm dự báo ở độ tin cậy 95% theo sai số chuẩn SEM và xếp hạng các dạng bài có tỷ suất sinh lời điểm số cao nhất (Greedy Knapsack ROI) để gợi ý ôn tập bù điểm thâm hụt → Đánh giá quy tắc cảnh báo sớm 3 tầng: Cấp 1 (Vàng — học dưới 6 giờ/7 ngày hoặc sẵn sàng dưới 60) và Cấp 2 (Lệch mục tiêu — thâm hụt từ 200 điểm) giao cho Teacher xử lý; Cấp 3 (Đỏ — học dưới 2 giờ/7 ngày, sẵn sàng dưới 40, vắng không phép từ 2 buổi hoặc quá hạn 7 ngày) đẩy lên Academic Manager triệu tập họp 3 bên cùng Phụ huynh.

---

## Slide 8 — Kịch Bản Live Demo & Kết Quả Kiểm Thử (8. Live Demo & Verification Summary)

### 1. Nội dung hiển thị trên Slide — Kịch bản Live Demo Trọng tâm (5 Vai trò — Đối chiếu 6 Core Flows)

- **Chặng 0 — Academic Director (Nền tảng học liệu cho Core Flow 1–4 — Nạp tài liệu & Dựng khung năng lực):** Mở Studio biên soạn → Tải lên một tệp PDF SGK/đề thi (đã chuẩn bị sẵn, vài trang) → AI tự động bóc tách văn bản, công thức Toán và hình học → Xem kết quả trong Studio, chỉnh độ khó/độ phân biệt của câu hỏi → Gắn nội dung vào **khung năng lực DAG 4 tầng** (Domain → Chapter → Lesson → Pattern), hệ thống kiểm tra không có vòng lặp → Xuất bản vào ngân hàng đề.
- **Chặng 1 — Student (Core Flow 1, 3, 4, 6 — Học thích ứng & Gia sư Socratic AI):** Xem biểu đồ Radar 4 miền và lộ trình cá nhân hóa đã kích hoạt → Thực hành chặng **P-L-A-R**, hỏi **Gia sư Socratic AI** (kiểm chứng AI gợi mở không giải hộ đáp án và bấm **"Báo lỗi & Đổi câu"**) → Xem **Sổ tay lỗi sai SM-2** và **Dự báo điểm 95% SEM + Toa thuốc Knapsack**.
- **Chặng 2 — Teacher (Core Flow 3, 5, 6 — Bản đồ nhiệt, Chia nhóm K-Means & Hậu kiểm thi):** Xem bản đồ nhiệt lớp học (các kỹ năng yếu dưới 50% tô đỏ) → Chạy **K-Means** chia nhóm vi mô 3–5 học sinh và giao phiếu bài tập → Hậu kiểm bài thi thử bị gắn cờ nghi vấn kèm ảnh chụp webcam và xử lý cảnh báo sớm Cấp 1–2.
- **Chặng 3 — Academic Manager (Core Flow 2, 5, 6 — Xếp lớp Ma trận 4×3 & Chặn trùng lịch):** Chạy mô phỏng và xuất bản **12 lớp Ma trận 4×3** (tối đa 20 học sinh/lớp) → Xếp lịch phòng/giảng viên (kiểm chứng hệ thống chặn xếp trùng lịch) → Phê duyệt lộ trình cấp cơ sở và lập lịch họp 3 bên cho cảnh báo Cấp 3.
- **Chặng 4 — Parent (Core Flow 2, 5, 6 — Đồng hành & Thanh toán PayOS VietQR):** Xem tiến độ học tập, ghi chú định hướng của Giảng viên, xác nhận lịch họp 3 bên và thực hiện thanh toán học phí trực tuyến qua **PayOS VietQR** *(Administrator giới thiệu lướt nhanh trên giao diện đã mở sẵn)*.

### 2. Nội dung hiển thị trên Slide — Tóm tắt Kiểm thử & Triển khai (Verification & Deployment)

- **Kiểm thử phần mềm:** Hoàn thành **244 System & Integration Test Cases** và **155 Automated Unit Tests** (xUnit cho .NET 9, pytest cho Python FastAPI) kiểm chứng toàn bộ thuật toán tâm trắc học, luồng kiểm định Socratic AI và nghiệp vụ đa cơ sở.
- **Môi trường triển khai thực tế:** Hệ thống được đóng gói Docker Compose và vận hành trực tuyến qua Cloudflare Tunnel tại tên miền **https://veval.io.vn**.

---

## Slide 9 — Kết Luận: Thành Tựu, Giới Hạn & Hướng Phát Triển (9. Conclusion, Limitations & Future Works)

### Nội dung hiển thị trên Slide

#### 1. Thành tựu đạt được (Achievements)

- **Hoàn thiện hệ sinh thái đa nền tảng cho 6 vai trò:** Xây dựng đồng bộ Web App (React 19), Companion Mobile App (React Native), API Gateway (YARP), 4 dịch vụ .NET 9 Microservices và Python FastAPI RAG Service trên cơ sở dữ liệu PostgreSQL 16 + pgvector.
- **Quy trình nạp học liệu bán tự động:** Từ tệp PDF SGK/đề thi, AI bóc tách văn bản, công thức Toán và hình học, Academic Director kiểm duyệt trên Studio rồi dựng khung năng lực DAG 4 tầng (kiểm tra không chu trình bằng Tarjan) làm nền cho toàn bộ lộ trình cá nhân hóa.
- **Khép kín vòng lặp Học tập thích ứng, Gia sư Socratic AI & Vận hành cơ sở:** Tích hợp trọn vẹn chẩn đoán 2PL IRT, lộ trình DAG, chu trình P-L-A-R (ZPD & BKT), sổ tay SM-2, dự báo điểm 95% SEM + Knapsack, gia sư GraphRAG kiểm định 2 lớp, thi thử giám sát webcam, xếp lớp Ma trận 4×3, chia nhóm K-Means, cảnh báo sớm 3 tầng và học phí PayOS VietQR.

#### 2. Giới hạn của hệ thống hiện tại (System Limitations)

- **Phụ thuộc mạng và Gemini (LI-01, LI-02):** Khi dịch vụ Gemini quá tải hoặc gián đoạn, hệ thống tự động chuyển sang hiển thị lời giải chuẩn có sẵn trong cơ sở dữ liệu.
- **Hiệu chuẩn ban đầu (LI-04):** Bài chẩn đoán 30 câu cung cấp mức năng lực xuất phát, tham số câu hỏi ban đầu do Academic Director hiệu chuẩn thủ công.
- **Gia sư AI chỉ trả lời trong phạm vi SGK (LI-03):** Chỉ hỗ trợ các câu hỏi nằm trong kho tri thức SGK GDPT 2018 đã được kiểm duyệt.
- **Phạm vi áp dụng (LI-06, LI-07):** Tập trung cho kỳ thi ĐGNL ĐHQG-HCM bằng tiếng Việt; thi thử và học lộ trình thực hiện trên Web, ứng dụng Mobile dùng để theo dõi tiến độ và nhận thông báo.

#### 3. Hướng phát triển tiếp theo (Future Works)

- **Theo dõi kết quả thi thật sau khóa học (Post-Exam Outcome Tracking):** Thu thập điểm thi V-ACT chính thức và nguyện vọng tham chiếu để thống kê mức tăng điểm thực tế của từng cơ sở.
- **Tự động hiệu chỉnh tham số 3PL IRT:** Cập nhật độ khó, độ phân biệt và hệ số đoán mò từ dữ liệu làm bài thực tế quy mô lớn.
- **Luyện tập Offline trên Mobile & Giám sát sinh trắc học AI:** Hỗ trợ tải bài luyện tập ngoại tuyến trên Mobile và nhận diện khuôn mặt/hướng nhìn tự động khi thi thử.
- **Mở rộng đa nhà cung cấp LLM & Kỳ thi mới:** Tích hợp thêm các mô hình LLM dự phòng và mở rộng khung năng lực sang kỳ thi ĐGNL ĐHQG Hà Nội (HSA) và Đánh giá Tư duy (TSA).

---

## Slide 10 — Hỏi Đáp & Phản Biện Hội Đồng (10. Q&A — Defense 1.1 Committee Cheat Sheet)

### Nhóm 1 — Câu hỏi về Phạm vi, Nghiệp vụ & Thuật toán Tâm trắc học

- **Q1 — Ở đợt Review 2 nhóm có nhắc tới phần theo dõi điểm thi thật sau khóa học (Outcome Tracking), tại sao ở bản bảo vệ này lại chuyển sang Future Works?**
  - *Trả lời:* Trong giai đoạn nước rút hoàn thiện sản phẩm v1.0, nhóm ưu tiên tập trung nguồn lực để hoàn thiện sâu và kiểm thử chặt chẽ toàn bộ các luồng nghiệp vụ cốt lõi diễn ra hằng ngày tại trung tâm (từ Thi chẩn đoán, Lộ trình học thích ứng P-L-A-R, Gia sư Socratic AI, Thi thử có giám sát đến Xếp lớp ma trận, Chia nhóm K-Means, Cảnh báo sớm và Thanh toán học phí PayOS). Bên cạnh đó, việc đánh giá đầu ra cần dữ liệu điểm thi V-ACT chính thức sau khi học sinh hoàn thành kỳ thi thật, nên nhóm chủ động đưa hạng mục này sang giai đoạn phát triển tiếp theo (Future Works) để đảm bảo mọi tính năng đưa vào bản v1.0 đều chạy thực tế hoàn chỉnh.
- **Q2 — Tại sao lộ trình sinh ra đã được kích hoạt ngay để học mà hệ thống vẫn có luồng phê duyệt lộ trình 3 cấp (Teacher → Manager → Director)?**
  - *Trả lời:* Đây là thiết kế **Quản trị Sư phạm Không chặn việc học (Non-Blocking Pedagogical Governance)**: Lộ trình ban đầu do AI sinh ra từ đồ thị khung năng lực chuẩn đã được kiểm tra không có vòng lặp (thuật toán Tarjan), nên được kích hoạt ngay để học sinh đóng học phí xong có thể vào học tức thì mà không bị nghẽn chờ đợi; Giảng viên vào xác nhận để đính kèm **Ghi chú định hướng mở đầu** đồng bộ sang màn hình Học sinh và Phụ huynh. Khi Giảng viên cần **can thiệp thay đổi cấu trúc lộ trình** (thêm, ẩn, đổi thứ tự chặng hoặc điều chỉnh điểm mục tiêu cho học sinh cá biệt), bản nháp chỉnh sửa cấu trúc đó sẽ đi qua luồng duyệt 3 cấp (Teacher → Academic Manager → Academic Director) để kiểm soát chất lượng học thuật tại cơ sở.
- **Q3 — Tham số độ khó và độ phân biệt của câu hỏi trong mô hình 2PL IRT lấy từ đâu khi hệ thống chưa có dữ liệu làm bài thực tế quy mô lớn?**
  - *Trả lời:* Đây là giới hạn khởi tạo ban đầu (LI-04) đã được nhóm trình bày trên Slide 9: Khi nạp đề thi hoặc học liệu vào hệ thống, công cụ AI hỗ trợ phân loại mức độ nhận thức Bloom và gợi ý bộ tham số độ khó, độ phân biệt ban đầu dựa trên cấu trúc câu hỏi; sau đó **Academic Director trực tiếp kiểm duyệt và hiệu chuẩn thủ công trên Studio biên soạn** trước khi xuất bản vào ngân hàng đề. Việc tự động hiệu chỉnh lại tham số theo mô hình 3PL IRT từ lịch sử làm bài quy mô lớn là bước phát triển tiếp theo trong Future Works.
- **Q4 — Sự khác biệt giữa xếp lớp đầu vào (Ma trận 4×3) và chia nhóm trong lớp (K-Means) là gì? Tại sao 2PL IRT lại xuất hiện ở cả RAG Service và Practice_Service?**
  - *Trả lời:*
    1. **Về xếp lớp cơ sở vs. chia nhóm trong lớp:** Ở cấp **Cơ sở (Academic Manager)**, hệ thống xếp lớp đầu vào theo **Ma trận 4 Miền × 3 Bậc năng lực (12 lớp chuẩn, tối đa 20 học sinh/lớp)** để cố định thời khóa biểu phòng học và giảng viên. Còn ở cấp **Trong từng lớp (Teacher)**, Giảng viên dùng thuật toán **K-Means** để gom học sinh trong lớp thành các bàn/nhóm học tập vi mô đồng nhất gồm **3–5 học sinh** có cùng lỗ hổng kỹ năng để giao phiếu bài tập bổ trợ ngay tại lớp.
    2. **Về phân vai 2PL IRT:** Dịch vụ **RAG Service (Python FastAPI)** thực hiện thuật toán tối ưu hóa Newton-Raphson để ước lượng năng lực tiềm ẩn ban đầu khi chấm bài thi chẩn đoán 30 câu; còn dịch vụ **Practice_Service (.NET 9)** tính hàm xác suất 2PL IRT thời gian thực ở mỗi lượt làm bài luyện tập để chọn câu hỏi tiếp theo nằm đúng trong vùng phát triển gần ZPD (xác suất trả lời đúng từ 60% đến 75%).
- **Q5 — Hệ thống cảnh báo sớm 3 tầng phân chia ngưỡng và trách nhiệm xử lý giữa Giảng viên và Quản lý cơ sở như thế nào?**
  - *Trả lời:* Hệ thống quét tự động dựa trên thời lượng học tập 7 ngày, chỉ số sẵn sàng, độ lệch điểm dự báo và điểm danh chuyên cần:
    - **Cấp 1 (Mức Vàng — Nhắc nhở tiến độ, do Teacher xử lý):** Thời lượng tự học 7 ngày dưới 6 giờ hoặc chỉ số sẵn sàng dưới 60.
    - **Cấp 2 (Lệch mục tiêu — Cần điều chỉnh sư phạm, do Teacher xử lý):** Điểm mục tiêu cao hơn điểm dự báo từ 200 điểm trở lên.
    - **Cấp 3 (Mức Đỏ — Nguy cơ cao, do Academic Manager xử lý):** Thời lượng tự học 7 ngày dưới 2 giờ, chỉ số sẵn sàng dưới 40, vắng học không phép từ 2 buổi trở lên, hoặc cảnh báo Cấp 1–2 để quá 7 ngày chưa được xử lý (hệ thống tự động chuyển cấp lên Quản lý cơ sở để triệu tập buổi **Họp 3 bên Phụ huynh – Giảng viên – Quản lý**).

### Nhóm 2 — Câu hỏi về Gia sư AI, Cơ sở dữ liệu Vector & Hạ tầng Kỹ thuật

- **Q6 — Làm thế nào để đảm bảo Gia sư Socratic AI không giải hộ đáp án và không bịa kiến thức ngoài chương trình THPT?**
  - *Trả lời:* Hệ thống kiểm soát bằng 3 lớp khóa kỹ thuật: (1) **Hybrid GraphRAG** chỉ truy xuất các đoạn SGK GDPT 2018 và kho bẫy tư duy đã được Academic Director phê duyệt trong pgvector với độ tương đồng ngữ nghĩa đủ cao (từ 0.75 trở lên, nếu thấp hơn sẽ chuyển về hiển thị lời giải chuẩn tĩnh trong CSDL); (2) **Bộ kiểm định đầu ra 2 lớp** gồm bộ lọc biểu thức chính quy (quét tức thì các cụm từ chỉ điểm đáp án) và mô hình thẩm định độc lập (LLM-as-a-Judge) chặn mọi phản hồi làm lộ đáp án trước khi truyền về học sinh; (3) Tính năng **"Báo lỗi & Đổi câu"** cho phép học sinh khóa cách ly ngay câu hỏi có sai sót khỏi mọi đề luyện tập tự động và nhận ngay một câu hỏi tương đương cùng dạng bài.
- **Q7 — Tại sao hệ thống dùng 2 kích thước vector (768 chiều có chỉ mục HNSW ở Ai_Engine và 3072 chiều quét trực tiếp ở RAG Service) mà không dùng kiểu halfvec cho cả hai?**
  - *Trả lời:* Thiết kế này xuất phát từ đặc thù kích thước dữ liệu của hai bảng trong hệ thống:
    - Ở **Ai_Engine (Kho văn bản SGK):** Lưu trữ số lượng lớn các đoạn cắt văn bản SGK. Việc dùng kỹ thuật **Matryoshka Representation Learning (rút gọn xuống 768 chiều và chuẩn hóa L2)** với chỉ mục **HNSW** tiêu chuẩn giúp giảm 75% dung lượng lưu trữ và bộ nhớ chỉ mục so với vector 3072 chiều mà vẫn đảm bảo tốc độ tìm kiếm xấp xỉ rất nhanh.
    - Ở **RAG Service (Kho dạng bài mẫu và bẫy tư duy):** Số lượng mẫu câu hỏi chuẩn và bẫy tư duy của mỗi môn học rất gọn (chỉ vài trăm dòng mỗi môn). Do đó, phép quét độ tương đồng cosine trực tiếp trên vector **3072 chiều nguyên bản (float32)** diễn ra cực nhanh và giữ được trọn vẹn 100% độ chính xác ngữ nghĩa gốc, không cần đánh đổi sang sai số lượng tử hóa 16-bit của kiểu halfvec hay sai số xấp xỉ của đồ thị HNSW.
- **Q8 — Việc dùng bộ nhớ đệm In-Memory (.NET IMemoryCache) thay cho Redis có hạn chế gì khi mở rộng hệ thống?**
  - *Trả lời:* Đây là sự đánh đổi kiến trúc phù hợp với quy mô triển khai hiện tại: Trong bản v1.0 vận hành trên một máy chủ VPS qua Docker Compose (mỗi microservice chạy một container instance), bộ nhớ đệm In-Memory giúp truy xuất trực tiếp trong bộ nhớ cực nhanh, không tốn độ trễ truyền tải qua mạng nội bộ và tiết kiệm tài nguyên RAM của máy chủ. Do tầng ứng dụng đã tách biệt qua giao diện (interface), khi hệ thống cần nhân bản nhiều instance cho cùng một service trong tương lai, nhóm có thể chuyển sang bộ nhớ đệm phân tán Redis mà không ảnh hưởng tới logic nghiệp vụ.
- **Q9 — Quyền riêng tư và thời hạn lưu trữ đối với ảnh chụp Webcam trong kỳ thi thử 120 câu được quản lý như thế nào?**
  - *Trả lời:* (1) Trước khi vào phòng thi, trình duyệt bắt buộc xin quyền truy cập Camera và hiển thị rõ quy chế giám sát để học sinh đồng ý; (2) Hệ thống chỉ chụp ảnh ngẫu nhiên định kỳ (không ghi hình hay thu âm liên tục) và nén ngay tại trình duyệt sang định dạng **WebP dung lượng nhẹ dưới 300 KB**; (3) Ảnh chụp chỉ gắn với bài làm đó, chỉ hiển thị cho **Giảng viên trực tiếp phụ trách lớp** (và Quản lý cơ sở) khi bài thi bị gắn cờ nghi vấn để đối chiếu hậu kiểm, và dữ liệu ảnh giám sát chỉ lưu trong phạm vi kỳ thi đó và có thể được xóa bởi quản trị viên.
- **Q10 — Tại sao bản v1.0 chỉ sử dụng Google Gemini API? Hệ thống xử lý thế nào khi Gemini gặp sự cố hoặc nghẽn tải?**
  - *Trả lời:* Ở phiên bản v1.0, nhóm chọn thống nhất hệ sinh thái Google Gemini để đồng bộ cả khâu bóc tách học liệu đa phương thức, tạo vector nhúng và đối thoại Socratic cũng như kiểm soát chi phí vận hành. Để đảm bảo tính sẵn sàng khi Gemini bị giới hạn tần suất (LI-02), hệ thống đã tích hợp cơ chế **xoay vòng tự động nhiều khóa API (Multi-Key Rotation)**, cơ chế **chuyển tiếp nhanh trong 3 giây** ở bước kiểm định, và tự động **chuyển về hiển thị lời giải chuẩn có sẵn trong cơ sở dữ liệu** để quá trình học của học sinh không bao giờ bị gián đoạn.
- **Q11 — AI bóc tách đề/SGK có thể sai (nhận nhầm công thức, hình học). Hệ thống đảm bảo chất lượng nội dung như thế nào?**
  - *Trả lời:* Quy trình là **AI hỗ trợ, con người quyết định**: kết quả bóc tách chỉ là bản nháp, Academic Director xem lại và chỉnh sửa công thức, hình vẽ, đáp án, tham số độ khó/độ phân biệt trên Studio rồi mới xuất bản. Sau khi xuất bản, học sinh vẫn có nút **"Báo lỗi & Đổi câu"** để cách ly câu hỏi lỗi, và Giám đốc học thuật xử lý lại.

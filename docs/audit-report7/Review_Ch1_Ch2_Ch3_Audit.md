# BÁO CÁO RÀ SOÁT ĐỒ ÁN TỐT NGHIỆP — CHƯƠNG I, II & III

> **Dự án:** AI-powered Personalized Learning Path Platform for Competency Assessment Exam Preparation (**V-Eval**)  
> **Mã đề tài / Nhóm:** `FA26SE090` / `GFA26SE44`  
> **Tài liệu đối chiếu:** [Report7_Final Project Report.md](./Report7_Final%20Project%20Report.md)  
> **Phạm vi rà soát:** Chương I (*Project Introduction*), Chương II (*Project Management Plan*), Chương III (*Software Requirement Specification*) và 2 sơ đồ đang nhúng (`Figure 02`, `Figure 03`).

---

## PHẦN 1. BẢNG TỔNG HỢP LỖI SAI, MÂU THUẪN & NỘI DUNG CHỈNH SỬA CHUẨN

### 1.1 Đánh giá nhanh tính nhất quán cốt lõi (Đã đạt)
- **Bộ mã tham chiếu:** `FE-01..26`, `LI-01..07`, `OS-01..03`, `UC01..49`, `SCR-00..40`, `BR-01..26` và `MSG01..15` được đánh số liên tục; 100% `BR-01..BR-26` đều được định nghĩa ở Mục `5.1` và được gọi lại đầy đủ trong `3.2`–`3.9`.
- **Tổng công số WBS (Chương II, Mục 1.1):** Tổng các mục con (`120.5` man-days) khớp chính xác 100% với tổng các nhóm lớn (`120.5` man-days).
- **Thông số nghiệp vụ & thuật toán xuyên suốt:** Diagnostic `30 câu / 45 phút`; Mock Exam `120 câu / 150 phút` (`> 3` lần rời tab → `UNDER_REVIEW`, webcam WebP `< 300 KB`); BKT làm chủ `>= 0.85` (`85%`); P-L-A-R (`3Q` Preview, `>= 80%` Learn, `3` lần sai liên tiếp mở Remedial, `>= 85%` Reflect); 2PL IRT (`a in [0.5, 2.5]`, `b in [-3.0, 3.0]`, `< 5s` hạ `a_i = 0.1`); SM-2 (reset `1` ngày, `MASTERED` sau `3` lần đúng liên tiếp); GraphRAG cosine `>= 0.75`; Ma trận `4×3 = 12 lớp`, trần `20 HS/lớp`, trùng lịch trả `409 Conflict`, nhóm vi mô `3–5 HS` (tối thiểu `3 HS/lớp`); Cảnh báo 3 tầng (`Tier 1 YELLOW`, `Tier 2 UNREALISTIC_GOAL >= 200đ`, `Tier 3 RED` / quá hạn `> 7 ngày`); PayOS VietQR (`HMAC-SHA256`); Companion Mobile `read-only` (`SCR-39`, `SCR-40`, `LI-07`); mã liên kết phụ huynh `6 ký tự` (`30 phút` cho PIN trực tiếp / `24 giờ` cho yêu cầu xác nhận liên kết).

---

### 1.2 Bảng chi tiết lỗi sai, mâu thuẫn & nội dung chỉnh sửa chuẩn

| STT | Vị trí chính xác (Chương / Mục / Dòng) | Mức độ | Nội dung hiện tại đang sai hoặc mâu thuẫn | Nội dung chỉnh sửa chuẩn (Copy dán thay thế) |
| :-: | :--- | :---: | :--- | :--- |
| **1** | **Ch. II** — Mục `1.3` (`Risk #7`, dòng 423) vs **Ch. III** — Mục `3.2.3` & `3.2.5` (dòng 876, 915) | **Nghiêm trọng** | **Mâu thuẫn thời hạn Email OTP (5 phút vs 10 phút):** Risk #7 ghi *"store verification tokens in Redis with an explicit 5-minute Time-To-Live (TTL)"*, trong khi Ch. III `3.2.3` & `3.2.5` đều ghi *"valid within 10 minutes and unused"*. | Chỉnh Ch. II `Risk #7` (đồng bộ 10 phút và bỏ Redis):<br>`Implement a 60-second cooldown period between resend attempts; display transparent client-side status notices; store verification tokens in PostgreSQL TTL storage with an explicit 10-minute Time-To-Live (TTL).` |
| **2** | **Ch. II** — Mục `1.3` (`Risk #2, #7, #8`, dòng 418, 423, 424) vs `WBS 7.5` (dòng 376), `2.2.4` (dòng 453), `6.3` (dòng 585) | **Nghiêm trọng** | **Mâu thuẫn công nghệ Cache & OTP Storage (Redis vs IMemoryCache + PostgreSQL):** Risk #2, #7, #8 ghi dùng **Redis**, nhưng WBS 7.5, `2.2.4` và `6.3 Tools` xác nhận hệ thống dùng **`.NET IMemoryCache`** và **`PostgreSQL TTL-tracked OTP & refresh token storage`** (không triển khai Redis). | - **Risk #2:** Thay `deploy Redis caching` → `deploy .NET IMemoryCache caching`<br>- **Risk #7:** Thay `in Redis` → `in PostgreSQL TTL storage`<br>- **Risk #8:** Thay `PostgreSQL pgvector Index or Redis Cache service interruption` → `PostgreSQL pgvector Index or In-Memory Cache service interruption` và sửa cột giải pháp: `allow temporary direct database fallback from PostgreSQL when IMemoryCache misses or degrades and static explanation fallback if vector search degrades` |
| **3** | **Ch. III** — Mục `1` (`Figure 02. Context Diagram`, dòng 597) | **Nghiêm trọng** | **Lỗi trên ảnh Context Diagram (`image2`):**<br>1) Khối góc trên bên phải ghi nhầm **`Academic Manager`** (đáng lẽ phải là **`Academic Director`**), khiến toàn bộ sơ đồ có 2 khối `Academic Manager` và mất `Academic Director`.<br>2) Thiếu tác nhân **`PayOS Payment Gateway`**.<br>3) Có đường nối dọc trực tiếp từ `Parent` xuống `Teacher` (vi phạm nguyên tắc DFD Context Diagram).<br>4) Có 4 mũi tên cụt trên đỉnh hình tròn và 1 đường cụt bên trái. | Vẽ lại `Figure 02` theo hướng dẫn tại **Phần 2.2** bên dưới: đổi khối trên-phải thành `Academic Director`, bổ sung khối `PayOS Payment Gateway` ở đáy, xóa đường nối trực tiếp `Parent -> Teacher` và các đoạn dây cụt. |
| **4** | **Ch. III** — Mục `2.2` (`Figure 03. Use Case Diagram`, dòng 618) | **Nghiêm trọng** | **Lỗi trên ảnh Use Case Diagram (`image3`):**<br>1) Dùng actor **`User`** thay vì **`Guest`** như bảng `2.1`.<br>2) Thiếu actor **`PayOS Payment Gateway`** và thiếu các UC trọng tâm (`UC23 Pay Course Tuition via PayOS`, `UC27 Cluster 3–5 Student Micro-Groups`, `UC30 Audit Flagged Mock Exam`, `UC49 Record Official Exam Score`).<br>3) Chứa UC sai quy tắc `BR-12`: *"See detailed explanation & AI-generated answer"* (AI Tutor không được phép sinh/lộ đáp án). | Vẽ lại `Figure 03` theo hướng dẫn tại **Phần 2.3** bên dưới: đồng bộ 100% actor với bảng `2.1` (`Guest`, `Student`, `Parent`, `Teacher`, `Academic Manager`, `Academic Director`, `Administrator`, `AI System`, `PayOS Payment Gateway`) và sửa nhãn AI Tutor thành `Ask Socratic AI Tutor (No Answer Spoilers)`. |
| **5** | **Ch. II** — Mục `2.1` (dòng 431) & **Ch. III** — Mục `3.1.1`, `3.1.5` (dòng 682–692, 836) vs **Ch. IV** (dòng 1648–1693) | **Nghiêm trọng** | **Thiếu ảnh & Trùng số Figure nghiêm trọng:**<br>- Ch. II dòng 431 mới là placeholder `[Insert Figure: ...]` (bị thiếu `Figure 01`).<br>- Ch. III `Figure 04–10` (Screen Flows) và `Figure 11` (Conceptual ERD) mới có tiêu đề chữ, chưa chèn ảnh.<br>- Ch. IV đánh số lại từ `Figure 09. System Architecture`, `Figure 10. Web API Package`, `Figure 11. Web App Package` → **trùng số `09, 10, 11` với Chương III**, sau đó nhảy cóc sang `Figure 14` và `Figure 18`. | Chỉnh tiêu đề Ch. II thành `*Figure 01. V-Eval Agile Scrum Iterative Development Process*`, chèn đủ ảnh `Figure 04` đến `Figure 11` ở Chương III, đồng thời đánh số lại Chương IV nối tiếp từ `Figure 12` trở đi (xem **Bảng đánh số chuẩn ở Phần 2.1**). |
| **6** | **Ch. III** — Mục `3.3.1` (dòng 964–980) | **Trung bình** | **Mâu thuẫn validation ngày thi:** Mục `3.3.1` gộp chung thiết lập mục tiêu (trước khi thi) và nộp điểm thi thật (sau khi thi), nhưng validation `examDate` lại ghi *"must be a future date within 365 days"* — vô lý nếu dùng cùng ngày này cho `officialScore` đã thi rồi. | Tách rõ 2 trường ngày trong `Data requirement` và `Validation`:<br>- `targetExamDate`: `Type Date, Required, must be a future date within 365 days`<br>- `officialExamDate`: `Type Date, Optional (required when submitting officialScore), must be <= current date (not in the future)` |
| **7** | **Ch. II** — Mục `2.3` (`Training Plan`, dòng 469–470) | **Trung bình** | **Còn nguyên placeholder tiếng Việt chưa điền:** `Phát triển ứng dụng Mobile với React Native | (Điền tên bạn làm Mobile) | Tuần 1 - Tuần 2 (14 ngày) | Mandatory(Optional)` và 1 dòng trống bên dưới, lệch ngôn ngữ với toàn bộ báo cáo tiếng Anh. | Thay bằng tiếng Anh khớp với bảng `4. Responsibility Assignments` (dòng 498: `nhanmtse184916` phụ trách Mobile):<br>`\| React Native Companion Mobile Development \| Mai Thành Nhân (nhanmtse184916) \| Week 1 – Week 2 (14 days) \| Mandatory \|` (và xóa dòng trống bên dưới). |
| **8** | **Ch. II** — Mục `1.2` (`Overall Objective`, dòng 400–402) | **Trung bình** | **Thiếu nội dung dưới tiêu đề `### Overall Objective`:** Ngay dưới tiêu đề này nhảy thẳng vào bảng `Testing Stage / Defect Coverage` mà không có đoạn văn mô tả mục tiêu tổng quát của dự án/kiểm thử. | Bổ sung 1 đoạn ngắn ngay dưới dòng 400 trước bảng:<br>`The overall objective of the FA26SE090 (V-Eval) project is to deliver a production-ready, AI-powered adaptive learning platform for VNU-HCM DGNL preparation across multi-campus centers within a 14-week schedule, achieving >= 80% unit/system test coverage and zero critical defects prior to UAT sign-off.` |
| **9** | **Ch. II** — Mục `1.1` (`WBS 6.1`, dòng 367) vs **Ch. III** — Mục `3.9.2` (dòng 1490) | **Trung bình** | **Diễn đạt ngưỡng ZPD khác hệ quy chiếu:** `WBS 6.1` ghi `ZPD Target Band (0.60–0.75)` (theo xác suất trả lời đúng), còn `3.9.2` ghi `[theta - 0.5, theta + 0.5]` (theo khoảng độ khó `b`). | Bổ sung giải thích liên kết ở dòng 1490:<br>`Next adaptive question chosen strictly within [theta - 0.5, theta + 0.5] difficulty interval (corresponding to a 0.60–0.75 expected probability of correct response under the 2PL IRT model).` |
| **10** | **Ch. III** — Mục `2.3` (`UC49`, dòng 674) | **Trung bình** | **Thiếu Actor `Academic Director` ở `UC49`:** `UC49` mới liệt kê `Student, Academic Manager`, trong khi `FE-24` (dòng 305), `UC43` (dòng 668) và `SCR-32` (dòng 757) đều quy định `Academic Director` xem kết quả sau thi toàn hệ thống. | Sửa cột `Actors` của `UC49` thành:<br>`Student, Academic Manager, Academic Director` *(hoặc ghi rõ trong Description: Academic Manager views campus-scoped outcomes; Academic Director views cross-campus outcomes).* |
| **11** | **Ch. III** — Mục `5.1` (`BR-07`, dòng 1580) & Mục `5.3` (`MSG01–MSG15`, dòng 1622–1638) | **Trung bình** | **Chưa nêu quy tắc ẩn mẫu nhỏ (`N < 5`) ở `BR-07` và thiếu message mẫu cho Post-Exam Outcome:** Các báo cáo điểm thi thật (`FE-22`, `FE-24`) áp dụng ngưỡng tối thiểu `N >= 5` học viên mới hiển thị thống kê nhóm, nhưng `BR-07` chưa ghi quy tắc này và bảng `5.3` chưa có `MSG` cho thao tác nộp/lỗi điểm thi thật. | - Bổ sung cuối `BR-07`: `Aggregated post-exam outcome metrics are suppressed for cohorts with fewer than 5 submitted records (N < 5) to preserve student privacy.`<br>- Bổ sung `MSG16` vào bảng `5.3`: `MSG16 | Toast (Error) | Student submits an invalid post-exam score (< 0 or > 1200) or duplicate exam phase. | Điểm thi ĐGNL chính thức phải từ 0–1200 hoặc đợt thi này đã được ghi nhận.` |
| **12** | **Ch. III** — Mục `3.5` (dòng 1193) | **Nhỏ** | **Sai chính tả tiếng Anh:** `### **3.5 Teacher & Teachering Operations**`. | Sửa thành:<br>`### **3.5 Teacher & Teaching Operations**` |
| **13** | **Ch. I** — Mục `6.1` (`FE-24`, dòng 305) | **Nhỏ** | **Thừa dấu hai chấm:** `* **FE-24: : GraphRAG Knowledge Moderation...**`. | Sửa thành:<br>`* **FE-24: GraphRAG Knowledge Moderation & Cross-Campus Outcome Oversight**` |
| **14** | **Ch. II** — Mục `6.2` (dòng 576) | **Nhỏ** | **Lỗi định dạng Markdown bold:** `weekly merge review**s to resolve conflicts early and keep cross-service contracts synchronized.**`. | Sửa thành:<br>`The team conducts daily syncs and **weekly merge reviews** to resolve conflicts early and keep cross-service contracts synchronized.` |
| **15** | **Ch. III** — Mục `3.9` (dòng 1493) | **Nhỏ** | **Thừa heading rỗng:** Có một dòng `####` trống giữa `3.9.2` và `3.9.3`. | Xóa dòng `####` thừa tại dòng 1493. |
| **16** | **Ch. II** — Mục `6.2` (`V-Eval-Ai_Engine`, dòng 538) vs `AI` | **Nhỏ** | Tên các repo dùng PascalCase (`V-Eval-Web_Client`, `V-Eval-Practice_Service`), riêng `V-Eval-Ai_Engine` viết `Ai` thay vì `AI` (nếu đúng tên thư mục GitHub là `V-Eval-Ai_Engine` thì giữ nguyên, chỉ cần nhất quán không viết lẫn `V-Eval-AI_Engine` ở nơi khác). | Giữ nguyên `V-Eval-Ai_Engine` nếu khớp đúng URL repo GitHub `Capstone-OG`, đồng thời kiểm tra lại toàn văn báo cáo để không viết nhầm thành `V-Eval-AI_Engine`. |

---

## PHẦN 2. RÀ SOÁT DIAGRAM & HƯỚNG DẪN VẼ TAY CHI TIẾT (CHƯƠNG II & CHƯƠNG III)

### 2.1 Danh sách Diagram & Bảng đánh số Figure chuẩn (Khắc phục lỗi nhảy/trùng số)

| Chương | Vị trí hiện tại | Tên Diagram | Tình trạng hiện tại | Số Figure chuẩn đề xuất |
| :---: | :--- | :--- | :--- | :---: |
| **II** | Mục `2.1` (dòng 431) | V-Eval Agile Scrum Iterative Development Process | Mới là placeholder chữ, thiếu số Figure | **Figure 01** |
| **III** | Mục `1` (dòng 597–598) | Context Diagram | Đã có ảnh `image2`, bị lỗi lặp Actor & dây cụt | **Figure 02** |
| **III** | Mục `2.2` (dòng 618–620) | Use Case Diagram | Đã có ảnh `image3`, thiếu PayOS/Guest & rối dây | **Figure 03** |
| **III** | Mục `3.1.1.1` (dòng 682) | Administrator – Web Application Screen Flow | Chỉ có tiêu đề, chưa có ảnh | **Figure 04** |
| **III** | Mục `3.1.1.2` (dòng 684) | Academic Director – Web Application Screen Flow | Chỉ có tiêu đề, chưa có ảnh | **Figure 05** |
| **III** | Mục `3.1.1.3` (dòng 686) | Academic Manager – Web Application Screen Flow | Chỉ có tiêu đề, chưa có ảnh | **Figure 06** |
| **III** | Mục `3.1.1.4` (dòng 688) | Teacher – Web Application Screen Flow | Chỉ có tiêu đề, chưa có ảnh | **Figure 07** |
| **III** | Mục `3.1.1.5` (dòng 690) | Student – Web Application Screen Flow | Chỉ có tiêu đề, chưa có ảnh | **Figure 08** |
| **III** | Mục `3.1.1.5` (dòng 690) | Student – Companion Mobile Screen Flow (Read-Only) | Chỉ có tiêu đề, chưa có ảnh | **Figure 09** |
| **III** | Mục `3.1.1.6` (dòng 692) | Parent – Web Portal & Companion Mobile Screen Flow | Chỉ có tiêu đề, chưa có ảnh | **Figure 10** |
| **III** | Mục `3.1.5` (dòng 836) | Conceptual ERD | Chỉ có chữ, chưa có ảnh | **Figure 11** |
| **IV** | Mục `1–2` (dòng 1648+) | System Architecture, Package Diagrams, Physical ERD... | Đang đánh trùng `Figure 09, 10, 11`, nhảy `14`, `18` | **Đánh lại từ Figure 12 trở đi** |

---

### 2.2 Hướng dẫn vẽ tay chi tiết từng Diagram

> **Quy tắc chung khi vẽ tay trên giấy A4 ngang / tablet:**
> - Chừa lề xung quanh **1.5–2 cm**; khoảng cách giữa 2 hình khối tối thiểu **1.5 cm**; khoảng cách giữa 2 đường nối song song tối thiểu **0.8 cm** để chữ không chạm nét vẽ.
> - Chỉ dùng đường nối thẳng hoặc gấp khúc vuông góc `90°`, tránh tuyệt đối các đường chéo cắt ngang nhau.

---

#### 1) Figure 01 — V-Eval Agile Scrum Iterative Development Process (Chương II)
- **Mục đích:** Minh họa quy trình phát triển lặp theo Sprint của nhóm GFA26SE44 (từ Backlog đến sản phẩm chạy trên VPS).
- **Bố cục (Trái → Phải):**
  - **Cụm trái (Đầu vào):** Vẽ 2 hình chữ nhật xếp dọc nhẹ: `Product Backlog (SRS / WBS)` → mũi tên sang phải (`Prioritize`) → `Sprint Planning` → `Sprint Backlog`.
  - **Cụm giữa (Vòng lặp Sprint 1–2 tuần):** Vẽ 1 vòng tròn lớn nét liền theo chiều kim đồng hồ chia 4 chặng: `1. Design & Proto/ERD Review` → `2. Implement (.NET 9 / FastAPI / React)` → `3. Unit & Integration Test` → `4. PR Review & Merge (develop)`. Phía trên vòng tròn vẽ 1 vòng tròn nhỏ ghi `Daily Sync (15m)` có mũi tên 2 chiều nối xuống vòng chính.
  - **Cụm phải (Đầu ra & Cải tiến):** Từ cuối vòng lặp vẽ 2 nhánh:
    - Nhánh thẳng sang phải: `Sprint Review & UAT` → `Release Increment (main -> VPS)`.
    - Nhánh hồi tiếp vòng xuống đáy quay về `Sprint Backlog`: `Sprint Retrospective` (nhãn: `Process Refinement`).
- **Lỗi cần tránh:** Đặt vòng lặp lệch nhẹ lên trên để khoảng đáy đủ thoáng cho mũi tên hồi tiếp `Retrospective`.

---

#### 2) Figure 02 — Context Diagram (Chương III)
- **Mục đích:** Xác định ranh giới hệ thống V-Eval và luồng dữ liệu vào/ra với các tác nhân ngoài (External Entities).
- **Bố cục (Hướng tâm — Hub-and-Spoke trên A4 ngang):**
  - **Chính giữa:** 1 hình tròn lớn ghi `0. V-Eval Adaptive Learning Platform`.
  - **Cột trái (3 hình chữ nhật):** Trên: `Student` | Giữa: `Parent` | Dưới: `Teacher`. *(Có thể đặt `Guest` nhỏ ở góc trên-trái hoặc gộp chung luồng `Register/OTP` cạnh `Student/Parent` nhưng phải ghi chú rõ).*
  - **Cột phải (3 hình chữ nhật):** Trên: `Academic Director` *(sửa lỗi ghi nhầm `Academic Manager` trên ảnh cũ)* | Giữa: `Academic Manager` | Dưới: `Administrator`.
  - **Hàng đáy (3 hình chữ nhật dịch vụ ngoài):** Trái: `LLM API Service (Gemini)` | Giữa: `PayOS Payment Gateway` *(bắt buộc bổ sung)* | Phải: `Email SMTP Service`.
- **Các cặp luồng mũi tên chính (mỗi tác nhân tối đa 1 mũi tên VÀO + 1 mũi tên RA, ghi nhãn ngắn gọn):**
  - `Student` → System: `Diagnostic, Practice, Mock Exam, Official Score, PayOS` | System → `Student`: `DAG Roadmap, Socratic Hints, 95% SEM, E-Receipt`.
  - `Parent` → System: `6-Char Pairing Code, PayOS Checkout` | System → `Parent`: `Readiness, Tier 1–3 Alerts, E-Receipt`.
  - `Teacher` → System: `Attendance, Roadmap Notes, Proctoring Verdict` | System → `Teacher`: `Heatmap, 3–5 Micro-Groups, Flagged Exams`.
  - `Academic Director` → System: `4-Tier DAG, SGK & Exam Bank, AI Overrides` | System → `Academic Director`: `Cross-Campus Quality & Outcome Reports`.
  - `Academic Manager` → System: `Terms, 4×3 Placement, Schedules` | System → `Academic Manager`: `Campus Outcomes, Tier-3 Escalations`.
  - `Administrator` → System: `RBAC Accounts, Campuses, Config` | System → `Administrator`: `Health, Audit Logs, Backups`.
  - `System` ↔ `PayOS`: `VietQR Request` / `HMAC-SHA256 IPN`.
  - `System` ↔ `LLM API`: `Grounded Prompts` / `Socratic Stream & Embeddings`.
  - `System` → `Email Service`: `6-Digit OTP & Notifications`.
- **Lỗi cần tránh:** Tuyệt đối **không** vẽ đường nối trực tiếp giữa 2 tác nhân ngoài (như đường nối thẳng `Parent -> Teacher` ở ảnh cũ); không để mũi tên cụt lơ lửng.

---

#### 3) Figure 03 — Use Case Diagram (Chương III)
- **Mục đích:** Biểu diễn toàn bộ chức năng theo từng vai trò bên trong ranh giới hệ thống (`System Boundary`).
- **Bố cục (A4 ngang, System Boundary chiếm 70% bề ngang ở giữa):**
  - **Cột ngoài bên trái (Stick figures):** Trên cùng `Guest`, giữa `Student`, dưới `Parent`.
  - **Cột ngoài bên phải (Stick figures & System boxes):** Từ trên xuống `Teacher`, `Academic Manager`, `Academic Director`, `Administrator`, góc dưới-phải vẽ 2 hộp `<<system>> AI Subsystem` và `<<external>> PayOS Gateway`.
- **Sắp xếp các hình Oval bên trong theo 5 tầng từ trên xuống để dây không cắt chéo:**
  - *Tầng 1 (Đỉnh):* `Register Account` `--<<include>>-->` `Verify Email OTP` (nối `Guest`); `Login`, `Logout`, `Manage Profile` (nối chung).
  - *Tầng 2 (Student & Parent):* `Configure Target & Official Score`, `Take Diagnostic (30Q)`, `Follow DAG Roadmap & P-L-A-R`, `Practice ZPD & SM-2`, `Ask Socratic AI Tutor` (`<<extend>>` từ `Flag Faulty Item`, nối `AI Subsystem`), `Take Mock Exam (120Q)`, `View 95% SEM Forecast`, `Pay Tuition via PayOS` (nối thẳng `PayOS`), `Link Child & Monitor Progress`.
  - *Tầng 3 (Teacher):* `View Class Heatmap & 3–5 Micro-Groups`, `Confirm/Refine Roadmap`, `Audit Flagged Mock Exam`, `Record Attendance & Tier 1–2 Alerts`.
  - *Tầng 4 (Manager & Director):* `Manage Terms & 4×3 Placement`, `Assign Schedules (409 Check)`, `Manage Tier-3 Escalations`, `Govern 4-Tier DAG, SGK & Exam Bank`, `View Cross-Campus Outcome`.
  - *Tầng 5 (Admin):* `Manage RBAC & Campuses`, `System Config & Backups`.
- **Lỗi cần tránh:** Ghi đúng hướng mũi tên nét đứt: `<<include>>` trỏ **từ UC chính → UC phụ**; `<<extend>>` trỏ **từ UC mở rộng → UC chính**. Không dùng chữ *"AI-generated answer"*.

---

#### 4) Figure 04 – Figure 10 — Screen Flow Diagrams (Chương III, Mục `3.1.1`)
Dùng hình chữ nhật bo góc ghi `[Mã SCR] Tên ngắn gọn`, hình thoi ghi `[Điều kiện rẽ nhánh]`, vẽ từ trái sang phải (hoặc trên xuống):
- **Figure 04 (Admin):** `SCR-02 Login` → `SCR-37 IAM & RBAC` ↔ `SCR-38 Campuses, Settings & Ops` (nhánh phụ sang `SCR-04 Profile`).
- **Figure 05 (Director):** `SCR-02 Login` → `SCR-32 Cross-Campus Quality & Outcome` → chia 4 nhánh dọc: `SCR-33 Roadmap Audit`, `SCR-34 Curriculum DAG`, `SCR-35 Canonical SGK & Exam Bank`, `SCR-36 AI Knowledge Moderation`.
- **Figure 06 (Manager):** `SCR-02 Login` → `SCR-27 Campus Overview & Outcome` → chia 4 nhánh: `SCR-28 Classes/Timetable (409)` ↔ `SCR-29 4×3 Matrix Placement`, `SCR-30 Campus Roadmap Approval`, `SCR-31 Tier-3 & 3-Way Meetings`.
- **Figure 07 (Teacher):** `SCR-02 Login` → `SCR-22 Class Hub` → 4 nhánh: `SCR-23 Draft Roadmap Studio`, `SCR-24 Timetable & Attendance`, `SCR-25 Curriculum/SGK/Exam Lookup`, `SCR-26 AI Tutor Moderation` (+ `SCR-14` xem bài làm).
- **Figure 08 (Student Web):** `SCR-00 Landing` → `SCR-01 Register/OTP` → `SCR-02 Login` → `[Diagnostic Done?]` → *(No)* `SCR-07 Diagnostic 30Q` → `SCR-08 Radar` → *(Yes)* `SCR-06 Overview` → tách 2 cụm:
  - *Cụm học tập:* `SCR-09 Roadmap` → `SCR-10 P-L-A-R` / `SCR-11 ZPD` / `SCR-12 Socratic AI` / `SCR-13 Mock 120Q` / `SCR-14 SM-2`.
  - *Cụm dịch vụ:* `SCR-15 Forecast`, `SCR-16 Timetable`, `SCR-17 PayOS Tuition`, `SCR-04 Profile & Official Score`.
- **Figure 09 (Student Companion Mobile — Read-Only):** Bao ngoài bằng khung nét đứt ghi `Read-Only Mobile Scope`: `Login` → `Bottom Tabs (4)` gồm `Readiness & Forecast` | `Roadmap Progress` | `Timetable & Attendance` | `Alerts & Pairing Code`.
- **Figure 10 (Parent Web & Mobile):** `SCR-01/02 Login` → `[Linked Child?]` → *(No)* `Link via 6-Char Code` → *(Yes)* `SCR-18 Companion Dashboard` ↔ `SCR-19 Child Progress`, `SCR-20 Early Warnings & 3-Way`, `SCR-21 PayOS Tuition (Web Only)`.

---

#### 5) Figure 11 — Conceptual ERD (Chương III, Mục `3.1.5`)
- **Mục đích:** Thể hiện các thực thể nghiệp vụ cốt lõi và bản số quan hệ (`1–N`, `N–N`), chưa đi sâu kiểu dữ liệu vật lý.
- **Bố cục 4 góc trên giấy A4 ngang (chia theo cụm nghiệp vụ):**
  - **Góc trên-trái (Identity):** `Campus` (1)──<(N) `User / Student / Teacher`; `Parent` (N)──(N) `Student` qua `ParentStudentLink`.
  - **Góc trên-phải (Enrollment & Schedule):** `AcademicTerm` (1)──<(N) `Course` (1)──<(N) `Class` (1)──<(N) `ClassSession` (1)──<(N) `Attendance`; `CourseRegistration` (1)──<(N) `Payment (PayOS)`.
  - **Góc dưới-trái (Curriculum & Exams):** `CompetencyNode (4-tier DAG, tự nối Prerequisite)` (1)──<(N) `Question (IRT a, b)` (1)──<(N) `ExamPaper` (1)──<(N) `ExamSubmission` (1)──<(N) `MistakeNotebook (SM-2)`.
  - **Góc dưới-phải (Adaptive, AI & Outcome):** `LearningRoadmap` (1)──<(N) `RoadmapMilestone (P-L-A-R / BKT)`, `ScorePrediction (95% SEM)`, `EarlyWarningAlert (Tier 1–3)`, `AITutorSession`, `RealExamResult` ── `CohortOutcomeSummary`.
- **Lỗi cần tránh:** Chỉ ghi tên thực thể và `2–3` thuộc tính khóa/đại diện mỗi hộp; dùng ký hiệu chân chim (`|` = 1, `<` = nhiều) rõ ràng và không vẽ đường nối xuyên qua giữa các hộp.

---

## PHẦN 3. CHECKLIST CHỐT CHƯƠNG I, II, III TRƯỚC KHI NỘP

- [ ] Đã thống nhất **Email OTP TTL = 10 phút** và thay **Redis** bằng **`.NET IMemoryCache` + `PostgreSQL TTL storage`** ở Ch. II (`Risk #2, #7, #8`).
- [ ] Đã điền đoạn **Overall Objective** (`1.2`), thay dòng placeholder tiếng Việt ở **Training Plan** (`2.3`) và sửa lỗi bold ở `6.2`.
- [ ] Đã tách rõ `targetExamDate` (tương lai) và `officialExamDate` ($\leq$ hôm nay) ở `3.3.1`, bổ sung `Academic Director` ở `UC49` và quy tắc `N < 5` ở `BR-07`.
- [ ] Đã sửa lỗi chính tả `Teachering` → `Teaching` (`3.5`), xóa dấu `:` thừa ở `FE-24` và dòng `####` thừa ở `3.9`.
- [ ] Đã vẽ lại và thay ảnh mới cho **`Figure 02` (Context Diagram)** (đủ `Academic Director` + `PayOS`, xóa đường nối trực tiếp giữa `Parent` và `Teacher`) và **`Figure 03` (Use Case Diagram)** (đủ `Guest`, `PayOS`, bỏ *"AI-generated answer"*).
- [ ] Đã chèn đủ ảnh cho **`Figure 01`** (Ch. II), **`Figure 04–10`** (Screen Flow) và **`Figure 11`** (Conceptual ERD), đồng thời đánh số lại toàn bộ Figure từ **Chương IV trở đi bắt đầu bằng `Figure 12`**.

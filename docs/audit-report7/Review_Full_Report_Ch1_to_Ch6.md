# Rà Soát Tổng Thể Báo Cáo Đồ Án (Chương I → Chương VI) — V-Eval (`FA26SE090`)

> **Tài liệu đối chiếu:** [Report7_Final Project Report.md](./Report7_Final%20Project%20Report.md) (3086 dòng), `docker-compose.yml`, `docs/SQL/SQL.sql`, source code các service trong `All Services/` và 2 file Excel `FA26SE090_Unit_Test.xlsx` (155 TCs), `FA26SE090_Test_Report.xlsx` (248 TCs).

---

## 1. Các chỗ còn sót tên schema cũ / mâu thuẫn mô hình DB theo microservice

> **Thực tế triển khai (`appsettings.json` & `DbContext` các service):** Hệ thống dùng mô hình **Database-per-Service với 4 PostgreSQL 16 (Supabase) databases vật lý tách biệt hoàn toàn**:
> 1. **Identity DB** (`V-Eval-Identity_Service`) → schema `v_eval_identity`
> 2. **Content DB** (`V-Eval-Content_Service`) → schema `v_eval_content`
> 3. **Practice DB** (`V-Eval-Practice_Service`) → 3 schema `v_eval_practice`, `v_eval_enrollment`, `v_eval_outcome`
> 4. **AI DB** (`V-Eval-Ai_Engine` / `rag-service`) → schema `v_eval_ai` (`pgvector`)
>
> *(Không dùng `Redis`; cache heatmap dùng `.NET IMemoryCache`. File `docs/SQL/SQL.sql` hiện tại là bản gộp cũ nên các chỗ trong báo cáo viết "1 DB dùng chung 6 schema" cần sửa lại thành **4 database riêng theo từng service**.)*

| STT | Vị trí (Dòng) | Nội dung hiện tại | Vấn đề / Mâu thuẫn | Hướng xử lý |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **Ch. II (`950`), Ch. VI (`2640, 2660, 2676`)** | Ghi `PostgreSQL 16 (Supabase) with 6-schema isolation` / `SQL.sql multi-schema DDL` | Dễ gây hiểu nhầm hệ thống chỉ có 1 database dùng chung, trong khi thực tế đã tách thành **4 PostgreSQL databases riêng** cho 4 microservice. | Sửa thành **4 isolated PostgreSQL 16 (Supabase) databases (Database-per-Service)**, liệt kê rõ mỗi DB thuộc service nào và 6 schema tương ứng. |
| 2 | **Ch. III – `UC24` (`1565`)** | `active linkage must exist in v_eval_identity.parent_student_links` | Tên bảng cũ `parent_student_links` (không còn tồn tại). Trong `AppDbContext` (`Identity_Service`) và Ch. IV bảng `09` (`2100`), tên bảng là **`ParentStudentRelations`**. | Đổi `v_eval_identity.parent_student_links` → `ParentStudentRelations` (hoặc mô tả nghiệp vụ: *"verified parent–student relationship"* để không lộ tên bảng thô trong SRS). |
| 3 | **Ch. IV – `2. Database Design` (`2083`)** | Chưa nêu rõ ranh giới 4 DB vật lý trước `Table Descriptions` | Người đọc nhìn `63` bảng liên tiếp dễ tưởng nằm chung 1 DB và có FK vật lý nối chéo. | Thêm 2 dòng ghi chú đầu `2. Database Design`: hệ thống tách **4 PostgreSQL DB riêng** (`Identity DB`, `Content DB`, `Practice DB`, `AI DB`); liên kết liên-service (`student_id`, `question_id`, `course_id`) là **logical UUID reference** qua gRPC/REST. |
| 4 | **Ch. IV – `3.8.1` (`2514`)** | `RecordRealExamResultCommandHandler`, `GetOutcomeAnalyticsQueryHandler`, `IOutcomeRepository` | Code thật của `V-Eval-Practice_Service` **không** có 3 class/interface này; thực tế dùng **`OutcomesController`**, **`IOutcomeTrackingService`**, **`OutcomeTrackingService`**, **`OutcomeAnalyticsCalculator`**, **`RealExamResult`**, **`CohortOutcomeSummary`**. | Sửa đúng tên class thật như trong `Figure 59` mới vẽ. |
| 5 | **Cache (`Redis` vs `.NET IMemoryCache`)** | Kiểm tra toàn file | Ch. IV `1.2.1` (`2048`), Ch. V `3.2` (`2597`) và Ch. VI `2.1` (`2660`) đều đã bỏ `Redis` và dùng **`.NET IMemoryCache`**. Đã đồng bộ tốt. | Giữ nguyên, đảm bảo không vẽ `Redis` trong ảnh sơ đồ. |

---

## 2. Các chỗ chưa đồng bộ sau khi bổ sung Companion Mobile App (Read-Only)

| STT | Vị trí (Dòng) | Hiện trạng | Điểm chưa đồng bộ |
| :-: | :--- | :--- | :--- |
| 1 | **Ch. III – `3.1.1.5–3.1.1.6` (`1070–1078`)** | Tiêu đề ghi `Web Application & Companion Mobile Screen Flow`, nhưng `Figure 08` & `Figure 10` mới có caption cho Web. | Thiếu chèn ảnh + caption riêng cho **Student Companion Mobile Screen Flow** (`Figure 09`) và **Parent Companion Mobile Screen Flow** (`Figure 11`). |
| 2 | **Ch. IV – `1.2.3` (`2070–2072`)** | Có tiêu đề `1.2.3 Mobile Application Package Diagram:` và `*Figure 16. Mobile Application*`, nhưng **trống ảnh** và **chưa có bảng mô tả package** (`Navigation`, `Screens`, `Components`, `Services`, `Store / Context`, `ENV`). | Chèn ảnh Package Diagram của `V-Eval-Mobile_App` (ghi rõ scope **Read-Only** cho Student & Parent) và bổ sung bảng 6 package tương tự `1.2.1`, `1.2.2`. |
| 3 | **Ch. VI – `1.` (`2639`) & `2.2.4` (`2696–2700`)** | Liệt kê repo `v-eval-mobile-app` và hướng dẫn chạy Expo Go, nhưng Ch. VI `2.2.2` (`2681`) khi hướng dẫn clone các repo vào `All Services/` lại không liệt kê repo Mobile, và Ch. V (`2540`) ghi Mobile nằm ngoài UAT Excel. | Thêm 1 câu chú thích ngắn ở `2.2.4`: Companion Mobile App là module read-only độc lập (Student/Parent theo dõi tiến độ, lịch học, cảnh báo), không nằm trong `docker-compose.yml` backend. |
| 4 | **Phạm vi Read-Only tại Ch. I (`678`), Ch. III (`1160–1161`, `1558`), Ch. VI (`2911`)** | `LI-07`, `SCR-39`, `SCR-40`, `UC24` và User Manual đều ghi đúng phạm vi **read-only** cho Student & Parent. | Đã đồng bộ tốt, không ghi nhầm thi thử 120 câu hay PayOS sang Mobile. |

---

## 3. Sai sót nội dung, số liệu, thuật ngữ & lỗi định dạng Google Docs (Ch. I → VI)

1. **Ch. I (`579`) — Sót vai trò cũ `Content Creator`:**
   - Dòng `579` ghi `Teacher / Content Creator: Inputs exam questions...` → Đổi thành **`Teacher / Academic Director`**.
2. **Ch. IV (`2212`, `2220`, `2214`) — Tiêu đề cũ `Pay for Study Package`:**
   - Nội dung & caption `Figure 25–26` đã đổi sang `Pay Course Tuition via PayOS VietQR`, nhưng **2 tiêu đề mục `3.1.7` và `3.1.8`** vẫn còn ghi `Pay for Study Package – Class Diagram` / `Sequence Diagram`, và dòng `2214` bị dư dấu chấm `. .`.
3. **Ch. V (`2567`, `2573–2575`, `2611–2612`) — Lỗi template & lệch tên file:**
   - Dòng `2567`: Dư dòng `###` trống dưới bảng `2.2 Test Levels` → Xóa.
   - Dòng `2573` (`2.3 Supporting Tools`): Mới ghi `xUnit / pytest`, **thiếu `Node.js Test Runner (node:test)`** (dù `5. Test Reports` dòng `2618` có nhắc `Node.js test runner` cho 123 frontend tests).
   - Dòng `2575` (`2.3 Supporting Tools`): Vẫn giữ `Load Testing | k6` dù bảng `2.1` đã đổi sang `Performance & Concurrency Testing` (và chưa có báo cáo k6 trong mục `5`).
   - Dòng `2611–2612` (`4. Test Cases`): Vẫn ghi `Report5_Unit Test.xlsx` và `Report5_Test Report.xlsx`, mâu thuẫn với `FA26SE090_Unit_Test.xlsx` (155 TCs) và `FA26SE090_Test_Report.xlsx` (248 TCs) ở mục `5` và Ch. VI.1 (`2642`).
4. **Ch. VI (`2676`, `2685`) — Link Google Search hỏng & đường dẫn script:**
   - Dòng `2676`: Dính URL Google Search `https://www.google.com/search?q=https://github.com/Capstone-OG/System-Repo` → Sửa thành `https://github.com/Capstone-OG/System-Repo`.
   - Dòng `2685`: Ghi `V-Eval-Ai_Engine` chạy `dotnet run` cùng `Scripts/run_local/` → Ghi rõ `Scripts/run_local/run_local.bat` (Windows) hoặc `./start_local.sh` (Linux).
5. **Lỗi ký tự LaTeX `$` & escape `\` khi dán vào Google Docs:**
   - Các dòng `675`, `763`, `1894–1902`, `1967`, `1975`, `2022`, `2120–2122` đang dùng cú pháp `$...$` (`${\theta }_{0}$`, `$\geq$`, `$P({L}_{t})$`, `$<5s$`, `$Score\_Interval=...$`). Google Docs không tự render KaTeX nên sẽ hiện nguyên dấu `$` và ký tự `{}` rất xấu.
   - Toàn bài còn nhiều dấu `\` dư (`https\://`, `v\_eval\_`, `1\.`, `\<=`, `\>`) từ file export Markdown.
6. **Đánh số Figure (toàn bài):** Chưa khớp liên tục ở Ch. III (`Figure 08 → 10`) và đầu Ch. IV (`Figure 09, 10, 11, 14 → 18`) và `3.8` (`59–60` đụng `61–87` của Ch. VI). Xem bảng chuẩn `Figure 01 → Figure 87` tại [Figure_Numbering_Plan.md](./Figure_Numbering_Plan.md).

---

## 4. Đoạn chữ gợi ý sửa nhanh (Sạch, chuẩn văn phong SE, không `$` LaTeX)

### A. Ch. I (`579`) — Bỏ `Content Creator`
> * **Teacher / Academic Director:** Curates curriculum topics, authors or reviews exam questions with step-by-step solutions, and monitors learner progress.

### B. Ch. III (`1565`) — Sửa tên bảng cũ ở `UC24`
> * **parentId / studentId:** Type UUID, required; an active verified relationship must exist in `ParentStudentRelations` (`v_eval_identity`).

### C. Ch. IV (`2070–2072`) — Bổ sung bảng cho `1.2.3 Mobile Application Package Diagram`
> **1.2.3 Mobile Application Package Diagram**
>
> `V-Eval-Mobile_App` (React Native / Expo) provides a read-only companion interface for Students (`SCR-39`) and Parents (`SCR-40`) to track readiness scores, roadmap progress, offline schedules/attendance, score forecasts, and early-warning alerts.
>
> *Figure 16. Mobile Application Package Diagram*
>
> | No | Package | Description |
> | :-: | :--- | :--- |
> | 01 | Navigation | Configures tab and stack navigation flows for read-only Student and Parent workspaces. |
> | 02 | Screens | Implements read-only views for readiness summary, roadmap progress, timetable/attendance, score forecasts, and early-warning alerts. |
> | 03 | Components | Reusable mobile UI widgets, progress cards, alert badges, and summary charts. |
> | 04 | Services | API client modules calling the YARP API Gateway over HTTPS to fetch read-only learning and guardian data. |
> | 05 | Store / Context | Manages authenticated JWT session state, token refresh, and active child context for linked parents. |
> | 06 | ENV | Stores mobile environment configuration and API Gateway base URLs. |

### D. Ch. IV (`2212–2226`) — Sửa tiêu đề `3.1.7` & `3.1.8`
> #### **3.1.7 Pay Course Tuition via PayOS VietQR – Class Diagram**
> Figure 25 specifies the static class architecture for campus tuition payment processing in `V-Eval-Practice_Service`, illustrating the interactions among `PaymentsController`, `CreatePaymentLinkCommandHandler`, `ProcessPayOsWebhookCommand`, `IPayOsPaymentService`, and `IPaymentRepository`.
>
> #### **3.1.8 Pay Course Tuition via PayOS VietQR – Sequence Diagram**
> Figure 26 illustrates the end-to-end VietQR checkout sequence, including PayOS payment link generation, cryptographic HMAC-SHA256 IPN webhook signature verification, idempotent transaction validation, and automatic activation of course enrollments and learning roadmaps.

### E. Ch. IV (`2514`) — Sửa tên class thật cho `3.8.1`
> #### **3.8.1 Record Official V-ACT Exam Result – Class Diagram**
> Figure 59 specifies the static class architecture for post-exam outcome tracking in `V-Eval-Practice_Service`, illustrating the interactions among `OutcomesController`, `IOutcomeTrackingService`, `OutcomeTrackingService`, `OutcomeAnalyticsCalculator`, `RealExamResult`, and `CohortOutcomeSummary`.

### F. Ch. IV (`1894–1902`, `1967`, `1975`, `2022`) — Thay công thức `$` bằng Unicode/text sạch cho Google Docs
> * `Score_Interval = [Scale(θ − 1.96 × SEM), Scale(θ + 1.96 × SEM)]`, where `SEM(θ) = 1 / √I(θ)`
> * `Deficit = max(0, TargetScore − PredictedScore)`
> * `ROI_i = ExpectedScoreGain_i / RequiredStudyHours_i`
> * `Tier 2 — UNREALISTIC_GOAL`: `TargetScore − PredictedScore >= 200` points
> * `BR-06`: estimates latent ability (`θ₀`) ...; `BR-14`: updates latent mastery `P(L_t)` ...; `MSG11`: Rapid response detected (`< 5s`).

### G. Ch. V (`2573–2575`, `2611–2612`) — Đồng bộ Tools & Test Cases
> **2.3 Supporting Tools (bổ sung/sửa):**
> * Unit Testing: `xUnit / pytest / Node.js Test Runner (node:test)` | Open Source | Latest
> * Load & Performance Profiling: `k6 / Swagger / Postman` (or remove `k6` if not executed in final report)
>
> **4. Test Cases (sửa cột Reference File Name):**
> * `1 | Unit Test | FA26SE090_Unit_Test.xlsx`
> * `2 | User Acceptance Test | FA26SE090_Test_Report.xlsx`

### H. Ch. II (`950`), Ch. IV (`2083`), Ch. VI (`2640, 2660, 2676`) — Đồng bộ mô hình 4 DB riêng & sửa link GitHub
> * **Ch. II (`950`):** `4 isolated PostgreSQL 16 (Supabase) databases following the Database-per-Service pattern (Identity DB: v_eval_identity; Content DB: v_eval_content; Practice DB: v_eval_practice, v_eval_enrollment, v_eval_outcome; AI DB: v_eval_ai with pgvector)`
> * **Ch. IV (`2083`, đầu Table Descriptions):** `V-Eval adopts a Database-per-Service architecture with 4 separate PostgreSQL 16 databases across Identity, Content, Practice (covering practice, enrollment, and outcome schemas), and AI (pgvector). Cross-service references (e.g., student_id, course_id, question_id) are logical UUID references synchronized via gRPC/REST without cross-database foreign keys.`
> * **Ch. VI (`2660`):** `4 isolated PostgreSQL 16 (Supabase) databases with pgvector, .NET IMemoryCache`
> * **Ch. VI (`2676`):**
>   2. Clone `System-Repo` from GitHub (`https://github.com/Capstone-OG/System-Repo`) and initialize the 4 service databases (Identity, Content, Practice, and AI with `pgvector`) using EF Core migrations / `docs/SQL/SQL.sql` schema definitions.


---

## 5. Hướng Dẫn Vẽ Tay 2 Screen Flow Mobile App (Chương III – `Figure 09` & `Figure 11`)

### 5.1 `Figure 09` (`3.1.1.5`) — Student Companion Mobile Screen Flow (`SCR-39`)
1. **Bố cục**: Vẽ luồng từ trái sang phải (hoặc trên xuống dưới) gồm: `Login Screen` → `Bottom Tab Navigator (4 Tabs Read-Only)` → 4 màn hình nhánh.
2. **Các màn hình cần vẽ**:
   - **Màn hình vào:** `Login Screen` (đăng nhập tài khoản Student).
   - **Tab 1 — `Overview / Readiness`:** Chỉ số sẵn sàng, điểm dự báo (95% SEM), chuỗi học (streak).
   - **Tab 2 — `Roadmap Progress`:** Tiến độ các chặng DAG & phần trăm hoàn thành *(ghi chú Read-Only — học P-L-A-R tương tác trên Web)*.
   - **Tab 3 — `Timetable & Attendance`:** Lịch học offline tại cơ sở & trạng thái điểm danh.
   - **Tab 4 — `Alerts & Profile`:** Thông báo cảnh báo sớm & hiển thị **Mã liên kết Phụ huynh 6 ký tự** (`Pairing Code`).
3. **Lưu ý khi vẽ tay**: Ghi rõ nhãn `(Read-Only)` trên tiêu đề và **không** vẽ màn hình thi thử 120 câu, làm bài P-L-A-R hay chat Gia sư AI (thuộc Web App theo `LI-07`).

### 5.2 `Figure 11` (`3.1.1.6`) — Parent Companion Mobile Screen Flow (`SCR-40`)
1. **Bố cục**: `Login Screen` → `Child Switcher` (chọn hồ sơ con đã liên kết) → `Bottom Tab Navigator (4 Tabs Read-Only)` → 4 màn hình nhánh.
2. **Các màn hình cần vẽ**:
   - **Màn hình vào:** `Login Screen` → `Child Switcher` (chọn con đang theo dõi).
   - **Tab 1 — `Child Readiness`:** Mức độ sẵn sàng & tổng giờ học trong tuần của con.
   - **Tab 2 — `Scores & Roadmap`:** Điểm đầu vào / thi thử gần nhất, dự báo 95% SEM & tiến độ lộ trình.
   - **Tab 3 — `Schedule & Attendance`:** Lịch học & chuyên cần của con tại cơ sở.
   - **Tab 4 — `Early Warnings`:** Danh sách cảnh báo sớm (Tier 1–3) & thông tin liên hệ Giáo viên phụ trách.
3. **Lưu ý khi vẽ tay**: Không vẽ màn hình thanh toán PayOS VietQR hay nhập mã ghép nối (thao tác ghi/thanh toán thực hiện trên Web Portal).

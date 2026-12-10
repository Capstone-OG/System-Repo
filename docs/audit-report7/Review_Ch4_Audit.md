# BÁO CÁO RÀ SOÁT CHƯƠNG IV (SOFTWARE DESIGN DESCRIPTION) — DỰ ÁN V-EVAL

> **Dự án:** AI-powered Personalized Learning Path Platform for Competency Assessment Exam Preparation (**V-Eval**)  
> **Mã đề tài / Nhóm:** `FA26SE090` / `GFA26SE44`  
> **Tài liệu đối chiếu:** [Report7_Final Project Report.md](./Report7_Final%20Project%20Report.md) (Chương IV: dòng `1672–2107`, đối chiếu Chương I–III: dòng `166–1670`), thư mục `docs/diagrams/3. Detailed Design/` và 5 ảnh sơ đồ kèm theo.

---

## 1. ĐỒNG BỘ KIẾN TRÚC, THUẬT NGỮ & CÔNG NGHỆ (CH. IV VS CH. I – II)

### 1.1 Điểm đã đồng bộ tốt
- **Stack cốt lõi:** `.NET 9`, `YARP API Gateway`, `Python FastAPI` (`RagService`), `HTTP/2 gRPC`, `PostgreSQL pgvector` (HNSW), `ReactJS` (`WebClient`), `Clean Architecture` + `CQRS` (`MediatR`).
- **Thuật toán & ngưỡng kỹ thuật:**
  - `2PL IRT` (`30` câu chẩn đoán, `theta_0`, Newton-Raphson MLE), `BKT` làm chủ `P(L_t) >= 0.85` (`3.4`, dòng 1918 & 1946).
  - `ZPD` xác suất thành công `0.60 <= P(theta) <= 0.75` (`3.4`, dòng 1918 & 1930).
  - `GraphRAG` lọc `Cosine Similarity >= 0.75` (`3.5`, dòng 1970; `< 0.75` đẩy sang `NovelPatternProposals` ở bảng `30`).
  - `Tarjan's SCC` chống chu trình DAG + `Kahn's Topological Sort` (`3.2`, `3.3`).
  - `95% SEM` + `Greedy Knapsack` (`3.6.5–3.6.6`), `IMemoryCache` cho heatmap (`3.7`, dòng 2058 & 2086), cảnh báo sớm 3 tầng (`3.7.5–3.7.6`).

### 1.2 Điểm lệch pha cần chỉnh
| Hạng mục | Vị trí trong Ch. IV | Lệch với Ch. I–II | Cách chỉnh |
| :--- | :--- | :--- | :--- |
| **1. Còn sót `Redis` trong Package Table** | `1.2.1` (Bảng Package, dòng 1691: *"clients for Redis, SMTP..."*) | Ch. II (`6.3 Tools`, `WBS 7.5`) và chính Ch. IV (`3.7`, dòng 2058) dùng **`.NET IMemoryCache`** + **PostgreSQL**, không dùng Redis. | Đổi `"Redis"` → `".NET IMemoryCache"` tại dòng 1691. |
| **2. Thiếu 2/6 Schema PostgreSQL** | `2. Database Design` — `Table Descriptions` (dòng 1729–1764) | Ch. II `6.3` (dòng 583) định nghĩa **6 schema**: `v_eval_identity`, `v_eval_content`, `v_eval_practice`, `v_eval_enrollment`, `v_eval_outcome`, `v_eval_ai`. Ch. IV chỉ liệt kê **4 schema** (thiếu hẳn `v_eval_enrollment` và `v_eval_outcome`). | Bổ sung các bảng thuộc `v_eval_enrollment` (`AcademicTerms`, `Courses`, `CourseRegistrations`, `Payments`) và `v_eval_outcome` (`RealExamResults`, `CohortOutcomeSummaries`). |
| **3. Sai tên 4 bước `P-L-A-R`** | `2. Table Descriptions` — Bảng `17. LearningStages` (dòng 1747) | Ch. I–III thống nhất `P-L-A-R` = **Preview – Learn – Apply – Reflect**, nhưng bảng `17` lại ghi **`PROBE, LEARN, APPLY, REINFORCE`**. | Đổi thành `PREVIEW, LEARN, APPLY, REFLECT`. |
| **4. Lẫn thuật toán `Leitner box`** | `2. Table Descriptions` — Bảng `20. MistakeNotebooks` (dòng 1750) | Ch. I–III chỉ dùng **SuperMemo-2 (`SM-2`)**, không triển khai Leitner box. | Xóa `/ Leitner box`, chỉ giữ `SM-2 spaced-repetition algorithm`. |
| **5. Sót vai trò cũ `Content Creators` & `Mentor`** | `3.2` (dòng 1834: `Content Creators`) & tên file `Mentor Review...png` trong `3. Detailed Design/` | Ch. I–III chuẩn hóa chỉ có `Academic Director` (soạn/duyệt nội dung) và `Teacher` (không còn `Mentor`). | Đổi `Content Creators` → `Academic Directors` trong `3.2`; đổi tên file `Mentor Review...` → `Teacher Review...` cho đồng bộ. |
| **6. Đặt sai schema cho `ScorePredictions`** | `2. Table Descriptions` — Bảng `34. ScorePredictions` (dòng 1764) | Đang ghi `v_eval_ai`, trong khi dự báo điểm (`ScorePredictions`) thuộc luồng `V-Eval-Practice_Service` (`v_eval_practice`). | Kiểm tra lại Physical ERD thực tế để thống nhất schema (`v_eval_practice` hoặc `v_eval_ai`). |

---

## 2. ĐỒNG BỘ NGHIỆP VỤ, MÀN HÌNH, ACTOR & BUSINESS RULES (CH. IV VS CH. III)

| Nội dung trong Ch. III | Đối chiếu tại Ch. IV | Trạng thái & Gợi ý xử lý |
| :--- | :--- | :--- |
| **PayOS VietQR + HMAC-SHA256 IPN** (`FE-13`, `FE-16`, `UC23`, `BR-26`) | Mục `3.1.7–3.1.8` vẫn dùng tên chung chung *"Pay for Study Package"*, bảng `StudyPackages` (`07`) thay vì `Courses` / `CourseRegistrations` & `PayOS`. | Cập nhật mô tả `3.1.7–3.1.8` nhắc rõ `PayOS VietQR` + `HMAC-SHA256 IPN`, đồng bộ tên bảng với `v_eval_enrollment`. |
| **Post-Exam Outcome (`UC49`, `FE-04`, `FE-22`, `FE-24`)** | Hoàn toàn **chưa có** trong `Table Descriptions` (`v_eval_outcome`) và chưa có mục `3.8` trong `Detailed Design` *(dù ảnh Conceptual ERD mới đã có `RealExamResult`)*. | Bổ sung `RealExamResults`, `CohortOutcomeSummaries` vào `2. Database Design` và thêm `3.8 Post-Exam Outcome Tracking` (hoặc ghép vào `3.6`). |
| **Terms, Courses, Schedules (`409 Conflict`) & Attendance** (`UC28`, `UC34`, `UC36`, `BR-16`) | Chưa có bảng `AcademicTerms`, `Courses`, `ClassSchedules`, `ClassSessions`, `SessionAttendances` trong `Table Descriptions` và chưa có Class/Sequence Diagram. | Bổ sung các bảng vận hành lớp/lịch vào `v_eval_enrollment` / `v_eval_practice`. |
| **Micro-Group `3–5 HS` (`UC27`, `BR-17`) & Roadmap 3-tier Approval (`BR-08`)** | `3.7.1–3.7.2` chỉ nói `ConstrainedKMeansClusterer` xếp lớp; chưa có thiết kế chi tiết cho phân nhóm vi mô `3–5 HS` và luồng duyệt 3 cấp. | Bổ sung mô tả ngắn hoặc thêm sơ đồ cho luồng phê duyệt lộ trình 3 cấp và xếp nhóm vi mô `3–5 HS`. |
| **Proctoring Audit Verdict (`3.5.5`, `UC30`, `BR-21`)** | Ch. III ghi `(APPROVE or INVALIDATE)`; Ch. IV `3.6.4` (dòng 2034) ghi `(APPROVED or DISQUALIFIED)`. | Thống nhất dùng cùng 1 cặp enum (khuyến nghị `APPROVED` / `INVALIDATED` hoặc `DISQUALIFIED` ở cả hai chương). |
| **Companion Mobile (`SCR-39`, `SCR-40`, `LI-07`)** | Mục `1.2.3 Mobile Application Package Diagram` (dòng 1713) **bỏ trống hoàn toàn**. | Bổ sung Package Diagram + bảng mô tả cho `V-Eval-Mobile_App` (nhấn mạnh scope read-only). |

---

## 3. KIỂM TRA TÍNH NHẤT QUÁN NỘI BỘ TRONG CHƯƠNG IV & 5 ẢNH KÈM THEO

### 3.1 Kiểm tra 5 ảnh sơ đồ bạn vừa gửi
1. **Ảnh 1 — Web API Package Diagram (`FA26SE090.VEval.Backend`, `Figure 10`):**
   - Thể hiện rõ Clean Architecture 4 tầng (`APIs`, `Application`, `Infrastructure`, `Domain`) + `FA26SE090.VEval.RagService (FastAPI)`.
   - Khớp với bảng `1.2.1`, ngoại trừ bảng `1.2.1` còn nhắc `Redis` trong khi ảnh không có.
2. **Ảnh 2 — Web Application Package Diagram (`FA26SE090.VEval.WebClient`, `Figure 11`):**
   - Gồm `UI` (`Layouts`, `Pages`, `Components`) + `Service` (`Routes`, `Hooks`, `Features / Services`, `Store / Context`) + `ENV` — **khớp 100%** với 8 dòng của bảng `1.2.2`.
3. **Ảnh 3 & Ảnh 4 — Physical / Logical ERD (`media_1796108764869` & `media_1796108768956`):**
   - Có tới 2 ảnh ERD chi tiết dạng bảng vật lý nhưng trong file Markdown mới có `![][image14]` (Logical ERD, **thiếu caption Figure**) và `![][image15]` (`Figure 14. Physical ERD`).
   - Ảnh dàn quá rộng theo chiều ngang nên khi xuất PNG chữ cột rất nhỏ/mờ — nên nhóm gọn theo cụm schema hoặc tách độ phân giải cao hơn để đọc rõ tên cột khi in báo cáo.
4. **Ảnh 5 — Conceptual ERD (`media_1796108773472`):**
   - Sơ đồ rõ nét, đã có `Aspiration`, `RealExamResult`, `ReadinessAssessment`, `Registration`, `Payment`, `MicroGroup`, `DailyActivity`.
   - **Lệch tên thực thể với `Table Descriptions` (34 bảng):** Ảnh dùng `User`, `Skill`, `Exam`, `Registration`, `MicroGroup`, `Aspiration`; trong khi bảng `Table Descriptions` dùng `Users`, `CompetencyNodes`, `MockExams`, `StudyPackages`, `PaymentTransactions`, `Classes` (và thiếu `RealExamResults`, `Courses`, `MicroGroups`). Cần thống nhất tên gọi hoặc chú thích ánh xạ rõ ràng giữa Conceptual ERD (Ch. III) và Physical Tables (Ch. IV).

### 3.2 Thiếu ảnh ngay trong mục `3. Detailed Design` (dù có mô tả & caption)
Đối chiếu [Report7_Final Project Report.md](./Report7_Final%20Project%20Report.md) với thư mục `docs/diagrams/3. Detailed Design/`:
- **5 hình có caption trong bài nhưng THIẾU hoàn toàn thẻ ảnh `![][image...]` và KHÔNG có file trong `3. Detailed Design/`:**
  1. `Figure 23. Link Parent and Student Account – Sequence Diagram` (dòng 1818)
  2. `Figure 24. Pay for Study Package – Class Diagram` (dòng 1824)
  3. `Figure 25. Pay for Study Package – Sequence Diagram` (dòng 1830)
  4. `Figure 30. Review & Publish Question – Class Diagram` (dòng 1872)
  5. `Figure 31. Review & Publish Question – Sequence Diagram` (dòng 1878)
- *(Ghi chú: 30 hình còn lại `Figure 18–22`, `26–29`, `32–57` đều đã có thẻ ảnh `![][image16..50]` và có file tương ứng trong `docs/diagrams/3. Detailed Design/`.)*

---

## 4. KIỂM TRA ĐÁNH SỐ FIGURE XUYÊN SUỐT CHƯƠNG I → IV

Hiện tại việc đánh số Figure đang bị **TRÙNG SỐ** giữa Chương III và Chương IV và **NHẢY CÓC** nhiều số:
- **Chương II–III chuẩn:** `Figure 01` (Agile Scrum) → `Figure 02` (Context) → `Figure 03` (Use Case) → `Figure 04–10` (7 Screen Flows) → `Figure 11` (Conceptual ERD).
- **Chương IV hiện tại (BỊ LỖI):**
  - `Figure 09. System Architecture` *(trùng `Figure 09` ở Ch. III)*
  - `Figure 10. Web API Package Diagram` *(trùng `Figure 10` ở Ch. III)*
  - `Figure 11. Web Application Package Diagram` *(trùng `Figure 11` ở Ch. III)*
  - `1.2.3 Mobile Application Package Diagram` *(thiếu cả ảnh lẫn số Figure)*
  - `Logical ERD` *(có `![][image14]` nhưng thiếu caption số Figure)*
  - `Figure 14. Physical ERD` *(nhảy từ 11 lên 14)*
  - `Figure 18` → `Figure 57` *(nhảy từ 14 lên 18, mất `15, 16, 17`)*

### Bảng đánh số Figure chuẩn đề xuất cho Chương IV (nối tiếp sau `Figure 11` của Ch. III)
| Mục | Tên Diagram | Số Figure cũ (Lỗi) | Số Figure chuẩn mới |
| :--- | :--- | :---: | :---: |
| `1.1` | System Architecture | `Figure 09` *(Trùng)* | **Figure 12** |
| `1.2.1` | Web API Package Diagram | `Figure 10` *(Trùng)* | **Figure 13** |
| `1.2.2` | Web Application Package Diagram | `Figure 11` *(Trùng)* | **Figure 14** |
| `1.2.3` | Mobile Application Package Diagram | *(Chưa có)* | **Figure 15** |
| `2.` | Logical ERD | *(Không số)* | **Figure 16** |
| `2.` | Physical ERD | `Figure 14` *(Nhảy số)* | **Figure 17** |
| `3.1–3.7` | Detailed Design (40 sơ đồ Class & Sequence) | `Figure 18` → `Figure 57` | **Giữ nguyên `Figure 18` → `Figure 57`** *(vừa khít không trùng, không nhảy số!)* |
| `VI.3` | User Manual (nối tiếp sau Ch. IV) | `Figure 58` → `Figure 84` | **Giữ nguyên `Figure 58` → `Figure 84`** |

> **Điểm cực đẹp của cách đánh số này:** Chỉ cần sửa 6 số đầu Chương IV (`12` → `17`) là **toàn bộ `Figure 18` → `Figure 84` phía sau khớp liên tục 100%**, không phải sửa lại 67 cái số bên dưới!

---

## 5. DANH SÁCH VIỆC CẦN SỬA THEO MỨC ĐỘ ƯU TIÊN (ACTIONABLE FIX LIST)

### Mức độ Critical (Bắt buộc sửa trước khi nộp)
1. **Chèn đủ 6 ảnh còn thiếu trong Chương IV:**
   - Bổ sung sơ đồ + bảng mô tả cho `1.2.3 Mobile Application Package Diagram` (`Figure 15`).
   - Bổ sung 5 ảnh thiếu trong `3. Detailed Design`: `Figure 23` (Link Parent-Student Sequence), `Figure 24–25` (PayOS Checkout Class/Sequence), `Figure 30–31` (Review & Publish Question Class/Sequence).
2. **Đánh lại số Figure đầu Chương IV thành `Figure 12` → `Figure 17`** (theo bảng mục `4` ở trên) để chấm dứt hoàn toàn việc trùng `Figure 09–11` với Chương III và nhảy cóc lên `18`.
3. **Đồng bộ `2. Database Design` (`Table Descriptions` + `Physical ERD`) đủ 6 schema:**
   - Bổ sung bảng của `v_eval_enrollment` (`AcademicTerms`, `Courses`, `CourseRegistrations`, `Payments`) và `v_eval_outcome` (`RealExamResults`, `CohortOutcomeSummaries`), đồng thời sửa lại schema cho đúng thực tế (`StudyPackages` / `PaymentTransactions` không để sai ở `v_eval_identity` nếu thực tế dùng `Courses` & `Payments` ở `v_eval_enrollment`).

### Mức độ Major (Nên sửa để khớp Ch. I–III và code thật)
4. **Xóa `Redis` khỏi bảng `1.2.1`** (dòng 1691) → đổi thành `.NET IMemoryCache`.
5. **Sửa tên 4 bước P-L-A-R** ở bảng `17. LearningStages` (dòng 1747): `PROBE, LEARN, APPLY, REINFORCE` → `PREVIEW, LEARN, APPLY, REFLECT`.
6. **Cập nhật `3.1.7–3.1.8` (`Figure 24–25`)** sang đúng ngữ cảnh **`PayOS VietQR` + `HMAC-SHA256 IPN`** thay cho *"Pay for Study Package"* chung chung.
7. **Thống nhất enum verdict `3.6.4`** (`APPROVED / INVALIDATED` hoặc `APPROVED / DISQUALIFIED`) khớp với Ch. III `3.5.5`.
8. **Bổ sung mô tả/mục `3.8 Post-Exam Outcome Tracking`** (hoặc gộp rõ vào `3.6`) để Ch. IV có thiết kế cho `UC49`.

### Mức độ Minor (Chỉnh sửa làm sạch văn bản & tên file)
9. **Xóa `/ Leitner box`** tại bảng `20. MistakeNotebooks` (dòng 1750).
10. **Đổi `Content Creators`** → `Academic Directors` (dòng 1834) và đổi tên 2 file `Mentor Review Flagged Exam Submission...png` trong `docs/diagrams/3. Detailed Design/` thành `Teacher Review...png`.
11. **Kiểm tra độ phân giải ảnh ERD (`Figure 16`, `Figure 17`):** Chia cụm gọn hơn nếu xuất ra Word/PDF chữ bị quá nhỏ không đọc được tên cột.

---

## 6. ĐỐI CHIẾU BỔ SUNG SAU KHI PULL CODE MỚI (`SQL.sql` & CÁC REPO DỊCH VỤ)

Khi đối chiếu trực tiếp với `docs/SQL/SQL.sql` và các commit mới nhất vừa pull về ở 7 repository:

### 6.1 Lệch tên bảng giữa `Table Descriptions` (Ch. IV) và `SQL.sql` thực tế
`Table Descriptions` hiện dùng bộ tên bảng cũ (nhiều bảng không tồn tại trong `SQL.sql`):
- **Schema `v_eval_content`:**
  - Ch. IV đang ghi `CompetencyNodes`, `CompetencyEdges`, `LearningMaterials` → Thực tế `SQL.sql` là **`CompetencyDomains`**, **`Skills`**, **`SkillPrerequisites`**, **`Materials`**, và còn thiếu **`Passages`**, **`ExamQuestions`** *(commit `546455c` / `86f99a6` vừa sửa Mock Exam 120 câu tải kèm `Passages`)*.
- **Schema `v_eval_enrollment` (thiếu 100% trong Ch. IV):**
  - Thực tế `SQL.sql` có 6 bảng: **`AcademicTerms`**, **`Courses`**, **`ReadinessStandards`**, **`CourseRegistrations`**, **`Payments`**, **`PaymentTransactions`** (hiện `StudyPackages` & `PaymentTransactions` đang bị ghi nhầm vào `v_eval_identity`).
- **Schema `v_eval_practice`:**
  - Ch. IV đang ghi `DiagnosticSubmissions`, `PersonalRoadmaps`, `LearningStages`, `StudentCompetencies`, `PracticeAttempts`, `ExamAnswerDetails` → Thực tế `SQL.sql` là **`LearningProfiles`**, **`LearningRoadmaps`**, **`StageProgress`**, **`AdaptiveQuizAttempts`**, **`SubmissionAnswers`**, đồng thời thiếu hẳn các bảng vận hành cốt lõi: **`ClassSchedules`**, **`ClassSessions`**, **`SessionAttendances`**, **`ClassGroups`**, **`ClassGroupMembers`**, **`ProctoringSnapshots`**, **`ReadinessAssessments`**.
- **Schema `v_eval_outcome` (thiếu 100% trong Ch. IV):**
  - Thực tế `SQL.sql` + `PracticeDbContext` có **`RealExamResults`**, **`CohortOutcomeSummaries`** (và các bảng tham chiếu nguyện vọng `Universities`, `AdmissionPrograms`, `AdmissionBenchmarks`, `StudentAspirations`).

### 6.2 Xác nhận các điểm đã khớp với commit mới pull về
- **`V-Eval-Ai_Engine` (`9ceaaca`):** Đã triển khai `768-dim Gemini embedding & pgvector HNSW retrieval` → khớp với mô tả `3.5` và `6.3`.
- **`V-Eval-Practice_Service` (`546455c`, `86f99a6`):** Đề thi thử 120 câu chạy dữ liệu thật kèm `Passages` → khớp `3.6`.
- **`V-Eval-Web_Client` (`1a0b72a`, `4a0b72a`):** Đã bỏ hardcoded fallback ở P-L-A-R và hoàn thiện UI học phí 2 đợt PayOS → khớp `3.1.7–3.1.8` & `3.4`.
- **`V-Eval-Mobile_App`:** Chưa có thư mục local trong `All Services/`, khi vẽ `Figure 15` (`1.2.3`) dùng cấu trúc React Native chuẩn (`Navigation`, `Screens`, `Components`, `Services`, `Store/Auth`, `ENV`) khớp phạm vi read-only (`SCR-39`, `SCR-40`).


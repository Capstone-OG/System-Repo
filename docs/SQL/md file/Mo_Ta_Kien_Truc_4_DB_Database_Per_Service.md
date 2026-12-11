# ĐẶC TẢ KIẾN TRÚC & NGHIỆP VỤ 4 DATABASE VẬT LÝ (DATABASE-PER-SERVICE) — HỆ THỐNG V-EVAL

> Tài liệu mô tả chi tiết kiến trúc tách **4 Database PostgreSQL/Supabase độc lập**, ranh giới dữ liệu (Bounded Context), **từng luồng nghiệp vụ cụ thể** và danh mục đầy đủ **60 bảng / 75 chỉ mục** (đã đối soát khớp 100% 1:1 với 4 Database thực tế trên Supabase).

---

## 1. Tổng Quan Kiến Trúc 4 Database Độc Lập

| STT | Database | Dịch vụ sở hữu (Owner Service) | Schemas | Số bảng | Số Index | Extensions | File SQL chạy độc lập |
| :-: | :--- | :--- | :--- | :-: | :-: | :--- | :--- |
| **1** | **Identity DB** | `V-Eval-Identity_Service` | `v_eval_identity` | **13** | 7 | `pgcrypto` | [db_1_identity.sql](./db_1_identity.sql) |
| **2** | **Content DB** | `V-Eval-Content_Service` | `v_eval_content` | **9** | 10 | `pgcrypto` | [db_2_content.sql](./db_2_content.sql) |
| **3** | **Practice DB** | `V-Eval-Practice_Service` | `v_eval_enrollment`, `v_eval_practice`, `v_eval_outcome` | **31** | 54 | `pgcrypto` | [db_3_practice.sql](./db_3_practice.sql) |
| **4** | **AI Engine DB** | `V-Eval-Ai_Engine` & `rag-service` | `v_eval_ai` | **7** | 4 | `pgcrypto`, `vector` (`pgvector`) | [db_4_ai.sql](./db_4_ai.sql) |
| — | **Tổng hợp (Master)** | Toàn hệ thống V-Eval | **6 Schemas** | **60** | **75** | `pgcrypto`, `vector` | [SQL.sql](./SQL.sql) |

### Nguyên tắc thiết kế & Toàn vẹn dữ liệu
1. **Không có khóa ngoại vật lý (`FOREIGN KEY`) chéo giữa 4 Database**:
   - **Khóa ngoại vật lý (Physical FK)**: Chỉ thiết lập giữa các bảng nằm trong **cùng một schema / cùng một DB** để đảm bảo khả năng triển khai, sao lưu và mở rộng độc lập.
   - **Khóa ngoại logic (Logical FK\*)**: Mọi liên kết chéo DB (như `student_id`, `teacher_id`, `campus_id`, `skill_id`, `question_id`, `exam_id`) được xác thực qua tầng ứng dụng, API nội bộ (HTTP/gRPC) hoặc kết nối đọc liên kết (Federated Read-Only).
2. **Tối ưu tài nguyên vector**: Chỉ riêng **DB 4 (AI Engine DB)** kích hoạt extension `pgvector` cho tìm kiếm ngữ nghĩa (`vector(768)` và `vector(3072)`), giúp 3 DB giao dịch nghiệp vụ còn lại nhẹ, ổn định và tối ưu chi phí vận hành.

### Sơ đồ Kiến trúc Kết nối Dịch vụ ↔ 4 Database

```mermaid
flowchart LR
    GW["V-Eval-Gateway (YARP Reverse Proxy)"]

    ID_SVC["V-Eval-Identity_Service (.NET 9)"]
    CT_SVC["V-Eval-Content_Service (.NET 9)"]
    PR_SVC["V-Eval-Practice_Service (.NET 9)"]
    AI_SVC["V-Eval-Ai_Engine (.NET 9) & rag-service (Python)"]

    DB1[("DB 1: Identity DB\nv_eval_identity (13 bảng)")]
    DB2[("DB 2: Content DB\nv_eval_content (9 bảng)")]
    DB3[("DB 3: Practice DB\nenrollment + practice + outcome (31 bảng)")]
    DB4[("DB 4: AI Engine DB\nv_eval_ai + pgvector (7 bảng)")]

    GW --> ID_SVC
    GW --> CT_SVC
    GW --> PR_SVC
    GW --> AI_SVC

    ID_SVC -->|"Read / Write"| DB1
    CT_SVC -->|"Read / Write"| DB2
    PR_SVC -->|"Read / Write"| DB3
    AI_SVC -->|"Read / Write"| DB4

    PR_SVC -.->|"HTTP / gRPC (Logical FK*)"| ID_SVC
    PR_SVC -.->|"HTTP / gRPC (Logical FK*)"| CT_SVC
    AI_SVC -.->|"Federated Read-Only (CONTENT_DATABASE_URL)"| DB2
```

---

## 2. Đặc Tả Nghiệp Vụ Chi Tiết Từng Database

---

### DB 1 — Identity Database (`v_eval_identity` — 13 bảng)
- **File SQL**: [db_1_identity.sql](./db_1_identity.sql)
- **Dịch vụ sở hữu**: `V-Eval-Identity_Service`
- **Sứ mệnh nghiệp vụ**: Là nguồn chân lý duy nhất (Single Source of Truth) về **con người, cơ sở đào tạo và quyền truy cập** cho toàn bộ nền tảng V-Eval.

#### Các luồng nghiệp vụ cốt lõi trong DB 1
1. **Quản trị Đa Cơ Sở (Multi-Campus) & Cấp phát tài khoản 6 vai trò**:
   - Quản trị viên hệ thống (`Administrators`) hoặc Giám đốc Học thuật (`AcademicDirectors`) khởi tạo danh sách cơ sở offline trong `Campuses`.
   - Mọi người dùng đăng nhập tập trung qua 1 tài khoản duy nhất trong `Users` (email duy nhất + mật khẩu băm + trạng thái kích hoạt `is_active`) và được gán vai trò qua `Roles` + `UserRoles`.
   - Tùy theo vai trò, hồ sơ nghiệp vụ chi tiết được tách thành quan hệ 1–1 vào bảng chuyên biệt: `Students` (lưu mục tiêu điểm thi ĐGNL `target_score`, ngày thi dự kiến `target_exam_date`, giờ tự học mỗi ngày `daily_study_hours`), `Parents`, `Teachers` (gắn `campus_id` + chuyên môn), `AcademicManagers` (phạm vi quản lý theo `campus_id`), `AcademicDirectors` và `Administrators`.
2. **Xác thực bảo mật JWT, Refresh Token & OTP Email**:
   - Khi đăng nhập, hệ thống phát hành Access Token ngắn hạn kèm bản ghi trong `RefreshTokens` để gia hạn phiên và cho phép thu hồi token ngay khi đăng xuất hoặc đổi mật khẩu.
   - Các thao tác nhạy cảm (đăng ký tài khoản, quên mật khẩu, xác thực liên kết phụ huynh) sinh mã xác thực có thời hạn trong `OtpVerifications` (đánh chỉ mục theo `(email, type)`).
3. **Liên kết giám hộ Phụ huynh – Học sinh**:
   - Quan hệ N–N trong `ParentStudentRelations` cho phép một phụ huynh theo dõi tiến độ, cảnh báo sớm và đóng học phí cho nhiều con; đồng thời hỗ trợ nhiều người giám hộ (bố/mẹ) cùng theo dõi một học sinh.

#### Danh mục 13 bảng (`v_eval_identity`)

| # | Tên bảng | Nghiệp vụ chi tiết | Quan hệ chính |
| :-: | :--- | :--- | :--- |
| 1 | `Campuses` | Danh mục cơ sở đào tạo offline (mã cơ sở, địa chỉ, điện thoại, trạng thái hoạt động). | Cha của `Students`, `Teachers`, `AcademicManagers`. |
| 2 | `Users` | Tài khoản đăng nhập tập trung (email, mật khẩu băm, họ tên, SĐT, avatar, kích hoạt). | 1–1 với 6 bảng hồ sơ; 1–N với `UserRoles`, `RefreshTokens`. |
| 3 | `Roles` | Danh mục 6 vai trò chuẩn RBAC (`STUDENT`, `PARENT`, `TEACHER`, `ACADEMIC_MANAGER`, `ACADEMIC_DIRECTOR`, `ADMIN`). | N–N với `Users` qua `UserRoles`. |
| 4 | `UserRoles` | Gán vai trò cho từng tài khoản người dùng. | FK → `Users`, `Roles`. |
| 5 | `Students` | Hồ sơ học sinh kèm mục tiêu điểm ĐGNL, ngày thi và định mức tự học mỗi ngày. | FK 1–1 → `Users`; FK → `Campuses`. |
| 6 | `Parents` | Hồ sơ phụ huynh đồng hành & thanh toán học phí. | FK 1–1 → `Users`. |
| 7 | `ParentStudentRelations` | Liên kết giám hộ nhiều–nhiều giữa phụ huynh và học sinh. | FK → `Parents`, `Students`. |
| 8 | `Teachers` | Hồ sơ Giảng viên / Lead Mentor gắn cơ sở và chuyên môn. | FK 1–1 → `Users`; FK → `Campuses`. |
| 9 | `AcademicManagers` | Hồ sơ Quản lý Học thuật tại từng cơ sở. | FK 1–1 → `Users`; FK → `Campuses`. |
| 10 | `AcademicDirectors` | Hồ sơ Giám đốc Học thuật Liên Cơ Sở. | FK 1–1 → `Users`. |
| 11 | `Administrators` | Hồ sơ Quản trị viên Kỹ thuật hệ thống. | FK 1–1 → `Users`. |
| 12 | `OtpVerifications` | Lưu mã OTP email phục vụ đăng ký, đặt lại mật khẩu và liên kết phụ huynh. | Index `(email, type)`. |
| 13 | `RefreshTokens` | Lưu refresh token phục vụ cấp mới JWT và thu hồi phiên đăng nhập. | FK → `Users`. |

---

### DB 2 — Content Database (`v_eval_content` — 9 bảng)
- **File SQL**: [db_2_content.sql](./db_2_content.sql)
- **Dịch vụ sở hữu**: `V-Eval-Content_Service`
- **Sứ mệnh nghiệp vụ**: Quản trị toàn bộ **tri thức học thuật chuẩn hóa** (Khung năng lực GDPT 2018, đồ thị tiên quyết DAG, học liệu SGK, quy trình kiểm duyệt chỉnh sửa SGK và ngân hàng câu hỏi/đề thi chuẩn V-ACT).

#### Các luồng nghiệp vụ cốt lõi trong DB 2
1. **Xây dựng Đồ thị Tri thức DAG 4 tầng**:
   - `CompetencyDomains` định nghĩa 4 miền năng lực ĐGNL (Toán & Tư duy định lượng, Ngôn ngữ, Khoa học Tự nhiên, Khoa học Xã hội).
   - `Skills` tổ chức cây phân cấp (Chương → Bài học → Dạng bài / Kỹ năng vi mô) bằng tự tham chiếu `parent_id`, gắn trọng số `weight`.
   - `SkillPrerequisites` lưu các cạnh có hướng không chu trình (DAG) chỉ rõ kỹ năng gốc cần nắm trước khi học kỹ năng nâng cao — đây là đầu vào trực tiếp để `Practice Service` cắt tỉa lộ trình thích ứng PLAR.
2. **Quy trình Maker–Checker Đề xuất Chỉnh sửa SGK 3 phần (`TextbookRevisionDrafts`)**:
   - **Cách ly bản nháp**: Giáo viên / Giảng viên không được sửa trực tiếp lên tài liệu SGK chính thức. Mọi đề xuất chỉnh sửa cả 3 phần (**1. Lý thuyết & Công thức**, **2. Ví dụ & Phương pháp**, **3. Câu hỏi & Bài tập** dưới dạng `proposed_exercises_json`) đều được lưu thành bản nháp riêng (`status = 'DRAFT'`) kèm ảnh chụp bản gốc (`original_theory`, `original_method`, `original_exercises_json`).
   - **Phê duyệt & Lưu trữ phiên bản**: Khi Giáo viên gửi duyệt (`PENDING_REVIEW`), Giám đốc Học thuật xem đối chiếu song song 3 phần rồi chọn `APPROVED` (tăng `version_number`, chuyển bản đang hiệu lực trước đó sang `ARCHIVED` thay vì xóa, đồng bộ lên `Materials`) hoặc `REJECTED` (bắt buộc nhập `review_notes`).
   - **Khôi phục an toàn (Rollback)**: Giám đốc Học thuật có thể hoàn tác về bất kỳ phiên bản `ARCHIVED` nào hoặc ảnh chụp bản gốc ban đầu mà toàn bộ lịch sử vẫn được bảo toàn.
3. **Quản trị Ngân hàng Câu hỏi & Đề thi chuẩn V-ACT**:
   - `Passages` lưu ngữ liệu đọc hiểu hoặc chùm dữ liệu khoa học dùng chung cho nhóm câu hỏi.
   - `Questions` lưu câu hỏi trắc nghiệm 4 phương án `A`–`D` hỗ trợ KaTeX, phân 4 mức độ khó (`1`–`4`), kèm lời giải và cơ chế gắn cờ kiểm định (`is_flagged`, `flag_reason`, `flagged_at`) khi học sinh/giáo viên phát hiện lỗi đề.
   - `MockExams` + `ExamQuestions` lắp ráp đề khảo sát đầu vào (`DIAGNOSTIC`), đề thi thử 120 câu (`FULL_MOCK`) và bài kiểm tra chuyên đề theo đúng thứ tự `question_order`.

#### Danh mục 9 bảng (`v_eval_content`)

| # | Tên bảng | Nghiệp vụ chi tiết | Quan hệ chính |
| :-: | :--- | :--- | :--- |
| 1 | `CompetencyDomains` | 4 miền năng lực cấp 1 của kỳ thi ĐGNL V-ACT. | 1–N → `Skills`. |
| 2 | `Skills` | Cây kỹ năng phân cấp (Chương → Bài → Dạng bài) kèm trọng số `weight`. | FK → `CompetencyDomains`, tự tham chiếu `Skills`. |
| 3 | `SkillPrerequisites` | Đồ thị tiên quyết DAG giữa các kỹ năng (nền tảng cắt tỉa lộ trình). | FK → `Skills` (2 đầu). |
| 4 | `Materials` | Học liệu chuẩn (lý thuyết, phương pháp, video, tệp) gắn với kỹ năng. | FK → `Skills`. |
| 5 | `TextbookRevisionDrafts` | Bản nháp đề xuất chỉnh sửa SGK 3 phần của Giáo viên & kho lịch sử phiên bản (`DRAFT`, `PENDING_REVIEW`, `APPROVED`, `ARCHIVED`, `REJECTED`). | Logical FK\* → `teacher_id`, `reviewed_by_director_id` (DB 1), `source_id` (DB 4), `skill_id` (DB 2). |
| 6 | `Passages` | Ngữ liệu đọc hiểu / dữ liệu khoa học dùng chung cho nhiều câu hỏi. | 1–N → `Questions`. |
| 7 | `Questions` | Ngân hàng câu hỏi trắc nghiệm 4 lựa chọn chuẩn KaTeX, 4 mức độ khó, hỗ trợ gắn cờ kiểm định. | FK → `Skills`, `Passages`. |
| 8 | `MockExams` | Danh mục bộ đề chuẩn hóa (`DIAGNOSTIC`, `FULL_MOCK`, `TOPICAL_PRACTICE`, `MINI_TEST`). | 1–N → `ExamQuestions`. |
| 9 | `ExamQuestions` | Ma trận câu hỏi thuộc từng đề thi theo thứ tự hiển thị. | FK → `MockExams`, `Questions`. |

---

### DB 3 — Practice, Enrollment & Outcome Database (31 bảng — 3 Schemas)
- **File SQL**: [db_3_practice.sql](./db_3_practice.sql)
- **Dịch vụ sở hữu**: `V-Eval-Practice_Service`
- **Sứ mệnh nghiệp vụ**: Trái tim vận hành đào tạo của V-Eval — kết nối xuyên suốt từ **tuyển sinh & tính học phí PayOS** → **khảo thí & chống gian lận** → **cá nhân hóa lộ trình PLAR / BKT / IRT 2PL / SM-2** → **vận hành lớp offline** → **đánh giá kết quả thi ĐGNL thật**.

#### Các luồng nghiệp vụ cốt lõi trong DB 3
1. **Tuyển sinh, Tính giảm học phí động theo buổi & Thanh toán PayOS (`v_eval_enrollment`)**:
   - Cơ sở mở học kỳ trong `AcademicTerms` và định nghĩa khóa học trong `Courses` kèm chuẩn đầu ra `ReadinessStandards` và cấu hình học phí theo buổi (`total_sessions = 40`, `price_per_session = 300000`, ngưỡng miễn buổi theo năng lực BKT `exempt_mastery_threshold = 0.85`, giới hạn tiến độ nhập học `max_enrollment_progress_pct = 30%`).
   - Khi học sinh đăng ký (`CourseRegistrations`, hỗ trợ học lại qua `attempt_no` và `previous_registration_id`, lưu `target_score`), hệ thống tạo báo giá & hóa đơn trong `Payments`: tính số buổi còn lại (`remaining_sessions`), **trừ số buổi được miễn nhờ đã đạt mastery ≥ 85% (`exempt_sessions`)**, cộng buổi bù (`makeup_sessions`) ra số buổi thực đóng (`payable_sessions`) và lưu chi tiết bảng tính vào `quote_breakdown_json`.
   - Tích hợp cổng **PayOS VietQR** (`order_code`, `checkout_url`, `idempotency_key` chống double-spend) và lưu toàn bộ webhook IPN + chữ ký `HMAC-SHA512` vào `PaymentTransactions` để kiểm toán tài chính.
2. **Khảo sát đầu vào, Thi thử 120 câu & Giám sát liêm chính (`ExamSubmissions`, `SubmissionAnswers`, `ProctoringSnapshots`)**:
   - Lưu toàn bộ bài làm của học sinh (`ExamSubmissions`) và chi tiết từng câu trả lời + thời gian làm từng câu (`SubmissionAnswers`).
   - Trong phòng thi thử 120 câu, hệ thống ghi nhận ảnh webcam định kỳ vào `ProctoringSnapshots`, đếm số lần rời màn hình (`tab_departure_count`) và cho phép Giảng viên thẩm định liêm chính (`integrity_status`, `mentor_verdict`, `mentor_notes`).
3. **Cá nhân hóa Lộ trình PLAR 4 bước & Cập nhật BKT / IRT 2PL**:
   - Từ bài khảo sát đầu vào, hệ thống khởi tạo hồ sơ năng lực BKT theo từng kỹ năng trong `LearningProfiles` và sinh lộ trình cá nhân hóa trong `LearningRoadmaps` (cắt tỉa kỹ năng đã vững dựa trên DAG ở DB 2, chờ giáo viên duyệt khởi động).
   - Mỗi chặng học (`RoadmapNodes`) gắn học liệu + quiz + bài chốt chặng và được theo dõi theo chu trình 4 bước **PLAR** (`StageProgress`: Preview → Learn → Apply → Reflect).
   - Từng lượt trả lời thích ứng ghi chi tiết vào `AdaptiveQuizAttempts` với đầy đủ tham số IRT 2PL (`a`, `b`, `c`) và xác suất thành thạo BKT trước/sau.
4. **Sổ tay lỗi sai SuperMemo-2 (SM-2), Chuyên cần & Cảnh báo sớm 3 cấp**:
   - Câu làm sai tự động chảy vào `MistakeNotebooks`, gắn nhãn nguyên nhân nhận thức (`CARELESS` – tính ẩu/bất cẩn, `MISREAD_QUESTION` – đọc sót đề, `MISSING_CONCEPT` – hổng lý thuyết) và tự tính lịch ôn lặp lại ngắt quãng SM-2 (`next_review_date`).
   - `StudentDailyActivities` ghi nhận chuỗi ngày tự học (Streak); khi học sinh giảm chuyên cần hoặc tụt năng lực, hệ thống phát cảnh báo đa cấp trong `SystemAlerts` để giáo viên/quản lý/phụ huynh can thiệp kịp thời.
5. **Vận hành Lớp offline, Bản đồ nhiệt, Nhóm vi mô & Đề xuất lên lớp**:
   - `Classes` (tối đa 20 học sinh, có phân cụm cohort) sinh lịch học từ `ClassSchedules` sang từng buổi cụ thể `ClassSessions` (hỗ trợ giáo viên dạy thay `teacher_id` và học bù `rescheduled_from_id`), điểm danh qua `SessionAttendances` và ghi danh qua `ClassEnrollments`.
   - Tổng hợp năng lực cả lớp vào `ClassHeatmapSummaries` và chi tiết từng học sinh × kỹ năng vào `ClassSkillHeatmaps` để gom **nhóm vi mô 3–5 học sinh cùng lỗ hổng** (`ClassGroups` + `ClassGroupMembers`).
   - Khi học sinh vượt ngưỡng năng lực BKT (`threshold_score = 0.80`), hệ thống tự động tạo đề xuất chuyển lên lớp cao hơn trong `ClassPromotionRecommendations` để Quản lý cơ sở phê duyệt.
6. **Dự báo điểm 95% SEM, Toa thuốc Knapsack & Đối chứng kết quả thi ĐGNL thật (`v_eval_outcome`)**:
   - `ScorePredictions` lưu khoảng điểm dự báo tin cậy 95% SEM và toa thuốc bù điểm tối ưu (Knapsack); `StudentReadinessMetrics` tổng hợp chỉ số sẵn sàng thi (`exam_readiness_index`).
   - Sau kỳ thi chính thức, điểm thi thật và minh chứng được lưu vào `RealExamResults` để đối chiếu độ chính xác mô hình dự báo và tổng hợp hiệu quả đào tạo toàn cơ sở vào `CohortOutcomeSummaries` (bảo vệ ẩn danh `k-anonymity`).

#### Danh mục 31 bảng của DB 3

##### A. Schema `v_eval_enrollment` (6 bảng)

| # | Tên bảng | Nghiệp vụ chi tiết |
| :-: | :--- | :--- |
| 1 | `AcademicTerms` | Học kỳ / đợt đào tạo theo năm học tại cơ sở (`UPCOMING`, `ACTIVE`, `ONGOING`, `COMPLETED`, `ARCHIVED`). |
| 2 | `Courses` | Khóa học do cơ sở mở kèm cấu hình học phí chuẩn và học phí động theo buổi/miễn giảm BKT. |
| 3 | `ReadinessStandards` | Chuẩn đầu ra của khóa học (điểm dự báo, độ phủ kỹ năng, độ đều đặn tối thiểu). |
| 4 | `CourseRegistrations` | Đăng ký khóa học của học sinh, theo dõi học lại (`attempt_no`) và điểm mục tiêu (`target_score`). |
| 5 | `Payments` | Thanh toán học phí PayOS (VietQR), bảng tính giảm học phí theo buổi (`exempt_sessions`, `payable_sessions`, `quote_breakdown_json`) và chống trùng webhook (`idempotency_key`). |
| 6 | `PaymentTransactions` | Nhật ký kiểm toán giao dịch & Webhook IPN từ PayOS kèm chữ ký `HMAC-SHA512`. |

##### B. Schema `v_eval_practice` (23 bảng)

| # | Tên bảng | Nghiệp vụ chi tiết |
| :-: | :--- | :--- |
| 7 | `Classes` | Lớp học offline (tối đa 20 học sinh), gắn học kỳ, khóa học, giáo viên chủ nhiệm và phân cụm cohort. |
| 8 | `ClassSchedules` | Khung lịch học định kỳ hằng tuần (Thứ, Ca, Giờ, Phòng) làm khuôn mẫu sinh buổi học. |
| 9 | `ClassSessions` | Buổi học cụ thể (ngày, giờ, phòng, giáo viên dạy thay, kỹ năng dạy, liên kết học bù). |
| 10 | `SessionAttendances` | Điểm danh chuyên cần học sinh theo buổi (`PRESENT`, `ABSENT`, `LATE`, `EXCUSED`). |
| 11 | `ExamSubmissions` | Bài làm khảo sát / thi thử / kiểm tra kèm điểm, `theta`, nhận xét AI và dữ liệu liêm chính. |
| 12 | `ClassEnrollments` | Ghi danh học sinh vào lớp, gắn đăng ký khóa học và bài khảo sát đầu vào. |
| 13 | `ClassGroups` | Nhóm học tập vi mô 3–5 học sinh cùng lỗ hổng kiến thức trong một lớp. |
| 14 | `ClassGroupMembers` | Thành viên học sinh thuộc từng nhóm vi mô. |
| 15 | `SubmissionAnswers` | Chi tiết từng câu trả lời và thời gian làm câu trong một bài làm. |
| 16 | `ProctoringSnapshots` | Ảnh webcam chụp định kỳ trong phòng thi thử phục vụ hậu kiểm liêm chính. |
| 17 | `LearningProfiles` | Hồ sơ năng lực BKT: xác suất thành thạo theo từng kỹ năng của học sinh. |
| 18 | `LearningRoadmaps` | Lộ trình học cá nhân hóa sinh từ khảo sát đầu vào, cắt tỉa qua DAG và có quy trình giáo viên duyệt. |
| 19 | `RoadmapNodes` | Từng chặng của lộ trình gắn học liệu, quiz luyện tập và bài chốt chặng. |
| 20 | `StageProgress` | Tiến trình chặng theo chu trình 4 bước Preview – Learn – Apply – Reflect (PLAR). |
| 21 | `AdaptiveQuizAttempts` | Nhật ký từng lượt trả lời thích ứng lưu tham số IRT 2PL (`a`, `b`, `c`) và xác suất BKT trước/sau. |
| 22 | `MistakeNotebooks` | Sổ tay lỗi sai gắn nhãn nguyên nhân nhận thức và lịch ôn lặp lại ngắt quãng SM-2. |
| 23 | `StudentDailyActivities` | Nhật ký thời lượng tự học hằng ngày và chuỗi ngày học liên tiếp (Streak). |
| 24 | `SystemAlerts` | Cảnh báo sớm đa cấp (Cấp 1–3) phục vụ can thiệp học tập và họp 3 bên. |
| 25 | `ClassHeatmapSummaries` | Tổng hợp bản đồ nhiệt năng lực trung bình theo kỹ năng của cả lớp. |
| 26 | `ClassSkillHeatmaps` | Ma trận chi tiết độ nắm vững BKT theo từng học sinh × kỹ năng trong lớp. |
| 27 | `ScorePredictions` | Dự báo khoảng điểm tin cậy 95% SEM và toa thuốc bù điểm Knapsack. |
| 28 | `StudentReadinessMetrics` | Chỉ số sẵn sàng thi ĐGNL, độ phủ kỹ năng, độ đều đặn và chuỗi ngày học. |
| 29 | `ClassPromotionRecommendations` | Đề xuất chuyển lớp / lên lớp tự động khi học sinh vượt ngưỡng năng lực BKT (`0.80`). |

##### C. Schema `v_eval_outcome` (2 bảng)

| # | Tên bảng | Nghiệp vụ chi tiết |
| :-: | :--- | :--- |
| 30 | `RealExamResults` | Điểm thi ĐGNL thật của học sinh kèm minh chứng xác thực, mức tăng điểm và đối chiếu dự báo SEM. |
| 31 | `CohortOutcomeSummaries` | Báo cáo tổng hợp hiệu quả đào tạo theo cơ sở/khóa học/năm học kèm sai số SEM & bảo vệ `k-anonymity`. |

---

### DB 4 — AI Engine & GraphRAG Database (`v_eval_ai` — 7 bảng + `pgvector`)
- **File SQL**: [db_4_ai.sql](./db_4_ai.sql)
- **Dịch vụ sở hữu**: `V-Eval-Ai_Engine` (.NET 9) & `rag-service` (Python FastAPI)
- **Sứ mệnh nghiệp vụ**: Lưu trữ và truy xuất **tri thức ngữ nghĩa vector hóa** phục vụ bóc tách Sách Giáo Khoa GDPT 2018, vận hành **Gia sư AI Socratic 24/7** và phát hiện dạng bài mới từ đề thi thật.

#### Các luồng nghiệp vụ cốt lõi trong DB 4
1. **Nạp Sách Giáo Khoa PDF & Vector hóa tri thức (`KnowledgeSources`, `KnowledgeVectorChunks`)**:
   - Khi Giám đốc Học thuật tải tệp PDF SGK, hệ thống băm `SHA-256` kiểm tra trùng lặp và lưu tiến độ xử lý trang vào `KnowledgeSources`.
   - Vision AI bóc tách từng trang sách thành các đoạn tri thức chuẩn KaTeX gắn nhãn Chương/Bài/Dạng bài và nhúng `vector(768)` vào `KnowledgeVectorChunks` để hỗ trợ tìm kiếm ngữ nghĩa Hybrid Search và hiển thị tại màn hình SGK / Kiến thức nền.
2. **Gia sư AI Socratic (Dẫn dắt tư duy, không giải hộ) & Kiểm duyệt AI**:
   - Kho GraphRAG gồm `archetype_patterns` (`vector(3072)` lưu định lý cốt lõi), `pattern_exemplars` (bài mẫu từng bước) và `pattern_traps` (danh sách bẫy tư duy + câu hỏi gợi mở Socratic).
   - Khi học sinh hỏi bài, `rag-service` kết hợp tìm kiếm vector trên DB 4 và đọc ngữ cảnh đề bài/kỹ năng tiên quyết từ **DB 2** qua `CONTENT_DATABASE_URL`, trả về gợi ý dẫn dắt từng bước thay vì đưa đáp án ngay.
   - Toàn bộ hội thoại được ghi vào `ai_tutor_interaction_logs`; học sinh có thể báo cáo câu trả lời sai để Giảng viên / Giám đốc Học thuật kiểm duyệt và hiệu chỉnh.
3. **Phát hiện Dạng bài mới (`novel_pattern_proposals`)**:
   - Khi AI phân tích đề thi mới và phát hiện dạng bài chưa tồn tại trong đồ thị tri thức hiện tại, đề xuất được ghi vào `novel_pattern_proposals` chờ Giám đốc Học thuật phê duyệt bổ sung vào khung chương trình.

#### Danh mục 7 bảng (`v_eval_ai`)

| # | Tên bảng | Nghiệp vụ chi tiết | Quan hệ chính |
| :-: | :--- | :--- | :--- |
| 1 | `KnowledgeSources` | Quản lý tệp SGK / học liệu PDF đã nạp (SHA-256, số trang, tiến độ OCR, trạng thái vector). | 1–N → `KnowledgeVectorChunks`. |
| 2 | `KnowledgeVectorChunks` | Các đoạn tri thức bóc tách từ SGK kèm metadata Chương/Bài/Dạng bài và `vector(768)`. | FK → `KnowledgeSources`. |
| 3 | `archetype_patterns` | Dạng bài chuẩn hóa GraphRAG kèm định lý cốt lõi và `vector(3072)`. | 1–N → `pattern_exemplars`, `pattern_traps`. |
| 4 | `pattern_exemplars` | Bài toán mẫu chuẩn và các bước giải gắn với dạng bài. | FK → `archetype_patterns`. |
| 5 | `pattern_traps` | Bẫy tư duy thường gặp và câu hỏi gợi mở Socratic tương ứng. | FK → `archetype_patterns`. |
| 6 | `ai_tutor_interaction_logs` | Nhật ký hội thoại Gia sư AI Socratic kèm trạng thái báo cáo & kiểm duyệt. | Logical FK\* → `student_id` (DB 1), `question_id` (DB 2). |
| 7 | `novel_pattern_proposals` | Đề xuất dạng bài mới do AI phát hiện khi bóc tách đề thi chưa khớp kho tri thức. | Logical FK\* → `domain_id` (DB 2). |

---

## 3. Ma Trận Luồng Nghiệp Vụ Xuyên Suốt 4 Database (End-to-End)

Bảng dưới đây giúp đội ngũ tài liệu dễ dàng đối chiếu khi vẽ **Sequence Diagram** hoặc viết chương **Phân tích & Thiết kế Hệ thống**:

| Luồng nghiệp vụ End-to-End | DB 1 (`Identity`) | DB 2 (`Content`) | DB 3 (`Practice / Enrollment / Outcome`) | DB 4 (`AI Engine`) |
| :--- | :--- | :--- | :--- | :--- |
| **1. Đăng ký, Khảo sát đầu vào & Xếp lớp** | Đọc/tạo `Users`, `Students` (`target_score`) | Lấy đề `DIAGNOSTIC` (`MockExams`, `Questions`, `Skills`) | Lưu `ExamSubmissions`, `SubmissionAnswers`, `LearningProfiles`, `LearningRoadmaps`, `ClassEnrollments` | — |
| **2. Tính giảm học phí động & Thanh toán PayOS** | Đọc `Students`, `Parents`, `ParentStudentRelations` | — | Đọc `Courses`, `LearningProfiles` (tính `exempt_sessions`); ghi `CourseRegistrations`, `Payments`, `PaymentTransactions` | — |
| **3. Học theo Lộ trình PLAR & Sổ tay SM-2** | Xác thực `Users` (JWT) | Lấy `Materials`, `Questions`, `SkillPrerequisites` | Cập nhật `StageProgress`, `AdaptiveQuizAttempts`, `LearningProfiles`, `MistakeNotebooks`, `StudentDailyActivities` | — |
| **4. Thi thử 120 câu & Giám sát Webcam** | Xác thực `Students` / `Teachers` | Lấy đề `FULL_MOCK` 120 câu (`MockExams`, `Passages`, `Questions`) | Ghi `ExamSubmissions`, `SubmissionAnswers`, `ProctoringSnapshots`, cập nhật `ScorePredictions` | — |
| **5. Hỏi Gia sư AI Socratic** | Xác thực `Students` | Đọc ngữ cảnh đề bài & DAG qua `CONTENT_DATABASE_URL` | Đọc `MistakeNotebooks` / `LearningProfiles` (tùy ngữ cảnh) | Truy vấn `KnowledgeVectorChunks`, `archetype_patterns`, `pattern_traps`; ghi `ai_tutor_interaction_logs` |
| **6. Giáo viên đề xuất sửa SGK 3 phần → GĐ duyệt** | Xác thực `Teachers` / `AcademicDirectors` | Ghi/duyệt/rollback `TextbookRevisionDrafts`, đồng bộ `Materials` | — | Đọc `KnowledgeSources`, `KnowledgeVectorChunks` hiển thị SGK gốc |
| **7. Vận hành lớp offline & Báo cáo đầu ra** | Đọc `Campuses`, `Teachers`, `AcademicManagers` | Đọc danh mục `Skills` | Ghi `ClassSessions`, `SessionAttendances`, `ClassGroups`, `ClassSkillHeatmaps`, `ClassPromotionRecommendations`, `RealExamResults`, `CohortOutcomeSummaries` | — |

---

## 4. Hướng Dẫn Khởi Tạo Nhanh 4 Database Từ Đầu

Chạy lần lượt đúng file SQL vào đúng project PostgreSQL/Supabase tương ứng (toàn bộ lệnh đều dùng `IF NOT EXISTS`, an toàn khi chạy lại nhiều lần):

1. Trên **Supabase Project 1 (Identity)**: chạy [db_1_identity.sql](./db_1_identity.sql)
2. Trên **Supabase Project 2 (Content)**: chạy [db_2_content.sql](./db_2_content.sql)
3. Trên **Supabase Project 3 (Practice)**: chạy [db_3_practice.sql](./db_3_practice.sql)
4. Trên **Supabase Project 4 (AI Engine)**: chạy [db_4_ai.sql](./db_4_ai.sql)

# Hướng Dẫn Vẽ Tay / Phác Thảo Chuẩn Cho Các Diagram Chương IV (V-Eval)

> Tài liệu này hướng dẫn bố cục, thành phần, luồng mũi tên và mẹo vẽ tay gọn đẹp cho **các sơ đồ còn thiếu** và **các sơ đồ cần sửa lại** ở Chương IV, bám đúng kiến trúc thực tế (`.NET 9`, `YARP`, `Python FastAPI rag-service`, `6 schemas PostgreSQL 16`, `.NET IMemoryCache`, `PayOS VietQR`, không có `Redis`).

---

## PHẦN A — SƠ ĐỒ TỔNG QUAN & CSDL

### 1. System Architecture Diagram (`Figure 12` — Sửa lại)
1. **Loại sơ đồ & bố cục tổng thể**: Sơ đồ khối kiến trúc phân tầng từ trên xuống dưới (hoặc trái sang phải): trên cùng là `Frontend Side`, giữa là `Backend Side`, bên phải là `Third Side`, dưới cùng là `Database (PostgreSQL 16)`.
2. **Các thành phần cần vẽ**:
   - `Frontend Side`: `Web Client (React 19 + Vite)`, `Mobile App (React Native / Expo - Read-only)`.
   - `Backend Side`: `API Gateway (YARP)` ở trên; bên dưới xếp ngang 5 service: `Identity_Service`, `Content_Service`, `Practice_Service`, `RAG Service (Python FastAPI)`, `Ai_Engine`.
   - `Database (PostgreSQL 16 + pgvector)`: vẽ **6 khối trụ** tương ứng 6 schema: `v_eval_identity`, `v_eval_content`, `v_eval_enrollment`, `v_eval_practice`, `v_eval_outcome`, `v_eval_ai`.
   - `Third Side`: `Gemini API`, `OpenAI API`, **`PayOS (VietQR & IPN)`**, `Brevo SMTP`.
3. **Luồng tương tác chính**:
   1. `Web Client` / `Mobile App` gọi HTTPS vào `API Gateway (YARP)`.
   2. `YARP` định tuyến đến `Identity_Service`, `Content_Service`, `Practice_Service`, `RAG Service`, `Ai_Engine`.
   3. Nội bộ: `Practice_Service` gọi `Identity_Service` & `Content_Service` qua **gRPC**, và gọi `RAG Service` qua **REST/SSE**.
   4. `Practice_Service` kết nối `v_eval_enrollment`, `v_eval_practice`, `v_eval_outcome` và giao tiếp `PayOS` (tạo link VietQR + nhận IPN webhook).
   5. `RAG Service` & `Ai_Engine` kết nối `v_eval_ai` (`pgvector`) và gọi `Gemini` / `OpenAI`.
4. **Lưu ý khi vẽ tay**:
   - **Không vẽ `Redis`**.
   - Nhóm 3 schema `v_eval_enrollment`, `v_eval_practice`, `v_eval_outcome` nằm sát dưới `Practice_Service` để mũi tên nối xuống không bị cắt chéo qua các service khác.

---

### 2. Mobile Application Package Diagram (`Figure 15` — Vẽ mới)
1. **Loại sơ đồ & bố cục tổng thể**: UML Package Diagram. Vẽ 1 khung lớn ngoài cùng tên `FA26SE090.VEval.MobileApp (Read-Only)`, bên trong xếp từ trên xuống dưới theo luồng UI → Dữ liệu → Cấu hình.
2. **Các thành phần cần vẽ** (6 package nhỏ dạng thư mục có tai ở góc trên trái):
   - Hàng trên: `Navigation`, `Screens`, `Components`
   - Hàng giữa: `Services`, `Store / Context`
   - Bên phải / dưới: `ENV`
3. **Mối quan hệ chính (mũi tên nét đứt `<<import>>` / phụ thuộc)**:
   1. `Navigation` → `Screens` (điều hướng tab/stack cho Student & Parent).
   2. `Screens` → `Components` (dùng card tiến độ, badge cảnh báo, biểu đồ).
   3. `Screens` → `Services` (gọi API read-only qua YARP Gateway).
   4. `Services` → `Store / Context` (lấy JWT & ngữ cảnh học sinh đang xem).
   5. `Services` → `ENV` (đọc URL của API Gateway).
4. **Lưu ý khi vẽ tay**: Ghi chú rõ `(Read-Only: Student & Parent)` ở tiêu đề khung để phân biệt với Web App.

---

### 3. Physical ERD (`Figure 17` — Vẽ lại cho dễ đọc)
1. **Loại sơ đồ & bố cục tổng thể**: Physical ERD (ký hiệu Crow's Foot). Thay vì dồn 63 bảng vào 1 trang ngang làm chữ bị nhỏ, **chia thành 3 khung/trang theo cụm nghiệp vụ**.
2. **Các thành phần cần vẽ**:
   - **Cụm 1 (`v_eval_identity` + `v_eval_enrollment` + `v_eval_outcome`)**: `Campuses`, `Users`, `OtpTokens`, `RefreshTokens`, `Students`, `ParentStudentLinks`, `AcademicTerms`, `Courses`, `CourseRegistrations`, `Payments`, `PaymentTransactions`, `StudentRealExamOutcomes`.
   - **Cụm 2 (`v_eval_content` + `v_eval_ai`)**: `CompetencyDomains`, `Skills`, `SkillPrerequisites`, `Passages`, `Questions`, `Materials`, `MockExams`, `ExamQuestions`, `TutorSessions`, `ai_tutor_interaction_logs`, `NovelPatternProposals`.
   - **Cụm 3 (`v_eval_practice`)**: `LearningProfiles`, `LearningRoadmaps`, `StageProgress`, `AdaptiveQuizAttempts`, `ExamSubmissions`, `SubmissionAnswers`, `ProctoringSnapshots`, `MistakeNotebookEntries`, `ClassGroups`, `ClassSessions`, `SessionAttendances`, `SystemAlerts`.
3. **Luồng quan hệ chính**: Đánh dấu rõ `PK`, `FK` trong cùng schema (nét liền) và `FK logic` liên schema giữa `Students.student_id` / `Courses.course_id` / `Questions.question_id` (nét đứt hoặc ghi chú tên schema).
4. **Lưu ý khi vẽ tay**: Đặt các bảng trung tâm (`Users`, `Students`, `Courses`, `Skills`, `ExamSubmissions`) ở giữa từng cụm để tránh dây nối chạy vòng qua bảng khác.

---

## PHẦN B — CÁC SƠ ĐỒ DETAILED DESIGN CÒN THIẾU

### 4. Link Parent and Student Account – Sequence Diagram (`Figure 23` — Vẽ mới)
1. **Loại sơ đồ & bố cục tổng thể**: UML Sequence Diagram, vẽ trong khung `sd Link Parent and Student Account`. Xếp 6 cột từ trái sang phải:
   `Actor Parent` → `Web UI` → `ParentStudentLinksController` → `LinkParentStudentHandler` → `IParentStudentLinkRepository` → `PostgreSQL (v_eval_identity)`.
2. **Các thành phần cần vẽ**: Actor `Parent` (stick figure) và 5 lifeline hộp chữ nhật.
3. **Luồng tương tác chính**:
   1. `Parent` nhập mã ghép nối 6 ký tự + chọn quan hệ trên `Web UI`.
   2. `Web UI` gửi `POST /api/identity/parent-links` tới `ParentStudentLinksController`.
   3. Controller gọi `LinkParentStudentHandler`.
   4. Handler gọi `IParentStudentLinkRepository` kiểm tra mã trong `PostgreSQL (v_eval_identity)` (`Students`).
   5. Vẽ khung **`alt`** chia 2 nhánh:
      - `[Code invalid or expired > 24h]`: trả `400 Bad Request` → `Web UI` báo lỗi mã không hợp lệ/hết hạn.
      - `[else: Valid pairing code]`: chèn bản ghi vào `ParentStudentLinks`, vô hiệu hóa mã cũ → trả `200 OK` → `Web UI` hiển thị hồ sơ con trên dashboard Phụ huynh.
4. **Lưu ý khi vẽ tay**: Nhớ vẽ đường nét đứt nằm ngang chia đôi 2 nhánh trong khung `alt` và ghi rõ nhãn `alt` ở góc trên trái.

---

### 5. Pay Course Tuition via PayOS VietQR – Class Diagram (`Figure 24` — Vẽ mới)
1. **Loại sơ đồ & bố cục tổng thể**: UML Class Diagram, xếp 3 tầng từ trên xuống dưới (Controller → Handlers → Interfaces & Domain Entities).
2. **Các thành phần cần vẽ** (mỗi class 3 ngăn: Tên / Thuộc tính / Phương thức):
   - Tầng trên: `PaymentsController` (`+CreatePaymentLink()`, `+ProcessPayOsWebhook()`).
   - Tầng giữa: `CreatePaymentLinkCommandHandler`, `ProcessPayOsWebhookCommandHandler`.
   - Tầng dưới trái (Interfaces `<<interface>>`): `IPayOsPaymentService` (`+CreatePaymentLinkAsync()`, `+VerifyWebhookSignature()`), `IPaymentRepository` (`+GetByOrderCodeAsync()`, `+AddAsync()`), `IUnitOfWork`.
   - Tầng dưới phải (Entities): `Payment` (`order_code`, `amount`, `status`), `PaymentTransaction` (`transaction_ref`, `raw_payload`), `CourseRegistration` (`status`).
3. **Mối quan hệ chính**:
   - `PaymentsController` → (nét đứt phụ thuộc) `CreatePaymentLinkCommandHandler` và `ProcessPayOsWebhookCommandHandler`.
   - Hai Handler → `IPayOsPaymentService`, `IPaymentRepository`, `IUnitOfWork`.
   - `Payment` `1` → `0..*` `PaymentTransaction`; `Payment` → `CourseRegistration`.
4. **Lưu ý khi vẽ tay**: Không ghi `Student Pro` hay `StudyPackage`; dùng đúng `Payment`, `PaymentTransaction`, `CourseRegistration`.

---

### 6. Pay Course Tuition via PayOS VietQR – Sequence Diagram (`Figure 25` — Vẽ mới)
1. **Loại sơ đồ & bố cục tổng thể**: UML Sequence Diagram trong khung `sd Pay Course Tuition via PayOS VietQR`. Xếp 7 cột từ trái sang phải:
   `Actor Student / Parent` → `Web UI` → `PaymentsController` → `CreatePaymentLinkCommandHandler` → `ProcessPayOsWebhookCommandHandler` → `IPayOsPaymentService / PayOS` → `PostgreSQL (v_eval_enrollment)`.
2. **Các thành phần cần vẽ**: Actor `Student / Parent`, 6 lifeline hộp chữ nhật.
3. **Luồng tương tác chính**:
   1. Người dùng chọn khóa học, bấm `"Thanh toán chuyển khoản QR"` trên `Web UI`.
   2. `Web UI` gọi `POST /api/payments/create-link` → `PaymentsController` → `CreatePaymentLinkCommandHandler`.
   3. Handler gọi `IPayOsPaymentService / PayOS` tạo link/VietQR, lưu `Payments` trạng thái `PENDING` vào `v_eval_enrollment`, trả mã QR cho `Web UI`.
   4. Người dùng quét VietQR chuyển khoản qua app ngân hàng.
   5. `PayOS` gọi webhook `POST /api/payments/payos-webhook` vào `PaymentsController` → `ProcessPayOsWebhookCommandHandler`.
   6. Handler gọi `VerifyWebhookSignature` kiểm tra chữ ký `HMAC-SHA256` và check trùng `order_code`.
   7. Vẽ khung **`alt`** chia 2 nhánh:
      - `[Invalid signature or duplicate orderCode]`: trả `400 Bad Request` hoặc `200 OK (Idempotent skip)`.
      - `[else: Valid signature & PAID]`: cập nhật `Payments = PAID`, thêm `PaymentTransactions`, kích hoạt `CourseRegistration` và mở khóa lộ trình học → trả `200 OK`.
4. **Lưu ý khi vẽ tay**: Chia rõ 2 cụm trên–dưới: cụm trên là **Tạo QR**, cụm dưới là **Nhận IPN Webhook** để đường mũi tên không bị chồng chéo.

---

### 7. Review & Publish Question – Class Diagram (`Figure 30` — Vẽ mới)
1. **Loại sơ đồ & bố cục tổng thể**: UML Class Diagram, 3 tầng từ trên xuống dưới.
2. **Các thành phần cần vẽ**:
   - Trên: `QuestionsController` (`+ReviewQuestion(id, cmd)`).
   - Giữa: `ReviewQuestionCommandHandler` (`+Handle(cmd)`).
   - Dưới: `<<interface>> IQuestionRepository`, `<<interface>> ICurrentUserService`, `<<interface>> IUnitOfWork`, và Entity `Question` (`question_id`, `created_by`, `status`, `irt_a`, `irt_b`).
3. **Mối quan hệ chính**:
   1. `QuestionsController` → `ReviewQuestionCommandHandler`.
   2. `ReviewQuestionCommandHandler` → `IQuestionRepository`, `ICurrentUserService`, `IUnitOfWork`.
   3. `IQuestionRepository` quản lý `Question`.
4. **Lưu ý khi vẽ tay**: Ghi chú ngắn cạnh `Question` trạng thái chuyển đổi: `DRAFT / PENDING` → `PUBLISHED` hoặc `REJECTED`.

---

### 8. Review & Publish Question – Sequence Diagram (`Figure 31` — Vẽ mới)
1. **Loại sơ đồ & bố cục tổng thể**: UML Sequence Diagram trong khung `sd Review and Publish Question`. Xếp 6 cột:
   `Actor Academic Director` → `Web UI` → `QuestionsController` → `ReviewQuestionCommandHandler` → `IQuestionRepository` → `PostgreSQL (v_eval_content)`.
2. **Các thành phần cần vẽ**: Actor `Academic Director` và 5 lifeline.
3. **Luồng tương tác chính**:
   1. `Academic Director` mở câu hỏi chờ duyệt, bấm Phê duyệt hoặc Từ chối trên `Web UI`.
   2. `Web UI` gọi `PUT /api/content/questions/{id}/review` → `QuestionsController` → `ReviewQuestionCommandHandler`.
   3. Handler lấy thông tin `Question` từ `IQuestionRepository` / `PostgreSQL (v_eval_content)` và lấy ID người duyệt hiện tại.
   4. Vẽ khung **`alt`** chia 2 nhánh:
      - `[Reviewer == Creator (BR-11) or invalid status]`: trả `403 Forbidden / 400 Bad Request` → `Web UI` báo lỗi không được tự duyệt câu mình tạo.
      - `[else: Valid reviewer]`: cập nhật `Questions.status = PUBLISHED` (hoặc `REJECTED`) → lưu DB → trả `200 OK` → `Web UI` cập nhật danh sách.
4. **Lưu ý khi vẽ tay**: Nhớ ghi điều kiện `Reviewer == Creator` ở nhánh lỗi vì đây là business rule quan trọng (`BR-11`).

---

### 9. Record Official V-ACT Exam Result (`UC49` — Mục `3.8`, `Figure 58–59`)
1. **Loại sơ đồ & bố cục tổng thể**:
   - **Class Diagram (`Figure 58`)**: 3 tầng từ trên xuống dưới (`OutcomesController` → `IOutcomeTrackingService` / `OutcomeAnalyticsCalculator` → `RealExamResult` & `CohortOutcomeSummary`).
   - **Sequence Diagram (`Figure 59`)**: Khung `sd Record Official V-ACT Exam Result`. Xếp 5 cột từ trái sang phải: `Actor Student` · `Web UI` · `OutcomesController` · `IOutcomeTrackingService` · `PostgreSQL (v_eval_outcome)`.
2. **Các thành phần cần vẽ**:
   - **Class Diagram**:
     - `OutcomesController`: `+SubmitOfficialScore(dto)`, `+GetCohortSummary(campusId)`
     - `<<interface>> IOutcomeTrackingService`: `+SubmitOfficialScoreAsync(studentId, dto)`, `+GetCohortSummaryAsync(role, campusScope)`
     - `OutcomeAnalyticsCalculator`: `+ComputeGain()`, `+ShouldSuppress(count)`
     - `RealExamResult`: `result_id`, `student_id`, `official_score`, `exam_round`, `exam_date`, `baseline_score`, `forecast_score`
     - `CohortOutcomeSummary`: `campus_id`, `sample_count`, `avg_gain`, `suppressed`
   - **Sequence Diagram**: Actor `Student` (stick figure) và 4 lifeline hộp chữ nhật.
3. **Luồng tương tác chính (Sequence `Figure 59`)**:
   1. `Student → Web UI`: `1. Enter official score (0-1200), exam round & date`
   2. `Web UI → OutcomesController`: `2. POST /api/outcomes`
   3. `OutcomesController → IOutcomeTrackingService`: `3. SubmitOfficialScoreAsync(studentId, dto)`
   4. `IOutcomeTrackingService → PostgreSQL (v_eval_outcome)`: `4. SELECT ScoreSnapshots & existing RealExamResults`
   5. `PostgreSQL ┄ IOutcomeTrackingService`: `5. return snapshots & existing result (or null)`
   6. Vẽ khung **`alt`**:
      - `[Score out of 0-1200 or round already submitted]`: trả `400 Bad Request / 409 Conflict` → `Web UI` hiện thông báo lỗi.
      - `[else: valid]`: `6b. INSERT RealExamResults` → `7b. return saved` → trả `201 Created (OutcomeDto)` → `Web UI` hiển thị mức tăng điểm so với đầu vào và mục tiêu.
4. **Lưu ý khi vẽ tay**: Chỉ vẽ 1 luồng của `Student` trong Sequence Diagram (`Figure 59`) cho chuẩn UML (1 actor, 1 kịch bản); phần tổng hợp `CohortOutcomeSummary` (`N < 5`) chỉ thể hiện ở `Class Diagram` (`Figure 58`) và mô tả chữ mục `3.8`.

---

## PHẦN C — CÁC SƠ ĐỒ DETAILED DESIGN ĐÃ CÓ NHƯNG CẦN SỬA TRÊN BẢN VẼ

1. **`Figure 48–49` (`Mentor Review Flagged Exam Submission` Class & Sequence)**:
   - Đổi toàn bộ `Mentor` → **`Teacher`** (`TeacherReviewCommandHandler`, `TeacherVerdict`, `AuditorTeacherId`, `TeacherNotes`, route `.../teacher-review`).
   - Đổi verdict `DISQUALIFIED / RETEST_REQUIRED` → **`APPROVED` / `INVALIDATED`**.
   - Ghi thêm chữ **`Teacher`** dưới hình người Actor ở góc trái Sequence Diagram; kéo rộng khung `alt` để chữ `[else: ...]` không đè lên thanh kích hoạt.
2. **`Figure 47` (`Submit Proctored Mock Exam` Sequence)**:
   - Ở bước `9a`, sửa `MentorVerdict = PENDING` → **`TeacherVerdict = PENDING`**.
3. **`Figure 57` (`Dispatch 3-Tier Early Warning Alerts` Sequence)**:
   - Ghi bổ sung chữ **`alt`** vào góc trên trái khung điều kiện và ghi **`[else]`** cho nhánh dưới.
   - Đổi `Parent & Mentor` / `Parent-Mentor alert` (bước `7b`, `15b`) → **`Parent & Teacher`**.
   - Đổi `DispatchEmailAndMobilePushAsync` (bước `14b`) → **`DispatchAlertsAsync`**.
4. **`Figure 45` (`Ask Socratic AI Tutor` Sequence) & `Figure 19` (`Register Account` Sequence)**:
   - Đổi `Web / Mobile Chat UI` và `Web / Mobile UI` → **`Web Chat UI`** / **`Web UI`**.
   - Ở bước `14b` của `Figure 45`, sửa `AITutorMessages & TokenUsageLogs` → **`TutorSessions` & `ai_tutor_interaction_logs`**.

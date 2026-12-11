# Rà Soát Chuyên Sâu Hệ Thống Diagram – Chương IV (Software Design Description)

> **Dự án:** V-Eval (`FA26SE090` / `GFA26SE44`)  
> **Đối chiếu:** 6 ảnh tổng quan vừa gửi, 35 file trong `docs/diagrams/3. Detailed Design/`, [Report7_Final Project Report.md](./Report7_Final%20Project%20Report.md), [SQL.sql](../SQL/SQL.sql) và source code các dịch vụ.

---

## 1. Các Diagram Còn Thiếu hoặc Đang Trống

| STT | Vị trí trong Chương IV | Số Figure đề xuất | Tình trạng hiện tại |
| :-: | :--- | :---: | :--- |
| 1 | **`1.2.3 Mobile Application Package Diagram`** | **Figure 15** | Trống hoàn toàn (chưa có ảnh `V-Eval-Mobile_App` read-only cho Student & Parent). |
| 2 | **`3.1.6 Link Parent and Student Account – Sequence Diagram`** | **Figure 23** | Có caption trong bài nhưng **thiếu ảnh** và chưa có file trong `3. Detailed Design/`. |
| 3 | **`3.1.7 Pay Course Tuition via PayOS VietQR – Class Diagram`** | **Figure 24** | Có caption nhưng **thiếu ảnh** (và cần vẽ theo PayOS VietQR, bỏ "Study Package"). |
| 4 | **`3.1.8 Pay Course Tuition via PayOS VietQR – Sequence Diagram`** | **Figure 25** | Có caption nhưng **thiếu ảnh** (luồng tạo link PayOS + xác thực HMAC-SHA256 IPN). |
| 5 | **`3.2.5 Review & Publish Question – Class Diagram`** | **Figure 30** | Có caption nhưng **thiếu ảnh** và chưa có file trong `3. Detailed Design/`. |
| 6 | **`3.2.6 Review & Publish Question – Sequence Diagram`** | **Figure 31** | Có caption nhưng **thiếu ảnh** và chưa có file trong `3. Detailed Design/`. |
| 7 | **`3.8 Post-Exam Outcome Tracking (UC49)`** | **Figure 58–59** *(nếu giữ mục riêng)* | Mục mới bổ sung cho `v_eval_outcome` (`N < 5`), hiện chưa có Class & Sequence Diagram. |

*(Lưu ý đánh số Figure: Sửa 6 hình đầu Chương IV thành `Figure 12` System Architecture → `Figure 13` Backend Package → `Figure 14` Web Client Package → `Figure 15` Mobile Package → `Figure 16` Logical ERD → `Figure 17` Physical ERD để nối tiếp `Figure 11` của Chương III và khớp liên tục với `Figure 18–57`.)*

---

## 2. Các Diagram Đã Có Nhưng Còn Sai Sót / Chưa Đồng Bộ

### 2.1 Nhóm Diagram Tổng Quan & CSDL (6 ảnh vừa gửi)
1. **System Architecture (`Figure 12` — ảnh 1):**
   - **Đã đúng:** Có `YARP API Gateway`, `Identity_Service`, `Content_Service`, `Practice_Service`, `RAG service` (Python FastAPI), `Ai_Engine`, `Gemini`, `OpenAI`, và **không** nhồi `Redis`.
   - **Cần sửa:**
     - Khối Database (`Supabase`) hiện chỉ vẽ **4 cụm** (`Identity`, `Content`, `Practice`, `Ai/pgvector`) → **thiếu 2 schema `v_eval_enrollment`** (PayOS/Courses) và **`v_eval_outcome`** (Post-Exam Outcomes).
     - Khối `Third Side` **thiếu cổng thanh toán `PayOS`** (nối tới `Practice_Service` qua REST/IPN Webhook) và `Brevo SMTP` (nếu thể hiện email OTP/alert từ `Identity_Service` / `Practice_Service`).
     - Xem lại khối `Supabase Storage` nối với `Identity_Service`: nếu lưu file/snapshot cục bộ hoặc trong PostgreSQL thì đổi nhãn cho đúng thực tế.
2. **Backend Package Diagram (`Figure 13` — ảnh 2) & Web Client Package Diagram (`Figure 14` — ảnh 6):**
   - **Chuẩn 100%**, giữ nguyên được luôn (`FA26SE090.VEval.<Service>.APIs / Application / Infrastructure / Domain` + `RagService`; `FA26SE090.VEval.WebClient` với `UI`, `Service`, `ENV`).
3. **Conceptual / Logical ERD (`Figure 16` — ảnh 3):**
   - Đã có đủ các thực thể mới (`RealExamResult`, `MicroGroup`, `Payment`, `Registration`, `Aspiration`). Chỉ cần chú thích rõ ánh xạ tên thực thể logic sang tên bảng vật lý trong `SQL.sql` (VD: `Registration` -> `CourseRegistrations`, `MicroGroup` -> `ClassGroups`).
4. **Physical ERD (`Figure 17` — ảnh 4 & ảnh 5):**
   - Chữ tên bảng và cột quá nhỏ/mờ khi đặt toàn bộ ~60 bảng trên 1 khung ngang. Nên **tách theo 3 cụm schema** (`Identity + Enrollment + Outcome`, `Content + AI`, `Practice`) hoặc xuất độ phân giải cao hơn để đọc rõ PK/FK.

### 2.2 Nhóm Detailed Design (`docs/diagrams/3. Detailed Design/`)
Qua kiểm tra trực tiếp các file PNG trong thư mục `3. Detailed Design/`:
1. **`Mentor Review Flagged Exam Submission – Class Diagram.png` & `Sequence Diagram.png` (`Figure 48–49`):**
   - Đổi tên file và toàn bộ chữ `Mentor` → **`Teacher`** (`TeacherReviewCommandHandler`, `TeacherVerdict`, `AuditorTeacherId`, `TeacherNotes`, route `.../teacher-review`).
   - Đổi verdict `DISQUALIFIED / RETEST_REQUIRED` → **`APPROVED` / `INVALIDATED`** (khớp Ch. III `3.5.5` và Ch. IV `3.6.4`).
   - Thêm nhãn **`Teacher`** cho hình Actor stick figure đang bị trống; kéo giãn nhẹ nhánh `[else: ...]` để không đè lên activation bar.
2. **`Submit Proctored Mock Exam – Sequence Diagram.png` (`Figure 47`):**
   - Bước `9a` đang ghi `MentorVerdict = PENDING` trong khi bước `16a` ghi `Teacher audit review` → đổi `MentorVerdict` → **`TeacherVerdict`** (hoặc `ReviewVerdict`).
3. **`Dispatch 3-Tier Early Warning Alerts – Sequence Diagram.png` (`Figure 57`):**
   - Khung điều kiện bị **thiếu chữ `alt`** ở góc trên trái và **thiếu guard `[else]`** ở nhánh dưới.
   - Bước `7b`, `15b` còn ghi `Parent & Mentor` / `Parent-Mentor alert` → đổi thành **`Parent & Teacher`**.
   - Bước `14b` ghi `DispatchEmailAndMobilePushAsync` → đổi thành **`DispatchAlertsAsync`** (Web/Email notification).
4. **`Ask Socratic AI Tutor with Validation Guardrail – Sequence Diagram.png` (`Figure 45`):**
   - Đổi `Web / Mobile Chat UI` → **`Web Chat UI`** (AI Tutor chỉ hỗ trợ trên Web).
   - Bước `14b` ghi `AITutorMessages & increment TokenUsageLogs` → sửa đúng tên bảng trong `v_eval_ai` là **`TutorSessions` & `ai_tutor_interaction_logs`**.
5. **`Register Account & Verify Email OTP – Sequence Diagram.png` (`Figure 19`):**
   - Đổi `Web / Mobile UI` → **`Web UI`** cho đồng bộ phạm vi đăng ký trên Web.

---

## 3. Code Mermaid Gợi Ý Để Vẽ Nhanh Các Diagram Còn Thiếu

*(Bạn có thể dán trực tiếp các đoạn Mermaid dưới đây vào `draw.io` → `Arrange` → `Insert` → `Advanced` → `Mermaid` hoặc `mermaid.live` để xuất PNG trong vài phút.)*

### 3.1 Mobile Application Package Diagram (`Figure 15` – `1.2.3`)
```mermaid
flowchart LR
  subgraph Mobile["FA26SE090.VEval.MobileApp (Read-Only)"]
    direction TB
    Nav["Navigation (Tabs / Stack)"]
    Scr["Screens (Student / Parent Views)"]
    Cmp["Components (Charts / Badges)"]
    Svc["Services (HTTPS API Clients)"]
    Str["Store / Context (JWT & Child Context)"]
    Env["ENV (Gateway Base URL)"]
    Nav --> Scr
    Scr --> Cmp
    Scr --> Svc
    Svc --> Str
    Svc --> Env
  end
```

### 3.2 Link Parent and Student Account – Sequence (`Figure 23`)
```mermaid
sequenceDiagram
  autonumber
  actor Parent
  participant UI as "Web UI"
  participant Ctrl as "ParentStudentLinksController"
  participant Hdl as "LinkParentStudentHandler"
  participant Repo as "IParentStudentLinkRepository"
  participant DB as "PostgreSQL (v_eval_identity)"

  Parent->>UI: "Enter 6-char pairing code & relationship"
  UI->>Ctrl: "POST /api/identity/parent-links"
  Ctrl->>Hdl: "Send(LinkParentStudentCommand)"
  Hdl->>Repo: "GetStudentByPairingCodeAsync(code)"
  Repo->>DB: "SELECT Students WHERE pairing_code = code"
  DB-->>Repo: "Student record / null"
  alt "Code invalid or expired (> 24h)"
    Hdl-->>Ctrl: "400 Bad Request"
    Ctrl-->>UI: "Show invalid/expired code error"
  else "Valid pairing code"
    Hdl->>Repo: "AddLinkAsync(ParentStudentLink)"
    Repo->>DB: "INSERT ParentStudentLinks & clear pairing code"
    DB-->>Repo: "Committed"
    Hdl-->>Ctrl: "200 OK (LinkedStudentDto)"
    Ctrl-->>UI: "Display linked child on Parent Dashboard"
  end
```

### 3.3 Pay Course Tuition via PayOS VietQR – Class & Sequence (`Figure 24–25`)
```mermaid
classDiagram
  class PaymentsController {
    +CreatePaymentLink(cmd: CreatePaymentLinkCommand) Task~IActionResult~
    +ProcessPayOsWebhook(cancellationToken) Task~IActionResult~
  }
  class CreatePaymentLinkCommandHandler {
    +Handle(cmd: CreatePaymentLinkCommand) Task~Result~
  }
  class ProcessPayOsWebhookCommandHandler {
    +Handle(cmd: ProcessPayOsWebhookCommand) Task~Result~
  }
  class IPayOsPaymentService {
    <<interface>>
    +CreatePaymentLinkAsync(order) Task~PayOsLinkDto~
    +VerifyWebhookSignature(payload, sig) bool
  }
  class IPaymentRepository {
    <<interface>>
    +GetByOrderCodeAsync(code) Task~Payment~
    +AddAsync(payment) Task
  }
  PaymentsController --> CreatePaymentLinkCommandHandler
  PaymentsController --> ProcessPayOsWebhookCommandHandler
  CreatePaymentLinkCommandHandler --> IPayOsPaymentService
  CreatePaymentLinkCommandHandler --> IPaymentRepository
  ProcessPayOsWebhookCommandHandler --> IPayOsPaymentService
  ProcessPayOsWebhookCommandHandler --> IPaymentRepository
```

```mermaid
sequenceDiagram
  autonumber
  actor Payer as "Student / Parent"
  participant UI as "Web UI"
  participant Ctrl as "PaymentsController"
  participant CreateHdl as "CreatePaymentLinkCommandHandler"
  participant HookHdl as "ProcessPayOsWebhookCommandHandler"
  participant PayOS as "IPayOsPaymentService / PayOS"
  participant DB as "PostgreSQL (v_eval_enrollment)"

  Payer->>UI: "Select course & click Thanh toan chuyen khoan QR"
  UI->>Ctrl: "POST /api/payments/create-link"
  Ctrl->>CreateHdl: "Send(CreatePaymentLinkCommand)"
  CreateHdl->>PayOS: "CreatePaymentLinkAsync(orderCode, amount)"
  PayOS-->>CreateHdl: "checkoutUrl, qrCode"
  CreateHdl->>DB: "INSERT Payments (PENDING)"
  CreateHdl-->>UI: "200 OK (QR Modal)"
  Payer->>PayOS: "Scan VietQR & transfer via banking app"
  PayOS->>Ctrl: "POST /api/payments/payos-webhook (IPN + signature)"
  Ctrl->>HookHdl: "Send(ProcessPayOsWebhookCommand)"
  HookHdl->>PayOS: "VerifyWebhookSignature (HMAC-SHA256)"
  alt "Invalid signature or duplicate orderCode"
    HookHdl-->>Ctrl: "400 / Idempotent 200 OK"
  else "Valid signature & PAID"
    HookHdl->>DB: "UPDATE Payments=PAID, INSERT PaymentTransactions, Activate CourseRegistration"
    HookHdl-->>Ctrl: "200 OK"
  end
```

### 3.4 Review & Publish Question – Sequence (`Figure 31`)
```mermaid
sequenceDiagram
  autonumber
  actor Director as "Academic Director"
  participant UI as "Web UI"
  participant Ctrl as "QuestionsController"
  participant Hdl as "ReviewQuestionCommandHandler"
  participant Repo as "IQuestionRepository"
  participant DB as "PostgreSQL (v_eval_content)"

  Director->>UI: "Open question & select Approve / Reject"
  UI->>Ctrl: "PUT /api/content/questions/{id}/review"
  Ctrl->>Hdl: "Send(ReviewQuestionCommand)"
  Hdl->>Repo: "GetByIdAsync(questionId)"
  Repo->>DB: "SELECT Questions"
  alt "Reviewer == Creator (BR-11) or invalid state"
    Hdl-->>Ctrl: "403 Forbidden / 400 Bad Request"
  else "Valid reviewer"
    Hdl->>DB: "UPDATE Questions status = PUBLISHED / REJECTED"
    Hdl-->>Ctrl: "200 OK"
  end
```

### 3.5 Post-Exam Outcome Tracking – Sequence (`3.8`, nếu bổ sung thêm diagram)
```mermaid
sequenceDiagram
  autonumber
  actor User as "Student / Manager / Director"
  participant UI as "Web UI"
  participant Ctrl as "OutcomesController"
  participant Hdl as "OutcomeHandlers"
  participant DB as "PostgreSQL (v_eval_outcome)"

  User->>UI: "Submit official V-ACT score (0-1200) or view cohort report"
  UI->>Ctrl: "POST /api/outcomes or GET /api/outcomes/cohort-summary"
  Ctrl->>Hdl: "Dispatch Command / Query"
  Hdl->>DB: "INSERT StudentRealExamOutcomes or Query cohort aggregate"
  alt "Cohort record count N < 5"
    Hdl-->>Ctrl: "200 OK (suppressed=true, stats=null)"
    Ctrl-->>UI: "Show privacy notice (N < 5)"
  else "Cohort record count N >= 5"
    Hdl-->>Ctrl: "200 OK (CohortOutcomeSummaryDto)"
    Ctrl-->>UI: "Render gain & target attainment metrics"
  end
```

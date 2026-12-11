# VI. Release Package & User Guides

## 1. Deliverable Package

The table below lists all source repositories, database scripts, test workbooks, and final documents delivered for **FA26SE090 – Group GFA26SE44 (Supervisor: TaiNT)** in release **v1.0**.

| No. | Deliverable Item | Description |
| :-: | :--- | :--- |
| 1 | Schedule / Task Tracking | Google Sheet & Jira (`FA26SE090_GFA26SE44_TaskTracking`) |
| 2 | Backend & AI Microservices Source Code | GitHub Organization `https://github.com/Capstone-OG` (branch `main`, tag `v1.0`): `System-Repo`, `V-Eval-Gateway`, `V-Eval-Identity_Service`, `V-Eval-Content_Service`, `V-Eval-Practice_Service`, `V-Eval-Ai_Engine` (.NET + FastAPI `rag-service`) |
| 3 | Web Application Source Code | GitHub: `https://github.com/Capstone-OG/v-eval-web-client` (branch `main`, tag `v1.0` – React 19 + Vite SPA) |
| 4 | Companion Mobile Application Source Code | GitHub: `https://github.com/Capstone-OG/v-eval-mobile-app` (branch `main`, tag `v1.0` – React Native / Expo) |
| 5 | Database Script(s) | `docs/SQL/SQL.sql` in `System-Repo` (PostgreSQL 16 + `pgvector` multi-schema DDL & seed script) |
| 6 | Final Report Document | `FA26SE090_GFA26SE44_TaiNT_FinalReport.docx` (v1.0) |
| 7 | Test Cases Document | `FA26SE090_Test_Report.xlsx` (244 test cases across 7 modules)<br>`FA26SE090_Unit_Test.xlsx` |
| 8 | Slide | `FA26SE090_GFA26SE44_TaiNT_Slide.pptx` (v1.0) |

---

## 2. Installation Guides

### 2.1 System Requirements

#### Server / Local Deployment Environment

| Component | Minimum Requirement | Recommended Specification |
| :--- | :--- | :--- |
| Operating System | Windows 10/11 (64-bit) or Ubuntu 22.04 LTS | Ubuntu 22.04 LTS (VPS) or Windows 11 with WSL2 |
| CPU | 4 cores (x64) | 8 cores (for concurrent Docker builds and FastAPI RAG) |
| RAM | 8 GB | 16 GB |
| Disk Space | 15 GB free | 30 GB SSD free (Docker images, NuGet/npm caches, PDF uploads) |
| Container Runtime | Docker Engine 24+ & Docker Compose v2 | Latest Docker Desktop / Docker Engine |
| Backend Runtime (Local Dev) | .NET 9 SDK, Python 3.11+ | .NET 9.0.x SDK, Python 3.11/3.12 |
| Frontend Runtime (Local Dev) | Node.js 20 LTS, npm 10+ | Node.js 22 LTS |
| Database & Cache | PostgreSQL 16 with `pgvector` (Supabase), Redis 7 | Managed Supabase PostgreSQL 16 + Redis |

#### End-User Client Requirements

| Client Type | Requirement |
| :--- | :--- |
| Web Browser | Google Chrome 115+, Microsoft Edge 115+, or Safari 16+ (JavaScript enabled, Fullscreen API supported) |
| Hardware (Mock Exam) | Working webcam for periodic proctoring snapshots during 120-question mock exams (`FE-09`) |
| Network | Stable broadband or 4G/Wi-Fi connection (required for SSE AI Tutor streaming and exam auto-save) |
| Companion Mobile App | Android 10+ (for read-only Student/Parent progress, schedule, and alert tracking) |

---

### 2.2 Installation Instruction

#### 2.2.1 Setting up Database (PostgreSQL 16 + pgvector / Supabase)
1. Provision a PostgreSQL 16 database instance (local PostgreSQL 16 or managed Supabase project) and enable the vector extension:
   ```sql
   CREATE EXTENSION IF NOT EXISTS vector;
   ```
2. Clone `System-Repo` from GitHub (`https://github.com/Capstone-OG/System-Repo`) and execute `docs/SQL/SQL.sql` against the database to create the isolated schemas (`v_eval_identity`, `v_eval_content`, `v_eval_practice`, `v_eval_enrollment`, `v_eval_ai`) and tables.
3. On first startup, the .NET 9 microservices verify pending tables and seed baseline campus and course data automatically.

#### 2.2.2 Setting up Backend & AI Microservices
1. Clone the orchestration repository and pull all service repositories into `All Services/`:
   ```bash
   git clone https://github.com/Capstone-OG/System-Repo.git Capstone
   cd Capstone
   ```
   Run the setup script in `Scripts/setup/` (Windows) or pull the service repositories (`V-Eval-Gateway`, `V-Eval-Identity_Service`, `V-Eval-Content_Service`, `V-Eval-Practice_Service`, `V-Eval-Ai_Engine`, `V-Eval-Web_Client`) into `All Services/`.
2. Copy `.env.example` to `.env` at the root directory and configure required credentials:
   ```bash
   cp .env.example .env
   ```
   Set `GEMINI_API_KEY` (plus optional `GEMINI_KEY_1`..`GEMINI_KEY_4`, `OPENAI_API_KEY`), `BREVO_SMTP_KEY` (email OTP and alerts), `DATABASE_URL` (PostgreSQL connection string), and PayOS merchant credentials (`ClientId`, `ApiKey`, `ChecksumKey`) in `V-Eval-Practice_Service`. Run `sync_config.bat` (Windows) or `./sync_config.sh` (Linux) if shared settings need to be synced.
3. **Run with Docker Compose (Recommended)**:
   ```bash
   docker compose up -d --build
   ```
4. **Alternative – Run Locally without Docker**:
   - Start each .NET 9 API (`V-Eval-Identity_Service.API`, `V-Eval-Content_Service.API`, `V-Eval-Practice_Service.API`, `V-Eval-Ai_Engine`, `V-Eval-Gateway`) with `dotnet run` (or via `Scripts/run_local/`).
   - Start the Python AI RAG service inside `All Services/V-Eval-Ai_Engine/rag-service`:
     ```bash
     pip install -r requirements.txt
     uvicorn main:app --host 0.0.0.0 --port 8000
     ```
5. Verify API endpoints and Swagger/OpenAPI docs:
   - API Gateway (YARP): `http://localhost:5212`
   - FastAPI AI RAG Docs: `http://localhost:8000/docs`

#### 2.2.3 Setting up Web Application
1. Ensure **Node.js 20+ LTS** is installed (`https://nodejs.org/en`).
2. Navigate to `All Services/V-Eval-Web_Client` (or clone `https://github.com/Capstone-OG/v-eval-web-client`):
   ```bash
   cd "All Services/V-Eval-Web_Client"
   npm install
   ```
3. Configure the API base URL in `.env` (`VITE_API_BASE_URL=http://localhost:5212` for local or `https://api.veval.io.vn` for production).
4. Start locally for development (`npm run dev` → open `http://localhost:5173`), or build the static bundle for Docker Nginx (`npm run build` → outputs to `dist/`).

#### 2.2.4 Setting up Companion Mobile Application
1. Install **Expo Go** on an Android/iOS device (Google Play / App Store) and ensure **Node.js 20+ LTS** is installed.
2. Clone `https://github.com/Capstone-OG/v-eval-mobile-app` and install dependencies:
   ```bash
   git clone https://github.com/Capstone-OG/v-eval-mobile-app.git
   cd v-eval-mobile-app
   npm install
   ```
3. Point the API configuration to the running Gateway URL (`https://api.veval.io.vn` or local LAN IP on port `5212`), then run `npm start` and scan the terminal QR code with Expo Go.

#### 2.2.5 Server Deployment & Service Verification (VPS + Docker + Cloudflare Tunnel)
For staging/production deployment on an Ubuntu 22.04 VPS:
1. Build the Web Client (`npm run build`) and launch all services via `./start_docker.sh` or `docker compose up -d --build`.
2. Configure the Cloudflare Tunnel container (`veval-tunnel` in `docker-compose.yml`) to expose port `5173` as `https://veval.io.vn` and Gateway port `5212` as `https://api.veval.io.vn`.
3. Confirm container health with `docker compose ps` against the port map below:

| Service | Container Name | Port(s) | Purpose / Health Check |
| :--- | :--- | :---: | :--- |
| Web Client (React 19 + Nginx) | `v_eval_web_client` | `5173` (maps to `80`) | `http://localhost:5173` (Production: `https://veval.io.vn`) |
| API Gateway (YARP) | `v_eval_gateway` | `5212` | `http://localhost:5212` (Production: `https://api.veval.io.vn`) |
| Identity Service | `v_eval_identity_service` | `5155` (HTTP), `5156` (gRPC) | Auth, JWT, OTP, Campuses, Parent-Student Links |
| Content Service | `v_eval_content_service` | `5249` (HTTP), `5250` (gRPC) | Taxonomy DAG, Textbooks, Question Bank, Exams |
| Practice Service | `v_eval_practice_service` | `5002` (Docker) / `5261` (Local) | Diagnostic IRT, Roadmaps, P-L-A-R, Mock Exams, PayOS, Schedules |
| AI Engine (.NET) | `v_eval_ai_engine` | `5104` | PDF Vision OCR & Exam/Textbook Ingestion Orchestrator |
| AI RAG Service (FastAPI) | `v_eval_ai_rag` | `8000` | `http://localhost:8000/docs` — Socratic Tutor SSE, IRT/BKT |

---

## 3. User Manual

### 3.1 Overview

**V-Eval** is a web-based adaptive preparation platform built specifically for the VNU-HCM Competency Assessment Examination (ĐGNL / V-ACT), paired with a read-only Companion Mobile App for students and parents. Rather than giving every student the same fixed video playlist, V-Eval measures baseline competency through a 30-item diagnostic exam, places students into campus cohorts, builds a prerequisite-ordered learning roadmap, and combines online self-paced practice with offline teacher-led review workshops.

All six user roles sign in through the same portal and are routed automatically to their role-specific workspace based on JWT claims:

| Role | Primary Workspace Scope |
| :--- | :--- |
| **Student** | Diagnostic test (30Q), personalized roadmap, 4-step P-L-A-R study, Socratic AI Tutor, 120Q proctored mock exam, mistake notebook (SM-2), offline schedule, score forecast, and tuition checkout. |
| **Parent** | Student account linking (6-character code), child readiness & progress dashboard, early warning review & teacher communication, and PayOS VietQR tuition payment + receipts. |
| **Teacher / Mentor** | Assigned class competency heatmaps, 3–5 student micro-group clustering & worksheet dispatch, offline session attendance, proctored mock exam review, early warning handling, and content/AI quality feedback. |
| **Academic Manager** | Campus-level academic terms & courses/tuition setup, 4-domain × 3-tier cohort placement, teacher assignment, weekly schedule conflict checks, and Tier-3 student escalations. |
| **Academic Director** | Cross-campus quality monitoring (read-only), Master Taxonomy DAG governance, textbook/exam ingestion & publishing, and Socratic AI knowledge base moderation. |
| **Administrator** | System-wide user provisioning & RBAC management, campus directory CRUD, AI quota/runtime parameters, and system health/audit logs. |

`[Insert Figure 58: V-Eval High-Level Multi-Role Feature Workflow Diagram]`

---

### 3.2 Workflow 1 – Enrollment, Parent Pairing & Tuition Payment (PayOS VietQR)

- **Purpose**: Publish active campus terms and tuition packages, register and link Student and Parent accounts, and activate full course access automatically after PayOS VietQR payment.
- **Participating Actors**: Academic Manager, Student, Parent, PayOS Payment Gateway.

**Step 1 – [Academic Manager] Configure Campus Academic Term & Courses**
1. Sign in with an **Academic Manager** account and open **"Lớp học, Lịch học & Phân công GV"** on the left sidebar.
2. In the **Đợt học** section, click **"+ Tạo Đợt Học"** (or click the edit icon on an existing term), enter the term code, term name, start/end dates, and save.
3. In the **Khóa học & Mức học phí** section, click **"+ Tạo Khóa Học"**, fill in the course code, course name, duration, tuition fee, and class capacity (max 20 students/class), then save. Active courses immediately sync to the tuition pages of students and parents in that campus.

`[Insert Figure 59: Academic Manager – Campus Term & Course Configuration Screen]`

**Step 2 – [Student / Parent] Register Account & Verify Email OTP**
1. Go to `https://veval.io.vn` and click **"Đăng ký"** on the top navigation bar.
2. Choose the account type (**Học sinh** or **Phụ huynh**), enter full name, email, phone number, and a password (at least 8 characters including uppercase, lowercase, number, and special character), then submit.
3. Open the verification email, enter the **6-digit OTP** on the verification screen, and confirm to activate the account.

`[Insert Figure 60: Account Registration & 6-Digit Email OTP Verification Screen]`

**Step 3 – [Student] Configure Campus, Target Score & Generate Pairing Code**
1. Click **"Đăng nhập"**, sign in with the verified Student account, then click the **User Avatar** (top-right corner) → **"Cài đặt tài khoản"** (*Cài đặt Tài khoản & Hồ sơ Năng lực*).
2. Confirm **Cơ sở đăng ký** (Campus) and set **Điểm mục tiêu** (between 300 and 1200), then click **"Lưu Thay Đổi Hồ Sơ"**.
3. Under **"Mã Liên Kết Học Bạ Của Học Sinh"**, copy or click the refresh icon (**"Tạo mã liên kết mới"**) to generate a **6-character Parent Pairing Code** (valid for 24 hours) and share it with the parent.

`[Insert Figure 61: Student Account Settings – Campus, Target Score & 6-Character Pairing Code]`

**Step 4 – [Parent] Link Child Account**
1. Sign in with the **Parent** account to open **"Tổng quan đồng hành"**.
2. Click **"+ Liên kết thêm con"** on the top bar (or use the linking card shown for new parent accounts).
3. Enter the student's **6-character pairing code**, select the relationship (*Ba*, *Mẹ*, or *Người giám hộ*), and click **"Liên Kết Ngay"**. The child's profile card appears immediately on the dashboard.

`[Insert Figure 62: Parent Portal – Link Child Account Modal]`

**Step 5 – [Parent] Pay Tuition via PayOS VietQR & Verify Electronic Receipt**
1. On the left sidebar, click **"Học phí & Lịch sử giao dịch"**.
2. Review the active academic term banner and the campus course list, then click **"Nộp Học Phí Qua PayOS"** on the selected package.
3. Scan the displayed **VietQR** code with any Vietnamese banking app and complete the transfer. Within 1–3 seconds, PayOS IPN confirms payment, unlocks the student's full roadmap, and adds the invoice under **"Lịch Sử Đăng Ký & Hóa Đơn Điện Tử Thực Tế"**.

`[Insert Figure 63: Parent Portal – PayOS VietQR Checkout & Electronic Receipt History]`

---

### 3.3 Workflow 2 – Diagnostic Assessment, Cohort Placement & Personalized Roadmap

- **Purpose**: Measure baseline V-ACT competency across 4 domains, initialize a prerequisite-ordered learning roadmap, and assign the student to campus classes with conflict-free weekly schedules.
- **Participating Actors**: Student, Practice/AI Engine, Academic Manager.

**Step 1 – [Student] Take the 30-Item Diagnostic Assessment**
1. Sign in as a **Student**, expand **"Kiểm tra & Thi thử"** on the left sidebar, and click **"Đánh giá đầu vào"** (or click **"Bắt đầu đánh giá"** on the onboarding card in **"Tổng quan Học tập"**).
2. Read the exam overview (30 questions, 45 minutes across Language, Math/Logic, and Problem Solving) and click **"Bắt Đầu Làm Bài Kiểm Tra"**.
3. Select answers for each item; use the right-hand question palette to jump between items or flag uncertain questions (answers auto-save locally if the page reloads). When finished, click **"Nộp bài"** and confirm.

`[Insert Figure 64: Student Portal – 30-Item Diagnostic Exam Interface]`

**Step 2 – [Student] Review Diagnostic Score & 4-Domain Radar Chart**
1. After submission, inspect the result summary displaying the converted score (`/1200`), 4-domain **Radar Chart**, breakdown of weak skills, and suggested placement tier.
2. Navigate to **"Lộ trình của tôi"** to view the generated roadmap.

`[Insert Figure 65: Student Portal – Diagnostic Result & 4-Domain Radar Chart]`

**Step 3 – [Student] Inspect the Personalized DAG Learning Roadmap**
1. Click **"Lộ trình của tôi"** on the left sidebar.
2. Review milestones grouped by subject and chapter, showing prerequisite order, mastery percentage (`P(L)`), and already-mastered skills pruned by the diagnostic result.
3. Use the status filter tabs (*Ưu tiên học*, *Chưa đánh giá*, *Đã đạt*) to locate the next recommended milestone.

`[Insert Figure 66: Student Portal – Personalized DAG Learning Roadmap]`

**Step 4 – [Academic Manager] Run 4×3 Matrix Placement & Set Weekly Schedule**
1. Sign in as **Academic Manager** and open **"Xếp lớp Đầu vào & Phân cụm AI"**.
2. Click **"Chạy Mô Phỏng Ma Trận 12 Lớp (Preview)"** to inspect the 4 Domains × 3 Tiers distribution (preserving existing enrollments and auto-splitting cohorts above 20 students), then click **"Phê Duyệt & Xuất Bản 12 Lớp (Publish)"**.
3. Open **"Lớp học, Lịch học & Phân công GV"**, assign a teacher to each class (**"Xác Nhận Phân Công"**), and add weekly room time slots. If a room or teacher overlaps another class, the system blocks the save with a conflict alert (`409 Conflict`).

`[Insert Figure 67: Academic Manager – 4×3 Matrix Placement & Weekly Schedule Assignment]`

**Step 5 – [Student] Check Assigned Classes & Offline Timetable**
1. Return to the **Student** portal and open **"Thời khóa biểu & Điểm danh"**.
2. Verify the assigned class names, room numbers, assigned teachers, and upcoming offline review session dates.

`[Insert Figure 68: Student Portal – Assigned Classes & Weekly Offline Timetable]`

---

### 3.4 Workflow 3 – Adaptive P-L-A-R Study, Socratic AI Tutoring & Knowledge Moderation

- **Purpose**: Guide students through 4-step P-L-A-R mastery learning, Socratic AI hints, and SM-2 mistake reviews while allowing Teachers and the Academic Director to curate materials and moderate AI knowledge.
- **Participating Actors**: Student, Socratic AI Engine, Teacher, Academic Director.

**Step 1 – [Student] Complete P-L-A-R Steps 1 (Preview) & 2 (Learn)**
1. On **"Lộ trình của tôi"**, select an unlocked milestone to open the P-L-A-R learning studio.
2. In **Step 1 (Preview)**, answer the 3 quick-check warm-up questions and submit to unlock theory.
3. In **Step 2 (Learn)**, read the core concept notes and watch at least **80%** of the lesson video; the video progress bar turns green and unlocks Step 3.

`[Insert Figure 69: Student Portal – P-L-A-R Preview & Learn (80% Video Gate) Screen]`

**Step 2 – [Student] Complete P-L-A-R Steps 3 (Apply) & 4 (Reflect)**
1. In **Step 3 (Apply)**, solve adaptive ZPD practice questions one by one (or practice directly via **"Luyện tập"** on the sidebar). Submitting in under 5 seconds displays a rapid-guessing warning without increasing mastery; 3 consecutive wrong answers trigger a **Remedial** micro-lesson.
2. Once mastery reaches **85%**, proceed to **Step 4 (Reflect)**, complete the short reflection check, and click **"Hoàn Thành Chặng & Mở Khóa Chặng Kế Tiếp"**.

`[Insert Figure 70: Student Portal – P-L-A-R Apply (ZPD / Remedial) & Reflect Completion]`

**Step 3 – [Student] Ask the Socratic AI Tutor**
1. While stuck on a question, click **"Hỏi Gia sư AI"** directly below the problem (or click **"Gia sư AI"** on the left sidebar).
2. Type your reasoning or click a suggested prompt. The AI streams step-by-step guiding hints cited from textbook chunks without revealing the answer letter (`A/B/C/D`).
3. If an item contains an error, click **"Báo lỗi & Đổi câu"** to flag it for teacher review.

`[Insert Figure 71: Student Portal – Socratic AI Tutor Streamed Hint Interface]`

**Step 4 – [Student] Review Due Mistakes (SM-2 Spaced Repetition)**
1. Click **"Lịch sử làm bài"** on the left sidebar and open the **"Sổ Tay Câu Làm Sai & Lịch Nhắc Ôn Tập Định Kỳ"** (*Sổ tay ôn tập thông minh*) tab.
2. Answer the due isomorphic variant questions. Correct answers expand the next review interval automatically (`1 → 3 → 7 days`, marking **`MASTERED`** after 3 consecutive correct reviews); incorrect answers reset the interval to `1 day`.

`[Insert Figure 72: Student Portal – Mistake Notebook & SM-2 Isomorphic Review]`

**Step 5 – [Teacher → Academic Director] Moderate Flagged Questions & AI Explanations**
1. **Teacher**: Open **"Kiểm duyệt gia sư AI"** on the left sidebar to review questions or AI hints flagged by students in Step 3 (`"Báo lỗi & Đổi câu"`), verify the error, and submit a proposed fix to the solution or thinking-trap hint.
2. **Academic Director**: Open **"Kiểm duyệt Gia sư AI"**, review the teacher's proposed correction, and approve the official override so the Socratic AI RAG knowledge base serves accurate guidance in subsequent student sessions.

`[Insert Figure 73: Teacher & Academic Director – Flagged Question & AI Knowledge Moderation]`

---

### 3.5 Workflow 4 – Proctored Mock Examination & Post-Hoc Integrity Audit

- **Purpose**: Deliver official 120-question / 150-minute V-ACT mock exams with browser proctoring and let Teachers audit flagged submissions before releasing scores.
- **Participating Actors**: Student, Proctoring Engine, Teacher.

**Step 1 – [Student] Select Exam, Grant Webcam & Start Fullscreen Mode**
1. Expand **"Kiểm tra & Thi thử"** on the left sidebar and click **"Thi thử V-ACT"**.
2. Select an official **120-question / 150-minute** mock exam, grant browser **Webcam** permission during the pre-exam check, and click **"Bắt Đầu Thi Thử (120 Câu)"** to enter fullscreen mode and start the countdown timer.

`[Insert Figure 74: Student Portal – Pre-Exam Webcam Check & Start Mock Exam Screen]`

**Step 2 – [Student] Complete the 120-Question Proctored Exam**
1. Navigate across the 3 V-ACT sections (40 Language, 30 Math/Logic, 50 Problem Solving) using the question palette while the system captures compressed webcam snapshots (`< 300 KB`) periodically in the background.
2. Avoid switching tabs or exiting fullscreen—each departure shows a fullscreen warning modal (**"Quay Lại Toàn Màn Hình & Tiếp Tục Thi"**) and increments the violation counter (`1/3`, `2/3`, `3/3`). Exceeding 3 departures flags the attempt as **`UNDER_REVIEW`** upon submission.

`[Insert Figure 75: Student Portal – 120-Question Fullscreen Exam Room & Proctoring Warning]`

**Step 3 – [Student] Submit & View Score Breakdown (or Under-Review Notice)**
1. Click **"Nộp bài"** → **"Nộp bài & Chấm điểm"** in the confirmation modal (or wait for the 150-minute timer to expire).
2. For clean attempts (`<= 3` departures), view the 3-section score report (`/400`, `/300`, `/500`) and review missed questions (also pushed to the Mistake Notebook). Flagged attempts display the **`UNDER_REVIEW`** pending notice until a teacher audits them.

`[Insert Figure 76: Student Portal – Mock Exam 3-Section Score Breakdown / Under-Review Notice]`

**Step 4 – [Teacher] Audit Flagged Submissions**
1. Sign in as **Teacher**, open **"Lớp học & Tiến độ"**, and switch to the **"Kiểm Tra Bài Thi Bất Thường"** tab.
2. Click any submission marked **`UNDER_REVIEW`** to open the audit modal showing tab-departure timestamps and captured webcam snapshots.
3. Enter a review note and click **"Xác nhận Công nhận Bài thi"** to release the official score or **"Xác nhận Hủy Bài thi Vi phạm"** to invalidate the attempt.

`[Insert Figure 77: Teacher Portal – Proctoring Audit Modal (Webcam Evidence & Verdict)]`

---

### 3.6 Workflow 5 – Competency Analytics, Offline Micro-Group Workshops & 3-Tier Early Warnings

- **Purpose**: Turn online learning telemetry into score forecasts, class mastery heatmaps, 3–5 student offline workshops, and coordinated 3-tier early warning interventions across all roles.
- **Participating Actors**: System Background Workers, Student, Parent, Teacher, Academic Manager, Academic Director, Administrator.

**Step 1 – [Student & Parent] Check Score Forecast (95% SEM) & Study Progress**
1. **Student**: Open **"Báo cáo học tập"** on the left sidebar to inspect the projected V-ACT score range (95% SEM confidence interval), mastery trend chart, and high-ROI revision topics.
2. **Parent**: Open **"Tổng quan đồng hành"** and **"Tiến độ & Kết quả của con"** (on Web or the Companion Mobile App) to monitor readiness index, weekly study hours, recent scores, and assigned teacher contact details.

`[Insert Figure 78: Student Score Forecast (95% SEM) & Parent Progress Dashboard (Web/Mobile)]`

**Step 2 – [Teacher] Inspect Class Heatmap, Cluster 3–5 Student Micro-Groups & Dispatch Worksheets**
1. Sign in as **Teacher** and open **"Lớp học & Tiến độ"** → tab **"Tiến Độ Học Tập Theo Chuyên Đề"**.
2. Select a class to view the skill mastery heatmap and identify red/yellow skills below 50% mastery.
3. Click the yellow button **"Xếp Nhóm Học Tập (3–5 Em)"**, then click **"Tự Động Xếp Nhóm Theo Chuyên Đề"** to group students with shared skill gaps into 3–5 student tables and dispatch targeted remedial worksheets for the offline workshop.

`[Insert Figure 79: Teacher Portal – Class Mastery Heatmap & 3–5 Student Micro-Group Worksheet Dispatch]`

**Step 3 – [Teacher] Record Offline Session Attendance**
1. Open **"Thời khóa biểu & Điểm danh"** on the left sidebar and click **"Điểm danh"** on the current offline session.
2. Mark each student's status (**Có mặt**, **Đi muộn**, **Vắng mặt**, or **Nghỉ có phép**) and click **"Lưu điểm danh"**. Recording 2 or more unexcused absences automatically emits an attendance warning.

`[Insert Figure 80: Teacher Portal – Offline Session Attendance Marking Screen]`

**Step 4 – [Teacher → Academic Manager & Parent] Handle 3-Tier Early Warnings**
1. **Teacher**: Open **"Lớp học & Tiến độ"** → tab **"Học Sinh Cần Hỗ Trợ"**, review active Tier 1–2 alerts (`YELLOW`, `RED`, `UNREALISTIC_GOAL`), record an intervention note, and update the status.
2. **Academic Manager**: For overdue (> 7 days) or critical Tier-3 alerts, open **"Cảnh báo Cấp 3 & Họp 3 bên"**, review student history, and schedule/confirm a 3-way consultation meeting.
3. **Parent**: Open **"Cảnh báo & Trao đổi Giáo viên"** to read the alert details, view teacher notes, and confirm attendance for the 3-way meeting.

`[Insert Figure 81: 3-Tier Early Warning Resolution (Teacher, Academic Manager & Parent Views)]`

---

### 3.7 Workflow 6 – Academic Content Publishing & Multi-Campus Platform Governance

- **Purpose**: Maintain the official V-ACT curriculum DAG, textbooks, and exam bank while providing cross-campus academic oversight and system-wide IAM/payment administration.
- **Participating Actors**: Teacher, Academic Director, Administrator.

**Step 1 – [Teacher & Academic Director] Author Curriculum DAG & Textbooks (SGK)**
1. Open **"Khung chương trình"** (Teacher) or **"Quản lý Khung Chương trình"** (Academic Director) to organize subjects, chapters, skills, and prerequisite links (the system runs a Tarjan cycle check to keep the DAG acyclic).
2. Expand **"Sách giáo khoa (SGK)"** to ingest PDF chapters (**"2. Nạp Tài Liệu SGK"**), edit structured lessons (**"3. Studio Biên Soạn SGK"**), and publish canonical textbooks (**"1. Sách Giáo Khoa Chuẩn"**).

`[Insert Figure 82: Curriculum DAG Management & Textbook (SGK) Authoring Studio]`

**Step 2 – [Teacher & Academic Director] Parse & Publish Exams (AI Bloom)**
1. Expand **"Đề thi & AI Bloom"** on the left sidebar and open **"2. Parse PDF & AI Bloom"** to upload raw exam PDFs for automated question extraction and Bloom-level tagging.
2. Refine questions in **"3. Studio Biên Soạn Đề"**, then approve and publish official diagnostic or 120-question mock exams in **"1. Kho Đề & Xem Đề Thi"**.

`[Insert Figure 83: Exam PDF Parsing, AI Bloom Tagging & Official Exam Bank Publishing]`

**Step 3 – [Academic Director & Admin] Cross-Campus Supervision & System IAM**
1. **Academic Director**: Open **"Tổng quan Các Cơ sở"**, inspect the read-only **All-Campuses (`ALL`)** comparative table, and click **"Xem lớp cơ sở này"** to drill down into any branch (or **"Quay lại Tất cả các cơ sở"** to return).
2. **Administrator**: Open **"Quản trị Định danh & IAM"** (and **"Giám sát Đa Cơ sở (Multi-Campus)"** / **"Đối soát Cổng Thanh toán PayOS"**) to provision multi-role accounts, manage RBAC and campus records, and reconcile payment transactions.

`[Insert Figure 84: Academic Director Cross-Campus Comparison & Admin IAM Governance Console]`

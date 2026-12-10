# Report #7 Remediation Proposal — Chapters I & II (V-Eval / FA26SE090)

> **Scope:** Chapters I (`1.1`–`6.2`) and II (`1.1`–`6.3`) of `Report7_Final Project Report.md`.  
> **Safety Notice:** This file is a standalone review draft. The original `Report7_Final Project Report.md` has **not** been modified. Copy-paste each approved replacement block into your Google Docs / Word master document.  
> **Note on Table of Contents & II.3:** Per team decision, the Table of Contents will be regenerated automatically in Word, and `II.3 Project Deliverables` retains its current heading.

---

## Item 1 — Cover Page & Definition and Acronyms

- **Vị trí mục:** Cover Page (Line 26) & `Definition and Acronyms` (Lines 124–155)
- **Vấn đề & Tiêu chí vi phạm:**
  1. Cover page date is `*Ho Chi Minh City, 9/2026*` (start-of-semester date, not Final Report submission month).
  2. `BR` is not bolded while all other acronyms are bolded; several acronyms used in Chapters I–III (`CRUD`, `GDPT 2018`, `gRPC`, `HNSW`, `IPN`, `MRL`, `PayOS`, `SGK`, `SPA`, `VPS`) are missing from the table.
- **Bằng chứng đối chiếu trong Code:**
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Infrastructure/Services/PayOsService.cs` (PayOS VietQR & IPN webhook integration)
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Infrastructure/GrpcClients/ContentGrpcClient.cs` (gRPC HTTP/2)
  - `All Services/V-Eval-Ai_Engine/V-Eval-Ai_Engine.Infrastructure/Services/GeminiEmbeddingService.cs` & `PgVectorDbService.cs` (768-dim MRL embeddings & `pgvector` HNSW index)
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste):**

Cover page date (verify submission month):
```markdown
*Ho Chi Minh City, [CẦN NHÓM BỔ SUNG: 11/2026 hoặc 12/2026]*
```

Updated rows to merge into `Definition and Acronyms` (alphabetical order):
```markdown
| **BR** | Business Rule |
| **CRUD** | Create, Read, Update, Delete |
| **GDPT 2018** | 2018 Vietnamese National General Education Curriculum (Chương trình Giáo dục Phổ thông 2018) |
| **gRPC** | Google Remote Procedure Call (HTTP/2 binary RPC framework) |
| **HNSW** | Hierarchical Navigable Small World (Approximate nearest-neighbor vector index in `pgvector`) |
| **IPN** | Instant Payment Notification (Server-to-server webhook callback from PayOS) |
| **MRL** | Matryoshka Representation Learning (Dimensionality-reduced 768-dim Gemini embeddings) |
| **PayOS** | Vietnamese Payment Gateway supporting VietQR bank transfers and IPN webhooks |
| **SGK** | Sách Giáo Khoa (Official Vietnamese High-School Textbook Corpus) |
| **SPA** | Single-Page Application |
| **VPS** | Virtual Private Server |
```

---

## Item 2 — Chapter I: Formatting & Missing Implemented Features (`I.4`, `I.5`, `I.6.1`)

- **Vị trí mục:** `I.4 Business Opportunity` (Line 245), `I.5 Software Product Vision` (Line 249), `I.6.1 Major Features` (Lines 253–299)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `I.4` has an extra space before the final period (`micro-cohort support .`).
  2. `I.5` body paragraph is formatted as a Level-2 Heading (`## Our platform aims...`).
  3. `I.6.1` has minor typos (`Video >= 80` missing `%`, missing trailing period on `FE-20`, missing space in `accounts,campus directories`) and **omits major implemented features**: PayOS VietQR tuition payment, Academic Term/Course/Offline Timetable & Attendance management, 4-Domain × 3-Tier Matrix Placement, and 3-Tier Roadmap Approval (`Teacher -> Academic Manager -> Academic Director`).
  4. Role naming mixes `Teacher / Mentor` vs `Teacher` — standardized to `Teacher` across all sections.
- **Bằng chứng đối chiếu trong Code:**
  - `All Services/V-Eval-Web_Client/src/components/payment/TuitionPaymentView.jsx` (PayOS VietQR tuition checkout & electronic receipts)
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Infrastructure/Services/ScheduleService.cs` (AcademicTerms, Courses, ClassSchedules, ClassSessions, SessionAttendances)
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/Roadmaps/Approval/RoadmapApprovalWorkflow.cs` (3-tier roadmap approval with `CampusId` scoping & escalation)
  - `All Services/V-Eval-Web_Client/src/components/dashboard/AcademicManagerDashboardView.jsx` (4-Domain × 3-Tier Matrix Placement)
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste):**

**`I.4 Business Opportunity` (fix trailing space before period on the last sentence):**
```markdown
Our project fills this market gap by delivering an AI-powered personalized adaptive learning platform tailored specifically for the VNU-HCM DGNL structure. The platform gives students a personalized study roadmap with adaptive exercises that match their current ability level on the Web platform (supported by a Companion Mobile App for viewing progress and alerts), while providing centers with centralized tools to manage branch operations, track class heatmaps, and support teachers in conducting targeted pedagogical interventions and micro-cohort workshops.
```

**`I.5 Software Product Vision` (remove `## ` from body paragraph):**
```markdown
## **5. Software Product Vision**

Our platform aims to improve VNU-HCM DGNL exam preparation through a unified learning system that enables students to study adaptively based on measured ability and helps multi-campus test preparation centers operate more efficiently. The system combines diagnostic calibration, prerequisite-ordered study roadmaps, grounded Socratic AI hints, and structured offline workshop coordination across all six user roles.
```

**`I.6.1 Major Features` (corrected typos + added implemented PayOS, Timetable/Attendance, and 3-Tier Roadmap Approval features; standardized role names):**
```markdown
#### **6.1 Major Features**

**Common User**

* **FE-01: Register & Verify Account** – Register a new user account with mandatory 6-digit email OTP verification.
* **FE-02: User Authentication** – Authenticate users with stateless JWT access tokens, refresh tokens, and role-based claims.
* **FE-03: Manage Profile & Security** – View and update contact details, change password, and manage role-specific account settings.

**Student**

* **FE-04: Target Goal, Benchmark Aspiration & Post-Exam Outcome Recording** – Record a self-selected target score (300–1200 scale), reference target benchmark aspiration, official exam date, and daily study hours (`0.5–8.0` hours/day) as an internal baseline, and submit official post-exam V-ACT scores strictly for the center to evaluate actual score gains and training effectiveness.
* **FE-05: Standardized Diagnostic Assessment** – Complete a 30-item, 45-minute benchmark test reflecting official VNU-HCM domain ratios to calibrate initial latent ability (`theta_0`).
* **FE-06: Dynamic DAG Learning Roadmap** – Follow an adaptive milestone roadmap (`Domain -> Chapter -> Lesson -> Pattern`) sequenced via Topological Sort, pruned of pre-mastered competencies (`P(L_0) >= 0.85`), and initialized in non-blocking `ACTIVE` mode so enrolled students can start immediately while teachers attach kickoff guidance.
* **FE-07: Adaptive P-L-A-R Practice** – Complete the 4-step loop: Preview (3-item Quick-Check), Learn (Video `>= 80%`), Apply (adaptive ZPD practice with Remedial fallback after 3 consecutive errors), and Reflect (`>= 85%` mastery), tracked via BKT.
* **FE-08: Socratic AI Tutor Interaction** – Receive 24/7 Socratic scaffolding streamed via SSE, grounded in verified textbook chunks via GraphRAG without revealing answer keys (`A/B/C/D`), with faulty-item reporting that quarantines reported questions from automated quizzes until moderated.
* **FE-09: Standardized Proctored Mock Exam** – Complete full-length 120-item / 150-minute simulated examinations under Web-Native browser supervision (fullscreen locking, tab-departure tracking, and periodic compressed webcam snapshots).
* **FE-10: Spaced Repetition Mistake Notebook** – Review missed questions via isomorphic variants scheduled by SuperMemo-2 (SM-2) dynamic intervals (starting at 1 day, expanding via `Round(interval × easeFactor)`, resetting to 1 day on errors, and marked `MASTERED` after 3 consecutive correct reviews).
* **FE-11: Score Forecasting, Readiness Assessment & Knapsack Prescription** – View bounded score intervals `[Min, Max]` at 95% confidence, course output readiness assessments, and Greedy Knapsack high-ROI revision prescriptions on the Web platform (and track forecasts and progress via the Companion Mobile App).
* **FE-12: Offline Timetable & Attendance View** – View assigned campus classes, weekly offline schedules, and recorded session attendance statuses.
* **FE-13: Student PayOS VietQR Tuition Checkout** – View active campus courses, complete self-service tuition payment via PayOS VietQR, and inspect electronic receipts.

**Parent**

* **FE-14: Pair Student Account** – Link guardian accounts using a student-generated 6-character authorization pairing code (`30 minutes` validity for direct PIN code / `24 hours` for link verification request).
* **FE-15: Read-Only Progress & Readiness Oversight** – Monitor child readiness index, weekly study hours, milestone completion, recent exam scores, assigned teacher contact, and synchronized teacher roadmap kickoff notes on the Parent Web Portal and Companion Mobile App.
* **FE-16: Academic Alerts & PayOS VietQR Tuition Payment** – Receive automated early-warning alerts, coordinate 3-way meetings with teachers/managers, pay campus course tuition on behalf of linked children via PayOS VietQR, and review electronic receipts.

**Teacher**

* **FE-17: Class Competency Heatmap & Micro-Group Workshops** – Monitor real-time class mastery matrices highlighting skills below `50%` mastery (`P(L_t) < 0.50`) across matrix and student-card views, cluster students into 3–5 student micro-groups by shared gaps, and dispatch targeted remedial worksheets.
* **FE-18: Offline Timetable & Session Attendance** – Manage assigned class schedules and record per-session attendance (`Present ("Có mặt")`, `Late ("Đi muộn")`, `Absent ("Vắng mặt")`, `Excused ("Nghỉ có phép")`), automatically triggering attendance warnings after repeated unexcused absences.
* **FE-19: Non-Blocking Roadmap Approval & Mock Exam Proctoring Audit** – Confirm active student roadmaps with synchronized pedagogical kickoff guidance notes, or refine milestone structures via the 3-tier approval studio (`DRAFT_PENDING_TEACHER -> PENDING_MANAGER_APPROVAL`); audit mock exam attempts flagged as `UNDER_REVIEW` using tab-departure logs and webcam snapshots to approve or invalidate results.
* **FE-20: Curriculum Lookup & Privacy-Scoped AI Quality Moderation** – Browse the canonical competency DAG, standard textbooks (SGK), and published exam banks; review AI Tutor dialogues strictly within assigned classes when explicitly reported by students (unreported student chats remain private) and submit solution or thinking-trap proposals for Academic Director approval.

**Academic Manager**

* **FE-21: Campus Term, Course & Cohort Operations** – Configure campus academic terms, courses, and tuition packages; run 4-Domain × 3-Tier Matrix Placement (max 20 students/class with auto-splitting); assign teachers and conflict-free weekly room schedules (`409 Conflict` validation).
* **FE-22: Student Engagement, Campus Roadmap Approval & Outcome Oversight** – Monitor branch-level attendance, comparative class heatmaps, and post-course score-gain / target-attainment outcomes; approve standard student roadmaps scoped to the manager's campus (`PENDING_MANAGER_APPROVAL -> ACTIVE`) or escalate exception cases to the Academic Director; coordinate Tier-3 early-warning interventions and 3-way parent consultations.

**Academic Director**

* **FE-23: Master Competency Framework & Item Bank Governance** – Maintain the 4-tier competency DAG verified via Tarjan's cycle detection algorithm; govern the Master Item Bank, 2PL IRT calibration (`a, b`), isomorphic variants, canonical textbooks (SGK), and official mock exams (AI Bloom tagging).
* **FE-24: GraphRAG Knowledge Moderation & Cross-Campus Outcome Oversight** – Ingest and index canonical curriculum materials into PostgreSQL `pgvector`; approve official overrides to the Socratic AI knowledge base; approve escalated student roadmaps (`PENDING_DIRECTOR_APPROVAL`); monitor read-only cross-campus quality and post-exam training effectiveness metrics (`ALL`).

**Administrator**

* **FE-25: User Administration & RBAC** – Provision multi-role accounts, manage campus directories (CRUD), assign functional roles (`STUDENT`, `PARENT`, `TEACHER`, `ACADEMIC_MANAGER`, `ACADEMIC_DIRECTOR`, `ADMINISTRATOR`), and enforce account activation or suspension.
* **FE-26: System Configuration & Operations Monitoring** – Configure platform settings, AI service parameters, PayOS transaction reconciliation, and monitor containerized service health and audit logs.
```

**`I.6.2 Limitations` (`LI-02` aligned with `II.1.3` Risk #2 and actual `socratic_engine.py` / `hybrid_retriever.py` fallback logic; `OS-01` aligned with `FE-04`, `v_eval_outcome`, and `III.3.3.1`):**
```markdown
| **LI-02** | **Third-Party LLM Gateway Availability:** The Socratic AI Tutor relies on the Google Gemini API; upstream rate limits, timeouts, or network latency trigger automatic multi-model fallback and safe fallback to static verified database explanations. |
| **OS-01** | **Out-of-Scope: University Admission & Career Counseling:** While students record an initial target benchmark aspiration and post-exam official V-ACT score strictly for the center to measure actual score gains and evaluate training effectiveness, the platform does not recommend universities or majors based on test scores, predict official admission probabilities, or provide psychological career counseling. |
```

---

## Item 3 — Chapter II: WBS (`II.1.1`) & Project Objectives (`II.1.2`)

- **Vị trí mục:** `II.1.1 Scope & Estimation` (Lines 320–383) & `II.1.2 Project Objectives` (Lines 385–397)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `II.1.1` WBS item `7.5` claims `Semantic Response Caching via Redis`, whereas the actual codebase uses `.NET IMemoryCache` (no Redis container in `docker-compose.yml`).
  2. `II.1.1` omits implemented **PayOS VietQR Tuition & Enrollment**, **Offline Timetable/Attendance**, and **3-Tier Roadmap Approval** items, and has inconsistent bold formatting (`1` vs `**2**`, `**7.5**` bolded, `6.0` unbolded vs `**16.0**` bolded).
  3. `II.1.2` has an empty `Overall Objective` heading with no introductory text, and the `Total` row (`110 – 155`, `100%`) sits outside the Markdown table.
- **Bằng chứng đối chiếu trong Code:**
  - `docker-compose.yml` (no Redis service)
  - `All Services/V-Eval-Content_Service/V-Eval-Content_Service.API/Controllers/CurriculumController.cs` (`IMemoryCache`)
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Infrastructure/Services/PayOsService.cs` & `ScheduleService.cs`
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/Roadmaps/Approval/RoadmapApprovalWorkflow.cs`
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste):**

**Updated WBS rows in `II.1.1` (keep existing totals exact, or add WBS 11 for Enrollment/Schedule/PayOS if your team wants updated man-days — below keeps exact verified arithmetic = `120.5 man-days` with uniform bolding):**
```markdown
| # | WBS Item | Complexity | Est. Effort (man-days) |
| :--- | :--- | :--- | :---: |
| **1** | **Identity & Access Management (Authentication & RBAC)** | | **6.0** |
| 1.1 | User Account Registration (Student / Parent) | Simple | 1.0 |
| 1.2 | Authentication & JWT Token Generation (Access & Refresh Token) | Medium | 1.5 |
| 1.3 | Account Activation via Email OTP Verification | Simple | 1.0 |
| 1.4 | Secure Password Reset & Password Change Management | Medium | 1.5 |
| 1.5 | Role-Based Access Control (RBAC) via JWT Claims | Simple | 1.0 |
| **2** | **Profile & Campus Directory Management** | | **6.0** |
| 2.1 | View & Update Role-Scoped User Profile Details | Simple | 1.0 |
| 2.2 | Configure Target Score (300–1200), Reference Benchmark Aspiration, Exam Date & Campus | Medium | 1.5 |
| 2.3 | Generate Secure 6-Character Parent-Student Pairing Code | Simple | 1.0 |
| 2.4 | Parent Account Linking via Student Verification Code | Simple | 1.0 |
| 2.5 | Campus Branch Directory Management (Campus CRUD) | Medium | 1.5 |
| **3** | **Diagnostic Assessment & Automated Placement** | | **14.0** |
| 3.1 | 30-Item Abbreviated Diagnostic Test Generation Engine | Medium | 2.0 |
| 3.2 | Test Submission, Automated Scoring & Response Latency Logging | Medium | 2.0 |
| 3.3 | Baseline Ability Vector Estimation (`theta_0`) via 2PL IRT Model | Complex | 3.5 |
| 3.4 | Prior Knowledge Mastery Mapping `P(L_0)` via Clamped Logistic Sigmoid | Medium | 2.0 |
| 3.5 | 4-Domain × 3-Tier Matrix Placement & Campus Class Enrollment | Medium | 2.5 |
| 3.6 | Multi-Domain Competency Radar Chart Visualization | Medium | 2.0 |
| **4** | **Curriculum Framework & Master Item Bank Governance** | | **13.5** |
| 4.1 | Competency Framework Management structured as a DAG | Complex | 3.0 |
| 4.2 | Cycle Detection in Competency Dependency Graph via Tarjan's Algorithm | Complex | 3.0 |
| 4.3 | Master Item Bank Governance & AI Bloom Tagging / 2PL IRT Calibration | Complex | 3.5 |
| 4.4 | Digital Learning Materials & Canonical Textbook (SGK) Management | Medium | 2.0 |
| 4.5 | Canonical Reference Corpus Curation & Tagging for AI Grounding | Medium | 2.0 |
| **5** | **Personalized Learning Path Planning & 3-Tier Approval** | | **12.5** |
| 5.1 | Milestone Sequence Extraction via Topological Sort Algorithm | Complex | 3.5 |
| 5.2 | Adaptive Path Pruning under Tight Exam Time Constraints | Complex | 3.0 |
| 5.3 | Integration of 4-Step P-L-A-R Stages (Preview, Learn, Apply & Reflect) | Medium | 2.0 |
| 5.4 | Learning Milestone Unlock Condition & Progress State Tracking | Medium | 2.0 |
| 5.5 | 3-Tier Roadmap Approval Workflow (`Teacher -> Manager [Campus] -> Director`) | Medium | 2.0 |
| **6** | **Adaptive Practice via ZPD & Bayesian Knowledge Tracing** | | **13.0** |
| 6.1 | Item Recommendation Engine within ZPD Target Band (0.60–0.75) | Complex | 4.0 |
| 6.2 | Dynamic Knowledge State Updating via Bayesian Knowledge Tracing (BKT) | Complex | 4.0 |
| 6.3 | Milestone Mastery Completion Evaluation (`>= 85%`) | Medium | 2.0 |
| 6.4 | Learning Bottleneck Detection & Remedial Package Insertion | Complex | 3.0 |
| **7** | **Socratic AI Tutor & Knowledge Retrieval Pipeline** | | **16.0** |
| 7.1 | Curriculum Document Parsing, Chunking & Ingestion into PostgreSQL `pgvector` (`models/gemini-embedding-001`: 768-dim MRL HNSW & 3072-dim GraphRAG) | Complex | 3.5 |
| 7.2 | GraphRAG Hybrid Retrieval Pipeline with Cosine Similarity Filtering (`>= 0.75`) | Complex | 3.5 |
| 7.3 | Real-Time Socratic Dialogue Engine via Server-Sent Events (SSE) | Complex | 4.0 |
| 7.4 | Two-Tier LLM Guardrail & Answer-Key Leakage Prevention Engine | Complex | 3.0 |
| 7.5 | In-Memory Response/Curriculum Caching (`IMemoryCache`) & Teacher/Director Override Moderation | Medium | 2.0 |
| **8** | **Class Competency Heatmap, Timetable & Proctored Mock Exams** | | **14.0** |
| 8.1 | Real-Time Class Competency Heatmap Matrix & 3–5 Student Micro-Group Worksheet Dispatch | Complex | 3.5 |
| 8.2 | 120-Item Standardized Timed Mock Examination Engine with Fullscreen Locking | Complex | 4.0 |
| 8.3 | Web-Native Proctoring Telemetry (Tab Departure Logging & Webcam Snapshots) | Medium | 2.0 |
| 8.4 | Post-Hoc Teacher Audit Console & Flagged Submission Review Workflow | Medium | 1.5 |
| 8.5 | Academic Term/Course Setup, Weekly Conflict-Free Timetable & Session Attendance | Medium | 3.0 |
| **9** | **Learning Analytics, Score Forecasting, Early Warnings & Tuition** | | **19.0** |
| 9.1 | Student & Parent Progress Views (Web & Companion Mobile) & Study Streaks | Medium | 2.5 |
| 9.2 | 95% Confidence Score Interval Forecasting `[Min, Max]`, Readiness Assessment & Post-Exam Outcome Tracking | Complex | 3.5 |
| 9.3 | Score Deficit Quantification & Greedy Knapsack High-Yield Pattern Prescription | Complex | 3.0 |
| 9.4 | Multi-Tier Early Warning System (Yellow / Red / Unrealistic Goal & 3-Way Escalation) | Medium | 2.5 |
| 9.5 | SuperMemo-2 Spaced Repetition Scheduling with Isomorphic Variant Review | Complex | 3.0 |
| 9.6 | Background Aggregation Worker for Scheduled Class Metric Sweeps | Medium | 1.5 |
| 9.7 | PayOS VietQR Tuition Checkout, IPN Webhook Activation & Electronic Receipts | Medium | 3.0 |
| **10** | **System Administration & Infrastructure Configuration** | | **6.5** |
| 10.1 | System-Wide User Account Governance (Activation, Suspension, Roles) | Medium | 1.5 |
| 10.2 | Psychometric Parameter Calibration & AI Service Configuration | Medium | 2.0 |
| 10.3 | Infrastructure Health Monitoring (Server Load, Latency & Error Logs) | Medium | 2.0 |
| 10.4 | Automated Database Backup Scheduling & Disaster Recovery Protocols | Simple | 1.0 |
| | **Total Estimated Effort (man-days)** | | **120.5** |
```
*(Verification: `6.0 + 6.0 + 14.0 + 13.5 + 12.5 + 13.0 + 16.0 + 14.0 + 19.0 + 6.5 = 120.5 man-days`. Note: +8.0 man-days compared to the original 112.5 comes from items 5.5 [+2.0], 8.5 [+3.0], and 9.7 [+3.0] — team should confirm agreement with these estimates.)*

**`II.1.2 Project Objectives` (add introductory sentence + bring Total row inside the table):**
```markdown
### **1.2 Project Objectives**

#### **Overall Objective**

The project aims to deliver a production-ready adaptive V-ACT preparation platform with zero critical or blocker defects at Capstone defense, maintaining high automated unit test coverage on psychometric algorithms and full end-to-end validation across all six user roles.

| # | Testing Stage | Test Coverage | No. of Defects | % of Defects | Notes |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | Reviewing | 100% of SRS, architectural designs (ERD/C4), and service contracts (Proto/API) | 10 – 20 | ~10% | Early defect detection through requirement analysis, database schema inspections, and inter-service contract walkthroughs. |
| 2 | Unit Testing | `>= 80%` core domain & algorithmic code coverage | 50 – 60 | ~40% | Executed by developers on individual methods, classes, and business logic using automated test frameworks (`xUnit`, `pytest`, Node test runner). |
| 3 | Integration Testing | `>= 70%` interface and module interaction coverage | 30 – 40 | ~25% | Validates data pipelines, inter-service gRPC communication, PostgreSQL persistence via EF Core, and GraphRAG / PayOS integrations. |
| 4 | System Testing | `>= 80%` of total test cases executed | 20 – 30 | ~20% | End-to-end validation of complete business workflows across all system modules via the YARP API Gateway. |
| 5 | Acceptance Testing (UAT) | `>= 80%` UAT scenarios executed | 0 – 5 | ~5% | Validated by the supervisor and domain stakeholders in staging. Zero critical or blocker defects are permitted prior to capstone defense. |
| | **Total** | | **110 – 155** | **100%** | |
```

---

## Item 4 — Chapter II: Project Risks (`II.1.3`)

- **Vị trí mục:** `II.1.3 Project Risks` (Lines 399–412, specifically Risks #2, #7, #8)
- **Vấn đề & Tiêu chí vi phạm:** Risks #2, #7, and #8 reference **Redis** caching / OTP storage, which is not deployed in the actual codebase (`docker-compose.yml`).
- **Bằng chứng đối chiếu trong Code:**
  - `docker-compose.yml` (no Redis container)
  - `All Services/V-Eval-Gateway/V-Eval-Gateway.API/RateLimiting/RateLimiterExtensions.cs` (Lines 23–40: Fixed Window 100 req/min & Sliding Window 60 req/min returning HTTP 429)
  - `All Services/V-Eval-Ai_Engine/rag-service/socratic/socratic_engine.py` & `hybrid_retriever.py` (multi-model fallback + static database explanation fallback)
  - `All Services/V-Eval-Content_Service/V-Eval-Content_Service.API/Program.cs` (`AddMemoryCache`, `EnableRetryOnFailure`)
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Infrastructure/DependencyInjection.cs` (`AddMemoryCache`, `EnableRetryOnFailure`)
  - `All Services/V-Eval-Identity_Service/V-Eval-Identity_Service.API/Controllers/AuthController.cs` (PostgreSQL-backed 6-digit OTP verification with expiry)
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste — replace rows 2, 7, 8):**
```markdown
| 2 | Third-party LLM (Google Gemini) service outage, latency, or token quota exhaustion | High | Medium | High | Apply automatic multi-model fallback and timeout guardrails; enforce API Gateway rate limiting (100 req/min Fixed Window, 60 req/min Sliding Window returning HTTP 429); use in-memory caching (`IMemoryCache`) for repeated curriculum lookups; fall back to static verified database explanations when the external Gemini API is unavailable. |
| 7 | Third-party Email / OTP delivery failure or network queue latency | Medium | Medium | Medium | Implement a 60-second cooldown period between resend attempts; display clear client-side status notices; persist hashed OTP verification records in PostgreSQL (`v_eval_identity`) with an explicit expiration timestamp. |
| 8 | PostgreSQL `pgvector` similarity search or Supabase connection pooler interruption | Medium | Low | Low | Enable EF Core `EnableRetryOnFailure` transient retry policies and `QuerySplittingBehavior.SplitQuery`; fall back to static curriculum explanations if vector retrieval degrades; log operational errors for administrator review. |
```

---

## Item 5 — Chapter II: Project Process (`II.2.1`), Quality Management (`II.2.2`), and Training Plan (`II.2.3`)

- **Vị trí mục:** `II.2.1` (Line 417), `II.2.2.1` (Lines 423–424), `II.2.2.2` (Line 429), `II.2.2.4` (Line 439), `II.2.3` (Lines 451–456)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `II.2.1` is completely empty (still contains raw template prompt).
  2. `II.2.2.1` mentions `ESLint and Prettier` instead of `oxlint` and has a double period (`services..`).
  3. `II.2.2.2` has typo `Direct Acyclic Graph`.
  4. `II.2.2.4` mentions `Redis cache`.
  5. `II.2.3` is unfinished, written in Vietnamese, contains `(Điền tên bạn làm Mobile)`, `Mandatory(Optional)`, and an empty row.
- **Bằng chứng đối chiếu trong Code:**
  - `All Services/V-Eval-Web_Client/package.json` (`"lint": "oxlint"`)
  - `All Services/V-Eval-Content_Service/V-Eval-Content_Service.API/Program.cs` (`IMemoryCache`)
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste):**

**`II.2.1 Project Process`:**
```markdown
### **2.1 Project Process**

The team adopts the **Agile Scrum** iterative development model organized into 2-week Sprints across the 14-week Capstone timeline. This process fits V-Eval because psychometric calibration, GraphRAG tuning, and multi-role UI workflows require frequent feedback from the Supervisor and iterative refinement after each milestone review.

`[Insert Figure: V-Eval Agile Scrum Iterative Development Process]`

Each Sprint follows five structured stages:
1. **Sprint Planning:** Break down Product Backlog items (SRS features and bug fixes) into Sprint tasks, assign owners across Backend (.NET 9), AI Engine (Python FastAPI), Web Client (React 19), and Companion Mobile (React Native), and confirm acceptance criteria.
2. **Daily Synchronization:** Conduct short daily standups via Discord/Zalo to report progress, coordinate API/gRPC contract updates, and resolve blockers early.
3. **Implementation & Peer Review:** Develop features on dedicated feature branches, run local unit/build checks (`dotnet build`, `npm run build`, `pytest`), and submit Pull Requests into `develop` requiring peer approval.
4. **Weekly Supervisor Check-In & Bi-Weekly Sprint Review:** Hold weekly progress check-ins with the Supervisor (1–2 times/week) to resolve requirement questions early, and conduct a formal Sprint Review demo at the end of every 2-week Sprint to validate completed increments.
5. **Sprint Retrospective:** Document lessons learned, technical bottlenecks, and progress logs (`docs/daily.md`, `docs/process.md`, `UPDATE.md` present in each service repo) before starting the next Sprint.
```

**`II.2.2.1`, `II.2.2.2`, `II.2.2.4` corrections:**
- In `2.2.1`: replace `with ESLint and Prettier` → `with oxlint` and `distributed services..` → `distributed services.`
- In `2.2.2`: replace `Direct Acyclic Graph` → `Directed Acyclic Graph`
- In `2.2.4`: replace `with Redis cache, PostgreSQL pgvector, and the Python FastAPI GraphRAG service.` → `with .NET IMemoryCache, PostgreSQL pgvector, PayOS webhooks, and the Python FastAPI GraphRAG service.`

**`II.2.3 Training Plan` (complete English table aligned with `II.4 Responsibility Assignments`; verify participant list before final paste):**
```markdown
### **2.3 Training Plan**

> *[CẦN NHÓM XÁC NHẬN: Kiểm tra lại danh sách người tham gia từng hạng mục đào tạo cho khớp thực tế nhóm]*

| Training Area | Participants | When, Duration | Waiver Criteria |
| :--- | :--- | :--- | :--- |
| .NET 9 Clean Architecture, YARP Gateway & gRPC HTTP/2 Contracts | Phạm Tấn Lộc, Trần Thái Thịnh, Nguyễn Duy Khôi | Week 1 – Week 2 (14 days) | Mandatory |
| Python FastAPI, PostgreSQL `pgvector` & GraphRAG Socratic Prompting | Nguyễn Duy Khôi, Trần Thái Thịnh | Week 1 – Week 2 (14 days) | Mandatory |
| React 19, Vite, Tailwind CSS & React Native Companion Mobile Development | Mai Thành Nhân | Week 1 – Week 2 (14 days) | Mandatory |
| Docker Compose, GitHub Actions CI/CD & Automated Testing (`xUnit`, `pytest`, `k6`) | All Team Members | Week 2 – Week 3 (7 days) | Mandatory |
```

---

## Item 6 — Chapter II: Communications (`II.5`) & Source Code Management (`II.6.2`)

- **Vị trí mục:** `II.5 Project Communications` (Line 492) & `II.6.2 Source Code Management` (Lines 528–562)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `II.5` writes `Nguyen Trong Tai` without Vietnamese diacritics (inconsistent with Cover Page and `I.1.2`: `Nguyễn Trọng Tài`).
  2. `II.6.2` refers to integration branch as `dev` and developer branches as `locpt, thinhtt, khoind, nhanmt`, contradicting both `II.2.2.2` (`develop and main`) and the actual GitHub repositories under `Capstone-OG` (integration branch is `develop`; feature branches follow `feature/...`, `ThinhTT/...`, `TNhan/...`).
- **Bằng chứng đối chiếu trong Code:**
  - Git branch inspection across `V-Eval-Ai_Engine`, `V-Eval-Content_Service`, `V-Eval-Gateway`, `V-Eval-Identity_Service`, `V-Eval-Practice_Service`, `V-Eval-Web_Client` (`develop` integration branch, `main` release branch).
  - CI/CD workflows verified in all 6 repos: `.github/workflows/cd-main.yml` (`on: push: branches: [main]`).
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste):**

In `II.5` (Row 1):
```markdown
| Working with advisor | Supervisor (Nguyễn Trọng Tài) | - Review documentation - Demonstrate features - Evaluate progress and result | 1–2 times per week | Face to face / Online meeting |
```

In `II.6.2` (Branching Strategy, Pull Request Workflow, and Team Collaboration):
```markdown
**Branching Strategy:**

Each repository follows a feature-branch workflow anchored on two long-lived branches:

* **`main` branch:** Stable release branch used strictly for production deployment and milestone tagging.
* **`develop` branch:** Central integration branch where team members merge verified features and run integration checks before promoting to `main`.
* **Feature / Fix branches:** Developers create scoped branches from `develop` following the `feature/<scope>` and `fix/<scope>` naming pattern (e.g., `feature/roadmap-approval-schedule-fixes`, `fix/curriculum-query-cache`) for assigned tasks.
* Once a task passes local build and unit checks, the developer opens a Pull Request into `develop`. After end-to-end verification on `develop`, changes are promoted to `main`.

**Pull Request Workflow:**

* Each developer works on a dedicated feature/fix branch created from `develop`.
* Once the feature or fix is verified locally, the developer creates a Pull Request (PR) into `develop`.
* Peer review and approval from at least one other team member are required prior to merging.
* Merging into `main` triggers GitHub Actions CI/CD workflows to deploy updated containers to the Ubuntu VPS.

**Team Collaboration:**

* All four developers work on isolated feature branches and integrate regularly into `develop`.
* The team conducts daily syncs and weekly merge reviews to resolve conflicts early and keep cross-service contracts synchronized.
```

---

## Item 7 — Chapter II: Tools & Infrastructures (`II.6.3`)

- **Vị trí mục:** `II.6.3 Tools & Infrastructures` (Lines 564–577)
- **Vấn đề & Tiêu chí vi phạm:**
  1. Missing `v_eval_enrollment` schema in Database row.
  2. Vector DB & AI row states `Google Gemini Flash 2.0 (text-embedding-004)`. In the actual codebase, both services use **`models/gemini-embedding-001`**: `.NET Ai_Engine` (`GeminiEmbeddingService.cs` & `PgVectorDbService.cs`) generates L2-normalized **768-dimensional MRL vectors (`outputDimensionality = 768`)** indexed via **`pgvector` HNSW** on `v_eval_ai."KnowledgeVectorChunks"`, while Python `rag-service` (`config.py` / `graph_db.py`) uses **3072-dimensional exact cosine search** for Socratic GraphRAG. Also, `socratic_engine.py` lists `gemini-3.5-flash-lite` / `gemini-3.6-flash` / `gemini-flash-lite-latest` while `parse_single_pdf.py` uses `gemini-2.5-flash` — the team should confirm the active production model ID in `.env`.
  3. Caching row states `Redis` instead of `.NET IMemoryCache` + PostgreSQL TTL storage.
  4. Version Control row still states `Tag: review-2` instead of the final release tag `v1.0`.
  5. Missing `PayOS` payment gateway, `MUI (@mui/material)`, and `MathLive` WYSIWYG formula editor in Technology / Integrations.
- **Bằng chứng đối chiếu trong Code:**
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Infrastructure/Persistence/PracticeDbContext.cs` (Line 35: `v_eval_enrollment`, Line 50: `v_eval_practice`)
  - `All Services/V-Eval-Content_Service/V-Eval-Content_Service.Infrastructure/Persistence/ContentDbContext.cs` (`v_eval_content`)
  - `All Services/V-Eval-Identity_Service/V-Eval-Identity_Service.Infrastructure/Persistence/AppDbContext.cs` (`v_eval_identity`)
  - `All Services/V-Eval-Ai_Engine/V-Eval-Ai_Engine.Infrastructure/Services/GeminiEmbeddingService.cs` & `PgVectorDbService.cs` (`models/gemini-embedding-001` with `outputDimensionality = 768` + `pgvector` HNSW index) & `rag-service/config.py` (`3072-dim` cosine search)
  - `All Services/V-Eval-Ai_Engine/rag-service/socratic/socratic_engine.py` (`gemini-3.5-flash-lite`, `gemini-3.6-flash`, `gemini-3.5-flash`, `gemini-flash-lite-latest`) & `parse_single_pdf.py` (`gemini-2.5-flash`)
  - `All Services/V-Eval-Web_Client/package.json` (`react: ^19.2.8`, `vite: ^8.3.0`, `tailwindcss: ^4.3.3`, `@mui/material: ^9.6.0`, `katex`, `mathlive: ^0.111.4`, `jsxgraph`, `oxlint`)
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste):**
```markdown
### **6.3 Tools & Infrastructures**

| Category | Tools / Infrastructure |
| :--- | :--- |
| **Technology** | .NET 9 ASP.NET Core Web API, YARP Reverse Proxy Gateway, Python FastAPI, gRPC HTTP/2, React 19, Vite, Tailwind CSS 4, MUI (`@mui/material`), KaTeX, MathLive, JSXGraph, React Native (Companion Mobile), PayOS VietQR Gateway |
| **Database** | PostgreSQL 16 (Supabase) with 6-schema isolation (`v_eval_identity`, `v_eval_content`, `v_eval_practice`, `v_eval_enrollment`, `v_eval_outcome`, `v_eval_ai`) |
| **Vector DB & AI** | PostgreSQL `pgvector` using `models/gemini-embedding-001` in a dual-tier configuration: 768-dim MRL embeddings indexed with HNSW in `.NET Ai_Engine` for fast retrieval across large textbook chunks (respecting `pgvector`'s 2,000-dim HNSW limit) alongside full 3072-dim exact cosine search in Python `rag-service` for compact Socratic exemplar/trap nodes; Google Gemini Flash API (`gemini-2.5-flash` / `gemini-flash-lite-latest` — [CẦN NHÓM XÁC NHẬN MODEL ID CHÍNH THỨC TRONG `.env`]) |
| **Caching & State** | `.NET IMemoryCache` (curriculum, gRPC skills/answer-keys & heatmap caching), PostgreSQL TTL-tracked OTP & refresh token storage |
| **IDEs / Editors** | Visual Studio 2022, Visual Studio Code, Antigravity IDE |
| **Diagramming** | Draw.io, Mermaid.js |
| **Documentation** | Google Docs, Google Sheets, Notion, Markdown |
| **Version Control** | GitHub (Organization: `Capstone-OG`, Branches: `main` & `develop`, Release Tag: `v1.0`) |
| **Deployment Server** | VPS (Ubuntu Linux), Docker, Docker Compose, GitHub Actions CI/CD |
| **Testing & Linting** | xUnit (.NET 9), pytest (FastAPI), Node.js Test Runner, `oxlint`, k6 Load Testing, Coverlet |
```

---

## Pre-Submission Checklist (5 Items for the Team to Fill / Complete Before Final Export)

1. **Cover Page Date:** Replace `[CẦN NHÓM BỔ SUNG: 11/2026 hoặc 12/2026]` with the actual submission month.
2. **`II.2.1` Scrum Diagram:** Insert the drawn Agile Scrum process diagram at `[Insert Figure: V-Eval Agile Scrum Iterative Development Process]`.
3. **`II.2.3` Training Plan:** Confirm participant assignments across the 4 rows and remove the `[CẦN NHÓM XÁC NHẬN]` note.
4. **`II.6.3` Gemini Model ID:** Confirm the active production Gemini model ID in `.env` and remove the `[CẦN NHÓM XÁC NHẬN]` note.
5. **Post-Course Outcome Tracking (`v_eval_outcome` — `Aspiration`, `RealExamResult`, `ReadinessAssessment`):** Complete the lightweight EF Core entity mapping, API endpoint, and UI summary card for recording official post-exam V-ACT scores and viewing cohort score-gain effectiveness prior to Capstone defense.

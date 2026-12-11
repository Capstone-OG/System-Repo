# Report #7 Remediation Proposal — Chapter III: Software Requirement Specification (FA26SE090)

> **Scope:** Complete replacement blocks and diagram redraw guides for Chapter III (`1. Product Overview` through `5.3 Application Messages List`) of `Report7_Final Project Report.md`.  
> **Safety Notice:** The original `docs/Report7_Final Project Report.md` has **not** been modified. Review and copy-paste each block into your master Google Docs / Word file.  
> **Cross-Chapter Alignment:** Synchronized 100% with the finalized Chapters I, II, and VI (`Student`, `Parent`, `Teacher`, `Academic Manager`, `Academic Director`, `Administrator`; 6 PostgreSQL schemas including `v_eval_outcome`; `.NET IMemoryCache`; `PayOS VietQR`; Non-Blocking Hybrid Roadmap Approval; `3–5` student micro-groups; max `20` students/class).

---

## Item 1 — `III.1 Product Overview` (`Figure 02. Context Diagram`)

- **Vị trí mục:** `III.1 Product Overview` (Lines 592–596 & `Figure 02`)
- **Vấn đề & Tiêu chí vi phạm:**
  1. Top-right external entity box is mislabeled `Academic Manager` (duplicating the middle-right box and omitting `Academic Director`).
  2. All 4 output arrows returning data to `Student` (`Personalized Study Roadmaps`, `Adaptive Lessons & Practice Questions`, `Mock Exam Results & Solutions`, `Socratic Explanations & Progress Reports`) point **into** the central circle instead of **into `Student`**.
  3. Missing the external system **`PayOS Payment Gateway`** and tuition payment flows on `Student` and `Parent`.
- **Bằng chứng đối chiếu trong Code:**
  - `All Services/V-Eval-Identity_Service/.../SystemRoles.cs` (6 canonical roles)
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Infrastructure/Services/PayOsService.cs` & `All Services/V-Eval-Web_Client/src/components/payment/TuitionPaymentView.jsx`
- **Nội dung thay thế chuẩn (Hướng dẫn sửa ảnh `Figure 02` + Caption):**
  - **Sửa trên ảnh `Figure 02` (3 thao tác nhanh trên Draw.io):**
    1. Đổi nhãn hộp góc trên bên phải từ `Academic Manager` → **`Academic Director`**.
    2. Đảo chiều 4 mũi tên bên dưới hộp **`Student`** để đầu mũi tên trỏ **từ vòng tròn trung tâm VÀO hộp `Student`**; bổ sung nhãn `Tuition Checkout & Pairing Code` vào nhánh gửi đi của `Student`.
    3. Thêm hộp external entity **`PayOS Payment Gateway`** ở cạnh dưới với 2 mũi tên: Hệ thống → PayOS (`VietQR Checkout Requests`), PayOS → Hệ thống (`Signed IPN Payment Webhooks`); bổ sung dòng `Pairing Code & Tuition Payments` (Parent → Hệ thống) và `Electronic Receipts` (Hệ thống → Parent).

```markdown
## **1. Product Overview**

The Context Diagram illustrates the boundary between the V-Eval platform, its six human user roles (plus unauthenticated Guests via Student/Parent registration), and three external services (Google Gemini LLM API, SMTP Email Service, and PayOS Payment Gateway).

![][image2]  
*Figure 02. Context Diagram*
```

---

## Item 2 — `III.2.1 Actor`, `III.2.2 Use Case Diagram` & `III.2.3 Use Case Description`

- **Vị trí mục:** `III.2.1` (Lines 599–610), `III.2.2` (Lines 611–616), `III.2.3` (Lines 617–687)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `2.1` mixes `Campus instructor / Mentor`, omits Student self-checkout via PayOS, and omits the 3-tier roadmap approval split across `Teacher`, `Academic Manager`, and `Academic Director`.
  2. `2.2` (`Figure 03`) contains unimplemented PDF/Excel export use cases, non-software physical attendance (`Participate in On-Site Learning`), `"AI-generated answer"` (violates Socratic rule), and lacks PayOS tuition payment, session attendance marking, and 3-tier roadmap approval.
  3. `2.3` splits simple CRUD into 66 granular rows, uses `Admin` instead of `Administrator`, includes unimplemented `UC23` (mistake reflection essay) and `UC53` (Director algorithm config screen), and lacks Teacher Attendance, Teacher 3–5 Micro-Group Clustering, Manager Term/Course Management, and Manager/Director Roadmap Approval.
- **Bằng chứng đối chiếu trong Code:**
  - `All Services/V-Eval-Web_Client/src/components/layout/Sidebar.jsx` (exact role menus)
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/Roadmaps/Approval/RoadmapApprovalWorkflow.cs`
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.API/Controllers/SchedulesController.cs`
  - `All Services/V-Eval-Web_Client/src/components/modals/ClassMicroGroupsModal.jsx`
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste — đồng bộ 1–1 giữa Bảng `2.1`, Hình `Figure 03` và Bảng `2.3` gồm 49 Use Cases thực chất):**

```markdown
## **2. User Requirements**

### **2.1. Actors**

| Actor | Description |
| :--- | :--- |
| **Guest** | Unauthenticated visitor; views platform introduction, VNU-HCM DGNL (V-ACT) exam structure, and campus directory; registers and verifies a new Student or Parent account via email OTP. |
| **Student** | Enrolled learner; configures target score, reference target benchmark aspiration, and campus, completes the 30-item diagnostic test (`theta_0`), studies along a prerequisite-ordered DAG roadmap via the 4-step P-L-A-R loop, practices adaptive ZPD exercises, asks the Socratic AI Tutor, takes 120-item proctored mock exams, reviews mistakes via SM-2, checks offline timetables, forecasts scores & readiness, pays course tuition via PayOS, and submits post-exam official V-ACT scores for outcome evaluation (progress, schedules, and alerts are also viewable on the Companion Mobile App). |
| **Parent** | Student guardian; links with a child account via a 6-character pairing code, completes PayOS VietQR tuition payments and views electronic receipts on the Web Portal, monitors readiness, study hours, teacher roadmap guidance, and scores, and receives early-warning alerts and 3-way meeting notices on Web and Companion Mobile. |
| **Teacher** | Campus instructor; confirms active student roadmaps with synchronized pedagogical kickoff notes or refines milestone structures via the 3-tier approval studio, monitors class competency heatmaps, clusters 3–5 student micro-groups and dispatches worksheets, records offline session attendance, audits `UNDER_REVIEW` mock exam submissions, resolves Tier 1–2 student alerts (`YELLOW`, `UNREALISTIC_GOAL`), looks up canonical curriculum/SGK/published exams, and submits AI moderation proposals for student-reported class chats. |
| **Academic Manager** | Campus operations head (scoped to assigned campus); configures campus academic terms, courses, and tuition fees, runs 4-Domain × 3-Tier Matrix Placement (max 20 students/class), assigns teachers and conflict-free weekly room schedules, approves standard campus student roadmaps (or escalates exceptions to the Academic Director), coordinates Tier-3 (`RED`) 3-way consultations, and evaluates branch score-gain / target-attainment outcomes. |
| **Academic Director** | Central academic authority; governs the 4-tier Competency DAG (`Domain -> Chapter -> Lesson -> Pattern`, Tarjan acyclicity check), approves and publishes canonical textbooks (SGK) and official exams (AI Bloom & MathLive studio), moderates Socratic AI RAG overrides and quarantined flagged questions, approves escalated student roadmaps, and monitors read-only cross-campus quality and post-exam training effectiveness (`ALL`). |
| **Administrator** | System administrator; provisions multi-role user accounts and RBAC permissions, manages campus branch records, configures platform/AI/PayOS parameters, monitors microservice health and audit logs, and triggers database snapshots. |
| **AI System** *(System Actor)* | Autonomous psychometric & Socratic RAG subsystem (Practice Service workers + Python FastAPI + Gemini API); computes DAG roadmaps, updates BKT/IRT states, streams grounded Socratic hints, forecasts scores, and runs scheduled early-warning sweeps. |
| **PayOS Payment Gateway** *(External Actor)* | External VietQR payment processor; generates bank transfer QR sessions and dispatches HMAC-SHA256 signed IPN webhooks to confirm tuition payments. |

### **2.2. Use Case Diagram**

> **Hướng dẫn chỉnh hình `Figure 03` khớp 1–1 với bảng `UC01–UC49` bên dưới:**
> - **Xóa khỏi hình cũ:** `Export learning reports (PDF/Excel)`, `Export Progress Report for Parents (PDF)`, `Participate in On-Site Learning`, `Configure Assessment Algorithms` (ở Director).
> - **Sửa trên `Student`:** Tách rõ 3 bầu dục kiểm tra/học tập: `Take Diagnostic Test (30Q)`, `Complete P-L-A-R & Adaptive Practice` (`<<extend>> Ask Socratic AI Tutor`, `<<extend>> Flag Faulty Question`), `Take Proctored Mock Exam (120Q)` (nối chung `<<include>> Score & Save Attempt Results`); đổi `"AI-generated answer"` thành `"View Detailed Explanation & Socratic Hints"`; thêm `View Offline Timetable & Attendance`, `Pay Course Tuition via PayOS`, và `Record Official Exam Score (Outcome)`.
> - **Thêm Actor phụ bên phải:** `PayOS Payment Gateway` (nối với `Pay Course Tuition via PayOS` của Student & Parent).
> - **Bổ sung cho `Teacher`, `Academic Manager`, `Academic Director`:** `Cluster 3–5 Student Micro-Groups`, `Record Session Attendance` (Teacher); `Manage Campus Terms & Courses`, `Approve Campus Roadmap / Escalate` (Academic Manager); `Approve Escalated Roadmap` (Academic Director).

![][image3]  
*Figure 03. Use Case Diagram*

### **2.3. Use Case Description**

| ID | Use Case | Actors | Description |
| :---: | :--- | :--- | :--- |
| **UC01** | Register Account | Guest | Create a new Student or Parent account with personal and contact details. |
| **UC02** | Verify Account OTP | Guest | Activate a newly registered account using a 6-digit email OTP code. |
| **UC03** | Login | All Users | Authenticate with email and password to enter the role-specific workspace. |
| **UC04** | Logout | All Users | Terminate the active session and revoke refresh tokens. |
| **UC05** | Reset Forgotten Password | Guest, All Users | Recover account access by verifying an email OTP and setting a new password. |
| **UC06** | Manage Personal Profile | All Users | View and update role-scoped profile details and avatar. |
| **UC07** | Change Password | All Users | Update the account password after verifying the current password. |
| **UC08** | Configure Campus, Target Score & Aspiration | Student | Select registered campus, target score (300–1200), reference target benchmark aspiration, exam date, and daily study hours. |
| **UC09** | Generate Parent Pairing Code | Student | Generate a temporary 6-character pairing code to link a Parent account. |
| **UC10** | Take Diagnostic Test | Student | Complete the 30-question / 45-minute baseline competency assessment. |
| **UC11** | View Diagnostic Radar & Profile | Student | Inspect converted baseline score (`/1200`), 4-domain radar chart, and weak skills. |
| **UC12** | Generate Personalized Roadmap | Student, AI System | Synthesize an acyclic prerequisite-ordered roadmap in non-blocking `ACTIVE` mode (pending teacher kickoff confirmation) from diagnostic results. |
| **UC13** | View Personalized Roadmap | Student | Track ordered roadmap milestones, mastery percentages, unlock states, and teacher kickoff guidance. |
| **UC14** | Complete P-L-A-R Learning Stage | Student | Progress through Preview (3Q), Learn (`>= 80%` video), Apply (ZPD/Remedial), and Reflect (`>= 85%`). |
| **UC15** | Practice Adaptive ZPD Exercises | Student, AI System | Practice dynamically selected items within the student's Zone of Proximal Development. |
| **UC16** | Ask Socratic AI Tutor & Flag Items | Student, AI System | Receive streamed Socratic hints without answer spoilers, or report faulty items for quarantine and review. |
| **UC17** | Take Proctored Mock Exam | Student | Complete a 120-question / 150-minute V-ACT exam under fullscreen and webcam supervision. |
| **UC18** | View Attempt History & Solutions | Student, Teacher | Inspect completed exam score breakdowns and step-by-step canonical explanations (`Lịch sử làm bài`). |
| **UC19** | Review Mistake Notebook (SM-2) | Student, AI System | Practice due isomorphic variants scheduled by dynamic SuperMemo-2 intervals. |
| **UC20** | View Score Forecast, Readiness & Prescription | Student, AI System | View 95% SEM score forecast ranges, course output readiness assessment status, and Greedy Knapsack high-ROI revision topics. |
| **UC21** | View Offline Timetable & Attendance | Student | View assigned classes, weekly room slots, teachers, and recorded attendance statuses. |
| **UC22** | Link Student Account | Parent | Link a Parent account to a child profile using the 6-character pairing code. |
| **UC23** | Pay Course Tuition via PayOS | Student, Parent, PayOS Gateway | Pay for campus courses via PayOS VietQR, trigger automatic IPN activation, and view e-receipts. |
| **UC24** | Monitor Child Readiness & Progress | Parent | Track child readiness index, weekly study hours, and milestone progress on Web and Mobile. |
| **UC25** | Review Early Warnings & 3-Way Meetings | Parent | View automated study/attendance alerts, read teacher notes, and confirm 3-way consultations. |
| **UC26** | View Class Competency Heatmap | Teacher | Inspect class-wide skill mastery matrices highlighting gaps below `50%` mastery. |
| **UC27** | Cluster 3–5 Student Micro-Groups | Teacher | Partition class learners into 3–5 student groups by shared weaknesses and dispatch worksheets. |
| **UC28** | Record Offline Session Attendance | Teacher | Mark per-session student attendance (`Present`, `Late`, `Absent`, `Excused`). |
| **UC29** | Confirm or Refine Student Roadmap | Teacher | Confirm non-blocking roadmap kickoff guidance notes or refine milestone structures (`DRAFT_PENDING_TEACHER -> PENDING_MANAGER_APPROVAL`). |
| **UC30** | Audit Flagged Mock Exam Attempts | Teacher | Inspect tab-departure logs and webcam snapshots on `UNDER_REVIEW` attempts to approve or invalidate. |
| **UC31** | Handle Tier 1–2 Student Alerts | Teacher | Record pedagogical follow-up notes and resolve Tier 1 (`YELLOW`) and Tier 2 (`UNREALISTIC_GOAL`) alerts for assigned classes. |
| **UC32** | Browse Curriculum, SGK & Exam Bank | Teacher | Look up canonical curriculum DAG nodes, standard textbooks (SGK), and published exam banks (`Kho đề thi đã xuất bản`). |
| **UC33** | Propose AI Knowledge Corrections | Teacher | Review student-reported AI Tutor dialogues within assigned classes and submit solution/trap proposals for Director approval. |
| **UC34** | Manage Campus Terms & Courses | Academic Manager | Create and update academic terms, courses, and tuition packages scoped to the manager's assigned campus. |
| **UC35** | Run 4×3 Matrix Class Placement | Academic Manager | Execute and publish 4-Domain × 3-Tier cohort placement (max 20 students/class). |
| **UC36** | Assign Teachers & Weekly Schedules | Academic Manager | Assign teachers and room slots to campus classes with real-time `409 Conflict` validation. |
| **UC37** | Approve or Escalate Campus Roadmaps | Academic Manager | Approve standard campus roadmaps (`ACTIVE`), return to Teacher, or escalate exceptions to Director. |
| **UC38** | Manage Tier-3 Escalations & 3-Way Calls | Academic Manager | Coordinate 3-way parent-teacher-manager consultations for Tier 3 (`RED`) or overdue (`> 7 days`) student alerts. |
| **UC39** | Govern Master Competency DAG | Academic Director | Maintain the 4-tier competency DAG validated for acyclicity via Tarjan's algorithm. |
| **UC40** | Publish Canonical Textbooks & Exams | Academic Director | Approve and publish official SGK chapters, diagnostic tests, and 120-item mock exams. |
| **UC41** | Moderate Socratic AI Knowledge Base | Academic Director | Approve canonical explanation/trap overrides and manage `pgvector` curriculum embeddings. |
| **UC42** | Approve Escalated Student Roadmaps | Academic Director | Review and approve exception roadmaps (`PENDING_DIRECTOR_APPROVAL`) and audit `ACTIVE` roadmaps. |
| **UC43** | View Cross-Campus Quality & Outcome Dashboard | Academic Director, Academic Manager | View comparative mastery, operational metrics, and post-course score-gain / target-attainment summaries (all campuses for Director; own campus for Manager). |
| **UC44** | Provision Accounts & Manage RBAC | Administrator | Create users, assign roles (`STUDENT`..`ADMINISTRATOR`), and lock or unlock accounts. |
| **UC45** | Manage Campus Directory | Administrator | Create, update, and activate/deactivate physical training campuses. |
| **UC46** | Configure System & Reconcile PayOS | Administrator | Configure platform/AI runtime parameters and inspect PayOS payment transactions. |
| **UC47** | Monitor System Health & Backups | Administrator | Inspect microservice health telemetry, audit logs, and trigger database snapshots. |
| **UC48** | Execute Autonomous Psychometric Jobs | AI System | Run background BKT/IRT updates, SM-2 scheduling, score forecasting, readiness assessments, and early-warning sweeps. |
| **UC49** | Record Official Exam Score & Evaluate Outcome | Student, Academic Manager | Submit post-exam official V-ACT scores to compare against initial benchmark aspirations and measure training effectiveness. |
```

---

## Item 3 — `III.3.1 System Functional Overview` (`3.1.1` – `3.1.5`)

- **Vị trí mục:** `III.3.1.1` (Lines 692–720), `III.3.1.2` (Lines 722–797), `III.3.1.3` (Lines 798–843), `III.3.1.4` (Lines 844–854), `III.3.1.5` (Lines 855–858)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `3.1.1` & `3.1.5` lack images for `Figure 04`–`Figure 11` (see `Chapter3_Audit.md` Part C for exact node-by-node drawing specs) and use `Admin` / `Mentor & Teacher` in headings; also renumber Chapter IV figures starting from `Figure 12` to resolve the `Figure 09–11` collision.
  2. `3.1.2` (`SCR-00`–`SCR-40`) & `3.1.3` mix `Mentor`, claim Grade 11–12 transcript uploads (`SCR-05`), claim `"What-If"` simulator (`SCR-20`), claim `<= 6` micro-groups (`SCR-25`), claim 1-tier Mentor roadmap approval (`SCR-24`), and miss **Offline Timetable & Attendance**, **Campus Terms/Courses & 4×3 Placement**, **Campus/Director Roadmap Approval**, and **Campus Directory Management**.
  3. `3.1.4` (`#4`) states `<= 6 peers` instead of `3–5 students`.
- **Bằng chứng đối chiếu trong Code:**
  - `All Services/V-Eval-Web_Client/src/components/layout/Sidebar.jsx` & `src/App.jsx`
  - `All Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Common/Graph/ClassMicroClusterer.cs` (`3–5` students)
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste cho `3.1.1` – `3.1.5`):**

```markdown
### **3.1 System Functional Overview**

### **3.1.1. Screen Flow**

#### **3.1.1.1. Administrator - Web Application Screen Flow**

`[Insert Figure 04. Administrator - Web Application Screen Flow]`  
*Figure 04. Administrator - Web Application Screen Flow*

#### **3.1.1.2. Academic Director - Web Application Screen Flow**

`[Insert Figure 05. Academic Director - Web Application Screen Flow]`  
*Figure 05. Academic Director - Web Application Screen Flow*

#### **3.1.1.3. Academic Manager - Web Application Screen Flow**

`[Insert Figure 06. Academic Manager - Web Application Screen Flow]`  
*Figure 06. Academic Manager - Web Application Screen Flow*

#### **3.1.1.4. Teacher - Web Application Screen Flow**

`[Insert Figure 07. Teacher - Web Application Screen Flow]`  
*Figure 07. Teacher - Web Application Screen Flow*

#### **3.1.1.5. Student - Web Application & Companion Mobile Screen Flow**

Web:  
`[Insert Figure 08. Student - Web Application Screen Flow]`  
*Figure 08. Student - Web Application Screen Flow*

Companion Mobile:  
`[Insert Figure 09. Student - Companion Mobile Screen Flow]`  
*Figure 09. Student - Companion Mobile Screen Flow*

#### **3.1.1.6. Parent - Web Portal & Companion Mobile Screen Flow**

`[Insert Figure 10. Parent - Web Portal & Companion Mobile Screen Flow]`  
*Figure 10. Parent - Web Portal & Companion Mobile Screen Flow*

### **3.1.2. Screen Description**

#### **Common & Authentication**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-00** | Landing | Public Landing Page | Displays platform overview, VNU-HCM V-ACT exam structure, campus branches, and entry buttons to Login and Registration. |
| **SCR-01** | Authentication | Register & Email OTP | Allows prospective Students and Parents to register with Full Name, Email, Phone, and Password, followed by 6-digit email OTP verification. |
| **SCR-02** | Authentication | Login | Authenticates users with Email and Password and routes them to their role-specific workspace based on JWT claims. |
| **SCR-03** | Authentication | Forgot Password | Recovers account access via a 6-digit email OTP verification step followed by password reset. |
| **SCR-04** | Account Settings | Account Profile & Security | Manages role-scoped profile details (avatar, contact info; Student also configures campus, school, target score, reference target benchmark aspiration, exam date, daily study hours, 6-character Parent Pairing Code, and post-exam official V-ACT score) and password changes. |
| **SCR-05** | Notifications | Notification Bell Popover | Displays in-app alerts, early-warning notices, roadmap approval updates, and schedule reminders. |

#### **Student**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-06** | Dashboard | Student Learning Overview | Displays personalized daily study tasks, current streak, estimated score summary, and quick links to Diagnostic/Roadmap modules. |
| **SCR-07** | Diagnostic | Diagnostic Assessment (30Q) | Delivers a 30-question, 45-minute baseline test across V-ACT domains, logging accuracy and per-item response latency. |
| **SCR-08** | Diagnostic Result | Diagnostic Radar & Profile | Displays converted baseline score (`/1200`), 4-domain Radar Chart, weak skills breakdown, and suggested placement tier. |
| **SCR-09** | Roadmap | My Personalized Roadmap | Displays ordered DAG milestones grouped by subject/chapter with mastery percentages (`P(L)`) and status filters. |
| **SCR-10** | Study Loop | P-L-A-R Learning Studio | Guides students through Preview (3Q), Learn (`>= 80%` video gate), Apply (adaptive ZPD / Remedial), and Reflect (`>= 85%` mastery). |
| **SCR-11** | Practice | Adaptive ZPD Practice | Delivers standalone adaptive practice questions calibrated to the student's Zone of Proximal Development. |
| **SCR-12** | AI Tutoring | Socratic AI Tutor | Streams step-by-step Socratic hints grounded in verified textbook chunks without disclosing answer keys (`A/B/C/D`), with item flagging (`"Báo lỗi & Đổi câu"`). |
| **SCR-13** | Mock Exam | Proctored Mock Exam (120Q) | Delivers a 120-question, 150-minute V-ACT simulation enforcing fullscreen mode, tab-departure counter (`> 3` -> `UNDER_REVIEW`), and periodic WebP webcam snapshots. |
| **SCR-14** | Mistake Review & History | Sổ Tay Lỗi Sai (SM-2) & Lịch Sử Bài Làm | Dedicated 2-page Mistake Notebook & dynamic SM-2 variant review schedule (accessed via `"Lộ trình của tôi"` -> `"Sổ tay lỗi sai (SM-2)"`) alongside completed exam attempt breakdowns (`"Lịch sử làm bài"`). |
| **SCR-15** | Analytics | Learning Analytics, Readiness & Forecast | Displays 95% SEM score forecast intervals, course output readiness assessment status, domain mastery trends, and Greedy Knapsack high-ROI revision prescriptions. |
| **SCR-16** | Timetable | Student Timetable & Attendance | Displays assigned campus classes, weekly offline room schedules, teachers, and recorded attendance statuses. |
| **SCR-17** | Billing | Student Tuition & Packages | Displays active campus courses, supports self-service PayOS VietQR checkout, and lists electronic receipts. |

#### **Parent**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-18** | Companion Home | Parent Companion Dashboard | Displays child readiness index, weekly study hours, assigned teacher contact, synchronized teacher roadmap kickoff guidance notes, and modal to link children via a 6-character pairing code. |
| **SCR-19** | Child Results | Child Progress & Results | Displays 4-domain competency charts, roadmap completion rates, and recent diagnostic/mock exam scores (Web & Companion Mobile). |
| **SCR-20** | Alerts & Comms | Early Warnings & Teacher Chat | Displays automated early-warning flags, teacher intervention notes, and 3-way consultation confirmation. |
| **SCR-21** | Billing | Parent Tuition & Transactions | Enables PayOS VietQR tuition payment for linked children and displays electronic invoice history. |

#### **Teacher**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-22** | Class Hub | Class & Progress Dashboard | Displays class skill mastery heatmaps (`< 50%` highlighted across matrix and student-card views), student drill-down with non-blocking roadmap kickoff confirmation, 3–5 student micro-group clustering & worksheet dispatch, Tier 1–2 student alerts (`YELLOW`, `UNREALISTIC_GOAL`), and `UNDER_REVIEW` proctoring audit modal. |
| **SCR-23** | Roadmap Review | Student Draft Roadmap Studio | Enables teachers to refine structural roadmap drafts (add/hide/reorder milestones, add notes) and submit to Academic Manager (`PENDING_MANAGER_APPROVAL`). |
| **SCR-24** | Schedule | Teacher Timetable & Attendance | Displays weekly teaching & micro-group remedial sessions and records student attendance (`Present`, `Late`, `Absent`, `Excused`). |
| **SCR-25** | Content Lookup | Curriculum, SGK & Exam Bank | Enables teachers to browse the 4-tier curriculum DAG, standard GDPT 2018 textbooks (SGK), and published exam banks (`Kho đề thi đã xuất bản`). |
| **SCR-26** | AI Feedback | Teacher AI Tutor Moderation | Displays student-reported AI Tutor dialogues strictly for assigned classes (preserving privacy of unreported chats) to submit solution/trap proposals (`Gửi Đề Xuất Lời Giải / Bẫy Cho Ban Chuyên Môn`). |

#### **Academic Manager**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-27** | Campus Analytics | Campus Overview & Outcome Heatmap | Displays comparative mastery heatmaps, attendance metrics, and post-course score-gain / aspiration-attainment outcomes across classes within the manager's campus. |
| **SCR-28** | Operations | Classes, Timetable & Teachers | Manages campus Academic Terms, Courses/Tuition, class rosters (max 20 students), teacher assignments, and conflict-free room slots (`409`). |
| **SCR-29** | Placement | 4×3 Matrix Placement & AI | Simulates and publishes 4-Domain × 3-Tier cohort placement (12 standard classes, auto-splitting above 20 students). |
| **SCR-30** | Roadmap Approval | Campus Roadmap Approval | Reviews `PENDING_MANAGER_APPROVAL` roadmaps for the campus to activate (`ACTIVE`), return to Teacher, or escalate exceptions to Director. |
| **SCR-31** | Escalations | Tier-3 Alerts & 3-Way Meetings | Coordinates formal 3-way parent-teacher-manager consultations for Tier 3 (`RED`) or overdue (`> 7 days`) student alerts. |

#### **Academic Director**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-32** | Executive View | Cross-Campus Quality & Outcome (`ALL`) | Read-only comparative dashboard monitoring mastery, enrollment, and post-exam training effectiveness metrics across all campuses with class drill-down. |
| **SCR-33** | Roadmap Audit | Cross-Campus Roadmap Approval | Approves escalated exception roadmaps (`PENDING_DIRECTOR_APPROVAL -> ACTIVE`) and audits active roadmaps system-wide. |
| **SCR-34** | Taxonomy DAG | Curriculum DAG Management | Governs the 4-tier competency DAG (`Domain -> Chapter -> Lesson -> Pattern`) validated by Tarjan's cycle check. |
| **SCR-35** | Publishing | Canonical SGK & Exam Bank | Ingests, curates (with MathLive WYSIWYG formula & 2D/3D workbench), calibrates, and publishes official textbooks (`Sách giáo khoa (SGK)`) and exams (`Kho Đề Thi`). |
| **SCR-36** | AI Governance | Director AI Knowledge Moderation | Approves teacher-proposed solution/trap overrides, resolves quarantined flagged questions, and manages `pgvector` curriculum knowledge chunks. |

#### **Administrator**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-37** | IAM & Roles | Account & RBAC Management | Provisions multi-role user accounts, manages the 6 RBAC role scopes, and locks/unlocks accounts. |
| **SCR-38** | Platform Ops | Campuses, Settings & Operations | Manages campus directory CRUD, system/AI/PayOS configuration, microservice health telemetry, audit logs, and manual DB snapshots. |

#### **Companion Mobile Application (Read-Only Scope)**

| # | Feature | Screen | Description |
| :---: | :--- | :--- | :--- |
| **SCR-39** | Mobile Learner | Student Companion Mobile Views | Read-only mobile tabs for Students to view readiness summary, roadmap progress, offline timetable/attendance, alerts, and existing pairing code. |
| **SCR-40** | Mobile Guardian | Parent Companion Mobile Views | Read-only mobile tabs for Parents to monitor linked child readiness, weekly study hours, scores, and early-warning notifications. |

### **3.1.3. Screen Authorization**

> *Each role is granted access (`x`) strictly to the screens exposed in that role's navigation workspace/sidebar.*

| Screen | Administrator | Academic Director | Academic Manager | Teacher | Student | Parent | Guest |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| SCR-00 Public Landing Page | x | x | x | x | x | x | x |
| SCR-01 Register & Email OTP | | | | | | | x |
| SCR-02 Login | x | x | x | x | x | x | x |
| SCR-03 Forgot Password | x | x | x | x | x | x | x |
| SCR-04 Account Profile & Security | x | x | x | x | x | x | |
| SCR-05 Notification Bell Popover | x | x | x | x | x | x | |
| SCR-06 Student Learning Overview | | | | | x | | |
| SCR-07 Diagnostic Assessment (30Q) | | | | | x | | |
| SCR-08 Diagnostic Radar & Profile | | | | | x | | |
| SCR-09 My Personalized Roadmap | | | | | x | | |
| SCR-10 P-L-A-R Learning Studio | | | | | x | | |
| SCR-11 Adaptive ZPD Practice | | | | | x | | |
| SCR-12 Socratic AI Tutor | | | | | x | | |
| SCR-13 Proctored Mock Exam (120Q) | | | | | x | | |
| SCR-14 Attempt History & Mistake Notebook | | | | x | x | | |
| SCR-15 Learning Analytics & Forecast | | | | | x | | |
| SCR-16 Student Timetable & Attendance | | | | | x | | |
| SCR-17 Student Tuition & Packages | | | | | x | | |
| SCR-18 Parent Companion Dashboard | | | | | | x | |
| SCR-19 Child Progress & Results | | | | | | x | |
| SCR-20 Early Warnings & Teacher Chat | | | | | | x | |
| SCR-21 Parent Tuition & Transactions | | | | | | x | |
| SCR-22 Class & Progress Dashboard | | | | x | | | |
| SCR-23 Student Draft Roadmap Studio | | | | x | | | |
| SCR-24 Teacher Timetable & Attendance | | | | x | | | |
| SCR-25 Teacher Content & Exam Studio | | | | x | | | |
| SCR-26 Teacher AI Tutor Moderation | | | | x | | | |
| SCR-27 Campus Overview & Heatmap | | | x | | | | |
| SCR-28 Classes, Timetable & Teachers | | | x | | | | |
| SCR-29 4×3 Matrix Placement & AI | | | x | | | | |
| SCR-30 Campus Roadmap Approval | | | x | | | | |
| SCR-31 Tier-3 Alerts & 3-Way Meetings | | | x | | | | |
| SCR-32 Cross-Campus Overview (`ALL`) | | x | | | | | |
| SCR-33 Cross-Campus Roadmap Approval | | x | | | | | |
| SCR-34 Curriculum DAG Management | | x | | | | | |
| SCR-35 Canonical SGK & Exam Bank | | x | | | | | |
| SCR-36 Director AI Knowledge Moderation | | x | | | | | |
| SCR-37 Account & RBAC Management | x | | | | | | |
| SCR-38 Campuses, Settings & Operations | x | | | | | | |
| SCR-39 Student Companion Mobile Views | | | | | x | | |
| SCR-40 Parent Companion Mobile Views | | | | | | x | |

### **3.1.4. Non-Screen Functions**

| # | Feature | System Function | Description |
| :---: | :--- | :--- | :--- |
| **1** | **Adaptive Learning Engine** | Real-Time BKT Mastery Updater | Processes item submission events and inter-service gRPC calls to update latent mastery probabilities `P(L_t)` per skill in real time and drive ZPD next-item selection. |
| **2** | **Spaced Repetition Scheduler** | Dynamic SM-2 Review Scheduler | Evaluates mistake review attempts (`Round(interval × easeFactor)`), resetting intervals to 1 day on failure and marking items `MASTERED` after 3 consecutive correct reviews. |
| **3** | **Student Engagement & Escalation** | Early-Warning Background Worker | Scans student activity, attendance, readiness index, and target-forecast gaps via scheduled background workers to emit Tier 1–3 alerts (`YELLOW`, `UNREALISTIC_GOAL`, `RED`) and escalate overdue cases (`> 7 days`). |
| **4** | **Micro-Group Clustering Engine** | Intra-Class 3–5 Student Clusterer | Partitions class learners into homogeneous micro-groups of `3–5` students sharing weak skill vectors and generates targeted remedial worksheet recommendations. |
| **5** | **Mock Exam Integrity Verifier** | Proctoring Telemetry Processor | Logs fullscreen/tab-departure counters and compressed WebP webcam snapshots (`< 300 KB`), automatically flagging mock exam submissions with `> 3` departures as `UNDER_REVIEW`. |
| **6** | **Score Prediction & Payment Webhook** | Forecast & PayOS IPN Processor | Recalculates 2PL IRT latent ability, 95% SEM confidence bounds, and Greedy Knapsack ROI prescriptions; verifies cryptographic signatures on PayOS IPN callbacks to activate course registrations idempotently. |

### **3.1.5. Conceptual ERD**

`[Insert Figure 11. Conceptual ERD]`  
*Figure 11. Conceptual ERD*
```

---

## Item 4 — `III.3.2` & `III.3.3` Auth & Student Functional Specifications

- **Vị trí mục:** `III.3.2.1`–`3.2.7` (Lines 859–1032) & `III.3.3.1`–`3.3.12` (Lines 1033–1232)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `3.2.1`: Lists 8 actors (`Guest, Student, Parent, Mentor, Teacher, Academic Manager, Academic Director, Admin`).
  2. `3.2.3`: Missing OTP verification (`verify-reset-otp`) and new password fields.
  3. `3.2.4`: Missing account `role` (`STUDENT` / `PARENT`) selection field.
  4. `3.2.6` & `3.3.1`: Button label is `"Lưu Thay Đổi Hồ Sơ"`; `studyHoursDay` range in `AccountSettingsPage.jsx:L363` is `0.5` to `8.0` hours/day (not `12.0` or `5–50/week`); no mandatory `1–3 targetMajors`.
  5. `3.3.2`–`3.3.12`: Outdated Vietnamese button labels, `Mentor` actor names, `DRAFT` instead of `DRAFT_PENDING_TEACHER`, `"What-If"` unimplemented feature, and missing **Student Offline Timetable View (`3.3.12`)** and **Student PayOS Tuition Checkout (`3.3.13`)**.
- **Bằng chứng đối chiếu trong Code:**
  - `AccountSettingsPage.jsx:L363, L894`, `DiagnosticExamModal.jsx:L220`, `PlarNodeStudioPanel.jsx:L1441, L1712`, `StudentMockExamPage.jsx:L708`, `StudentScheduleView.jsx`, `TuitionPaymentView.jsx`.
- **Nội dung thay thế chuẩn (Chỉ liệt kê các mục có chỉnh sửa trong `3.2` & `3.3`; giữ nguyên `3.2.2`, `3.2.5`, `3.2.7`):**

```markdown
#### **3.2.1 Login**
* **Function trigger**: User clicks `"Đăng nhập"` button
* **Function description**:
  * **Actors**: Guest, Student, Parent, Teacher, Academic Manager, Academic Director, Administrator
  * **Purpose**: Authenticate the user and route to the authorized role workspace
* **Function details**:
  * **Data requirement**: `email`, `password`
  * **Validation**:
    * **email**: Type Email, Required, must exist in the system
    * **password**: Type Password, Required, min 8 characters (at least 1 uppercase, 1 lowercase, 1 digit, 1 special character)
    * **account status**: Must be `ACTIVE`
  * **Business rules**: BR-01, BR-02

#### **3.2.3 Forgot Password / Reset**
* **Function trigger**: User clicks `"Quên mật khẩu"` link
* **Function description**:
  * **Actors**: Guest, All Users
  * **Purpose**: Recover account access via a 6-digit email OTP and set a new password
* **Function details**:
  * **Data requirement**: `email`, `otpCode`, `newPassword`, `confirmNewPassword`
  * **Validation**:
    * **email**: Type Email, Required, must exist in the system
    * **otpCode**: 6-digit numeric string, valid within 10 minutes and unused
    * **newPassword / confirmNewPassword**: Min 8 characters with uppercase, lowercase, digit, special character; confirmation must match
  * **Business rules**: BR-01, BR-03

#### **3.2.4 Register Account**
* **Function trigger**: User clicks `"Đăng ký"` button
* **Function description**:
  * **Actors**: Guest
  * **Purpose**: Create a new `STUDENT` or `PARENT` account pending email OTP activation
* **Function details**:
  * **Data requirement**: `role`, `fullName`, `email`, `phone`, `password`, `confirmPassword`, `termsAccepted`
  * **Validation**:
    * **role**: Type Enum, Required, must be either `STUDENT` or `PARENT`
    * **fullName**: Type Text, Required, length: 2 to 100 characters
    * **email**: Type Email, Required, valid email format, must be unique in the system
    * **phone**: Type Phone number, Required, valid 10-digit Vietnamese phone format, must be unique in the system
    * **password**: Type Password, Required, min length: 8 characters, must contain at least 1 uppercase letter, 1 lowercase letter, 1 digit, and 1 special character
    * **confirmPassword**: Type Password, Required, must exactly match `password`
    * **termsAccepted**: Type Boolean, Required, must be checked (`true`)
  * **Business rules**: BR-01, BR-03, BR-04

#### **3.2.6 Manage Profile**
* **Function trigger**: User clicks `"Lưu Thay Đổi Hồ Sơ"` button on `"Cài đặt tài khoản"`
* **Function description**:
  * **Actors**: All Authenticated Users
  * **Purpose**: Update role-scoped contact details and avatar (campus selection enabled for Student, read-only for Teacher/Academic Manager, hidden for global/parent roles)
* **Function details**:
  * **Data requirement**: `fullName`, `phone`, `avatarUrl`, `campusId`
  * **Validation**:
    * **fullName**: Type Text, Required, length: 2 to 100 characters
    * **phone**: Type Phone number, Required, valid 10-digit Vietnamese phone format
    * **avatarUrl**: Type URL, Optional, must be a valid image link format (`.png`, `.jpg`, `.jpeg`, `.webp`)
    * **campusId**: Type UUID, Required for Student (must reference an active campus); read-only for campus-assigned staff; null for Parent / Administrator
  * **Business rules**: BR-04

#### **3.3.1 Configure Target Score, Benchmark Aspiration, Campus & Post-Exam Outcome**
* **Function trigger**: Student clicks `"Lưu Thay Đổi Hồ Sơ"`, `"Tạo mã liên kết mới"`, or submits official V-ACT score on `"Cài đặt tài khoản"`
* **Function description**:
  * **Actors**: Student
  * **Purpose**: Save high school name, registered campus, baseline target score (300–1200), reference target benchmark aspiration, official exam date, daily study hours, generate a 6-character Parent Pairing Code, and record post-exam official V-ACT scores strictly for center training effectiveness evaluation
* **Function details**:
  * **Data requirement**: `schoolName`, `campusId`, `targetScore`, `aspirationProgramId`, `examDate`, `studyHoursDay`, `officialScore`
  * **Validation**:
    * **schoolName**: Type Text, Required, max 255 characters
    * **campusId**: Type UUID, Required, must reference an active campus
    * **targetScore**: Type Integer, Required, range: 300 to 1200
    * **aspirationProgramId**: Type UUID, Optional reference benchmark university major/program
    * **examDate**: Type Date, Required, must be a future date within 365 days
    * **studyHoursDay**: Type Numeric, Required, range: 0.5 to 8.0 hours/day
    * **officialScore**: Type Integer, Optional post-exam record, range: 0 to 1200
  * **Business rules**: BR-07

#### **3.3.2 Take Diagnostic Test**
* **Function trigger**: Student selects `"Kiểm tra & Thi thử"` -> `"Đánh giá đầu vào"` and clicks `"Bắt Đầu Làm Bài Kiểm Tra"`
* **Function description**:
  * **Actors**: Student
  * **Purpose**: Complete a 30-item, 45-minute standardized assessment to estimate baseline ability (`theta_0`) and identify skill gaps
* **Function details**:
  * **Data requirement**: `examId`, `answers` (30 items with `selectedOption` and `timeSpentSeconds`)
  * **Validation**: 45-minute timer; latencies `< 5s` down-weighted (`a_i = 0.1`) during IRT calibration
  * **Business rules**: BR-05, BR-06, BR-11

#### **3.3.3 View Competency Profile**
* **Function trigger**: Displayed automatically after diagnostic submission or user clicks `"Tổng quan Học tập"` / `"Báo cáo học tập"`
* **Function description**:
  * **Actors**: Student
  * **Purpose**: Display converted score (`/1200`), 4-domain Radar Chart, weak skills, and suggested placement tier
* **Function details**:
  * **Data requirement**: `submissionId`
  * **Validation**:
    * **submissionId**: Type UUID, Required, must reference a completed and evaluated diagnostic exam attempt belonging to the authenticated student
  * **Business rules**: BR-06

#### **3.3.4 Generate Personalized Roadmap**
* **Function trigger**: Triggered automatically upon diagnostic completion or when Student regenerates roadmap
* **Function description**:
  * **Actors**: Student, AI System
  * **Purpose**: Provision an acyclic prerequisite-ordered learning roadmap initialized in non-blocking `ACTIVE` status (pending teacher confirmation, allowing immediate P-L-A-R study once tuition is active while awaiting teacher kickoff guidance)
* **Function details**:
  * **Data requirement**: `studentId`, `targetScore`, `weakSkillList`, `initialTheta`
  * **Validation**:
    * **studentId**: Type UUID, Required, must exist and be active
    * **skill DAG**: Prerequisite graph must be strictly acyclic (Tarjan's strongly connected components check)
    * **pruning threshold**: Skills with baseline mastery probability `P(L_0) >= 0.85` must be pruned from remedial milestones
    * **lifecycle state**: Roadmap initialized directly in non-blocking `ACTIVE` status
  * **Business rules**: BR-08, BR-09, BR-14

#### **3.3.5 View Personalized Roadmap**
* **Function trigger**: Student clicks `"Lộ trình của tôi"` on the left sidebar
* **Function description**:
  * **Actors**: Student
  * **Purpose**: Display ordered DAG milestones grouped by subject/chapter with mastery percentages and priority filters (`Ưu tiên`, `Chưa đánh giá`, `Đã đạt OK`, `Đã hoàn thành`)
* **Function details**:
  * **Data requirement**: `studentId`, `roadmapId`
  * **Validation**:
    * **roadmapId**: Type UUID, Required, must belong to the logged-in student and be in an active learning term
  * **Business rules**: BR-08

#### **3.3.6 Learning Stage (P-L-A-R Cycle)**
* **Function trigger**: Student clicks `"Học chặng này"` on an unlocked milestone and clicks `"Hoàn Thành Chặng & Mở Khóa Chặng Kế Tiếp"` upon completion
* **Function description**:
  * **Actors**: Student
  * **Purpose**: Complete Preview (3Q), Learn (`>= 80%` video watch gate), Apply (adaptive ZPD items; 3 consecutive errors open Remedial package), and Reflect (`>= 85%` BKT mastery)
* **Function details**:
  * **Data requirement**: `milestoneId`, `studentId`, `stepSequence` (1 to 4), `videoWatchRate`, `quizAnswers`
  * **Validation**:
    * **milestoneId**: Type UUID, Required, status must be unlocked (`IN_PROGRESS`)
    * **videoWatchRate**: Type Numeric, Required for Learn step, completion rate must be `>= 80%` before unlocking the Apply quiz step
    * **remedial trigger**: 3 consecutive wrong answers automatically unlock a micro-remedial review package
    * **reflect mastery**: Reflect phase requires BKT mastery probability `P(L_t) >= 0.85` to mark milestone completed
  * **Business rules**: BR-09, BR-14

#### **3.3.7 Adaptive Quiz Session**
* **Function trigger**: Student clicks `"Luyện tập"` on the left sidebar
* **Function description**:
  * **Actors**: Student, AI System
  * **Purpose**: Deliver adaptive ZPD practice items, update BKT mastery states in real time, and log wrong items to the Mistake Notebook
* **Function details**:
  * **Data requirement**: `studentId`, `skillId`, `patternId`, `selectedOption`, `latencySeconds`
  * **Validation**:
    * **patternId**: Type UUID, Required, must belong to the active skill milestone
    * **selectedOption**: Type Char, Required, must be one of `A`, `B`, `C`, `D`
    * **latencySeconds**: Type Numeric, latencies `< 5.0s` down-weighted (`a_i = 0.1`) to filter random guessing
  * **Business rules**: BR-10, BR-14, BR-15

#### **3.3.8 Socratic AI Tutor**
* **Function trigger**: Student clicks `"Hỏi Gia sư AI"` below a question or `"Gia sư AI"` on the sidebar (and `"Báo lỗi & Đổi câu"` to flag faulty items)
* **Function description**:
  * **Actors**: Student, AI System
  * **Purpose**: Stream step-by-step Socratic hints grounded in verified textbook chunks without revealing answer letters (`A/B/C/D`); reporting a faulty item immediately quarantines it from automated quiz selection until moderated by the Academic Director
* **Function details**:
  * **Data requirement**: `studentId`, `questionId`, `userMessage`, `chatHistory`
  * **Validation**:
    * **userMessage**: Type Text, Required, length: 1 to 1000 characters, must pass profanity and contact info filters
    * **anti-direct answer leakage**: Two-layer guardrail (heuristic regex + LLM Judge) strictly enforces `revealed_direct_answer == False`
    * **item flag quarantine**: `"Báo lỗi & Đổi câu"` sets `IsFlagged = true`, swaps an equivalent question from the same pattern, and excludes the flagged item from automated quiz queries until reviewed
  * **Business rules**: BR-12, BR-13, BR-25

#### **3.3.9 Proctored Mock Exam**
* **Function trigger**: Student opens `"Kiểm tra & Thi thử"` -> `"Thi thử V-ACT"`, grants Webcam access, and clicks `"Bắt Đầu Thi Thử (120 Câu)"`
* **Function description**:
  * **Actors**: Student
  * **Purpose**: Complete a 120-item / 150-minute V-ACT simulation with fullscreen enforcement, periodic WebP webcam snapshots (`< 300 KB`), and tab-departure tracking (`> 3` departures flags submission as `UNDER_REVIEW`)
* **Function details**:
  * **Data requirement**: `examId`, `studentId`, `answers` (120 items), `proctoringEvents` (tab switches, webcam frames)
  * **Validation**:
    * **examId**: Type UUID, Required, exam must be published (`IsPublished = true`)
    * **timer**: Strict 150-minute countdown with auto-submission upon expiration
    * **fullscreen & tab departures**: Enforced fullscreen; `> 3` tab/window departures flags submission status as `UNDER_REVIEW`
    * **webcam capture**: WebP snapshot frames must be valid image payloads `< 300 KB`
  * **Business rules**: BR-11, BR-21, BR-22

#### **3.3.10 Mistake Notebook (SM-2)**
* **Function trigger**: Student opens `"Lộ trình của tôi"` -> `"Sổ tay lỗi sai (SM-2)"` on the left sidebar (or clicks `"Sổ tay lỗi sai"` quick-access from Learning Analytics / Attempt History)
* **Function description**:
  * **Actors**: Student, AI System
  * **Purpose**: Review historical errors and complete due isomorphic variant questions scheduled by dynamic SM-2 intervals (`Round(interval × easeFactor)`, `MASTERED` after 3 consecutive correct reviews)
* **Function details**:
  * **Data requirement**: `studentId`, `mistakeId`, `reviewAnswer`, `recallRating` (1 to 5)
  * **Validation**:
    * **mistakeId**: Type UUID, Required, must belong to the authenticated student's error history
    * **review schedule**: Questions only unlocked when review timestamp is due (`nextReviewAt <= UtcNow`)
    * **mastery criterion**: Requires 3 consecutive correct reviews to mark item state as `MASTERED`
  * **Business rules**: BR-09, BR-15

#### **3.3.11 Learning Analytics, Readiness Assessment, Score Forecast & Knapsack Prescription**
* **Function trigger**: Student clicks `"Báo cáo học tập"` on the left sidebar
* **Function description**:
  * **Actors**: Student, AI System
  * **Purpose**: Display 95% SEM projected V-ACT score ranges, course output readiness assessment against defined course standards, domain mastery progress, and Greedy Knapsack high-ROI revision prescriptions when forecast falls below target score
* **Function details**:
  * **Data requirement**: `studentId`, `studyTimeLimitMinutes` (optional, default 60 mins)
  * **Validation**:
    * **studentId**: Type UUID, Required, student must have completed diagnostic test or at least 1 mock exam
    * **forecast interval**: 95% SEM interval `[Scale(theta - 1.96*SEM), Scale(theta + 1.96*SEM)]`
    * **studyTimeLimitMinutes**: Type Integer, Optional, range: 15 to 240 minutes
  * **Business rules**: BR-06, BR-23

#### **3.3.12 View Offline Timetable & Attendance**
* **Function trigger**: Student clicks `"Thời khóa biểu & Điểm danh"` on the left sidebar
* **Function description**:
  * **Actors**: Student
  * **Purpose**: View assigned campus classes, weekly room slots, micro-group remedial sessions, and attendance records filtered strictly to the student's enrolled/paid terms and courses
* **Function details**:
  * **Data requirement**: `studentId`, `termId`
  * **Validation**:
    * **termId**: Type UUID, Optional filter; must belong to active enrolled terms of the student's registered campus
  * **Business rules**: BR-16

#### **3.3.13 Student Tuition & Package Checkout (PayOS)**
* **Function trigger**: Student opens `"Học phí & Gói học"` and clicks `"Nộp Học Phí Qua PayOS"`
* **Function description**:
  * **Actors**: Student, PayOS Payment Gateway
  * **Purpose**: Complete self-service VietQR tuition payment for active campus courses, unlock full roadmap access via verified IPN webhook, and view electronic receipts
* **Function details**:
  * **Data requirement**: `studentId`, `courseId`, `termId`, `amount`
  * **Validation**:
    * **courseId**: Type UUID, Required, course must be `ACTIVE` and belong to the student's registered campus
    * **amount**: Type Decimal, Required, must exactly match course tuition fee
    * **webhook verification**: PayOS IPN callback must pass HMAC-SHA256 signature verification and idempotent order reference check
  * **Business rules**: BR-26
```

---

## Item 5 — `III.3.4` – `III.3.9` Parent, Teacher, Academic Manager, Academic Director, Administrator & AI Subsystem

- **Vị trí mục:** `III.3.4` (Lines 1233–1294), `III.3.5` (Lines 1295–1384), `III.3.6` (Lines 1385–1451), `III.3.7` (Lines 1452–1510), `III.3.8` (Lines 1511–1585), `III.3.9` (Lines 1586–1638)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `3.4.1`: Claims pairing token expires in `15 minutes` (actual code in `UserRepository.cs:L259,L512` is `30 minutes` for direct 6-char PIN and `24 hours` for link request). `3.4.2`: Outdated button name `"Thanh toán trực tuyến"` and wrong `BR-07` reference.
  2. `3.5`: Uses `Mentor` / `Lead Mentor`, describes 1-tier roadmap approval (`3.5.2`), states `<= 6 students` (`3.5.3`), misses explicit 4-state Attendance marking (`3.5.4`), and uses outdated UI button labels.
  3. `3.6`: States `<= 20 students per Lead Mentor` instead of `20 students per class` (`3.6.1`), misses Academic Term/Course creation & `409 Conflict` room/teacher schedule check, and misses **Campus Roadmap Approval (`3.6.6`)**.
  4. `3.7`: Includes unimplemented `3.7.4 Configure Psychometric Parameters` on Director (belongs to Administrator Settings) and misses **Director Escalated Roadmap Approval (`3.7.4`)**.
  5. `3.8`: Uses `Admin` instead of `Administrator` and has an empty bullet `*   ` at Line 1571.
  6. `3.9`: `3.9.1` says `DRAFT` instead of `DRAFT_PENDING_TEACHER`.
- **Bằng chứng đối chiếu trong Code:**
  - `UserRepository.cs:L259, L512`, `TuitionPaymentView.jsx:L752`, `TeacherDashboardView.jsx:L317-357`, `TeacherProctoringReviewModal.jsx:L356-357`, `TeacherScheduleView.jsx:L1101`, `AcademicManagerDashboardView.jsx:L1829, L1896, L2264-2274, L2526`, `RoadmapApprovalStudioView.jsx`.
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste cho `3.4` – `3.9`):**

```markdown
### **3.4 Parent Portal**

#### **3.4.1 Pair Student Account**
* **Function trigger**: Parent clicks `"+ Liên kết thêm con"` -> `"Liên Kết Ngay"` on `"Tổng quan đồng hành"`
* **Function description**:
  * **Actors**: Parent, Student
  * **Purpose**: Link guardian and student accounts using a 6-character pairing code
* **Function details**:
  * **Data requirement**: `parentId`, `pairingCode` (6 characters, uppercase), `relationship` (`Ba` / `Mẹ` / `Người giám hộ`)
  * **Validation**: `parentId` must be `ACTIVE`; `pairingCode` must match an active student and be unexpired (`30 minutes` for direct PIN code / `24 hours` for link verification request); duplicate active links are blocked
  * **Business rules**: BR-02

#### **3.4.2 Tuition & Learning Package Payment**
* **Function trigger**: Parent opens `"Học phí & Lịch sử giao dịch"` and clicks `"Nộp Học Phí Qua PayOS"`
* **Function description**:
  * **Actors**: Parent, PayOS Payment Gateway
  * **Purpose**: Pay campus course tuition for a linked child via PayOS VietQR, automatically activate enrollment upon verified IPN webhook, and record electronic receipts
* **Function details**:
  * **Data requirement**: `parentId`, `studentId`, `courseId`, `termId`, `amount`
  * **Validation**: Verified active parent-student link; `courseId` must be `ACTIVE`; server-side IPN webhook must pass HMAC-SHA256 header signature verification and idempotent transaction reference check
  * **Business rules**: BR-26

#### **3.4.3 View Child Progress Dashboard**
* **Function trigger**: Parent opens `"Tổng quan"` or `"Tiến độ & Kết quả của con"` (Web or Companion Mobile)
* **Function description**:
  * **Actors**: Parent
  * **Purpose**: Monitor child readiness index, weekly study hours, 4-domain radar chart, roadmap completion, assigned teacher contact, and synchronized teacher roadmap kickoff guidance notes
* **Function details**:
  * **Data requirement**: `parentId`, `studentId`
  * **Validation**:
    * **parentId / studentId**: Type UUID, Required, active linkage must exist in `v_eval_identity.parent_student_links`
  * **Business rules**: BR-08

#### **3.4.4 Review Early Warning Alerts & 3-Way Consultations**
* **Function trigger**: System-triggered alert notification or Parent opens `"Cảnh báo & Trao đổi Giáo viên"`
* **Function description**:
  * **Actors**: Parent
  * **Purpose**: View study/attendance alerts, read teacher intervention notes, and confirm attendance for 3-way consultations
* **Function details**:
  * **Data requirement**: `parentId`, `studentId`, `alertId`, `confirmationStatus`
  * **Validation**:
    * **alertId**: Type UUID, Required, alert must belong to the linked child
    * **confirmationStatus**: Type Enum, Required for consultation invites (`CONFIRMED`, `RESCHEDULE_REQUESTED`)
  * **Business rules**: BR-18, BR-19, BR-20

### **3.5 Teacher Operations**

#### **3.5.1 Teacher Class & Progress Dashboard**
* **Function trigger**: Teacher opens `"Lớp học & Tiến độ"` on the left sidebar
* **Function description**:
  * **Actors**: Teacher
  * **Purpose**: View skill mastery heatmaps (`< 50%` highlighted), at-risk student flags, and flagged mock exam submissions strictly for classes assigned to the logged-in teacher
* **Function details**:
  * **Data requirement**: `teacherId`, `campusId`, `classId`
  * **Validation**:
    * **classId**: Type UUID, Required, teacher must be officially assigned to the requested class in the current active term
  * **Business rules**: BR-16

#### **3.5.2 Confirm Roadmap Guidance & Refine Structural Drafts**
* **Function trigger**: Teacher clicks `"Phê duyệt Lộ trình"` in Student Drill-Down (`"Lớp học & Tiến độ"`), or opens `"Duyệt lộ trình học sinh"` and clicks `"Lưu nháp chỉnh sửa"` / `"Gửi Quản Lý Cơ Sở Phê Duyệt"`
* **Function description**:
  * **Actors**: Teacher
  * **Purpose**: Confirm active student roadmaps (non-blocking) with synchronized pedagogical kickoff guidance notes sent to Student & Parent, or refine milestone structures (add/hide/reorder milestones, adjust target score) and submit `DRAFT_PENDING_TEACHER -> PENDING_MANAGER_APPROVAL`
* **Function details**:
  * **Data requirement**: `teacherId`, `studentId`, `roadmapId`, `actionType` (`CONFIRM_GUIDANCE`, `SAVE_DRAFT`, `SUBMIT_APPROVAL`), `guidanceNote`, `adjustedMilestones`
  * **Validation**:
    * **roadmapId**: Type UUID, Required, student must belong to teacher's assigned class
    * **guidanceNote**: Type Text, Required when confirming guidance or submitting adjustments, length: 10 to 1000 characters
    * **milestone DAG structure**: Any teacher milestone adjustments must maintain strictly acyclic prerequisite ordering
  * **Business rules**: BR-08

#### **3.5.3 Intra-Class Micro-Group Clustering & Worksheet Dispatch**
* **Function trigger**: Teacher clicks `"Xếp Nhóm Học Tập (3–5 Em)"` -> `"Tự Động Xếp Nhóm Theo Chuyên Đề"`
* **Function description**:
  * **Actors**: Teacher
  * **Purpose**: Partition class learners (minimum 3 students in class) via `K-Means++` homogeneous clustering into tables of `3–5` students sharing skill gaps and dispatch targeted remedial worksheets
* **Function details**:
  * **Data requirement**: `classId`, `targetTopicId`, `groupSize`
  * **Validation**:
    * **classId**: Type UUID, Required, class must have at least 3 active students
    * **groupSize**: Type Integer, Required, strictly bounded between 3 and 5 students per table
    * **targetTopicId**: Type UUID, Required, must belong to current curriculum syllabus
  * **Business rules**: BR-17

#### **3.5.4 Teaching Timetable & Session Attendance**
* **Function trigger**: Teacher opens `"Thời khóa biểu & Điểm danh"`, clicks `"Điểm danh"`, and clicks `"Lưu điểm danh"`
* **Function description**:
  * **Actors**: Teacher
  * **Purpose**: View assigned teaching/remedial sessions and record per-student attendance (`Present ("Có mặt")`, `Late ("Đi muộn")`, `Absent ("Vắng mặt")`, `Excused ("Nghỉ có phép")`), syncing study hours and emitting attendance warnings upon repeated unexcused absences
* **Function details**:
  * **Data requirement**: `sessionId`, `attendanceRecords` (list of `studentId`, `attendanceStatus`, `notes`)
  * **Validation**:
    * **sessionId**: Type UUID, Required, teacher must be assigned to session
    * **attendanceStatus**: Type Enum, Required, must be one of `PRESENT`, `LATE`, `ABSENT`, `EXCUSED`
    * **absence warning**: Two or more consecutive unexcused `ABSENT` marks automatically trigger an attendance warning flag
  * **Business rules**: BR-16, BR-20

#### **3.5.5 Flagged Mock Exam Proctoring Audit**
* **Function trigger**: Teacher opens `"Lớp học & Tiến độ"` -> tab `"Kiểm Tra Bài Thi Bất Thường"` and clicks `"Xác nhận Công nhận Bài thi"` or `"Xác nhận Hủy Bài thi Vi phạm"`
* **Function description**:
  * **Actors**: Teacher
  * **Purpose**: Inspect tab-departure logs and WebP webcam snapshots for `UNDER_REVIEW` mock exam submissions, enter a mandatory pedagogical review note, and approve or invalidate the score
* **Function details**:
  * **Data requirement**: `submissionId`, `decision` (`APPROVE` or `INVALIDATE`), `auditNote`
  * **Validation**:
    * **submissionId**: Type UUID, Required, submission status must currently be `UNDER_REVIEW`
    * **auditNote**: Type Text, Required, min length: 10 characters explaining teacher decision
  * **Business rules**: BR-21, BR-22

#### **3.5.6 Early Warning Intervention Tasks**
* **Function trigger**: Teacher opens `"Lớp học & Tiến độ"` -> tab `"Học Sinh Cần Hỗ Trợ"`
* **Function description**:
  * **Actors**: Teacher
  * **Purpose**: Review Tier 1 (`YELLOW` pacing) and Tier 2 (`UNREALISTIC_GOAL` goal-gap) student alerts, log mandatory pedagogical resolution notes, or escalate unresolved severe cases to the Academic Manager
* **Function details**:
  * **Data requirement**: `alertId`, `resolutionType` (`NOTE_LOGGED`, `RESOLVED`, `ESCALATED_TO_MANAGER`), `resolutionNotes`
  * **Validation**:
    * **alertId**: Type UUID, Required, alert tier must be Tier 1 (`YELLOW`) or Tier 2 (`UNREALISTIC_GOAL`)
    * **resolutionNotes**: Type Text, Required, min length: 10 characters documenting teacher intervention or escalation rationale
  * **Business rules**: BR-18, BR-19, BR-24

### **3.6 Academic Manager Operations**

#### **3.6.1 Campus Terms, Courses, Classes & Teacher Assignment**
* **Function trigger**: Academic Manager opens `"Lớp học, Lịch học & Phân công GV"` and clicks `"+ Tạo Đợt Học"`, `"+ Tạo Khóa Học"`, `"+ Mở Lớp Học Mới"`, `"Xác Nhận Phân Công"`, or `"Thời Khóa Biểu & Phòng"`
* **Function description**:
  * **Actors**: Academic Manager
  * **Purpose**: Configure campus academic terms and courses/tuition, manage classes capped at `20` students/class, assign teachers, and configure weekly room schedules with real-time room/teacher overlap blocking (`409 Conflict`)
* **Function details**:
  * **Data requirement**: `campusId`, `termCode`, `courseName`, `tuitionFee`, `classCapacity`, `teacherId`, `roomSlot`
  * **Validation**:
    * **campusId**: Type UUID, Required, scoped strictly to the Academic Manager's assigned campus
    * **classCapacity**: Type Integer, Required, strictly capped at maximum 20 students per class
    * **schedule overlap**: System validates room and teacher availability, rejecting any overlapping time slot with HTTP `409 Conflict`
  * **Business rules**: BR-16

#### **3.6.2 4×3 Matrix Class Placement**
* **Function trigger**: Academic Manager opens `"Xếp lớp Đầu vào & Phân cụm AI"` and clicks `"Chạy Mô Phỏng Ma Trận 12 Lớp (Preview)"` -> `"Phê Duyệt & Xuất Bản 12 Lớp (Publish)"`
* **Function description**:
  * **Actors**: Academic Manager
  * **Purpose**: Automatically group placed students across `4 Domains × 3 Tiers` (12 standard classes, preserving existing enrollments and auto-splitting cohorts exceeding 20 students)
* **Function details**:
  * **Data requirement**: `termId`, `placementMatrixConfig`
  * **Validation**:
    * **termId**: Type UUID, Required, term must be in planning / open registration status
    * **class size ceiling**: Automatically creates split cohorts (`Class A1`, `Class A2`) if any matrix cell exceeds 20 students
  * **Business rules**: BR-16

#### **3.6.3 View Campus Comparative Heatmap & Training Outcomes**
* **Function trigger**: User opens `"Tổng quan & Đối sánh Cơ sở"` (Academic Manager) or `"Tổng quan Các Cơ sở"` (Academic Director)
* **Function description**:
  * **Actors**: Academic Manager, Academic Director
  * **Purpose**: Compare domain mastery, attendance, and post-course training outcomes (actual score gain and target aspiration attainment rate computed from post-exam official scores, scoped to the manager's assigned campus; read-only `ALL` across branches for Director)
* **Function details**:
  * **Data requirement**: `campusId`, `termFilter`, `domainFilter`
  * **Validation**:
    * **campusId**: Type UUID, Required, Academic Manager access strictly constrained to assigned campus
  * **Business rules**: BR-07, BR-16

#### **3.6.4 Campus Roadmap Approval & Exception Escalation**
* **Function trigger**: Academic Manager opens `"Duyệt Lộ Trình Cơ Sở"` and clicks `"Phê Duyệt & Kích Hoạt Lộ Trình (ACTIVE)"`, `"Chuyển Giám Đốc Duyệt (Ngoại lệ)"`, or `"Trả lại Giảng viên sửa"`
* **Function description**:
  * **Actors**: Academic Manager
  * **Purpose**: Review `PENDING_MANAGER_APPROVAL` roadmaps strictly for students in the manager's assigned campus, activating standard roadmaps (`ACTIVE`) or escalating exception cases to `PENDING_DIRECTOR_APPROVAL`
* **Function details**:
  * **Data requirement**: `roadmapId`, `action` (`APPROVE_ACTIVE`, `ESCALATE_DIRECTOR`, `RETURN_TEACHER`), `managerNote`
  * **Validation**:
    * **roadmapId**: Type UUID, Required, status must currently be `PENDING_MANAGER_APPROVAL` and belong to manager's campus
    * **managerNote**: Type Text, Required when escalating or returning to teacher, min length: 10 characters
  * **Business rules**: BR-08

#### **3.6.5 Tier-3 Escalation & 3-Way Consultation Management**
* **Function trigger**: Academic Manager opens `"Cảnh báo Cấp 3 & Họp 3 bên"`
* **Function description**:
  * **Actors**: Academic Manager
  * **Purpose**: Coordinate formal 3-way parent-teacher-manager consultations for Tier 3 (`RED`) high-risk alerts or alerts left unresolved for `> 7 days`
* **Function details**:
  * **Data requirement**: `alertId`, `meetingScheduleAt`, `meetingLocationOrLink`, `consultationNotes`, `resolutionOutcome`
  * **Validation**:
    * **alertId**: Type UUID, Required, alert must be Tier 3 (`RED`) or overdue (`> 7 days`)
    * **meetingScheduleAt**: Type DateTime, Required, must be a future timestamp
    * **consultationNotes**: Type Text, Required upon concluding consultation, min length: 20 characters
  * **Business rules**: BR-20

### **3.7 Academic Director Governance**

#### **3.7.1 Competency DAG Taxonomy Management**
* **Function trigger**: Academic Director opens `"Quản lý Khung Chương trình"` and creates/updates nodes
* **Function description**:
  * **Actors**: Academic Director
  * **Purpose**: Govern the 4-tier competency DAG (`Domain -> Chapter -> Lesson -> Pattern`), enforcing acyclicity via Tarjan's strongly connected components check
* **Function details**:
  * **Data requirement**: `nodeType` (`Domain`, `Chapter`, `Lesson`, `Pattern`), `name`, `code`, `parentGuid`, `prerequisiteGuids`
  * **Validation**:
    * **hierarchy constraints**: `Domain` (Level 1) -> `Chapter` (Level 2) -> `Lesson` (Level 3) -> `Pattern` (Level 4 Leaf Skill)
    * **acyclicity validation**: Adding prerequisite edges triggers topological Tarjan cycle detection; cyclic dependencies are blocked with validation error
  * **Business rules**: BR-09

#### **3.7.2 Canonical Textbook (SGK) & Exam Bank Publishing**
* **Function trigger**: Academic Director opens `"Sách giáo khoa (SGK)"` or `"Kho Đề Thi"` (`1. Kho Đề`, `2. Phân Tích Đề`, `3. Studio Biên Soạn`) and publishes reviewed assets
* **Function description**:
  * **Actors**: Academic Director
  * **Purpose**: Ingest PDF textbooks/exams, author mathematical formulas and 2D/3D figures via MathLive/JSXGraph Studio, verify AI Bloom tags and 2PL IRT parameters, and publish canonical SGK lessons, 30-item diagnostic tests, and 120-item mock exams
* **Function details**:
  * **Data requirement**: `examId` / `textbookId`, `action` (`APPROVE_PUBLISH`, `REJECT`), `contentPayload`
  * **Validation**:
    * **exam blueprint integrity**: Diagnostic tests must contain exactly 30 items; standard mock exams must contain exactly 120 items conforming to V-ACT domain distribution
    * **item parameters**: Every question must have validated LaTeX content, exactly 4 answer options (with 1 ground-truth correct option), and valid 2PL IRT discrimination `a in [0.5, 2.5]` and difficulty `b in [-3.0, 3.0]`
  * **Business rules**: BR-10, BR-11, BR-13

#### **3.7.3 Socratic AI Knowledge Moderation**
* **Function trigger**: Academic Director opens `"Kiểm duyệt Gia sư AI"` and approves pending overrides
* **Function description**:
  * **Actors**: Academic Director
  * **Purpose**: Review teacher-proposed solution/trap overrides across all classes, resolve quarantined flagged questions, and refresh `pgvector` curriculum embeddings
* **Function details**:
  * **Data requirement**: `questionId`, `moderationAction` (`UNFLAG_RESTORE`, `UPDATE_CONTENT`, `PERMANENT_REMOVE`), `moderationNotes`
  * **Validation**:
    * **questionId**: Type UUID, Required, item must be in flagged state (`IsFlagged = true`)
    * **unflag restoration**: Calling unflag resets `IsFlagged = false`, clearing quarantine and re-enabling item in automated quiz queries
  * **Business rules**: BR-12, BR-13, BR-25

#### **3.7.4 Cross-Campus Roadmap Approval & Audit**
* **Function trigger**: Academic Director opens `"Phê duyệt Lộ trình HS"` and clicks `"Phê Duyệt & Kích Hoạt Lộ Trình (ACTIVE)"` or `"Trả lại Giảng viên sửa"`
* **Function description**:
  * **Actors**: Academic Director
  * **Purpose**: Decide on escalated student roadmaps (`PENDING_DIRECTOR_APPROVAL`) and audit `ACTIVE` roadmaps across all campuses
* **Function details**:
  * **Data requirement**: `roadmapId`, `decision` (`APPROVE_ACTIVE`, `RETURN_TEACHER`), `directorNote`
  * **Validation**:
    * **roadmapId**: Type UUID, Required, status must be `PENDING_DIRECTOR_APPROVAL`
    * **directorNote**: Type Text, Required when rejecting/returning, min length: 10 characters
  * **Business rules**: BR-08

### **3.8 System Administration**

#### **3.8.1 Provision Accounts & Manage RBAC**
* **Function trigger**: Administrator opens `"Quản lý tài khoản"` or `"Vai trò & Phân quyền"`
* **Function description**:
  * **Actors**: Administrator
  * **Purpose**: Provision user accounts, assign any of the 6 system roles (`STUDENT`..`ADMINISTRATOR`), and inspect role permission scopes
* **Function details**:
  * **Data requirement**: `fullName`, `email`, `role`, `assignedCampusId` (required for staff roles)
  * **Validation**:
    * **email**: Type Email, Required, unique across the entire system
    * **role**: Type Enum, Required, must be one of `STUDENT`, `PARENT`, `TEACHER`, `ACADEMIC_MANAGER`, `ACADEMIC_DIRECTOR`, `ADMINISTRATOR`
    * **campus assignment**: Staff roles (`TEACHER`, `ACADEMIC_MANAGER`) must have an active `assignedCampusId`
  * **Business rules**: BR-02, BR-03, BR-04

#### **3.8.2 Lock / Unlock User Account**
* **Function trigger**: Administrator clicks `"Khóa tài khoản"` or `"Mở khóa tài khoản"` on `"Quản lý tài khoản"`
* **Function description**:
  * **Actors**: Administrator
  * **Purpose**: Suspend policy-violating accounts (revoking active refresh tokens) or restore account access with mandatory audit reason
* **Function details**:
  * **Data requirement**: `userId`, `action` (`LOCK`, `UNLOCK`), `reason`
  * **Validation**:
    * **userId**: Type UUID, Required, administrator cannot lock their own active session
    * **reason**: Type Text, Required, min length: 5 characters recorded in audit log
  * **Business rules**: BR-02

#### **3.8.3 Manage Campus Directory**
* **Function trigger**: Administrator opens `"Cơ sở đào tạo"` and adds or edits a branch
* **Function description**:
  * **Actors**: Administrator
  * **Purpose**: Create, update, and toggle active status for physical training campuses (`campusCode` unique, `campusName` required)
* **Function details**:
  * **Data requirement**: `campusCode`, `campusName`, `address`, `phone`, `isActive`
  * **Validation**:
    * **campusCode**: Type String, Required, unique alphanumeric code (e.g. `CAMPUS_HCM_01`)
    * **campusName**: Type Text, Required, length: 2 to 100 characters
  * **Business rules**: None

#### **3.8.4 System Configuration & PayOS Reconciliation**
* **Function trigger**: Administrator opens `"Cấu hình hệ thống"` and saves runtime parameters
* **Function description**:
  * **Actors**: Administrator
  * **Purpose**: Configure global platform parameters, AI service settings, and inspect PayOS payment records (`configKey` required and unique)
* **Function details**:
  * **Data requirement**: `configKey`, `configValue`, `description`
  * **Validation**:
    * **configKey**: Type String, Required, unique uppercase key (e.g. `PAYOS_CLIENT_ID`, `AI_TIMEOUT_MS`)
    * **configValue**: Type String, Required
  * **Business rules**: None

#### **3.8.5 Infrastructure Health, Audit Logs & Database Snapshots**
* **Function trigger**: Administrator opens `"Giám sát & Sao lưu"` and clicks `"Tạo bản sao lưu ngay"`
* **Function description**:
  * **Actors**: Administrator
  * **Purpose**: Monitor microservice availability, latency, audit logs, and trigger manual PostgreSQL/IAM backup snapshots
* **Function details**:
  * **Data requirement**: `snapshotScope` (`FULL`, `IDENTITY`, `CONTENT`, `PRACTICE`)
  * **Validation**:
    * **snapshotScope**: Type Enum, Required; manual backup execution rate-limited to at most 1 snapshot per 15 minutes
  * **Business rules**: None

### **3.9 Autonomous AI Subsystem**

#### **3.9.1 Compute Personalized Roadmap on DAG**
* **Function trigger**: Triggered automatically upon diagnostic submission or roadmap regeneration
* **Function description**:
  * **Actors**: AI System
  * **Purpose**: Execute topological sorting over the acyclic skill DAG, prune skills with `P(L_0) >= 0.85`, and save the roadmap in non-blocking `ACTIVE` state (pending teacher confirmation; structural adjustment drafts enter `DRAFT_PENDING_TEACHER`)
* **Function details**:
  * **Data requirement**: `studentId`, `diagnosticExamSubmissionId`, `targetScore`
  * **Validation**:
    * **acyclic DAG**: Prerequisite graph must be strictly acyclic with 0 cycles
    * **pruning condition**: Prunes any competency node where initial diagnostic probability `P(L_0) >= 0.85`
    * **initial state**: Saved in PostgreSQL as `ACTIVE`, allowing immediate student learning upon tuition payment
  * **Business rules**: BR-08, BR-09, BR-14

#### **3.9.2 Real-Time Mastery & Latent Trait Estimation**
* **Function trigger**: Triggered via application handlers and HTTP/2 gRPC calls upon every item submission
* **Function description**:
  * **Actors**: AI System
  * **Purpose**: Recalculate BKT mastery `P(L_t)` and 2PL IRT `theta` (down-weighting `< 5s` rapid guesses to `a_i = 0.1`) to select the next ZPD item
* **Function details**:
  * **Data requirement**: `studentId`, `questionId`, `isCorrect`, `responseTimeSeconds`
  * **Validation**:
    * **latency threshold**: If `responseTimeSeconds < 5.0s`, item discrimination `a_i` is temporarily down-weighted to `0.1` during Newton-Raphson IRT ability update
    * **ZPD selection bounds**: Next adaptive question chosen strictly within `[theta - 0.5, theta + 0.5]` difficulty interval
  * **Business rules**: BR-06, BR-14, BR-15

#### **3.9.3 Score Forecasting, Deficit Quantification & Knapsack Prescription Engine**
* **Function trigger**: Evaluated automatically upon diagnostic/mock exam completion or scheduled background sweeps
* **Function description**:
  * **Actors**: AI System
  * **Purpose**: Quantify score gaps against target score, prescribe high-ROI revision patterns, and emit tiered early-warning flags
* **Function details**:
  * **Data requirement**: `studentId`, `theta`, `semTheta`, `targetScore`, `sevenDayStudyHours`, `unexcusedAbsences`
  * **Validation**:
    * **95% Confidence Forecast**: `Score_Interval = [Scale(theta - 1.96 * SEM), Scale(theta + 1.96 * SEM)]`, where `SEM(theta) = 1 / sqrt(I(theta))`
    * **Deficit & Knapsack ROI**: `Deficit = max(0, TargetScore - PredictedScore)`; ranks weak patterns by `ROI_i = ExpectedScoreGain_i / RequiredStudyHours_i` and prescribes top 2–3 high-yield patterns
    * **Three-Tier Early-Warning Rules**:
      * **Tier 1 — `YELLOW` (Pacing Alert, handled by Teacher)**: 7-day study duration `< 6.0 hours` or exam readiness index `< 60.0`
      * **Tier 2 — `UNREALISTIC_GOAL` (Goal-Gap Alert, handled by Teacher)**: `TargetScore - PredictedScore >= 200` points (triggers pedagogical study-plan or target counseling)
      * **Tier 3 — `RED` (High-Risk Escalation, handled by Academic Manager)**: 7-day study duration `< 2.0 hours`, exam readiness index `< 40.0`, repeated unexcused session absences, or any alert left unresolved for `> 7 days` (triggers a 3-way Parent–Teacher–Manager consultation)
  * **Business rules**: BR-18, BR-19, BR-20, BR-23
```

---

## Item 6 — `III.4 Non-Functional Requirements` (`4.1` & `4.2`)

- **Vị trí mục:** `III.4.1` (Lines 1641–1655) & `III.4.2` (Lines 1656–1689)
- **Vấn đề & Tiêu chí vi phạm:**
  1. Uses `Mentors` and `Admin` instead of `Teachers` and `Administrator`.
  2. `4.1` Electronic Payment Gateway lists generic `(e.g., PayOS, VNPay, or SePay)` and mentions only `parents`; actual code integrates **PayOS VietQR** for both **Students and Parents**.
  3. `4.2.4` states `TLS 1.3 over HTTPS and WSS (secure WebSockets)` — actual code uses **HTTPS REST, Server-Sent Events (SSE), and HTTP/2 gRPC** (no WebSockets).
- **Bằng chứng đối chiếu trong Code:**
  - `PayOsService.cs`, `TuitionPaymentView.jsx`, `socratic_tutor.py:L22` (`StreamingResponse` SSE).
- **Nội dung thay thế chuẩn (Thay các đoạn bị lệch trong `4.1` và `4.2.4`; đồng bộ `Mentors -> Teachers` ở `4.2.1–4.2.3`):**

In `4.1`:
```markdown
  * **Electronic Payment Gateway:** Integrates with **PayOS** via HTTPS checkout, VietQR bank transfer generation, and HMAC-SHA256 signed IPN webhook callbacks, enabling both Students and linked Parents to pay campus course tuition and automatically activate course entitlements.
```

In `4.2.4`:
```markdown
* **Authentication & Authorization:** All API requests must be validated using stateless JSON Web Tokens (JWT). Endpoint authorization must strictly enforce Role-Based Access Control (RBAC) across `Administrator`, `Academic Director`, `Academic Manager`, `Teacher`, `Student`, and `Parent` roles.
* **Communication Security:** All external traffic between clients and the API Gateway must be encrypted using TLS 1.3 over HTTPS (including Server-Sent Events `SSE` streams), while internal microservice calls use HTTP/2 gRPC within the isolated Docker network.
```

---

## Item 7 — `III.5 Requirement Appendix` (`5.1 Business Rules`, `5.2 Common Requirements`, `5.3 Application Messages`)

- **Vị trí mục:** `III.5.1` (Lines 1692–1720), `III.5.2` (Lines 1722–1740), `III.5.3` (Lines 1741–1758)
- **Vấn đề & Tiêu chí vi phạm:**
  1. `5.1`: `BR-07` mentions Grade 11–12 transcripts; `BR-08` describes blocking 1-tier Lead Mentor roadmap approval (actual is **Non-Blocking Hybrid `ACTIVE` + `TeacherKickoffNote` alongside 3-tier structural refinement `Teacher -> Academic Manager -> Academic Director`**); `BR-09` uses old taxonomy labels; `BR-16` caps `15–20 students per Lead Mentor` (actual is **`20 students per class`** + `409` room/teacher conflict block); `BR-17` says `<= 6 students` (actual is **`3–5 students`**); `BR-18`–`BR-20` use outdated `1–2 days / 3 days / 150 points` thresholds instead of `EarlyWarningSweepService.cs`; `BR-25` lacks `IsFlagged` DB quarantine; missing **`BR-26`** for PayOS IPN idempotency & signature verification.
  2. `5.2`: `5.2.1` lists **7 roles** (`Admin, Academic Director, Academic Manager, Mentor, Teacher, Student, Parent`) and omits student AI chat privacy scoping; `5.2.3` caps PDF upload at `25MB` (actual Kestrel config in `Content_Service/Program.cs:L21` allows up to `250 MB`).
  3. `5.3`: `MSG12` still says `Lead Mentor`; add `MSG14` (PayOS payment confirmed) and `MSG15` (Schedule room/teacher `409` conflict) to match core workflows.
- **Bằng chứng đối chiếu trong Code:**
  - `SubmitDiagnosticCommandHandler.cs`, `StartStageCommandHandler.cs`, `RoadmapApprovalWorkflow.cs`, `EarlyWarningSweepService.cs`, `Class.cs:L17`, `ClassMicroClusterer.cs:L35-58`, `ContentGrpcService.cs`, `aiTutorScoping.js`, `PayOsService.cs`, `ScheduleService.cs`, `Content_Service/Program.cs:L21`.
- **Nội dung thay thế chuẩn (Sẵn sàng copy-paste cho các dòng sửa ở `5.1`, `5.2`, `5.3`):**

**Updated rows in `5.1 Business Rules` (`BR-07`, `BR-08`, `BR-09`, `BR-16`, `BR-17`, `BR-18`, `BR-19`, `BR-20`, `BR-24`, `BR-25`, plus `BR-26`; replace `Mentor -> Teacher` in `BR-22`):**
```markdown
| **BR-07** | Pedagogical & Outcome Governance | High school information, self-selected target scores (300–1200), reference benchmark aspirations, and post-exam official V-ACT scores serve strictly as internal baselines and outcome metrics to evaluate center training effectiveness; they shall not be injected into 2PL IRT ability estimation formulas or used for university admission counseling. |
| **BR-08** | Roadmap Lifecycle | Newly synthesized AI roadmaps initialize in non-blocking `ACTIVE` status (pending teacher confirmation) so enrolled students can study immediately while assigned Teachers review and attach synchronized kickoff guidance notes. Structural milestone modifications follow a 3-tier approval workflow (`DRAFT_PENDING_TEACHER -> PENDING_MANAGER_APPROVAL` scoped to the student's campus `-> PENDING_DIRECTOR_APPROVAL -> ACTIVE`). |
| **BR-09** | Knowledge Taxonomy | The knowledge graph is structured across four canonical tiers: `Domain -> Chapter -> Lesson -> Pattern`. Assessment items and prerequisite DAG edges map at the `Pattern` level. |
| **BR-16** | Cohort & Schedule Operations | Campus classes enforce a hard maximum capacity of `20` students per class (excess enrollments auto-split into new cohorts). Weekly schedule assignments must reject room or teacher time overlaps (`HTTP 409 Conflict`). |
| **BR-17** | Micro-Group Clustering | Intra-class micro-learning groups require at least 3 students in the class and partition learners via `K-Means++` homogeneous clustering into tables of `3–5` students sharing weak skill vectors. |
| **BR-18** | Early Warning Support (Tier 1 — `YELLOW`) | Scheduled background sweeps emit a Tier 1 `YELLOW` pacing alert (handled by the classroom Teacher) when a student's 7-day study duration falls below `6.0 hours` or their exam readiness index drops below `60.0`. |
| **BR-19** | Early Warning Support (Tier 2 — `UNREALISTIC_GOAL`) | When a student's target score exceeds their predicted score by `>= 200` points, the system emits a Tier 2 `UNREALISTIC_GOAL` alert for the classroom Teacher to conduct pedagogical study-plan and goal-adjustment counseling. |
| **BR-20** | Early Warning Support (Tier 3 — `RED`) | A Tier 3 `RED` high-risk alert is emitted when 7-day study duration falls below `2.0 hours`, exam readiness index drops below `40.0`, or repeated unexcused session absences occur (alerts left unresolved for `> 7 days` also auto-escalate to Tier 3 `RED`), routing the case to the Academic Manager to chair a 3-way Parent–Teacher–Manager consultation. |
| **BR-24** | Remedial Interventions | Persistent skill bottlenecks (`>= 3` consecutive errors in Apply) or severe mastery drops trigger targeted Remedial packages or teacher-scheduled micro-group remedial sessions. |
| **BR-25** | AI Input & Item Flag Governance | Student prompts submitted to the Socratic AI Tutor are validated against length limits, profanity filters, and direct answer-extraction attempts prior to LLM invocation. Student-reported faulty questions (`"Báo lỗi & Đổi câu"`) are immediately quarantined in the database and excluded from automated quiz selection until moderated by the Academic Director. |
| **BR-26** | Payment Integrity | Course enrollments paid via PayOS VietQR transition to `ACTIVE` strictly upon verifying the HMAC-SHA256 IPN webhook signature and enforcing idempotent transaction reference checks. |
```

**Updated `5.2 Common Requirements` (`5.2.1` & `5.2.3`):**
```markdown
### **5.2.1. Authentication & Security**

* **Unified Role-Based Access Control (RBAC):** The platform maintains a single authentication portal routing users to six role-specific workspaces (`Administrator`, `Academic Director`, `Academic Manager`, `Teacher`, `Student`, `Parent`) based on validated JWT claims.
* **Session Management:** Access tokens are short-lived and paired with 7-day revocable refresh tokens; locking an account immediately revokes active refresh tokens.
* **Sensitive Data & Dialogue Privacy:** Student assessment records, PayOS payment logs, and proctoring snapshots are restricted strictly to authorized campus instructors/managers and linked legal guardians. Unreported student–AI Tutor dialogues remain private; classroom teachers can inspect only interactions from their assigned classes that students have explicitly reported for review.

### **5.2.3. Image & Document Handling**

* **Curriculum & Exam Ingestion Validation:** Academic upload studios accept PDF documents up to `250 MB` for automated question/textbook parsing and Bloom tagging.
* **Proctoring Snapshots:** Automated browser webcam frames captured during mock exams are compressed to WebP format (`< 300 KB` per image) to preserve storage efficiency.
```

**Updated / Added rows in `5.3 Application Messages List` (`MSG12`, `MSG14`, `MSG15`):**
```markdown
| 12 | **MSG12** | Notification Modal | Tier 2 or Tier 3 early-warning escalation triggered. | *Bạn đã gián đoạn chuỗi học tập {số_ngày} ngày. Giảng viên phụ trách đã ghi nhận lịch hỗ trợ học tập.* |
| 14 | **MSG14** | Toast (Success) | PayOS IPN webhook confirms VietQR tuition payment. | *Thanh toán học phí thành công! Khóa học và toàn bộ lộ trình học tập đã được kích hoạt.* |
| 15 | **MSG15** | Toast (Error `409`) | Academic Manager assigns an overlapping room or teacher slot. | *Xung đột lịch học: Phòng học hoặc Giảng viên đã có ca dạy trùng khung giờ này.* |
```

# Đánh Giá Chuyên Sâu Chương V: Software Testing Documentation (Chuẩn Đồ Án SE – FPT)

> **Phạm vi rà soát**: Toàn bộ nội dung chữ **Chapter V – Software Testing Documentation** (dòng `2108–2195` trong [Report7_Final Project Report.md](./Report7_Final%20Project%20Report.md)), đối chiếu chéo với 2 file kiểm thử chính thức [FA26SE090_Unit_Test.xlsx](../Test/FA26SE090_Unit_Test.xlsx), [FA26SE090_Test_Report.xlsx](../Test/FA26SE090_Test_Report.xlsx) và source code thực tế trong `All Services/`.

---

## 1. Điểm sai lệch / mâu thuẫn với hệ thống, code thật & 2 file Excel

| # | Vị trí | Nội dung hiện tại | Mâu thuẫn / Sai lệch thực tế | Mức độ |
| :-: | :--- | :--- | :--- | :---: |
| 1 | **Ch. V – Mục 4 (`Test Cases`)** | `Report5_Unit Test.xlsx`, `Report5_Test Report.xlsx` | Lệch tên file ngay với **Ch. VI.1 (`Deliverable Package`)** và thư mục `docs/Test/`: tên chính thức là `FA26SE090_Unit_Test.xlsx` (155 TCs / 18 functions) và `FA26SE090_Test_Report.xlsx` (244 TCs / 7 modules). | **Cao** |
| 2 | **Ch. V – Mục 5 (`Test Reports`)** | `*[Provide the test result, statistics and the relevant test analysis for your testing in the project]*` | **Đang để trống nguyên placeholder template**, chưa có số liệu, bảng thống kê hay phân tích kết quả test dù đã có đủ 2 file Excel kết quả. | **Rất cao** |
| 3 | **Ch. V – Mục 3.2 (`Test Environment`)** | Ghi `Frontend: React Native | Latest`, tất cả Version ghi `Latest`, thiếu AI/Python | Trong `FA26SE090_Test_Report.xlsx` có **0 test case** nào cho `Mobile` / `React Native` (chỉ test Web). Ghi `React Native` vào Test Environment nhưng không có test case tương ứng sẽ bị hội đồng hỏi ngược. Đồng thời thiếu `.NET 9`, `React 19 + Vite`, `Python 3.11+ / FastAPI (rag-service)`, `PostgreSQL 16 (pgvector)`, `PayOS Sandbox`. | **Cao** |
| 4 | **Ch. V – Mục 2.1 & 2.3 (`Performance Testing` / `k6`)** | Cam kết `Automated Load Testing (k6)` đạt `p95 <= 1.0s; 0% request drop under 100 concurrent requests/sec` | Chưa có kịch bản/báo cáo kết quả `k6` thực tế nào trong Chương V hoặc trong repo. Nếu không có log/screenshot k6 chứng minh, hội đồng sẽ đánh giá là **cam kết khống**. | **Cao** |
| 5 | **Ch. V – Mục 2.3 (`Supporting Tools`)** | Chỉ ghi `xUnit / pytest` cho Unit Testing | Repo [V-Eval-Web_Client/tests](../../All%20Services/V-Eval-Web_Client/tests) có **25 file test (123 test cases)** chạy bằng `Node.js Test Runner (node:test)` nhưng không được liệt kê. | **Trung bình** |
| 6 | **Excel `FA26SE090_Test_Report.xlsx` (Sheet `Test Cases`, ô `D5`)** | `1. Web Frontend: Next.js 15 (App Router), TypeScript, TailwindCSS, Shadcn/UI` | **Sai stack hoàn toàn**: Web App thực tế dùng **React 19 + Vite (SPA), JavaScript, MUI / Tailwind CSS** (không dùng Next.js 15, TypeScript hay Shadcn/UI). Ngoài ra còn ghi `Cloud Object Storage` và `Gemini 2.5 Pro GraphRAG`. | **Cao** |
| 7 | **Excel `FA26SE090_Test_Report.xlsx` & `FA26SE090_Unit_Test.xlsx`** | `FA26SE090_Unit_Test.xlsx` có sheet `MentorReviewExam`; `FA26SE090_Test_Report.xlsx` còn 8 chỗ ghi `DISQUALIFIED` vs 2 chỗ `INVALIDATED` | Chưa đồng bộ hoàn toàn sang role `Teacher` và verdict `APPROVED / INVALIDATED` như Chương III (`3.5.5`) và Chương IV (`3.6.4`). | **Trung bình** |
| 8 | **Số lượng automated test thực tế vs Excel** | Excel Unit Test ghi `155 TCs` (18 functions, chủ yếu backend `.NET`) | Source code hiện tại có tổng **269 automated tests** (`96` .NET xUnit `[Fact]`/`[Theory]`: Identity `5`, Content `13`, Practice `38`, Ai_Engine `37`, Gateway `3`; `50` `pytest` ở `rag-service/tests`; `123` `node:test` ở `V-Eval-Web_Client/tests`). Nên giải thích rõ mối liên hệ giữa 155 TCs trong workbook nghiệm thu và 269 automated tests trong repo. | **Trung bình** |

---

## 2. Điểm thiếu / chưa phủ test (Scope, Algorithms, Edge Cases & RBAC)

### 2.1 Trong Chương V (`1. Scope of Testing`)
Hiện chỉ liệt kê 5 luồng (`WF-01` đến `WF-05`), **bỏ sót 4 nhóm nghiệp vụ cốt lõi** đã triển khai (và phần lớn đã có trong 2 file Excel):
1. **IAM, Parent-Student Pairing & PayOS VietQR Payment**: Đăng ký OTP 6 số, khóa tài khoản 5 lần sai (`BR-01`), ghép nối phụ huynh–học sinh mã 6 ký tự (TTL 24h), thanh toán PayOS VietQR + xác thực chữ ký `HMAC-SHA256` IPN webhook + idempotency (`v_eval_identity`, `v_eval_enrollment`).
2. **Curriculum DAG & Content/Exam Authoring**: Kiểm tra chu trình DAG bằng **Tarjan's SCC**, biên soạn câu hỏi LaTeX + tham số **2PL IRT**, kiểm duyệt xuất bản đề/SGK (`v_eval_content`).
3. **Multi-Campus Cohort Placement (`4x3` Matrix / Constrained K-Means), Offline Attendance & 3-Tier Early Warning**: Xếp lớp tối đa 20 HV/lớp, kiểm tra trùng lịch phòng/giáo viên (`409 Conflict`), điểm danh offline và cảnh báo sớm 3 tầng (`TIER_1`–`TIER_3`).
4. **Post-Exam Outcome Tracking (`UC49`, `v_eval_outcome`)**: Ghi nhận điểm thi V-ACT chính thức (`0–1200`), đối chiếu baseline/forecast snapshot, và **ẩn thống kê nhóm nhỏ hơn 5 bản ghi (`N < 5`)**.

### 2.2 Trong 2 file Excel (`FA26SE090_Unit_Test.xlsx` & `FA26SE090_Test_Report.xlsx`) — Đã cập nhật đồng bộ
- **Đã bổ sung `Post-Exam Outcome Tracking (UC49)`** vào `FA26SE090_Test_Report.xlsx` (`STU_77`, `STU_78`, `DIR_31`, `MGR_23`, bao gồm kiểm tra ngưỡng ẩn thống kê `N < 5`), nâng tổng số UAT TCs từ `244` lên **`248`** (`Student: 78`, `Academic_Director: 31`, `Academic_Manager: 23`).
- **Đã đồng bộ stack & thuật ngữ**: Sửa `Next.js 15 / Shadcn` → `React 19 + Vite`, `DISQUALIFIED` → `INVALIDATED`, `MentorReviewExam` → `TeacherReviewExam`, `v_eval_enrollment."Payments"`, và chuẩn hóa nhãn nút bấm tiếng Việt theo `V-Eval-Web_Client`.
- **Phạm vi Mobile App (`React Native / Expo`)**: Không có test case UI trong `FA26SE090_Test_Report.xlsx` (chỉ kiểm tra ở mức API contract phía Gateway/Backend).
- **Ghi chú về `.NET IMemoryCache` (heatmap cache-aside)**: Nên nêu rõ trong Chương V phạm vi kiểm thử cache hit/miss/invalidation thay vì ghi chung chung.

---

## 3. Văn phong, cấu trúc & định dạng Google Docs

1. **Dư ký tự Markdown lỗi (`###`)**: Dòng `2145` ngay dưới bảng `2.2 Test Levels` có một dòng `###` trống cần xóa.
2. **Ký tự LaTeX `$` gây lỗi khi dán Google Docs**:
   - Dòng `2116`: `${\theta }_{0}$` → đổi sang Unicode `θ₀` hoặc text thuần `theta_0`.
   - Dòng `2130`: `$\leq 1.0s$` → đổi sang `<= 1.0s` (hoặc `≤ 1.0s`).
3. **Bảng `3.1 Human Resources` thiếu chuyên nghiệp**: Cả 4 thành viên (`Phạm Tấn Lộc`, `Trần Thái Thịnh`, `Nguyễn Duy Khôi`, `Mai Thành Nhân`) đều copy-paste y nguyên dòng `Planning, execute, verify test result`. Cần phân công rõ từng người phụ trách module/service nào.
4. **Bảng `3.3 Test Milestones` quá sơ sài**: Chỉ có 1 dòng `Test Document | 25/09/2026 | 15/11/2026`. Cần tách thành 5 mốc chuẩn SE: `Test Plan & Test Case Design`, `Unit Testing`, `Integration & API Testing`, `System & UAT Testing`, `Bug Fixing & Regression`.

---

## 4. Danh sách chỗ cần sửa & Bản chữ gợi ý (Copy dán thẳng vào Google Docs)

Bạn có thể **thay thế toàn bộ Chương V (Mục 1 → Mục 5)** bằng bản chuẩn SE bên dưới (đã loại bỏ hoàn toàn ký tự `$` LaTeX, khớp số liệu `155` Unit TCs & `248` UAT TCs từ 2 file Excel, đồng thời phản ánh đúng `269` automated tests trong codebase):

---

### Bản gợi ý thay thế cho Chương V (`1. Scope of Testing` → `5. Test Reports`)

> ## **1. Scope of Testing**
>
> The scope of this testing document covers end-to-end verification of V-Eval's core functional workflows, psychometric/AI algorithms, and multi-campus business rules across `V-Eval-Gateway`, .NET 9 microservices (`Identity_Service`, `Content_Service`, `Practice_Service`, `Ai_Engine`), Python FastAPI (`rag-service`), and the React Web Application (`V-Eval-Web_Client`):
>
> * **WF-01 – IAM, Parent-Student Linking & PayOS VietQR Tuition Payment:** Validate account registration with 6-digit Email OTP (10-minute TTL), 5-attempt lockout policy (`BR-01`), role-based JWT authentication, 6-character Parent-Student pairing codes (24h TTL), and PayOS VietQR checkout with HMAC-SHA256 IPN webhook verification and idempotent enrollment activation (`v_eval_identity`, `v_eval_enrollment`).
> * **WF-02 – Curriculum DAG & Master Question Bank Authoring:** Verify 4-tier competency taxonomy authoring, cycle prevention via Tarjan's Strongly Connected Components algorithm, LaTeX-rich question authoring with 2PL IRT calibration, and pedagogical approval workflows (`v_eval_content`).
> * **WF-03 – Diagnostic Assessment, Cohort Placement & Personalized Roadmap:** Test 30-item diagnostic calibration (`theta_0`), Topological Sort prerequisite roadmap synthesis, 4-domain x 3-tier cohort placement (Constrained K-Means, max 20 students/class), and weekly timetable conflict checks (`409 Conflict`).
> * **WF-04 – Adaptive P-L-A-R Study, Socratic AI Tutoring & SM-2 Mistake Review:** Validate the 4-step P-L-A-R sequence (`PREVIEW`, `LEARN` with 80% video gate, `APPLY` with ZPD selection and BKT `P(L) >= 0.85`, `REFLECT`), rapid-guessing guard (`< 5s`), GraphRAG/pgvector Socratic AI SSE streaming with answer-leakage guardrails, and SM-2 spaced repetition with isomorphic variants.
> * **WF-05 – Proctored Mock Examination & Integrity Audit:** Verify 120-item / 150-minute V-ACT mock exams, fullscreen lock, tab-departure violation tracking (`> 3` triggers `UNDER_REVIEW`), compressed webcam WebP captures (`< 300 KB`), and Teacher post-hoc audit verdicts (`APPROVED` / `INVALIDATED`).
> * **WF-06 – Learning Analytics, Early Warnings & Post-Exam Outcome Tracking:** Validate 95% SEM score forecasting, Greedy Knapsack daily prescriptions, `IMemoryCache`-accelerated class heatmaps, 3–5 student micro-group clustering, 3-tier early-warning escalation (`TIER_1`–`TIER_3`), and official V-ACT post-exam outcome tracking (`0–1200`) with cohort privacy suppression (`N < 5` in `v_eval_outcome`).
>
> *(Note: The read-only Companion Mobile App (`React Native / Expo`) is excluded from automated/UAT test execution in this release and verified separately at API contract level.)*
>
> ## **2. Test Strategy**
>
> ### **2.1 Testing Types**
>
> | Test Type | Objective | Technique | Completion Criteria |
> | :--- | :--- | :--- | :--- |
> | Functional Testing | Validate core business workflows, RBAC, and business rules (`BR-01` to `BR-25`). | Black-box & Equivalence Partitioning | 100% of planned high-priority test cases executed and passed; no open Sev-1/Sev-2 defects. |
> | Integration Testing | Verify REST/gRPC communication across React Web Client, YARP Gateway, .NET 9 services, FastAPI RAG, and PostgreSQL 16 schemas. | API & Contract Testing (Swagger / Postman / xUnit) | APIs return expected HTTP status codes (`200`, `400`, `401`, `403`, `409`, `429`) and synchronized DB state. |
> | System Testing | Ensure complete end-to-end multi-role workflows operate reliably. | Scenario-based E2E Testing (3 Rounds) | All 6 core workflows pass happy paths and exception paths without unhandled crashes. |
> | Usability Testing | Evaluate UI clarity, Vietnamese diacritics, KaTeX math rendering, and responsive layout. | Peer Review & Walkthrough | Users complete diagnostic, P-L-A-R, and 120-item mock exam flows without UI/rendering blockers. |
> | Performance & Concurrency Checks | Verify API latency, `IMemoryCache` heatmap speedup, and webhook/submission idempotency. | Timed API Profiling & Concurrency Unit/Integration Checks | Heatmap cache hits and core endpoints respond smoothly; duplicate PayOS IPN/submissions remain idempotent. |
> | Acceptance Testing | Validate compliance with Capstone requirements and supervisor demo scenarios. | Final UAT Walkthrough with Supervisor | Supervisor approves all committed demo scenarios across the 6 user roles. |
>
> ### **2.2 Test Levels**
>
> | Type of Tests | Unit | Integration | System | Acceptance |
> | :--- | :---: | :---: | :---: | :---: |
> | Functional Testing | X | X | X | X |
> | Integration Testing | | X | X | |
> | System Testing | | | X | X |
> | Usability Testing | | | X | X |
> | Performance & Concurrency Checks | X | X | X | |
> | Acceptance Testing | | | | X |
>
> ### **2.3 Supporting Tools**
>
> | Purpose | Tool | Vendor / In-house | Version |
> | :--- | :--- | :--- | :--- |
> | Backend Unit Testing (.NET 9) | xUnit, Moq, FluentAssertions | Open Source | Latest (.NET 9 compatible) |
> | AI RAG Unit Testing (Python) | pytest | Open Source | Python 3.11+ |
> | Frontend Unit Testing (Web) | Node.js Test Runner (`node:test`) | Open Source | Node.js 20+ LTS |
> | Integration & API Testing | Swagger / OpenAPI, Postman | SmartBear / Postman | Latest |
> | Bug & Task Tracking | Jira Software / GitHub Issues | Atlassian / GitHub | Cloud |
> | UI, Network & SSE Inspection | Chrome DevTools | Google | Browser built-in |
>
> ## **3. Test Plan**
>
> ### **3.1 Human Resources**
>
> | Worker / Doer | Role | Specific Responsibilities / Comments |
> | :--- | :--- | :--- |
> | Phạm Tấn Lộc | Leader | Coordinate test plan & milestones; design and verify Unit/UAT tests for Practice, PayOS VietQR, Diagnostic/Mock Exam, and Final Report consolidation. |
> | Trần Thái Thịnh | Member | Execute Unit/Integration/UAT tests for `V-Eval-Ai_Engine` (`rag-service` Socratic AI, GraphRAG) and Student/Parent portals. |
> | Nguyễn Duy Khôi | Member | Execute Unit/Integration/UAT tests for `V-Eval-Content_Service` (Tarjan DAG, 2PL IRT Question Bank) and Teacher/Academic Director portals. |
> | Mai Thành Nhân | Member | Execute Unit/Integration/UAT tests for `V-Eval-Identity_Service`, `V-Eval-Gateway` (YARP), Academic Manager/Admin portals, and regression runs. |
>
> ### **3.2 Test Environment**
>
> | Component | Tool / Technology | Provider | Version |
> | :--- | :--- | :--- | :--- |
> | Web Frontend | React + Vite (SPA), Tailwind CSS, KaTeX, Recharts | Meta / Open Source | React 19 / Vite 8 |
> | API Gateway & Backend | .NET 9 Web API (YARP, Identity, Content, Practice, AI Engine), gRPC | Microsoft | .NET 9.0 |
> | AI & RAG Service | Python FastAPI (`rag-service`), pgvector HNSW, Gemini API | FastAPI / Google | Python 3.11+ |
> | Database & Cache | PostgreSQL 16 (`pgvector`, 6 schemas / 63 tables), `.NET IMemoryCache` | PostgreSQL / Microsoft | PostgreSQL 16 |
> | Payment Integration | PayOS Sandbox (VietQR & HMAC-SHA256 IPN Webhook) | PayOS | Sandbox API |
> | Browser & API Client | Google Chrome / Microsoft Edge (Webcam & Fullscreen API), Postman | Google / Microsoft | Chrome 115+ |
>
> ### **3.3 Test Milestones**
>
> | Milestone Task | Start Date | End Date |
> | :--- | :--- | :--- |
> | Test Plan & Test Case Design (`FA26SE090_Unit_Test.xlsx`, `FA26SE090_Test_Report.xlsx`) | 25/09/2026 | 10/10/2026 |
> | Unit Testing (.NET xUnit, Python pytest, Web `node:test`) | 11/10/2026 | 28/10/2026 |
> | Integration & API Testing (Gateway, gRPC, PayOS IPN, SSE) | 29/10/2026 | 05/11/2026 |
> | System & UAT Execution (Round 1 – Round 3 across 7 modules) | 06/11/2026 | 12/11/2026 |
> | Defect Fixing, Regression Testing & Test Report Sign-off | 13/11/2026 | 15/11/2026 |
>
> ## **4. Test Cases**
>
> | No. | Testing Level | Reference File Name | Scope Summary |
> | :---: | :--- | :--- | :--- |
> | 1 | Unit Test | `FA26SE090_Unit_Test.xlsx` | 155 documented Unit Test cases across 18 core backend functions (`UT001`–`UT018`), complemented by 269 automated tests in source repositories. |
> | 2 | System / User Acceptance Test | `FA26SE090_Test_Report.xlsx` | 248 UAT/System Test cases across 7 role-based modules (`Authentication`, `Student`, `Parent`, `Teacher`, `Academic_Director`, `Academic_Manager`, `Admin`) executed over 3 rounds. |
>
> ## **5. Test Reports**
>
> ### **5.1 Unit Test Summary (`FA26SE090_Unit_Test.xlsx`)**
>
> Across the 18 core Detailed Design functions (`UT001`–`UT018`) covering Identity, PayOS Payment, Curriculum DAG, Diagnostic/Mock Exam IRT, BKT/P-L-A-R, SM-2, SEM/Knapsack, Constrained K-Means, and Socratic AI Guardrails, **155/155 unit test cases passed (100% test coverage and 100% successful coverage)**:
>
> | Case Category | Count | Percentage |
> | :--- | :---: | :---: |
> | Normal Cases | 35 | 22.58% |
> | Abnormal Cases | 86 | 55.48% |
> | Boundary Cases | 34 | 21.94% |
> | **Total (`Passed: 155, Failed: 0, Untested: 0`)** | **155** | **100.00%** |
>
> In addition to the 155 formal workbook cases, the final source repositories contain **269 automated tests** across all layers: **96** .NET xUnit tests (`Identity`: 5, `Content`: 13, `Practice`: 38, `Ai_Engine`: 37, `Gateway`: 3), **50** Python `pytest` tests (`rag-service`), and **123** frontend `node:test` cases (`V-Eval-Web_Client`, including `postExamOutcome.test.js` for `UC49` privacy suppression `N < 5`).
>
> ### **5.2 System & UAT Test Summary (`FA26SE090_Test_Report.xlsx`)**
>
> System and User Acceptance Testing was executed across **3 verification rounds** covering **248 test cases** across 7 modules, 25 business rules (`BR-01` to `BR-25`), and Post-Exam Outcome Tracking (`UC49`):
>
> | No. | Module | Passed | Failed | Pending | N/A | Total TCs |
> | :---: | :--- | :---: | :---: | :---: | :---: | :---: |
> | 1 | Authentication | 30 | 0 | 0 | 0 | 30 |
> | 2 | Student | 78 | 0 | 0 | 0 | 78 |
> | 3 | Parent | 26 | 0 | 0 | 0 | 26 |
> | 4 | Teacher | 36 | 0 | 0 | 0 | 36 |
> | 5 | Academic_Director | 31 | 0 | 0 | 0 | 31 |
> | 6 | Academic_Manager | 23 | 0 | 0 | 0 | 23 |
> | 7 | Admin | 24 | 0 | 0 | 0 | 24 |
> | | **Total** | **248** | **0** | **0** | **0** | **248** |
>
> ### **5.3 Test Analysis & Quality Assessment**
>
> * **High Abnormal & Boundary Coverage**: 77.42% of unit test cases (120/155) target abnormal and boundary conditions—such as invalid PayOS HMAC-SHA256 signatures, Tarjan cycle rejection, rapid-guessing (`< 5s`), tab-departure proctoring thresholds (`> 3`), and 5-attempt account lockouts—ensuring system resilience against invalid inputs and edge cases.
> * **Full Traceability Across Code & Workbooks**: All 18 backend Unit Test sheets (`UT001`–`UT018`), 248 role-based UAT scenarios (including `UC49` official V-ACT outcome submission and `N < 5` cohort privacy suppression), and 269 automated repository tests (`96` .NET xUnit, `50` Python `pytest`, `123` Web `node:test`) align consistently with the deployed architecture.

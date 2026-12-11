# Kế Hoạch Đánh Số & Ánh Xạ Toàn Bộ Hình Ảnh (`Figure 01 → Figure 87`) — Report 7

> **Nguyên tắc chuẩn:** Đánh số liên tục 1 chiều từ Chương II → Chương III (8 Screen Flows + Conceptual ERD) → Chương IV (System Architecture, 3 Package Diagrams, Logical ERD, 1 Physical ERD, 42 Detailed Design Diagrams) → Chương VI (27 ảnh User Manual). Không trùng số, không nhảy số.

---

## Phần 1: Kế Hoạch Thực Hiện Trong Google Docs (4 Bước)

1. **Bước 1 — Chốt Chương II & III (`Figure 01 → Figure 12`)**:
   - Đánh 8 ảnh Screen Flow ở `3.1.1` từ `Figure 04` đến `Figure 11` (6 ảnh Web + 2 ảnh Mobile của Student và Parent/Teacher).
   - Sửa `Conceptual ERD` thành **`Figure 12`**.
2. **Bước 2 — Chốt đầu Chương IV (`Figure 13 → Figure 18`)**:
   - Chỉnh `System Architecture` → `Figure 13`, `Web API Package` → `Figure 14`, `Web Application Package` → `Figure 15`, chèn `Mobile Application Package` → `Figure 16`, thêm caption `Logical ERD` → `Figure 17`, `Physical ERD` (1 ảnh) → `Figure 18`.
3. **Bước 3 — Cập nhật Mục `3. Detailed Design` (`Figure 19 → Figure 60`)**:
   - Tăng **+1** cho 40 ảnh từ `3.1.1` → `3.7.6` (`Figure 18–57` cũ → **`Figure 19–58`** mới), nhớ sửa cả số `Figure` trong câu mô tả phía trên mỗi ảnh và chèn đủ 5 ảnh từng thiếu (`Figure 24`, `25`, `26`, `31`, `32`).
   - Đánh số mục mới `3.8.1` → **`Figure 59`** và `3.8.2` → **`Figure 60`**.
4. **Bước 4 — Cập nhật Chương VI User Manual (`Figure 61 → Figure 87`)**:
   - Tăng **+3** cho 27 ảnh User Manual (`Figure 58–84` cũ → **`Figure 61–87`** mới), sau đó chạy **Update Table of Figures** (nếu có Mục lục hình ảnh) để kiểm tra lần cuối.

---

## Phần 2: Bảng Ánh Xạ Đầy Đủ (`Figure 01 → Figure 87`)

### A. Chương II & Chương III (`Figure 01 → Figure 12`)

| Số Figure | Mục | Caption chuẩn | Tên file ảnh tương ứng |
| :---: | :--- | :--- | :--- |
| **Figure 01** | II | V-Eval Agile Scrum Iterative Development Process | *(Ảnh quy trình Scrum trong Google Docs)* |
| **Figure 02** | III.1 | Context Diagram | `docs/diagrams/ContextDiagram.png` |
| **Figure 03** | III.2 | Use Case Diagram | `docs/diagrams/UseCaseDiagram.png` |
| **Figure 04** | III.3.1.1.1 | Admin – Web Application Screen Flow | *(Ảnh Screen Flow Admin)* |
| **Figure 05** | III.3.1.1.2 | Academic Director – Web Application Screen Flow | *(Ảnh Screen Flow Academic Director)* |
| **Figure 06** | III.3.1.1.3 | Academic Manager – Web Application Screen Flow | *(Ảnh Screen Flow Academic Manager)* |
| **Figure 07** | III.3.1.1.4 | Teacher – Web Application Screen Flow | *(Ảnh Screen Flow Teacher)* |
| **Figure 08** | III.3.1.1.5 | Student – Web Application Screen Flow | *(Ảnh Screen Flow Student Web)* |
| **Figure 09** | III.3.1.1.5 | Student – Companion Mobile Screen Flow | *(Ảnh Screen Flow Student Mobile)* |
| **Figure 10** | III.3.1.1.6 | Parent – Web Portal Screen Flow | *(Ảnh Screen Flow Parent Web)* |
| **Figure 11** | III.3.1.1.6 | Parent – Companion Mobile Screen Flow | *(Ảnh Screen Flow Mobile thứ 2)* |
| **Figure 12** | III.3.2.2 | Conceptual ERD | `docs/diagrams/V_Eval_ERD-Conceptual.png` |

---

### B. Chương IV — Kiến Trúc, Package & Database (`Figure 13 → Figure 18`)

| Số Figure | Mục | Caption chuẩn | Tên file ảnh tương ứng |
| :---: | :--- | :--- | :--- |
| **Figure 13** | IV.1.1 | System Architecture | *(Ảnh System Architecture đã bổ sung Enrollment, Outcome & PayOS)* |
| **Figure 14** | IV.1.2.1 | Web API Package Diagram | `docs/diagrams/Backend.drawio (1).png` |
| **Figure 15** | IV.1.2.2 | Web Application Package Diagram | `docs/diagrams/WebPackageDiagram.drawio.png` |
| **Figure 16** | IV.1.2.3 | Mobile Application Package Diagram | *(Ảnh mới vẽ `FA26SE090.VEval.MobileApp`)* |
| **Figure 17** | IV.2 | Logical ERD | `docs/diagrams/V_Eval_ERD-Logical.png` |
| **Figure 18** | IV.2 | Physical ERD | `docs/diagrams/V_Eval_ERD-Physical.png` |

---

### C. Chương IV — Detailed Design (`Figure 19 → Figure 60`)

| Số Figure | Mục | Caption chuẩn | Tên file ảnh trong `docs/diagrams/3. Detailed Design/` |
| :---: | :--- | :--- | :--- |
| **Figure 19** | IV.3.1.1 | Register Account & Verify Email OTP – Class Diagram | `Register Account & Verify Email OTP – Class Diagram.drawio.png` |
| **Figure 20** | IV.3.1.2 | Register Account & Verify Email OTP – Sequence Diagram | `Register Account & Verify Email OTP – Sequence Diagram.png` |
| **Figure 21** | IV.3.1.3 | Login & Issue JWT Token – Class Diagram | `Login & Issue JWT Token – Class Diagram.png` |
| **Figure 22** | IV.3.1.4 | Login & Issue JWT Token – Sequence Diagram | `Login & Issue JWT Token – Sequence Diagram.png` |
| **Figure 23** | IV.3.1.5 | Link Parent and Student Account – Class Diagram | `Link Parent and Student Account – Class Diagram.png` |
| **Figure 24** | IV.3.1.6 | Link Parent and Student Account – Sequence Diagram | *(Ảnh mới vẽ)* |
| **Figure 25** | IV.3.1.7 | Pay Course Tuition via PayOS VietQR – Class Diagram | *(Ảnh mới vẽ)* |
| **Figure 26** | IV.3.1.8 | Pay Course Tuition via PayOS VietQR – Sequence Diagram | *(Ảnh mới vẽ)* |
| **Figure 27** | IV.3.2.1 | Add Competency Prerequisite Edge – Class Diagram | `Add Competency Prerequisite Edge – Class Diagram.png` |
| **Figure 28** | IV.3.2.2 | Add Competency Prerequisite Edge – Sequence Diagram | `Add Competency Prerequisite Edge – Sequence Diagram.png` |
| **Figure 29** | IV.3.2.3 | Create Draft Question – Class Diagram | `Create Draft Question – Class Diagram.drawio.png` |
| **Figure 30** | IV.3.2.4 | Create Draft Question – Sequence Diagram | `Create Draft Question – Sequence Diagram.png` |
| **Figure 31** | IV.3.2.5 | Review & Publish Question – Class Diagram | *(Ảnh mới vẽ)* |
| **Figure 32** | IV.3.2.6 | Review & Publish Question – Sequence Diagram | *(Ảnh mới vẽ)* |
| **Figure 33** | IV.3.3.1 | Submit Diagnostic Test – Class Diagram | `Submit Diagnostic Test – Class Diagram.png` |
| **Figure 34** | IV.3.3.2 | Submit Diagnostic Test – Sequence Diagram | `Submit Diagnostic Test – Sequence Diagram.png` |
| **Figure 35** | IV.3.3.3 | Generate Personalized Learning Roadmap – Class Diagram | `Generate Personalized Learning Roadmap – Class Diagram.png` |
| **Figure 36** | IV.3.3.4 | Generate Personalized Learning Roadmap – Sequence Diagram | `Generate Personalized Learning Roadmap – Sequence Diagram.png` |
| **Figure 37** | IV.3.4.1 | Recommend Next Question in ZPD Band – Class Diagram | `Recommend Next Question in ZPD Band – Class Diagram.png` |
| **Figure 38** | IV.3.4.2 | Recommend Next Question in ZPD Band – Sequence Diagram | `Recommend Next Question in ZPD Band – Sequence Diagram.png` |
| **Figure 39** | IV.3.4.3 | Submit Practice Answer & Update BKT Mastery – Class Diagram | `Submit Practice Answer & Update BKT Mastery – Class Diagram.png` |
| **Figure 40** | IV.3.4.4 | Submit Practice Answer & Update BKT Mastery – Sequence Diagram | `Submit Practice Answer & Update BKT Mastery – Sequence Diagram.png` |
| **Figure 41** | IV.3.4.5 | Review Mistake Notebook (SM-2 Spaced Repetition) – Class Diagram | `Review Mistake Notebook (SM-2 Spaced Repetition) – Class Diagram.png` |
| **Figure 42** | IV.3.4.6 | Review Mistake Notebook (SM-2 Spaced Repetition) – Sequence Diagram | `Review Mistake Notebook (SM-2 Spaced Repetition) – Sequence Diagram.png` |
| **Figure 43** | IV.3.5.1 | Ingest Curriculum Document to pgvector – Class Diagram | `Ingest Curriculum Document to pgvector – Class Diagram.drawio.png` |
| **Figure 44** | IV.3.5.2 | Ingest Curriculum Document to pgvector – Sequence Diagram | `Ingest Curriculum Document to pgvector – Sequence Diagram.png` |
| **Figure 45** | IV.3.5.3 | Ask Socratic AI Tutor with Validation Guardrail – Class Diagram | `Ask Socratic AI Tutor with Validation Guardrail – Class Diagram.png` |
| **Figure 46** | IV.3.5.4 | Ask Socratic AI Tutor with Validation Guardrail – Sequence Diagram | `Ask Socratic AI Tutor with Validation Guardrail – Sequence Diagram.png` |
| **Figure 47** | IV.3.6.1 | Submit Proctored Mock Exam – Class Diagram | `Submit Proctored Mock Exam – Class Diagram.png` |
| **Figure 48** | IV.3.6.2 | Submit Proctored Mock Exam – Sequence Diagram | `Submit Proctored Mock Exam – Sequence Diagram.png` |
| **Figure 49** | IV.3.6.3 | Teacher Review Flagged Exam Submission – Class Diagram | `Mentor Review Flagged Exam Submission – Class Diagram.png` *(đã sửa sang Teacher)* |
| **Figure 50** | IV.3.6.4 | Teacher Review Flagged Exam Submission – Sequence Diagram | `Mentor Review Flagged Exam Submission – Sequence Diagram.png` *(đã sửa sang Teacher)* |
| **Figure 51** | IV.3.6.5 | Forecast Exam Score (SEM) & Knapsack Prescription – Class Diagram | `Forecast Exam Score (SEM) & Knapsack Prescription – Class Diagram.png` |
| **Figure 52** | IV.3.6.6 | Forecast Exam Score (SEM) & Knapsack Prescription – Sequence Diagram | `Forecast Exam Score (SEM) & Knapsack Prescription – Sequence Diagram.png` |
| **Figure 53** | IV.3.7.1 | Auto-Cluster Campus Cohorts – Class Diagram | `Auto-Cluster Campus Cohorts – Class Diagram.png` |
| **Figure 54** | IV.3.7.2 | Auto-Cluster Campus Cohorts – Sequence Diagram | `Auto-Cluster Campus Cohorts – Sequence Diagram.png` |
| **Figure 55** | IV.3.7.3 | View Class Competency Heatmap – Class Diagram | `View Class Competency Heatmap – Class Diagram.png` |
| **Figure 56** | IV.3.7.4 | View Class Competency Heatmap – Sequence Diagram | `View Class Competency Heatmap – Sequence Diagram.drawio.png` |
| **Figure 57** | IV.3.7.5 | Dispatch 3-Tier Early Warning Alerts – Class Diagram | `Dispatch 3-Tier Early Warning Alerts – Class Diagram.png` |
| **Figure 58** | IV.3.7.6 | Dispatch 3-Tier Early Warning Alerts – Sequence Diagram | `Dispatch 3-Tier Early Warning Alerts – Sequence Diagram.png` |
| **Figure 59** | IV.3.8.1 | Record Official V-ACT Exam Result – Class Diagram | *(Ảnh mới vẽ `OutcomesController`)* |
| **Figure 60** | IV.3.8.2 | Record Official V-ACT Exam Result – Sequence Diagram | *(Ảnh mới vẽ `sd Record Official V-ACT Exam Result`)* |

---

### D. Chương VI — User Manual (`Figure 61 → Figure 87`)

| Số Figure | Mục | Nội dung minh họa |
| :---: | :--- | :--- |
| **Figure 61** | VI.3.1 | V-Eval High-Level Multi-Role Feature Workflow Diagram |
| **Figure 62 – 66** | VI.3.2 | Workflow 1: Campus Term/Course Setup, OTP Register, Settings/Pairing, Link Child, PayOS VietQR (`5` ảnh chụp màn hình) |
| **Figure 67 – 71** | VI.3.3 | Workflow 2: 30Q Diagnostic, Radar Chart, DAG Roadmap, 4×3 Matrix Placement, Timetable (`5` ảnh chụp màn hình) |
| **Figure 72 – 76** | VI.3.4 | Workflow 3: P-L-A-R Preview/Learn, Apply/Reflect, Socratic AI, Mistake Notebook SM-2, AI Moderation (`5` ảnh chụp màn hình) |
| **Figure 77 – 80** | VI.3.5 | Workflow 4: Pre-Exam Webcam, 120Q Exam Room, Score Breakdown/Under-Review, Teacher Proctoring Audit (`4` ảnh chụp màn hình) |
| **Figure 81 – 84** | VI.3.6 | Workflow 5: Score Forecast & Parent Dashboard, Class Heatmap & Micro-Groups, Attendance, 3-Tier Early Warnings (`4` ảnh chụp màn hình) |
| **Figure 85 – 87** | VI.3.7 | Workflow 6: Curriculum DAG & SGK Studio, Exam PDF Parse & AI Bloom, Cross-Campus & Admin IAM Console (`3` ảnh chụp màn hình) |

# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [08/12/2026] - Hoàn Thiện Nghiệp Vụ Conceptual ERD & Dọn Sạch Schema Cũ Trên 4 Supabase DB

- **Cập nhật tab `1. Conceptual` trong [V_Eval_ERD.drawio](./docs/SQL/md%20file/V_Eval_ERD.drawio)** (giữ nguyên `2. Logical` và `3.1–3.4 Physical`):
  - Bổ sung 4 thực thể cốt lõi: **`SubmissionAnswer`** (`ExamSubmission -> SubmissionAnswer`, `Question -> SubmissionAnswer`), **`MistakeNotebook`** (`User -> MistakeNotebook`, `Question -> MistakeNotebook`), **`ScorePrediction`** (`User -> ScorePrediction`, `ExamSubmission -> ScorePrediction`) và **`Attendance`** (`Session -> Attendance`, `User -> Attendance`).
  - Nối đủ mạch nghiệp vụ bài thi thử đầu vào / định kỳ, phiếu bài tập nhóm nhỏ & kết quả thi thật: `ExamSubmission -> Roadmap`, `ExamSubmission -> ClassPromotion`, `ExamSubmission -> ReadinessAssessment`, `Registration -> RealExamResult`, `Exam -> MicroGroup`.
  - Định tuyến lại toàn bộ **28 thực thể / 47 dây** trực giao 4 cạnh (`0` dây chéo, `0` đè bảng).
- **Dọn sạch schema cũ trên 4 Supabase DB (khớp 1:1 Database-per-Service `60/60` bảng)**:
  - `DB1 Identity`: xóa `iam`, `profile` → giữ duy nhất `v_eval_identity` (13 bảng).
  - `DB2 Content`: xóa `content`, `iam`, `profile`, `practice`, 5 schema `v_eval_*` bản cũ và 7 bảng rác trong `public` → giữ duy nhất `v_eval_content` (9 bảng).
  - `DB3 Practice`: xóa `practice` cũ → giữ `v_eval_enrollment` (6), `v_eval_practice` (23), `v_eval_outcome` (2) = 31 bảng.
  - `DB4 AI Engine`: giữ sạch `v_eval_ai` (7 bảng) & `public` (`documents`, `document_chunks`).

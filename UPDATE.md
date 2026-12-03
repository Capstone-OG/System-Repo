# UPDATE LOG - V-EVAL SYSTEM REPO

## [03/12/2026] Hoàn thiện Studio Đề xuất Chỉnh sửa SGK 3 phần cho Giáo viên / Giảng viên & Schema Supabase
- **Cơ sở dữ liệu (`docs/SQL/SQL.sql` & Supabase `v_eval_content`)**:
  - Bổ sung cột `original_exercises_json` và `proposed_exercises_json` vào bảng `v_eval_content."TextbookRevisionDrafts"` trong [SQL.sql](./docs/SQL/SQL.sql) và đồng bộ trực tiếp lên Supabase `v_eval_content` (31 cột hoạt động).
- **Đồng bộ End-to-End (`V-Eval-Content_Service` + `V-Eval-Web_Client`)**:
  - Vai trò Giáo viên/Giảng viên nay sử dụng toàn bộ **Studio biên soạn trực quan** (`CurriculumStudioEditor`) cho cả 3 phần SGK (Lý thuyết & Công thức, Ví dụ & Phương pháp, Câu hỏi & Bài tập) với cơ chế cách ly bản nháp (`DRAFT` -> `PENDING_REVIEW` -> Giám đốc Học thuật duyệt/rollback) và đối chiếu 3 phần trong `TextbookRevisionModal`.

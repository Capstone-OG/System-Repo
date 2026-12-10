# DAILY LOG - SYSTEM REPO

## [23/11/2026]
- **Triển Khai Thành Công Hệ Thống Auto-CD GitHub Actions Lên Máy Chủ Ubuntu Docker Server (`veval.io.vn`)**:
  - **Khảo sát & Tinh chỉnh Docker Compose**:
    - Gỡ bỏ mount ổ cứng thư mục `dist` của `v-eval-web-client` (`./All Services/V-Eval-Web_Client/dist:/usr/share/nginx/html:ro`) trong [docker-compose.yml](../docker-compose.yml) để Nginx phục vụ trực tiếp bản build bên trong image Docker.
    - Bảo mật `DATABASE_URL` của `v-eval-ai-rag`, chuyển sang sử dụng biến môi trường `${DATABASE_URL}` trong file cấu hình `.env`.
    - Kiểm thử syntax Docker Compose bằng lệnh `docker compose config --quiet` đạt chuẩn 100%.
  - **Xây Dựng Script Triển Khai Trung Tâm (`Scripts/deploy_service.sh`)**:
    - Áp dụng cơ chế khóa file `flock /tmp/veval-deploy.lock` chống race-condition khi nhiều service merge `main` cùng thời điểm.
    - Hỗ trợ triển khai chọn lọc (selective rebuild) độc lập cho từng service (`web-client`, `gateway`, `identity`, `content`, `practice`, `ai-engine`, `system`) với tùy chọn `--no-deps` nhằm bảo vệ tuyệt đối container `veval-tunnel` và tránh gián đoạn các service khác.
    - Tự động kiểm tra trạng thái container và dọn dẹp docker images cũ bằng `docker image prune -f`.
  - **Cài Đặt & Kích Hoạt GitHub Self-Hosted Runner Cấp Organization**:
    - Đăng ký Runner v2.338.2 cấp Organization `Capstone-OG` với các nhãn định tuyến `veval-prod` và `ubuntu-server`.
    - Cấu hình dịch vụ nền thông qua `systemd --user` (`actions.runner.service`) kèm thuộc tính `Linger=yes` đảm bảo runner tự khởi động cùng máy chủ và luôn duy trì kết nối outbound an toàn.
  - **Thiết Lập Bộ Workflow CD Tự Động Cho Toàn Bộ 7 Repositories**:
    - Tạo workflow CD [.github/workflows/cd-main.yml](../.github/workflows/cd-main.yml) cho `System-Repo`.
    - Tạo trực tiếp các file workflow [.github/workflows/cd-main.yml](../All%20Services/) trong toàn bộ 6 repositories microservices (`V-Eval-Web_Client`, `V-Eval-Gateway`, `V-Eval-Identity_Service`, `V-Eval-Content_Service`, `V-Eval-Practice_Service`, `V-Eval-Ai_Engine`) với đầy đủ các bước verify build/test, setup gRPC từ `System-Repo`, và kích hoạt runner `[self-hosted, veval-prod]`.
    - Đóng gói sẵn trọn bộ 6 template workflow chuẩn bị sẵn trong thư mục [docs/cd-templates](./cd-templates/).
    - Biên soạn cẩm nang tài liệu kỹ thuật toàn diện từ A đến Z tại [docs/huong_dan_trien_khai_auto_cd_toan_dien.md](./huong_dan_trien_khai_auto_cd_toan_dien.md) bao gồm sơ đồ, full câu lệnh, bảng danh mục đường dẫn chuẩn và sổ tay xử lý sự cố.
  - **Kiểm Thử Thực Tế Vận Hành (End-to-End Verification)**:
    - Kích hoạt kiểm thử thực tế `./Scripts/deploy_service.sh web-client`: container `v_eval_web_client` được build và recreate thành công trong 26 giây.
    - Toàn bộ các service khác và tunnel Cloudflare tiếp tục vận hành liên tục không gián đoạn (Zero-Downtime).


## [24/11/2026]
- Triển khai trọn bộ 10 hạng mục feedback trên `V-Eval-Web_Client` (dùng MUI), `V-Eval-Practice_Service`, `V-Eval-Gateway` và `V-Eval-Ai_Engine`.
- Đã kiểm thử `vite build` (Web Client) và `py_compile` (AI Engine) sạch 100%; cập nhật đầy đủ `UPDATE.md` và `docs/daily.md` cho toàn bộ service liên quan.

### [24/11/2026 - Cập nhật chiều] Hoàn thiện DB Flag Locking, Studio trực tiếp & MathLive WYSIWYG
- Cập nhật DB khóa câu hỏi bị gắn cờ (`is_flagged`/`flag_reason`/`flagged_at`) và lưu trạng thái Pha Preview (`preview_submission_json`).
- Tinh giản Sidebar, Navbar, Footer, Khung chương trình (full-view không cuộn lồng, bo góc `10px`, bỏ nhãn Bloom, tự mở Lý thuyết trọng tâm).
- Vào thẳng Full Studio (`CurriculumStudioEditor`), tự thu gọn sidebar khi mở Studio, và tích hợp MathLive WYSIWYG (thanh công thức cố định, đồng bộ màu V-Eval, nút đóng bàn phím nổi).

## [30/11/2026]
- **Làm sạch Supabase & Đồng bộ 1:1 `SQL.sql` và `V_Eval_ERD.drawio` (58/58 bảng)**:
  - Xóa 9 bảng legacy 0 dòng trên Supabase (`practice.*` & `public.*`), giữ nguyên 2 bảng `__EFMigrationsHistory` đang được EF Core sử dụng.
  - Cập nhật [SQL.sql](./SQL/SQL.sql): bổ sung `pgvector`, schema `v_eval_ai`, 13 bảng còn thiếu, đồng bộ 16 bảng lệch cột và loại bỏ 9 bảng thừa ngoài phạm vi OS-01 → kiểm chứng tự động đạt **58/58 bảng khớp 1:1 với Live Supabase (0 lệch cột)**.
  - Đồng bộ trang `Logical` và `Physical` trong [V_Eval_ERD.drawio](./SQL/V_Eval_ERD.drawio) khớp 100% với `SQL.sql` (`58` bảng, `96` liên kết, `0` dangling edges), giữ nguyên trang `Conceptual` tổng quát.

## [01/12/2026]
- **Đồng nhất trang `Conceptual` trong [V_Eval_ERD.drawio](./SQL/V_Eval_ERD.drawio)**:
  - Loại bỏ thực thể `Aspiration` (ngoài phạm vi OS-01) và bổ sung 2 thực thể khái quát cho phân hệ AI (`AIKnowledge`, `AITutorSession`) kèm 4 liên kết chuẩn → `Conceptual` đạt `22` thực thể, `41` liên kết, `0` dangling edges; cả 3 tầng ERD (`Conceptual`, `Logical`, `Physical`) và `SQL.sql` khớp 100% với Supabase.


## [03/12/2026]
- Nâng cấp trọn bộ tính năng Đề xuất chỉnh sửa Sách Giáo Khoa cho vai trò Giáo viên / Giảng viên sang chế độ **Studio trực quan 3 phần** (Lý thuyết & Công thức, Ví dụ & Phương pháp, Câu hỏi & Bài tập) trên `V-Eval-Web_Client`, `V-Eval-Content_Service`, [SQL.sql](./docs/SQL/SQL.sql) và Supabase `v_eval_content`.


## [04/12/2026]
- Khắc phục lỗi khóa cuộn dọc trong màn hình Studio full-screen (`V-Eval-Web_Client`: `CurriculumStudioEditor.jsx` & `TextbookStandardView.jsx`).

- Tối ưu hiệu năng tải Sổ tay lỗi sai, tải Sách Giáo Khoa và chuyển nộp đề thi thử 120 câu sang chạy nền (thoát tab ngay lập tức) trên `V-Eval-Web_Client`.

- Tách thêm 4 file SQL độc lập theo từng DB trong `docs/SQL/` (`db_1_identity.sql`, `db_2_content.sql`, `db_3_practice.sql`, `db_4_ai.sql`) khớp 59/59 bảng, 73/73 indexes và 0 khóa ngoại chéo DB.

## [09/12/2026]
- **Hệ Số Phân Biệt IRT (`item_discrimination_a`) End-to-End Phase 1–4**:
  - Đồng bộ [SQL.sql](./SQL/SQL.sql) và [db_2_content.sql](./SQL/db_2_content.sql) (`item_discrimination_a double precision NOT NULL DEFAULT 1.2`, `discrimination_reason text`).
  - Triển khai trọn luồng 4 mốc mặc định (`0.65 / 1.20 / 1.55 / 1.85`) và hiệu chỉnh thủ công `[0.35, 2.50]` xuyên suốt `V-Eval-Ai_Engine` (`dotnet test` **76/76**, `pytest` **52/52**), `V-Eval-Content_Service` (**54/54**), `V-Eval-Web_Client` (`node --test` **236/236**, `vite build` **1.93s**, gồm cả tab `Cài đặt` & `Câu hỏi (1)` trong Studio Sửa Từng Câu) và `V-Eval-Practice_Service` (**108/108**).
- **Chuẩn hóa Nhóm A trên tab `1. Conceptual` ([V_Eval_ERD.drawio](./SQL/md%20file/V_Eval_ERD.drawio))**:
  - Đổi `ExamSubmission -> ExamAttempt`, `SubmissionAnswer -> AttemptAnswer`, `ClassPromotion -> PromotionRequest`, `ReadinessAssessment -> StudentReadiness`; bổ sung `ClassEnrollment`, `StageProgress`, `LearningProfile`, `Schedule`, `ReadinessStandard` — đạt **33 thực thể / 57 dây** (`0` thực thể trơ, `0` dây chéo, `0` đè bảng).
- **V-Eval-Practice_Service**: Triển khai endpoint `GET /api/practice/roadmaps/my-roadmap/dag` (có `IMemoryCache`, `TarjanCycleDetector`, chia nhánh theo `(SubjectName, GradeLevel)`, mặc định `MATH`) và cơ chế **Mở rộng lân cận ±1** (`Tiên quyết → Lỗ hổng < 85% → Kế tiếp`) + DFS reachability guard chặn tuyệt đối mọi chu trình độ dài `2..N` (`dotnet build` **0 Warning(s), 0 Error(s)**).
- **V-Eval-Web_Client**: Hoàn thiện sơ đồ DAG toàn màn hình (mặc định miền `Toán học`, zoom `100%`, cuộn zoom theo tâm con trỏ, kéo chuột phải, Inspector tối giản, lý do mở khóa rõ ràng, KaTeX inline) và tái thiết kế màn học 4 bước [PlarNodeStudioPanel.jsx](../All%20Services/V-Eval-Web_Client/src/components/roadmap/PlarNodeStudioPanel.jsx) gọn tinh tế dùng chung cho cả lộ trình cá nhân & khung chuẩn (`npm run build` **1.74s**, `0` lỗi).

## [10/12/2026]
- **Đồng Bộ Giao Diện Tab `Phân tích năng lực` Khớp Với `Tổng quan` (`V-Eval-Web_Client`)**:
  - Chỉnh thuần FE (giữ nguyên BKT `pL0` ở Backend) trong [diagnosticDisplay.js](../All%20Services/V-Eval-Web_Client/src/utils/diagnosticDisplay.js) và [DiagnosticSkillProfile.jsx](../All%20Services/V-Eval-Web_Client/src/components/diagnostic/DiagnosticSkillProfile.jsx) để kỹ năng đã đo từ đề hiển thị đúng `accuracyPercentage` (`0%` / `100%` thay vì kẹp `[5%, 98%]`) và tiêu đề nhóm kỹ năng tính theo `correctCount / totalQuestions` (`18/24 = 75%` thay vì `74%`).
  - Kiểm thử trên [diagnosticDisplay.test.js](../All%20Services/V-Eval-Web_Client/tests/diagnosticDisplay.test.js): `node --test` **241/241 pass**, `npx oxlint --quiet` **0 errors**, `vite build` **1.59s**.
- **Đồng bộ 100% Live Supabase (4 DB) ↔ `SQL.sql` / `db_1..4.sql` (`62/62` bảng) ↔ `V_Eval_ERD.drawio` (6 tab)**:
  - Chạy migration idempotent trên Live Supabase DB3 & đồng bộ [SQL.sql](./SQL/SQL.sql), [db_3_practice.sql](./SQL/db_3_practice.sql): tạo bảng `v_eval_practice."Notifications"`, `v_eval_practice."ScorePrescriptions"` (nối `ScorePredictions` ↔ `Skills` ↔ `RoadmapNodes`), bổ sung `source_type`, `is_prescription_boost`, `reopened_count`, `last_reopened_at` + `UNIQUE (roadmap_id, skill_id)` trên `RoadmapNodes`, bổ sung `attempt_no` + `UNIQUE (student_id, roadmap_node_id, attempt_no)` trên `StageProgress`, đồng bộ `remedial_schedule_json` trên `ClassGroups`, và xác minh `item_discrimination_a` + `discrimination_reason` trên `v_eval_content."Questions"` (DB2).
  - Cập nhật đồng bộ cả 6 tab [V_Eval_ERD.drawio](./SQL/md%20file/V_Eval_ERD.drawio): `1. Conceptual` (**35 thực thể / 62 dây**: bỏ `SystemConfig`, cắt `PromotionRequest`, tách `EarlyWarning` + `Notification`, thêm `ClassHeatmapSummary` với bản số `Skill (1) — (0..N) ClassHeatmapSummary`, thêm `ScorePrescription`, xóa dây thừa `Class — LearningProfile` và `User — ClassEnrollment` để khử mâu thuẫn qua `User (1) → Registration (1) → ClassEnrollment ← Class`, bổ sung luồng thi đầu vào & tính khung năng lực `ExamAttempt / QuizAttempt — LearningProfile — ScorePrediction` & `ExamAttempt — ClassEnrollment`, nắn vuông góc 90° 0 cắt bảng), `2. Logical` (**62/62 bảng**, dọn 9 dây đứt + nối đủ 54/54 FK = 119 dây), `3.1–3.4 Physical` (**13 + 9 + 33 + 7 = 62/62 bảng**, 54/54 FK, `0` thiếu/thừa cột, `0` chồng lấn).

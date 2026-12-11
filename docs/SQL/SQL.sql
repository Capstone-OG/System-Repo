-- =====================================================================
-- V-EVAL ADAPTIVE LEARNING PLATFORM — UNIFIED MASTER DATABASE SCHEMA V5.1
-- Sinh từ ERD v3 (VEval_ERD_3Pages_v3.drawio). Ngày ban hành: 29/10/2026
-- Cập nhật: Đồng bộ toàn bộ 58 bảng thực tế trên Supabase (6 Schemas + pgvector + AI GraphRAG + Outcome Tracking) (30/11/2026)
-- DBMS: PostgreSQL 15+ (Hỗ trợ pgcrypto, pgvector & timestamptz)
-- Quy ước: Tên bảng PascalCase/snake_case trong ngoặc kép, tên cột snake_case trong ngoặc kép
-- Kiến trúc: Microservices Database-per-Service
--   - Khóa ngoại VẬT LÝ (Physical FK): CHỈ tạo khi bảng cha và con CÙNG schema.
--   - Khóa ngoại LOGIC (Logical FK*): Tham chiếu liên schema được quản lý qua tầng ứng dụng / Event Bus.
-- Tổng số: 58 bảng (100% khớp 1:1 với Supabase Production), 6 Bounded Context Schemas
--   (identity 13, content 8, enrollment 6, practice 22, outcome 2, ai 7).
-- =====================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;  -- gen_random_uuid() cho PostgreSQL < 13
CREATE EXTENSION IF NOT EXISTS vector;    -- pgvector cho hệ thống GraphRAG & KnowledgeVectorChunks

-- Khởi tạo 6 Schemas nghiệp vụ cốt lõi
CREATE SCHEMA IF NOT EXISTS v_eval_identity;    -- 1. Định danh, phân quyền RBAC và hồ sơ các actor
CREATE SCHEMA IF NOT EXISTS v_eval_content;     -- 2. Khung năng lực, kỹ năng tiên quyết, học liệu và ngân hàng đề thi
CREATE SCHEMA IF NOT EXISTS v_eval_enrollment;  -- 3. Khóa học, chuẩn đầu ra, đăng ký và thanh toán PayOS
CREATE SCHEMA IF NOT EXISTS v_eval_practice;    -- 4. Lớp học offline, nhóm vi mô, lộ trình thích ứng PLAR, BKT & chuyên cần
CREATE SCHEMA IF NOT EXISTS v_eval_outcome;     -- 5. Điểm thi thật & tổng hợp hiệu quả tăng điểm sau khóa học
CREATE SCHEMA IF NOT EXISTS v_eval_ai;          -- 6. Kho tri thức SGK (pgvector), dạng bài mẫu, bẫy tư duy & nhật ký Gia sư AI Socratic

-- =====================================================================
-- PHÂN HỆ 1: SCHEMA v_eval_identity (13 bảng)
-- Định danh, phân quyền RBAC và hồ sơ các actor
-- =====================================================================

-- 1. Cơ sở đào tạo offline (địa chỉ, điện thoại, trạng thái hoạt động).
CREATE TABLE IF NOT EXISTS v_eval_identity."Campuses" (
    "campus_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "code" varchar(50) UNIQUE,
    "name" varchar(255) NOT NULL,
    "address" varchar(500) NOT NULL,
    "phone" varchar(50) NOT NULL,
    "is_active" boolean NOT NULL DEFAULT true,
    "created_at" timestamptz NOT NULL DEFAULT now()
);
COMMENT ON TABLE v_eval_identity."Campuses" IS 'Cơ sở đào tạo offline (địa chỉ, điện thoại, trạng thái hoạt động).';

-- 2. Tài khoản đăng nhập tập trung cho mọi vai trò (email, mật khẩu băm, họ tên).
CREATE TABLE IF NOT EXISTS v_eval_identity."Users" (
    "user_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "email" varchar(255) NOT NULL UNIQUE,
    "password_hash" text NOT NULL,
    "full_name" varchar(255) NOT NULL,
    "phone" varchar(50) NOT NULL,
    "avatar_url" text,
    "is_active" boolean NOT NULL DEFAULT false,
    "created_at" timestamptz NOT NULL DEFAULT now()
);
COMMENT ON TABLE v_eval_identity."Users" IS 'Tài khoản đăng nhập tập trung cho mọi vai trò (email, mật khẩu băm, họ tên).';

-- 3. Danh mục vai trò phân quyền RBAC.
CREATE TABLE IF NOT EXISTS v_eval_identity."Roles" (
    "role_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "role_name" varchar(50) NOT NULL UNIQUE
);
COMMENT ON TABLE v_eval_identity."Roles" IS 'Danh mục vai trò phân quyền RBAC.';

-- 4. Bảng nối gán vai trò cho tài khoản (nhiều–nhiều).
CREATE TABLE IF NOT EXISTS v_eval_identity."UserRoles" (
    "user_id" uuid NOT NULL,
    "role_id" uuid NOT NULL,
    PRIMARY KEY ("user_id", "role_id"),
    CONSTRAINT "fk_userroles_user_id" FOREIGN KEY ("user_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE,
    CONSTRAINT "fk_userroles_role_id" FOREIGN KEY ("role_id") REFERENCES v_eval_identity."Roles"("role_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_identity."UserRoles" IS 'Bảng nối gán vai trò cho tài khoản (nhiều–nhiều).';

-- 5. Hồ sơ học sinh, quan hệ 1–1 với Users, kèm mục tiêu điểm thi, ngày thi và giờ học mỗi ngày.
CREATE TABLE IF NOT EXISTS v_eval_identity."Students" (
    "student_id" uuid PRIMARY KEY,
    "campus_id" uuid,
    "target_score" integer,
    "exam_date" date,
    "study_hours_day" double precision,
    "school_name" varchar(255),
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_students_student_id" FOREIGN KEY ("student_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE,
    CONSTRAINT "fk_students_campus_id" FOREIGN KEY ("campus_id") REFERENCES v_eval_identity."Campuses"("campus_id") ON DELETE SET NULL
);
COMMENT ON TABLE v_eval_identity."Students" IS 'Hồ sơ học sinh, quan hệ 1–1 với Users, kèm mục tiêu điểm thi, ngày thi và giờ học mỗi ngày.';

-- 6. Hồ sơ phụ huynh, quan hệ 1–1 với Users.
CREATE TABLE IF NOT EXISTS v_eval_identity."Parents" (
    "parent_id" uuid PRIMARY KEY,
    "phone_work" varchar(50),
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_parents_parent_id" FOREIGN KEY ("parent_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_identity."Parents" IS 'Hồ sơ phụ huynh, quan hệ 1–1 với Users.';

-- 7. Quan hệ giám hộ giữa phụ huynh và học sinh (nhiều–nhiều).
CREATE TABLE IF NOT EXISTS v_eval_identity."ParentStudentRelations" (
    "relation_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "parent_id" uuid NOT NULL,
    "student_id" uuid NOT NULL,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "uq_parentstudentrelations" UNIQUE ("parent_id", "student_id"),
    CONSTRAINT "fk_parentstudentrelations_parent_id" FOREIGN KEY ("parent_id") REFERENCES v_eval_identity."Parents"("parent_id") ON DELETE RESTRICT,
    CONSTRAINT "fk_parentstudentrelations_student_id" FOREIGN KEY ("student_id") REFERENCES v_eval_identity."Students"("student_id") ON DELETE RESTRICT
);
COMMENT ON TABLE v_eval_identity."ParentStudentRelations" IS 'Quan hệ giám hộ giữa phụ huynh và học sinh (nhiều–nhiều).';

-- 8. Hồ sơ giáo viên / Lead Mentor, quan hệ 1–1 với Users, thuộc một cơ sở.
CREATE TABLE IF NOT EXISTS v_eval_identity."Teachers" (
    "teacher_id" uuid PRIMARY KEY,
    "campus_id" uuid NOT NULL,
    "specialty" varchar(150),
    "bio" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_teachers_teacher_id" FOREIGN KEY ("teacher_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE,
    CONSTRAINT "fk_teachers_campus_id" FOREIGN KEY ("campus_id") REFERENCES v_eval_identity."Campuses"("campus_id") ON DELETE RESTRICT
);
COMMENT ON TABLE v_eval_identity."Teachers" IS 'Hồ sơ giáo viên / Lead Mentor, quan hệ 1–1 với Users, thuộc một cơ sở.';

-- 10. Hồ sơ quản lý học vụ của cơ sở, quan hệ 1–1 với Users.
CREATE TABLE IF NOT EXISTS v_eval_identity."AcademicManagers" (
    "manager_id" uuid PRIMARY KEY,
    "campus_id" uuid NOT NULL,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_academicmanagers_manager_id" FOREIGN KEY ("manager_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE,
    CONSTRAINT "fk_academicmanagers_campus_id" FOREIGN KEY ("campus_id") REFERENCES v_eval_identity."Campuses"("campus_id") ON DELETE RESTRICT
);
COMMENT ON TABLE v_eval_identity."AcademicManagers" IS 'Hồ sơ quản lý học vụ của cơ sở, quan hệ 1–1 với Users.';

-- 11. Hồ sơ giám đốc đào tạo, quan hệ 1–1 với Users.
CREATE TABLE IF NOT EXISTS v_eval_identity."AcademicDirectors" (
    "director_id" uuid PRIMARY KEY,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_academicdirectors_director_id" FOREIGN KEY ("director_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_identity."AcademicDirectors" IS 'Hồ sơ giám đốc đào tạo, quan hệ 1–1 với Users.';

-- 12. Hồ sơ quản trị viên kỹ thuật, quan hệ 1–1 với Users.
CREATE TABLE IF NOT EXISTS v_eval_identity."Administrators" (
    "admin_id" uuid PRIMARY KEY,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_administrators_admin_id" FOREIGN KEY ("admin_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_identity."Administrators" IS 'Hồ sơ quản trị viên kỹ thuật, quan hệ 1–1 với Users.';

-- 12b. Mã OTP xác thực email (đăng ký, quên mật khẩu, liên kết phụ huynh).
CREATE TABLE IF NOT EXISTS v_eval_identity."OtpVerifications" (
    "id" uuid PRIMARY KEY,
    "email" varchar(150) NOT NULL,
    "otp_code" varchar(10) NOT NULL,
    "type" varchar(50) NOT NULL,
    "expires_at" timestamptz NOT NULL,
    "is_used" boolean NOT NULL,
    "created_at" timestamptz NOT NULL
);
COMMENT ON TABLE v_eval_identity."OtpVerifications" IS 'Mã OTP xác thực email (đăng ký, quên mật khẩu, liên kết phụ huynh).';

-- 12c. Refresh token phục vụ cấp mới JWT và thu hồi phiên đăng nhập.
CREATE TABLE IF NOT EXISTS v_eval_identity."RefreshTokens" (
    "refresh_token_id" uuid PRIMARY KEY,
    "user_id" uuid NOT NULL,
    "token" varchar(500) NOT NULL,
    "expires_at" timestamptz NOT NULL,
    "is_revoked" boolean NOT NULL,
    "created_at" timestamptz NOT NULL,
    CONSTRAINT "FK_RefreshTokens_Users_user_id" FOREIGN KEY ("user_id") REFERENCES v_eval_identity."Users"("user_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_identity."RefreshTokens" IS 'Refresh token phục vụ cấp mới JWT và thu hồi phiên đăng nhập.';

-- =====================================================================
-- PHÂN HỆ 2: SCHEMA v_eval_content (8 bảng)
-- Khung năng lực, kỹ năng tiên quyết, học liệu, ngân hàng câu hỏi và đề thi
-- =====================================================================

-- 13. Miền năng lực / môn của kỳ thi ĐGNL (cấp 1 của khung năng lực).
CREATE TABLE IF NOT EXISTS v_eval_content."CompetencyDomains" (
    "domain_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "name" text NOT NULL,
    "description" text
);
COMMENT ON TABLE v_eval_content."CompetencyDomains" IS 'Miền năng lực / môn của kỳ thi ĐGNL (cấp 1 của khung năng lực).';

-- 14. Cây kỹ năng vi mô (có cha–con), thuộc một miền; weight là trọng số trong ma trận kỹ năng.
CREATE TABLE IF NOT EXISTS v_eval_content."Skills" (
    "skill_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "domain_id" uuid NOT NULL,
    "name" text NOT NULL,
    "parent_id" uuid,
    "weight" double precision,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_skills_domain_id" FOREIGN KEY ("domain_id") REFERENCES v_eval_content."CompetencyDomains"("domain_id") ON DELETE RESTRICT,
    CONSTRAINT "fk_skills_parent_id" FOREIGN KEY ("parent_id") REFERENCES v_eval_content."Skills"("skill_id") ON DELETE RESTRICT
);
COMMENT ON TABLE v_eval_content."Skills" IS 'Cây kỹ năng vi mô (có cha–con), thuộc một miền; weight là trọng số trong ma trận kỹ năng.';

-- 15. Đồ thị có hướng không chu trình (DAG) kỹ năng tiên quyết.
CREATE TABLE IF NOT EXISTS v_eval_content."SkillPrerequisites" (
    "skill_id" uuid NOT NULL,
    "prerequisite_id" uuid NOT NULL,
    PRIMARY KEY ("skill_id", "prerequisite_id"),
    CONSTRAINT "fk_skillprerequisites_skill_id" FOREIGN KEY ("skill_id") REFERENCES v_eval_content."Skills"("skill_id") ON DELETE CASCADE,
    CONSTRAINT "fk_skillprerequisites_prerequisite_id" FOREIGN KEY ("prerequisite_id") REFERENCES v_eval_content."Skills"("skill_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_content."SkillPrerequisites" IS 'Đồ thị có hướng không chu trình (DAG) kỹ năng tiên quyết.';

-- 16. Học liệu sư phạm chuẩn (nội dung, video, tệp) gắn với kỹ năng.
CREATE TABLE IF NOT EXISTS v_eval_content."Materials" (
    "material_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "skill_id" uuid NOT NULL,
    "title" text NOT NULL,
    "content" text NOT NULL,
    "video_url" text,
    "file_url" text,
    "duration_seconds" integer NOT NULL DEFAULT 0,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_materials_skill_id" FOREIGN KEY ("skill_id") REFERENCES v_eval_content."Skills"("skill_id") ON DELETE RESTRICT
);
COMMENT ON TABLE v_eval_content."Materials" IS 'Học liệu sư phạm chuẩn (nội dung, video, tệp) gắn với kỹ năng.';

-- 16b. Bản nháp đề xuất chỉnh sửa SGK của Giáo viên & Lịch sử các phiên bản được Giám đốc Học thuật duyệt/lưu trữ.
CREATE TABLE IF NOT EXISTS v_eval_content."TextbookRevisionDrafts" (
    "revision_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "source_id" text NOT NULL,
    "file_name" text NOT NULL DEFAULT '',
    "subject_code" varchar(50) NOT NULL DEFAULT '',
    "grade" integer NOT NULL DEFAULT 12,
    "chapter_title" text NOT NULL DEFAULT '',
    "lesson_title" text NOT NULL DEFAULT '',
    "pattern_name" text NOT NULL DEFAULT '',
    "target_key" text NOT NULL,
    "skill_id" uuid,
    "target_section" varchar(20) NOT NULL DEFAULT 'THEORY',
    "version_number" integer NOT NULL DEFAULT 1,
    "baseline_version_id" uuid,
    "original_theory" text NOT NULL DEFAULT '',
    "original_method" text NOT NULL DEFAULT '',
    "original_exercises_json" text NOT NULL DEFAULT '[]',
    "proposed_theory" text NOT NULL DEFAULT '',
    "proposed_method" text NOT NULL DEFAULT '',
    "proposed_exercises_json" text NOT NULL DEFAULT '[]',
    "change_summary" text NOT NULL DEFAULT '',
    "status" varchar(30) NOT NULL DEFAULT 'DRAFT',
    "is_active" boolean NOT NULL DEFAULT false,
    "teacher_id" uuid NOT NULL,
    "teacher_name" text NOT NULL DEFAULT '',
    "reviewed_by_director_id" uuid,
    "director_name" text,
    "review_notes" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    "submitted_at" timestamptz,
    "reviewed_at" timestamptz
);
CREATE INDEX IF NOT EXISTS "idx_textbook_revisions_source_target" ON v_eval_content."TextbookRevisionDrafts" ("source_id", "target_key");
CREATE INDEX IF NOT EXISTS "idx_textbook_revisions_status" ON v_eval_content."TextbookRevisionDrafts" ("status");
CREATE INDEX IF NOT EXISTS "idx_textbook_revisions_teacher" ON v_eval_content."TextbookRevisionDrafts" ("teacher_id");
COMMENT ON TABLE v_eval_content."TextbookRevisionDrafts" IS 'Bản nháp đề xuất chỉnh sửa SGK của Giáo viên và kho lưu trữ lịch sử các phiên bản cũ/mới (ARCHIVED / APPROVED / DRAFT / PENDING_REVIEW / REJECTED).';

-- 17. Ngữ liệu đọc hiểu / dữ liệu khoa học dùng chung cho nhiều câu hỏi.
CREATE TABLE IF NOT EXISTS v_eval_content."Passages" (
    "passage_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "title" text,
    "content" text NOT NULL,
    "image_url" text
);
COMMENT ON TABLE v_eval_content."Passages" IS 'Ngữ liệu đọc hiểu / dữ liệu khoa học dùng chung cho nhiều câu hỏi.';

-- 18. Ngân hàng câu hỏi trắc nghiệm chuẩn hóa, 4 mức độ khó, hỗ trợ gắn cờ kiểm định chất lượng.
CREATE TABLE IF NOT EXISTS v_eval_content."Questions" (
    "question_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "skill_id" uuid NOT NULL,
    "passage_id" uuid,
    "difficulty_level" integer NOT NULL,
    "item_discrimination_a" double precision NOT NULL DEFAULT 1.2,
    "discrimination_reason" text,
    "content_latex" text NOT NULL,
    "option_a" text NOT NULL,
    "option_b" text NOT NULL,
    "option_c" text NOT NULL,
    "option_d" text NOT NULL,
    "correct_option" char(1) NOT NULL,
    "explanation" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "is_flagged" boolean NOT NULL DEFAULT false,
    "flag_reason" text,
    "flagged_at" timestamptz,
    CONSTRAINT "fk_questions_skill_id" FOREIGN KEY ("skill_id") REFERENCES v_eval_content."Skills"("skill_id") ON DELETE RESTRICT,
    CONSTRAINT "fk_questions_passage_id" FOREIGN KEY ("passage_id") REFERENCES v_eval_content."Passages"("passage_id") ON DELETE SET NULL,
    CHECK (difficulty_level BETWEEN 1 AND 6),
    CHECK (item_discrimination_a >= 0.2 AND item_discrimination_a <= 3.0),
    CHECK (correct_option IN ('A','B','C','D'))
);
COMMENT ON TABLE v_eval_content."Questions" IS 'Ngân hàng câu hỏi trắc nghiệm chuẩn hóa, 4 mức độ khó, hỗ trợ gắn cờ kiểm định chất lượng.';

-- 19. Bộ đề thi chuẩn hóa: khảo sát đầu vào, đề thi thử đầy đủ, bài kiểm tra nhỏ.
CREATE TABLE IF NOT EXISTS v_eval_content."MockExams" (
    "exam_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "title" text NOT NULL,
    "duration_minutes" integer NOT NULL DEFAULT 150,
    "total_questions" integer NOT NULL DEFAULT 120,
    "is_published" boolean NOT NULL DEFAULT false,
    "exam_category" varchar(30) NOT NULL DEFAULT 'FULL_MOCK',
    "subject_code" text,
    "difficulty_level" smallint,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CHECK (exam_category IN ('DIAGNOSTIC','FULL_MOCK','MINI_TEST'))
);
COMMENT ON TABLE v_eval_content."MockExams" IS 'Bộ đề thi chuẩn hóa: khảo sát đầu vào, đề thi thử đầy đủ, bài kiểm tra nhỏ.';

-- 20. Ma trận câu hỏi trong đề thi, có thứ tự (nhiều–nhiều).
CREATE TABLE IF NOT EXISTS v_eval_content."ExamQuestions" (
    "exam_id" uuid NOT NULL,
    "question_id" uuid NOT NULL,
    "question_order" integer NOT NULL,
    PRIMARY KEY ("exam_id", "question_id"),
    CONSTRAINT "fk_examquestions_exam_id" FOREIGN KEY ("exam_id") REFERENCES v_eval_content."MockExams"("exam_id") ON DELETE CASCADE,
    CONSTRAINT "fk_examquestions_question_id" FOREIGN KEY ("question_id") REFERENCES v_eval_content."Questions"("question_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_content."ExamQuestions" IS 'Ma trận câu hỏi trong đề thi, có thứ tự (nhiều–nhiều).';

-- =====================================================================
-- PHÂN HỆ 3: SCHEMA v_eval_enrollment (6 bảng)
-- Học kỳ (AcademicTerms), Khóa học, chuẩn đầu ra, đăng ký và thanh toán tích hợp PayOS / VietQR
-- =====================================================================

-- 20b. Học kỳ / Đợt đào tạo chính thức (Conceptual Entity: Term).
CREATE TABLE IF NOT EXISTS v_eval_enrollment."AcademicTerms" (
    "term_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "campus_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Campuses"(campus_id)
    "code" varchar(30) NOT NULL UNIQUE,
    "name" varchar(150) NOT NULL,
    "academic_year" varchar(20) NOT NULL DEFAULT '2026-2027',
    "term_order" integer NOT NULL DEFAULT 1,
    "start_date" date NOT NULL,
    "end_date" date NOT NULL,
    "status" varchar(20) NOT NULL DEFAULT 'ACTIVE',
    "is_active" boolean NOT NULL DEFAULT true,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CHECK (end_date > start_date),
    CHECK (status IN ('UPCOMING','ACTIVE','ONGOING','COMPLETED','ARCHIVED'))
);
COMMENT ON TABLE v_eval_enrollment."AcademicTerms" IS 'Học kỳ / Đợt đào tạo chính thức theo năm học tại cơ sở (tách bạch với Khóa học Courses).';

-- 21. Khóa học do cơ sở mở: gói, thời lượng, học phí, chính sách học lại, sĩ số tối đa.
CREATE TABLE IF NOT EXISTS v_eval_enrollment."Courses" (
    "course_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "campus_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Campuses"(campus_id)
    "code" varchar(50) NOT NULL UNIQUE,
    "name" varchar(255) NOT NULL,
    "plan_type" varchar(20) NOT NULL DEFAULT 'STANDARD',
    "duration_weeks" integer NOT NULL,
    "tuition_fee" numeric(12,2) NOT NULL,
    "total_sessions" integer NOT NULL DEFAULT 40,
    "price_per_session" numeric(12,2) NOT NULL DEFAULT 10000,
    "max_enrollment_progress_pct" numeric(5,2) NOT NULL DEFAULT 30.00,
    "exempt_mastery_threshold" numeric(5,2) NOT NULL DEFAULT 0.85,
    "progress_override_pct" numeric(5,2),
    "retake_policy" varchar(20) NOT NULL DEFAULT 'PAID',
    "retake_fee" numeric(12,2) NOT NULL DEFAULT 0,
    "max_class_size" integer NOT NULL DEFAULT 20,
    "is_active" boolean NOT NULL DEFAULT true,
    "created_at" timestamptz NOT NULL DEFAULT now()
);
COMMENT ON TABLE v_eval_enrollment."Courses" IS 'Khóa học do cơ sở mở: gói, thời lượng, học phí, chính sách học lại, sĩ số tối đa.';

-- 22. Tiêu chuẩn đầu ra của khóa (điểm dự báo, độ phủ kỹ năng, độ đều đặn tối thiểu).
CREATE TABLE IF NOT EXISTS v_eval_enrollment."ReadinessStandards" (
    "standard_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "course_id" uuid NOT NULL,
    "min_predicted_score" integer NOT NULL,
    "min_skill_coverage" numeric(5,2) NOT NULL,
    "min_consistency" numeric(5,2),
    "description" text,
    CONSTRAINT "fk_readinessstandards_course_id" FOREIGN KEY ("course_id") REFERENCES v_eval_enrollment."Courses"("course_id") ON DELETE RESTRICT
);
COMMENT ON TABLE v_eval_enrollment."ReadinessStandards" IS 'Tiêu chuẩn đầu ra của khóa (điểm dự báo, độ phủ kỹ năng, độ đều đặn tối thiểu).';

-- 23. Đăng ký khóa học của học sinh; attempt_no và previous_registration_id biểu diễn các lần học lại.
CREATE TABLE IF NOT EXISTS v_eval_enrollment."CourseRegistrations" (
    "registration_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "course_id" uuid NOT NULL,
    "term_id" uuid,              -- FK vật lý -> v_eval_enrollment."AcademicTerms"(term_id)
    "previous_registration_id" uuid,
    "attempt_no" integer NOT NULL DEFAULT 1,
    "target_score" integer,
    "status" varchar(30) NOT NULL DEFAULT 'PENDING_PAYMENT',
    "registered_at" timestamptz NOT NULL DEFAULT now(),
    "start_date" date,
    "end_date" date,
    CONSTRAINT "uq_courseregistrations" UNIQUE ("student_id", "course_id", "attempt_no"),
    CONSTRAINT "fk_courseregistrations_course_id" FOREIGN KEY ("course_id") REFERENCES v_eval_enrollment."Courses"("course_id") ON DELETE RESTRICT,
    CONSTRAINT "fk_courseregistrations_term_id" FOREIGN KEY ("term_id") REFERENCES v_eval_enrollment."AcademicTerms"("term_id") ON DELETE SET NULL,
    CONSTRAINT "fk_courseregistrations_previous_registration_id" FOREIGN KEY ("previous_registration_id") REFERENCES v_eval_enrollment."CourseRegistrations"("registration_id") ON DELETE SET NULL
);
COMMENT ON TABLE v_eval_enrollment."CourseRegistrations" IS 'Đăng ký khóa học của học sinh; attempt_no và previous_registration_id biểu diễn các lần học lại.';

-- 24. Thanh toán học phí tích hợp Cổng thanh toán PayOS (VietQR) / Chuyển khoản.
CREATE TABLE IF NOT EXISTS v_eval_enrollment."Payments" (
    "payment_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "registration_id" uuid NOT NULL,
    "parent_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Parents"(parent_id)
    "payment_type" varchar(20) NOT NULL DEFAULT 'TUITION',
    "amount" numeric(12,2) NOT NULL,
    "unit_price" numeric(12,2),
    "total_sessions" integer,
    "course_progress_pct" numeric(5,2),
    "remaining_sessions" integer,
    "exempt_sessions" integer,
    "makeup_sessions" integer,
    "payable_sessions" integer,
    "target_score" integer,
    "quote_breakdown_json" text,
    "method" varchar(30) NOT NULL DEFAULT 'PAYOS',
    "status" varchar(20) NOT NULL DEFAULT 'PENDING',
    "transaction_ref" varchar(100) UNIQUE,
    "order_code" bigint UNIQUE,                          -- PayOS OrderCode (Số nguyên dương JavaScript-safe)
    "checkout_url" text,                                 -- Link trang thanh toán VietQR do PayOS trả về
    "payment_link_id" varchar(100),                      -- ID link thanh toán trên hệ thống PayOS
    "counter_account_bank_name" varchar(100),            -- Ngân hàng người nộp tiền (nhận qua IPN Webhook)
    "counter_account_name" varchar(255),                 -- Tên chủ thẻ/tài khoản người nộp
    "counter_account_number" varchar(100),               -- Số tài khoản nộp
    "idempotency_key" varchar(100) UNIQUE,               -- Khóa chống double-spend / gọi trùng Webhook
    "paid_at" timestamptz,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_payments_registration_id" FOREIGN KEY ("registration_id") REFERENCES v_eval_enrollment."CourseRegistrations"("registration_id") ON DELETE RESTRICT,
    CHECK (status IN ('PENDING','PROCESSING','SUCCESS','FAILED','REFUNDED'))
);
COMMENT ON TABLE v_eval_enrollment."Payments" IS 'Thanh toán học phí tích hợp Cổng PayOS (VietQR) kèm mã order_code và dữ liệu đối soát.';

-- 25. Nhật ký giao dịch và Webhook IPN từ PayOS phục vụ kiểm toán tài chính (Audit Logs).
CREATE TABLE IF NOT EXISTS v_eval_enrollment."PaymentTransactions" (
    "transaction_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "payment_id" uuid NOT NULL,
    "event_type" varchar(50) NOT NULL,                   -- WEBHOOK_RECEIVED, STATUS_UPDATED, SIGNATURE_VERIFIED
    "raw_payload" text,                                  -- Chuỗi JSON Webhook gốc gửi từ PayOS
    "signature" text,                                    -- Chữ ký HMAC-SHA512 kiểm định tính toàn vẹn
    "ip_address" varchar(50),
    "logged_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_paymenttransactions_payment_id" FOREIGN KEY ("payment_id") REFERENCES v_eval_enrollment."Payments"("payment_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_enrollment."PaymentTransactions" IS 'Nhật ký giao dịch và Webhook IPN từ PayOS phục vụ kiểm toán tài chính.';

-- =====================================================================
-- PHÂN HỆ 4: SCHEMA v_eval_practice (22 bảng)
-- Lớp học, khung lịch tuần, buổi học, điểm danh, lộ trình thích ứng PLAR, bài làm, theo dõi năng lực và cảnh báo
-- =====================================================================

-- 26. Lớp học trực tiếp (tối đa 20 học sinh), một môn, một giáo viên; có thể là lớp phân cụm theo cohort.
CREATE TABLE IF NOT EXISTS v_eval_practice."Classes" (
    "class_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "campus_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Campuses"(campus_id)
    "term_id" uuid,             -- FK* logic -> v_eval_enrollment."AcademicTerms"(term_id)
    "course_id" uuid NOT NULL,  -- FK* logic -> v_eval_enrollment."Courses"(course_id)
    "domain_id" uuid NOT NULL,
    "domain_code" varchar(50),
    "teacher_id" uuid,          -- FK* logic -> v_eval_identity."TeacherSubjects"(teacher_id)
    "assigned_by" uuid,         -- FK* logic -> v_eval_identity."Users"(user_id)
    "name" text NOT NULL,
    "academic_year" varchar(20) DEFAULT '2026-2027',
    "status" varchar(30) NOT NULL DEFAULT 'ACTIVE',
    "class_type" smallint NOT NULL DEFAULT 0,
    "cluster_index" integer,
    "max_capacity" integer NOT NULL DEFAULT 20,
    "start_date" date,
    "end_date" date,
    "assigned_at" timestamptz,
    "created_at" timestamptz NOT NULL DEFAULT now()
);
COMMENT ON TABLE v_eval_practice."Classes" IS 'Lớp học trực tiếp (tối đa 20 học sinh), gắn với Học kỳ (term_id) và Khóa học (course_id), một giáo viên chủ nhiệm; có thể là lớp phân cụm theo cohort.';

-- 26b. Khung lịch định kỳ hằng tuần của lớp (Thứ, Ca, Giờ bắt đầu/kết thúc, Phòng học) dùng để tự động rải chuỗi ClassSessions.
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassSchedules" (
    "schedule_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "class_id" uuid NOT NULL,
    "day_of_week" integer NOT NULL,
    "slot_number" integer NOT NULL DEFAULT 1,
    "start_time" time NOT NULL,
    "end_time" time NOT NULL,
    "room" varchar(100) NOT NULL,
    "is_active" boolean NOT NULL DEFAULT true,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "uq_classschedules" UNIQUE ("class_id", "day_of_week", "start_time"),
    CONSTRAINT "fk_classschedules_class_id" FOREIGN KEY ("class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE CASCADE,
    CHECK (end_time > start_time)
);
COMMENT ON TABLE v_eval_practice."ClassSchedules" IS 'Khung lịch học định kỳ hằng tuần của lớp (Thứ, Ca, Giờ, Phòng) làm khuôn mẫu tự động sinh chuỗi buổi học.';

-- 27. Các buổi học cụ thể của lớp: ngày, giờ, phòng, giảng viên đứng lớp/dạy thay, kỹ năng dạy, buổi học bù, trạng thái.
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassSessions" (
    "session_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "class_id" uuid NOT NULL,
    "schedule_id" uuid,
    "session_no" integer NOT NULL DEFAULT 1,
    "skill_id" uuid,            -- FK* logic -> v_eval_content."Skills"(skill_id)
    "topic_title" varchar(255),
    "teacher_id" uuid,          -- FK* logic -> v_eval_identity."Users"(user_id) (Giảng viên đứng lớp thực tế hoặc dạy thay)
    "session_date" date NOT NULL,
    "start_time" time NOT NULL,
    "end_time" time NOT NULL,
    "room" varchar(100),
    "status" varchar(30) NOT NULL DEFAULT 'SCHEDULED',
    "rescheduled_from_id" uuid, -- Tự tham chiếu -> v_eval_practice."ClassSessions"(session_id) (Buổi học bù cho buổi bị hoãn)
    "notes" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "uq_classsessions" UNIQUE ("class_id", "session_date", "start_time"),
    CONSTRAINT "fk_classsessions_class_id" FOREIGN KEY ("class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE CASCADE,
    CONSTRAINT "fk_classsessions_schedule_id" FOREIGN KEY ("schedule_id") REFERENCES v_eval_practice."ClassSchedules"("schedule_id") ON DELETE SET NULL,
    CONSTRAINT "fk_classsessions_rescheduled_from_id" FOREIGN KEY ("rescheduled_from_id") REFERENCES v_eval_practice."ClassSessions"("session_id") ON DELETE SET NULL,
    CHECK (end_time > start_time),
    CHECK (status IN ('SCHEDULED','ONGOING','COMPLETED','CANCELLED','RESCHEDULED'))
);
COMMENT ON TABLE v_eval_practice."ClassSessions" IS 'Các buổi học của lớp: ngày, giờ, phòng, giảng viên dạy thay (teacher_id), kỹ năng dạy, liên kết học bù (rescheduled_from_id) và trạng thái.';

-- 27b. Điểm danh chuyên cần của từng học sinh tại mỗi buổi học cụ thể (Phân rã từ quan hệ User }o--o{ Session).
CREATE TABLE IF NOT EXISTS v_eval_practice."SessionAttendances" (
    "attendance_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "session_id" uuid NOT NULL,
    "student_id" uuid NOT NULL, -- FK* logic -> v_eval_identity."Students"(student_id)
    "enrollment_id" uuid,
    "status" varchar(30) NOT NULL DEFAULT 'PRESENT',
    "check_in_at" timestamptz,
    "recorded_by" uuid,         -- FK* logic -> v_eval_identity."Users"(user_id)
    "note" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "uq_sessionattendances" UNIQUE ("session_id", "student_id"),
    CONSTRAINT "fk_sessionattendances_session_id" FOREIGN KEY ("session_id") REFERENCES v_eval_practice."ClassSessions"("session_id") ON DELETE CASCADE,
    CHECK (status IN ('PRESENT','ABSENT','LATE','EXCUSED'))
);
COMMENT ON TABLE v_eval_practice."SessionAttendances" IS 'Điểm danh chuyên cần của từng học sinh tại mỗi buổi học (PRESENT, ABSENT, LATE, EXCUSED).';

-- 29. Bài làm của học sinh, kèm kết quả, theta khởi điểm, xếp lớp, nhận xét AI và dữ liệu liêm chính (proctoring).
CREATE TABLE IF NOT EXISTS v_eval_practice."ExamSubmissions" (
    "submission_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "exam_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."MockExams"(exam_id)
    "exam_type" varchar(50) NOT NULL,
    "total_score" integer NOT NULL DEFAULT 0,
    "total_correct" integer NOT NULL DEFAULT 0,
    "total_questions" integer NOT NULL DEFAULT 0,
    "total_time_spent_seconds" integer NOT NULL DEFAULT 0,
    "started_at" timestamptz NOT NULL DEFAULT now(),
    "completed_at" timestamptz NOT NULL,
    "status" varchar(50) NOT NULL DEFAULT 'SUBMITTED',
    "theta_0" double precision,
    "placement_class" varchar(50),
    "ai_commentary" text,
    "enrolled_class_id" uuid,  -- FK* logic -> v_eval_practice."Classes"(class_id)
    "tab_departure_count" integer DEFAULT 0,
    "integrity_status" varchar(50) DEFAULT 'NORMAL',
    "mentor_verdict" varchar(50) DEFAULT 'PENDING',
    "mentor_notes" text,
    CHECK (integrity_status IN ('NORMAL','FLAGGED','CLEAN')),
    CHECK (mentor_verdict IN ('PENDING','APPROVED','DISQUALIFIED'))
);
COMMENT ON TABLE v_eval_practice."ExamSubmissions" IS 'Bài làm của học sinh, kèm kết quả, theta khởi điểm, xếp lớp, nhận xét AI và dữ liệu liêm chính (proctoring).';

-- 30. Ghi danh học sinh vào lớp, gắn với đăng ký khóa học và bài khảo sát đầu vào.
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassEnrollments" (
    "enrollment_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "class_id" uuid NOT NULL,
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "registration_id" uuid NOT NULL,  -- FK* logic -> v_eval_enrollment."CourseRegistrations"(registration_id)
    "diagnostic_submission_id" uuid,
    "approved_by" uuid,
    "status" varchar(30) NOT NULL DEFAULT 'ENROLLED',
    "enrolled_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "uq_classenrollments" UNIQUE ("class_id", "student_id"),
    CONSTRAINT "fk_classenrollments_class_id" FOREIGN KEY ("class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE RESTRICT,
    CONSTRAINT "fk_classenrollments_diagnostic_submission_id" FOREIGN KEY ("diagnostic_submission_id") REFERENCES v_eval_practice."ExamSubmissions"("submission_id") ON DELETE SET NULL
);
COMMENT ON TABLE v_eval_practice."ClassEnrollments" IS 'Ghi danh học sinh vào lớp, gắn với đăng ký khóa học và bài khảo sát đầu vào.';

-- 31. Nhóm học tập vi mô 3–5 học sinh cùng lỗ hổng kiến thức trong một lớp.
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassGroups" (
    "group_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "class_id" uuid NOT NULL,
    "group_name" varchar(255) NOT NULL,
    "focus_area" varchar(255),
    "common_weak_skill_ids" text,
    "recommended_worksheet_title" varchar(255),
    "assigned_worksheet_id" varchar(100),
    "assigned_worksheet_title" varchar(255),
    "worksheet_assigned_at" timestamptz,
    "remedial_schedule_json" text,
    "created_at" timestamptz DEFAULT now(),
    CONSTRAINT "fk_classgroups_class_id" FOREIGN KEY ("class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_practice."ClassGroups" IS 'Nhóm học tập vi mô 3–5 học sinh cùng lỗ hổng kiến thức trong một lớp.';

-- 33. Thành viên của nhóm vi mô.
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassGroupMembers" (
    "group_member_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "group_id" uuid NOT NULL,
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "joined_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "uq_classgroupmembers" UNIQUE ("group_id", "student_id"),
    CONSTRAINT "fk_classgroupmembers_group_id" FOREIGN KEY ("group_id") REFERENCES v_eval_practice."ClassGroups"("group_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_practice."ClassGroupMembers" IS 'Thành viên của nhóm vi mô.';

-- 34. Chi tiết từng câu trả lời trong một bài làm.
CREATE TABLE IF NOT EXISTS v_eval_practice."SubmissionAnswers" (
    "answer_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "submission_id" uuid NOT NULL,
    "question_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Questions"(question_id)
    "selected_option" varchar(10),
    "is_correct" boolean NOT NULL,
    "time_spent_seconds" integer NOT NULL DEFAULT 0,
    CONSTRAINT "fk_submissionanswers_submission_id" FOREIGN KEY ("submission_id") REFERENCES v_eval_practice."ExamSubmissions"("submission_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_practice."SubmissionAnswers" IS 'Chi tiết từng câu trả lời trong một bài làm.';

-- 35. Ảnh webcam chụp trong lúc thi để giám sát liêm chính.
CREATE TABLE IF NOT EXISTS v_eval_practice."ProctoringSnapshots" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "submission_id" uuid NOT NULL,
    "snapshot_url" text NOT NULL,
    "captured_at" timestamptz DEFAULT now(),
    "face_detected" boolean DEFAULT true,
    CONSTRAINT "fk_proctoringsnapshots_submission_id" FOREIGN KEY ("submission_id") REFERENCES v_eval_practice."ExamSubmissions"("submission_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_practice."ProctoringSnapshots" IS 'Ảnh webcam chụp trong lúc thi để giám sát liêm chính.';

-- 36. Hồ sơ năng lực: xác suất thành thạo từng kỹ năng của từng học sinh (BKT).
CREATE TABLE IF NOT EXISTS v_eval_practice."LearningProfiles" (
    "profile_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "skill_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Skills"(skill_id)
    "mastery_score" double precision NOT NULL DEFAULT 0.1,
    "last_updated" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "uq_learningprofiles" UNIQUE ("student_id", "skill_id"),
    CHECK (mastery_score BETWEEN 0 AND 1)
);
COMMENT ON TABLE v_eval_practice."LearningProfiles" IS 'Hồ sơ năng lực: xác suất thành thạo từng kỹ năng của từng học sinh (BKT).';

-- 37. Lộ trình học cá nhân hóa sinh từ bài khảo sát đầu vào, có cắt tỉa kỹ năng và quy trình giáo viên phê duyệt khởi động.
CREATE TABLE IF NOT EXISTS v_eval_practice."LearningRoadmaps" (
    "roadmap_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "diagnostic_submission_id" uuid,
    "target_score" integer NOT NULL DEFAULT 800,
    "total_milestones" integer NOT NULL DEFAULT 0,
    "completed_milestones" integer NOT NULL DEFAULT 0,
    "is_pruned" boolean NOT NULL DEFAULT false,
    "pruned_reason" text,
    "status" varchar(50) NOT NULL DEFAULT 'ACTIVE',
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    "is_teacher_approved" boolean NOT NULL DEFAULT false,
    "approved_by_teacher_id" uuid,  -- FK* logic -> v_eval_identity."Teachers"(teacher_id)
    "approved_at" timestamptz,
    "teacher_kickoff_note" text,
    CONSTRAINT "LearningRoadmaps_diagnostic_submission_id_fkey" FOREIGN KEY ("diagnostic_submission_id") REFERENCES v_eval_practice."ExamSubmissions"("submission_id")
);
COMMENT ON TABLE v_eval_practice."LearningRoadmaps" IS 'Lộ trình học cá nhân hóa sinh từ bài khảo sát đầu vào, có cắt tỉa kỹ năng và quy trình giáo viên phê duyệt khởi động.';

-- 38. Từng chặng của lộ trình, tích hợp học liệu (video), quiz và bài kiểm tra chốt chặng (daily_exam_id).
CREATE TABLE IF NOT EXISTS v_eval_practice."RoadmapNodes" (
    "node_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "roadmap_id" uuid NOT NULL,
    "skill_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Skills"(skill_id)
    "step_order" integer NOT NULL,
    "material_id" uuid,  -- FK* logic -> v_eval_content."Materials"(material_id)
    "quiz_exam_id" uuid,  -- FK* logic -> v_eval_content."MockExams"(exam_id)
    "status" varchar(50) NOT NULL DEFAULT 'LOCKED',
    "is_pruned" boolean NOT NULL DEFAULT false,
    "unlocked_at" timestamptz,
    "completed_at" timestamptz,
    "video_watched_seconds" integer DEFAULT 0,
    "video_total_seconds" integer DEFAULT 0,
    "is_video_completed" boolean DEFAULT false,
    "quiz_score" double precision DEFAULT 0.0,
    "is_quiz_passed" boolean DEFAULT false,
    "daily_exam_id" uuid, -- FK* logic -> v_eval_content."MockExams"(exam_id) Đề kiểm tra chốt chặng của ngày
    "source_type" varchar(30) NOT NULL DEFAULT 'DIAGNOSTIC',
    "is_prescription_boost" boolean NOT NULL DEFAULT false,
    "reopened_count" integer NOT NULL DEFAULT 0,
    "last_reopened_at" timestamptz,
    CONSTRAINT "fk_roadmapnodes_roadmap_id" FOREIGN KEY ("roadmap_id") REFERENCES v_eval_practice."LearningRoadmaps"("roadmap_id") ON DELETE CASCADE,
    CONSTRAINT "uq_roadmapnodes_roadmap_skill" UNIQUE ("roadmap_id", "skill_id"),
    CHECK (status IN ('LOCKED','UNLOCKED','COMPLETED')),
    CHECK (source_type IN ('DIAGNOSTIC','PRESCRIPTION','CURRICULUM','TEACHER_ADDED'))
);
COMMENT ON TABLE v_eval_practice."RoadmapNodes" IS 'Từng chặng của lộ trình, tích hợp học liệu (video), quiz và bài kiểm tra chốt chặng (daily_exam_id).';

-- 39. Tiến trình chặng theo chu trình 4 bước Preview – Learn – Apply – Reflect (PLAR).
CREATE TABLE IF NOT EXISTS v_eval_practice."StageProgress" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "roadmap_node_id" uuid NOT NULL,
    "current_step" varchar(20) NOT NULL DEFAULT 'PREVIEW',
    "video_watch_percentage" numeric(5,2) DEFAULT 0.00,
    "bkt_mastery_plt" double precision DEFAULT 0.1000,
    "consecutive_advanced_correct" integer DEFAULT 0,
    "consecutive_incorrect" integer DEFAULT 0,
    "status" varchar(20) NOT NULL DEFAULT 'IN_PROGRESS',
    "created_at" timestamptz DEFAULT now(),
    "updated_at" timestamptz DEFAULT now(),
    "confidence_rating" integer,
    "learned_summary" text,
    "mistake_notes" text,
    "preview_submission_json" text,
    "attempt_no" integer NOT NULL DEFAULT 1,
    CONSTRAINT "fk_stageprogress_roadmap_node_id" FOREIGN KEY ("roadmap_node_id") REFERENCES v_eval_practice."RoadmapNodes"("node_id") ON DELETE CASCADE,
    CONSTRAINT "uq_stageprogress_student_node_attempt" UNIQUE ("student_id", "roadmap_node_id", "attempt_no"),
    CHECK (current_step IN ('PREVIEW','LEARN','APPLY','REFLECT')),
    CHECK (status IN ('IN_PROGRESS','COMPLETED','REMEDIAL_NEEDED'))
);
COMMENT ON TABLE v_eval_practice."StageProgress" IS 'Tiến trình chặng theo chu trình 4 bước Preview – Learn – Apply – Reflect (PLAR).';

-- 40. Nhật ký từng câu trả lời thích ứng (BKT và IRT: độ khó b, độ phân biệt a, đoán mò, xác suất thành thạo trước và sau).
CREATE TABLE IF NOT EXISTS v_eval_practice."AdaptiveQuizAttempts" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "stage_progress_id" uuid NOT NULL,
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "question_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Questions"(question_id)
    "pattern_id" varchar(100),  -- FK* logic -> v_eval_ai."archetype_patterns"(pattern_code)
    "selected_option" varchar(10),
    "is_correct" boolean NOT NULL,
    "time_spent_seconds" integer NOT NULL DEFAULT 0,
    "item_difficulty_b" double precision NOT NULL,
    "item_discrimination_a" double precision NOT NULL,
    "is_lucky_guess" boolean DEFAULT false,
    "prior_plt" double precision NOT NULL,
    "posterior_plt" double precision NOT NULL,
    "created_at" timestamptz DEFAULT now(),
    CONSTRAINT "fk_adaptivequizattempts_stage_progress_id" FOREIGN KEY ("stage_progress_id") REFERENCES v_eval_practice."StageProgress"("id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_practice."AdaptiveQuizAttempts" IS 'Nhật ký từng câu trả lời thích ứng (BKT và IRT: độ khó b, độ phân biệt a, đoán mò, xác suất thành thạo trước và sau).';

-- 41. Sổ tay lỗi sai và lặp lại ngắt quãng SuperMemo-2.
CREATE TABLE IF NOT EXISTS v_eval_practice."MistakeNotebooks" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "question_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Questions"(question_id)
    "skill_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Skills"(skill_id)
    "pattern_id" varchar(100),  -- FK* logic -> v_eval_ai."archetype_patterns"(pattern_code)
    "cognitive_error_tag" varchar(50),
    "student_notes" text,
    "next_review_date" date NOT NULL,
    "review_count" integer DEFAULT 0,
    "consecutive_correct_reviews" integer DEFAULT 0,
    "interval_days" integer DEFAULT 1,
    "ease_factor" double precision DEFAULT 2.50,
    "is_mastered" boolean DEFAULT false,
    "last_reviewed_at" timestamptz,
    "created_at" timestamptz DEFAULT now(),
    "updated_at" timestamptz DEFAULT now(),
    "status" varchar(50) NOT NULL DEFAULT 'NEW_MISTAKE',
    CONSTRAINT "uq_mistakenotebooks" UNIQUE ("student_id", "question_id"),
    CHECK (cognitive_error_tag IN ('CARELESS','MISREAD_QUESTION','MISSING_CONCEPT','TIME_PRESSURE')),
    CHECK (status IN ('NEW_MISTAKE','DUE_FOR_REVIEW','REVIEWING','RETAINED','RELAPSED','MASTERED')),
    CHECK (ease_factor >= 1.3)
);
COMMENT ON TABLE v_eval_practice."MistakeNotebooks" IS 'Sổ tay lỗi sai và lặp lại ngắt quãng SuperMemo-2.';

-- 42. Nhật ký chuyên cần hằng ngày và chuỗi ngày học liên tiếp (Streak & Diligence Tracker).
CREATE TABLE IF NOT EXISTS v_eval_practice."StudentDailyActivities" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "activity_date" date NOT NULL,
    "study_time_minutes" integer NOT NULL DEFAULT 0,
    "practice_questions_solved" integer NOT NULL DEFAULT 0,
    "video_minutes_watched" integer NOT NULL DEFAULT 0,
    "mock_exams_taken" integer NOT NULL DEFAULT 0,
    "is_streak_counted" boolean NOT NULL DEFAULT false,
    "is_frozen" boolean NOT NULL DEFAULT false,
    "created_at" timestamptz DEFAULT now(),
    "updated_at" timestamptz DEFAULT now(),
    CONSTRAINT "uq_studentdailyactivities" UNIQUE ("student_id", "activity_date")
);
COMMENT ON TABLE v_eval_practice."StudentDailyActivities" IS 'Nhật ký chuyên cần hằng ngày và chuỗi ngày học liên tiếp (Streak & Diligence Tracker).';

-- 44. Cảnh báo sớm nhiều cấp cho học sinh.
CREATE TABLE IF NOT EXISTS v_eval_practice."SystemAlerts" (
    "alert_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "alert_type" varchar(50) NOT NULL,
    "message" text NOT NULL,
    "is_read" boolean DEFAULT false,
    "handled_by" uuid,
    "resolution_notes" text,
    "resolved_at" timestamptz,
    "created_at" timestamptz DEFAULT now(),
    "escalated_at" timestamptz,
    "escalated_by" uuid,
    "escalation_notes" text,
    "counseling_date" timestamptz,
    "counseling_format" varchar(30),
    "counseling_location" text,
    "proposed_target_score" integer,
    "counseling_status" varchar(30),
    "parent_confirmed_at" timestamptz,
    "parent_notes" text,
    CHECK (alert_type IN ('GREEN','YELLOW','RED','UNREALISTIC_GOAL'))
);
COMMENT ON TABLE v_eval_practice."SystemAlerts" IS 'Cảnh báo sớm học vụ 3 cấp và quy trình họp 3 bên cho học sinh.';

-- 44a. Thông báo hệ thống chung tách biệt khỏi Cảnh báo học vụ 3 cấp (gửi tới mọi vai trò người dùng).
CREATE TABLE IF NOT EXISTS v_eval_practice."Notifications" (
    "notification_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "recipient_user_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Users"(user_id)
    "category" varchar(40) NOT NULL DEFAULT 'SYSTEM',
    "title" varchar(255) NOT NULL,
    "body" text NOT NULL,
    "reference_type" varchar(50),
    "reference_id" uuid,
    "is_read" boolean NOT NULL DEFAULT false,
    "read_at" timestamptz,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CHECK (category IN ('ROADMAP','SCHEDULE','WORKSHEET','PAYMENT','EARLY_WARNING','SYSTEM'))
);
COMMENT ON TABLE v_eval_practice."Notifications" IS 'Thông báo hệ thống chung cho mọi vai trò người dùng (lộ trình, lịch học, phiếu bài tập, học phí).';

-- 44b. Tổng hợp bản đồ nhiệt năng lực theo từng kỹ năng của lớp học.
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassHeatmapSummaries" (
    "id" uuid PRIMARY KEY,
    "class_id" uuid NOT NULL,
    "skill_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Skills"(skill_id)
    "skill_name" varchar(255) NOT NULL,
    "domain_code" varchar(50) NOT NULL,
    "average_plt" double precision NOT NULL DEFAULT 0.0,
    "struggling_count" integer NOT NULL DEFAULT 0,
    "total_students" integer NOT NULL DEFAULT 0,
    "struggling_rate" double precision NOT NULL DEFAULT 0.0,
    "std_dev_plt" double precision NOT NULL DEFAULT 0.0,
    "alert_status" varchar(30) NOT NULL DEFAULT 'SAFE_GREEN',
    "is_bimodal" boolean NOT NULL DEFAULT false,
    "calculated_at" timestamptz DEFAULT now(),
    CONSTRAINT "uq_class_skill_summary" UNIQUE ("class_id", "skill_id"),
    CONSTRAINT "ClassHeatmapSummaries_class_id_fkey" FOREIGN KEY ("class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_practice."ClassHeatmapSummaries" IS 'Tổng hợp bản đồ nhiệt năng lực theo từng kỹ năng của lớp học.';

-- 44c. Ma trận chi tiết độ nắm vững BKT (P(L_t)) theo từng học sinh và kỹ năng trong lớp.
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassSkillHeatmaps" (
    "id" uuid PRIMARY KEY,
    "class_id" uuid NOT NULL,
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "skill_id" uuid NOT NULL,    -- FK* logic -> v_eval_content."Skills"(skill_id)
    "skill_name" varchar(255) NOT NULL,
    "domain_code" varchar(50) NOT NULL,
    "plt_value" double precision NOT NULL DEFAULT 0.1000,
    "mastery_level" varchar(30) NOT NULL DEFAULT 'WEAK',
    "last_assessment_type" varchar(50) NOT NULL DEFAULT 'DIAGNOSTIC',
    "updated_at" timestamptz DEFAULT now(),
    CONSTRAINT "uq_class_student_skill" UNIQUE ("class_id", "student_id", "skill_id"),
    CONSTRAINT "ClassSkillHeatmaps_class_id_fkey" FOREIGN KEY ("class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_practice."ClassSkillHeatmaps" IS 'Ma trận chi tiết độ nắm vững BKT theo từng học sinh và kỹ năng trong lớp.';

-- 44d. Dự báo khoảng điểm tin cậy 95% SEM và toa thuốc bù điểm Knapsack của học sinh.
CREATE TABLE IF NOT EXISTS v_eval_practice."ScorePredictions" (
    "prediction_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "predicted_score" integer,
    "predicted_score_min" integer,
    "predicted_score_max" integer,
    "confidence_rate" double precision DEFAULT 0.95,
    "target_score" integer,
    "deficit_score" integer,
    "sem_score" double precision,
    "prescription_items" jsonb,
    "calculation_source" varchar(50) DEFAULT 'MOCK_EXAM',
    "created_at" timestamptz DEFAULT now()
);
COMMENT ON TABLE v_eval_practice."ScorePredictions" IS 'Dự báo khoảng điểm tin cậy 95% SEM và toa thuốc bù điểm Knapsack của học sinh.';

-- 44d2. Các chuyên đề trong Toa bù điểm 0/1 Knapsack nối trực tiếp sang kỹ năng và chặng học P-L-A-R.
CREATE TABLE IF NOT EXISTS v_eval_practice."ScorePrescriptions" (
    "prescription_item_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "prediction_id" uuid NOT NULL,
    "student_id" uuid NOT NULL,         -- FK* logic -> v_eval_identity."Students"(student_id)
    "skill_id" uuid NOT NULL,           -- FK* logic -> v_eval_content."Skills"(skill_id)
    "roadmap_node_id" uuid,             -- FK -> v_eval_practice."RoadmapNodes"(node_id)
    "estimated_hours" numeric(4,1) NOT NULL DEFAULT 1.5,
    "expected_score_gain" integer NOT NULL DEFAULT 0,
    "priority_rank" integer NOT NULL DEFAULT 1,
    "status" varchar(30) NOT NULL DEFAULT 'PENDING',
    "added_to_roadmap_at" timestamptz,
    "resolved_at" timestamptz,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_scoreprescriptions_prediction_id" FOREIGN KEY ("prediction_id") REFERENCES v_eval_practice."ScorePredictions"("prediction_id") ON DELETE CASCADE,
    CONSTRAINT "fk_scoreprescriptions_roadmap_node_id" FOREIGN KEY ("roadmap_node_id") REFERENCES v_eval_practice."RoadmapNodes"("node_id") ON DELETE SET NULL,
    CONSTRAINT "uq_scoreprescriptions_prediction_skill" UNIQUE ("prediction_id", "skill_id"),
    CHECK (status IN ('PENDING','IN_ROADMAP','IN_PROGRESS','RESOLVED','DISMISSED'))
);
COMMENT ON TABLE v_eval_practice."ScorePrescriptions" IS 'Từng chuyên đề trong Toa bù điểm 0/1 Knapsack, nối trực tiếp vào chặng học P-L-A-R trên Lộ trình cá nhân hóa.';

-- 44e. Chỉ số sẵn sàng thi ĐGNL, độ phủ kỹ năng và chuỗi ngày học của học sinh.
CREATE TABLE IF NOT EXISTS v_eval_practice."StudentReadinessMetrics" (
    "id" uuid PRIMARY KEY,
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "normalized_theta" double precision NOT NULL DEFAULT 50.0,
    "skill_coverage_plt" double precision NOT NULL DEFAULT 0.0,
    "consistency_score" double precision NOT NULL DEFAULT 0.0,
    "exam_readiness_index" double precision NOT NULL DEFAULT 0.0,
    "readiness_tier" varchar(30) NOT NULL DEFAULT 'PREPARING',
    "study_hours_this_week" double precision NOT NULL DEFAULT 0.0,
    "current_streak_days" integer NOT NULL DEFAULT 0,
    "calculated_at" timestamptz DEFAULT now(),
    CONSTRAINT "uq_student_readiness" UNIQUE ("student_id")
);
COMMENT ON TABLE v_eval_practice."StudentReadinessMetrics" IS 'Chỉ số sẵn sàng thi ĐGNL, độ phủ kỹ năng và chuỗi ngày học của học sinh.';

-- =====================================================================
-- PHÂN HỆ 5: SCHEMA v_eval_outcome (2 bảng)
-- Điểm thi ĐGNL thật & tổng hợp hiệu quả tăng điểm, kiểm chứng dự báo SEM (OS-01)
-- =====================================================================

-- 49. Điểm thi ĐGNL thật của học sinh kèm đối chiếu dự báo SEM, mức tăng điểm và minh chứng xác thực.
CREATE TABLE IF NOT EXISTS v_eval_outcome."RealExamResults" (
    "exam_result_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Students"(student_id)
    "registration_id" uuid,  -- FK* logic -> v_eval_enrollment."CourseRegistrations"(registration_id)
    "course_id" uuid,  -- FK* logic -> v_eval_enrollment."Courses"(course_id)
    "campus_id" uuid,  -- FK* logic -> v_eval_identity."Campuses"(campus_id)
    "exam_year" integer NOT NULL,
    "exam_phase" varchar(30) NOT NULL DEFAULT 'PHASE_1',
    "exam_date" date NOT NULL,
    "target_score" integer,
    "baseline_score" integer,
    "course_end_score" integer,
    "course_end_score_min" integer,
    "course_end_score_max" integer,
    "official_score" integer NOT NULL,
    "score_gain" integer,
    "is_goal_met" boolean,
    "is_eligible_for_forecast_eval" boolean NOT NULL DEFAULT true,
    "is_within_forecast_range" boolean,
    "is_self_reported" boolean NOT NULL DEFAULT true,
    "is_verified" boolean NOT NULL DEFAULT false,
    "proof_image_url" text,
    "course_rating" smallint,
    "course_feedback" text,
    "recorded_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    "recorded_by" uuid
);
COMMENT ON TABLE v_eval_outcome."RealExamResults" IS 'Điểm thi ĐGNL thật của học sinh kèm đối chiếu dự báo SEM, mức tăng điểm và minh chứng xác thực.';

-- 51. Bảng tổng hợp hiệu quả đào tạo theo cơ sở, khóa học và năm (kèm chỉ số sai số dự báo SEM & k-anonymity).
CREATE TABLE IF NOT EXISTS v_eval_outcome."CohortOutcomeSummaries" (
    "summary_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "course_id" uuid,  -- FK* logic -> v_eval_enrollment."Courses"(course_id)
    "campus_id" uuid NOT NULL,  -- FK* logic -> v_eval_identity."Campuses"(campus_id)
    "cohort_year" integer NOT NULL,
    "sample_size" integer NOT NULL DEFAULT 0,
    "excluded_count" integer NOT NULL DEFAULT 0,
    "is_k_anonymous" boolean NOT NULL DEFAULT false,
    "avg_baseline_score" numeric(6,2),
    "avg_official_score" numeric(6,2),
    "avg_score_gain" numeric(6,2),
    "goal_achievement_rate" numeric(5,2),
    "mean_forecast_error" numeric(6,2),
    "mean_absolute_error" numeric(6,2),
    "sem_accuracy_rate" numeric(5,2),
    "calculated_at" timestamptz NOT NULL DEFAULT now()
);
COMMENT ON TABLE v_eval_outcome."CohortOutcomeSummaries" IS 'Bảng tổng hợp hiệu quả đào tạo theo cơ sở, khóa học và năm (kèm chỉ số sai số dự báo SEM & k-anonymity).';

-- =====================================================================
-- PHÂN HỆ 6: SCHEMA v_eval_ai (7 bảng)
-- Kho tri thức SGK (pgvector), dạng bài mẫu, bẫy tư duy & nhật ký Gia sư AI Socratic
-- =====================================================================

-- 55. Nguồn tài liệu SGK / học liệu PDF đã nạp vào hệ thống AI RAG.
CREATE TABLE IF NOT EXISTS v_eval_ai."KnowledgeSources" (
    "source_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "domain_id" varchar(100),  -- FK* logic -> v_eval_content."CompetencyDomains"(domain_id)
    "skill_id" varchar(100),   -- FK* logic -> v_eval_content."Skills"(skill_id)
    "title" varchar(255) NOT NULL,
    "file_url" varchar(500),
    "file_hash" varchar(64),
    "document_type" varchar(50) DEFAULT 'TEXTBOOK',
    "total_pages" integer DEFAULT 0,
    "total_chars" integer DEFAULT 0,
    "total_chunks" integer DEFAULT 0,
    "vector_status" varchar(50) DEFAULT 'COMPLETED',
    "created_at" timestamp without time zone DEFAULT now(),
    "updated_at" timestamp without time zone DEFAULT now()
);
COMMENT ON TABLE v_eval_ai."KnowledgeSources" IS 'Nguồn tài liệu SGK / học liệu PDF đã nạp vào hệ thống AI RAG.';

-- 56. Các đoạn tri thức đã tách nhỏ và nhúng vector(768) phục vụ tìm kiếm ngữ nghĩa.
CREATE TABLE IF NOT EXISTS v_eval_ai."KnowledgeVectorChunks" (
    "chunk_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "source_id" uuid NOT NULL,
    "domain_id" varchar(100),
    "skill_id" varchar(100),
    "chunk_index" integer NOT NULL,
    "page_number" integer DEFAULT 1,
    "content_snippet" text NOT NULL,
    "embedding" vector(768),
    "document_type" varchar(50) DEFAULT 'TEXTBOOK',
    "char_count" integer DEFAULT 0,
    "metadata" jsonb,
    "created_at" timestamp without time zone DEFAULT now(),
    CONSTRAINT "KnowledgeVectorChunks_source_id_fkey" FOREIGN KEY ("source_id") REFERENCES v_eval_ai."KnowledgeSources"("source_id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_ai."KnowledgeVectorChunks" IS 'Các đoạn tri thức đã tách nhỏ và nhúng vector(768) phục vụ tìm kiếm ngữ nghĩa.';

-- 57. Dạng bài chuẩn hóa (Archetype Patterns) kèm định lý cốt lõi và vector(3072) cho GraphRAG.
CREATE TABLE IF NOT EXISTS v_eval_ai."archetype_patterns" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "skill_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Skills"(skill_id)
    "pattern_code" varchar(100) NOT NULL UNIQUE,
    "pattern_name" varchar(255) NOT NULL,
    "description" text,
    "core_theorems" text NOT NULL,
    "fast_solving_heuristics" text,
    "embedding" vector(3072),
    "is_verified" boolean DEFAULT false,
    "created_at" timestamptz DEFAULT CURRENT_TIMESTAMP,
    "updated_at" timestamptz DEFAULT CURRENT_TIMESTAMP
);
COMMENT ON TABLE v_eval_ai."archetype_patterns" IS 'Dạng bài chuẩn hóa kèm định lý cốt lõi và vector(3072) cho GraphRAG.';

-- 58. Bài toán mẫu chuẩn (Golden Exemplars) và các bước giải gắn với dạng bài.
CREATE TABLE IF NOT EXISTS v_eval_ai."pattern_exemplars" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "archetype_pattern_id" uuid NOT NULL,
    "question_latex" text NOT NULL,
    "golden_solution" text NOT NULL,
    "correct_option" varchar(10) NOT NULL,
    "explanation_steps" jsonb NOT NULL DEFAULT '[]'::jsonb,
    "created_at" timestamptz DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pattern_exemplars_archetype_pattern_id_fkey" FOREIGN KEY ("archetype_pattern_id") REFERENCES v_eval_ai."archetype_patterns"("id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_ai."pattern_exemplars" IS 'Bài toán mẫu chuẩn và các bước giải gắn với dạng bài.';

-- 59. Danh mục bẫy tư duy phổ biến và gợi ý Socratic tương ứng cho từng dạng bài.
CREATE TABLE IF NOT EXISTS v_eval_ai."pattern_traps" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "archetype_pattern_id" uuid NOT NULL,
    "trap_code" varchar(100) NOT NULL,
    "trap_name" varchar(255) NOT NULL,
    "wrong_option" varchar(10),
    "misconception_explanation" text NOT NULL,
    "socratic_hint" text NOT NULL,
    "created_at" timestamptz DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pattern_traps_archetype_pattern_id_fkey" FOREIGN KEY ("archetype_pattern_id") REFERENCES v_eval_ai."archetype_patterns"("id") ON DELETE CASCADE
);
COMMENT ON TABLE v_eval_ai."pattern_traps" IS 'Danh mục bẫy tư duy phổ biến và gợi ý Socratic tương ứng cho từng dạng bài.';

-- 60. Nhật ký tương tác giữa học sinh và Gia sư AI Socratic (kèm trạng thái kiểm định & báo cáo).
CREATE TABLE IF NOT EXISTS v_eval_ai."ai_tutor_interaction_logs" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,   -- FK* logic -> v_eval_identity."Students"(student_id)
    "question_id" uuid NOT NULL,  -- FK* logic -> v_eval_content."Questions"(question_id)
    "archetype_pattern_id" uuid,
    "student_selected_option" varchar(10) NOT NULL,
    "correct_option" varchar(10) NOT NULL,
    "matched_trap_id" uuid,
    "ai_guidance_transcript" jsonb NOT NULL DEFAULT '[]'::jsonb,
    "validation_status" varchar(20) DEFAULT 'PASSED',
    "student_reported" boolean DEFAULT false,
    "mentor_resolution" text,
    "question_latex" text,
    "options_json" jsonb,
    "report_reason" text,
    "reported_by_student_id" uuid,
    "reported_at" timestamptz,
    "workflow_status" varchar(40),
    "teacher_id" uuid,
    "teacher_name" varchar(150),
    "teacher_action_type" varchar(50),
    "teacher_notes" text,
    "teacher_proposal_json" jsonb,
    "teacher_handled_at" timestamptz,
    "manager_id" uuid,
    "manager_name" varchar(150),
    "manager_decision" varchar(40),
    "manager_notes" text,
    "manager_reviewed_at" timestamptz,
    "created_at" timestamptz DEFAULT CURRENT_TIMESTAMP,
    "is_deleted" boolean NOT NULL DEFAULT false,
    CONSTRAINT "ai_tutor_interaction_logs_archetype_pattern_id_fkey" FOREIGN KEY ("archetype_pattern_id") REFERENCES v_eval_ai."archetype_patterns"("id") ON DELETE SET NULL,
    CONSTRAINT "ai_tutor_interaction_logs_matched_trap_id_fkey" FOREIGN KEY ("matched_trap_id") REFERENCES v_eval_ai."pattern_traps"("id") ON DELETE SET NULL
);
COMMENT ON TABLE v_eval_ai."ai_tutor_interaction_logs" IS 'Nhật ký tương tác giữa học sinh và Gia sư AI Socratic (kèm kiểm định & báo cáo).';

-- 61. Đề xuất dạng bài mới do AI phát hiện khi bóc tách đề thi chưa khớp kho tri thức.
CREATE TABLE IF NOT EXISTS v_eval_ai."novel_pattern_proposals" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "source_exam_name" varchar(255) NOT NULL,
    "raw_question_latex" text NOT NULL,
    "image_urls" jsonb DEFAULT '[]'::jsonb,
    "extracted_metadata" jsonb DEFAULT '{}'::jsonb,
    "max_similarity_score" double precision,
    "nearest_archetype_id" uuid,
    "status" varchar(30) DEFAULT 'PENDING_REVIEW',
    "academic_feedback" text,
    "created_at" timestamptz DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "novel_pattern_proposals_nearest_archetype_id_fkey" FOREIGN KEY ("nearest_archetype_id") REFERENCES v_eval_ai."archetype_patterns"("id") ON DELETE SET NULL
);
COMMENT ON TABLE v_eval_ai."novel_pattern_proposals" IS 'Đề xuất dạng bài mới do AI phát hiện khi bóc tách đề thi chưa khớp kho tri thức.';

-- =====================================================================
-- HỆ THỐNG CHỈ MỤC TỐI ƯU TRUY VẤN (INDEXES)
-- Phủ kín các cột khóa ngoại, trường tìm kiếm và sắp xếp thường dùng
-- =====================================================================

-- Chỉ mục cho v_eval_identity
CREATE INDEX IF NOT EXISTS "idx_userroles_role_id" ON v_eval_identity."UserRoles"("role_id");
CREATE INDEX IF NOT EXISTS "idx_students_campus_id" ON v_eval_identity."Students"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_parentstudentrelations_student_id" ON v_eval_identity."ParentStudentRelations"("student_id");
CREATE INDEX IF NOT EXISTS "idx_teachers_campus_id" ON v_eval_identity."Teachers"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_academicmanagers_campus_id" ON v_eval_identity."AcademicManagers"("campus_id");

-- Chỉ mục cho v_eval_content
CREATE INDEX IF NOT EXISTS "idx_skills_domain_id" ON v_eval_content."Skills"("domain_id");
CREATE INDEX IF NOT EXISTS "idx_skills_parent_id" ON v_eval_content."Skills"("parent_id");
CREATE INDEX IF NOT EXISTS "idx_skillprerequisites_prerequisite_id" ON v_eval_content."SkillPrerequisites"("prerequisite_id");
CREATE INDEX IF NOT EXISTS "idx_materials_skill_id" ON v_eval_content."Materials"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_questions_skill_id" ON v_eval_content."Questions"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_questions_passage_id" ON v_eval_content."Questions"("passage_id");
CREATE INDEX IF NOT EXISTS "idx_examquestions_question_id" ON v_eval_content."ExamQuestions"("question_id");

-- Chỉ mục cho v_eval_enrollment
CREATE INDEX IF NOT EXISTS "idx_academicterms_campus_id" ON v_eval_enrollment."AcademicTerms"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_academicterms_academic_year" ON v_eval_enrollment."AcademicTerms"("academic_year", "term_order");
CREATE INDEX IF NOT EXISTS "idx_courses_campus_id" ON v_eval_enrollment."Courses"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_readinessstandards_course_id" ON v_eval_enrollment."ReadinessStandards"("course_id");
CREATE INDEX IF NOT EXISTS "idx_courseregistrations_course_id" ON v_eval_enrollment."CourseRegistrations"("course_id");
CREATE INDEX IF NOT EXISTS "idx_courseregistrations_term_id" ON v_eval_enrollment."CourseRegistrations"("term_id");
CREATE INDEX IF NOT EXISTS "idx_courseregistrations_previous_registration_id" ON v_eval_enrollment."CourseRegistrations"("previous_registration_id");
CREATE INDEX IF NOT EXISTS "idx_payments_registration_id" ON v_eval_enrollment."Payments"("registration_id");
CREATE INDEX IF NOT EXISTS "idx_payments_parent_id" ON v_eval_enrollment."Payments"("parent_id");
CREATE INDEX IF NOT EXISTS "idx_payments_order_code" ON v_eval_enrollment."Payments"("order_code");
CREATE INDEX IF NOT EXISTS "idx_paymenttransactions_payment_id" ON v_eval_enrollment."PaymentTransactions"("payment_id");

-- Chỉ mục cho v_eval_practice
CREATE INDEX IF NOT EXISTS "idx_classes_campus_id" ON v_eval_practice."Classes"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_classes_term_id" ON v_eval_practice."Classes"("term_id");
CREATE INDEX IF NOT EXISTS "idx_classes_course_id" ON v_eval_practice."Classes"("course_id");
CREATE INDEX IF NOT EXISTS "idx_classes_teacher_id" ON v_eval_practice."Classes"("teacher_id");
CREATE INDEX IF NOT EXISTS "idx_classschedules_class_id" ON v_eval_practice."ClassSchedules"("class_id");
CREATE INDEX IF NOT EXISTS "idx_classsessions_skill_id" ON v_eval_practice."ClassSessions"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_classsessions_teacher_date" ON v_eval_practice."ClassSessions"("teacher_id", "session_date");
CREATE INDEX IF NOT EXISTS "idx_classsessions_date_room" ON v_eval_practice."ClassSessions"("session_date", "room", "start_time", "end_time");
CREATE INDEX IF NOT EXISTS "idx_sessionattendances_student_id" ON v_eval_practice."SessionAttendances"("student_id", "status");
CREATE INDEX IF NOT EXISTS "idx_examsubmissions_student_id" ON v_eval_practice."ExamSubmissions"("student_id");
CREATE INDEX IF NOT EXISTS "idx_examsubmissions_exam_id" ON v_eval_practice."ExamSubmissions"("exam_id");
CREATE INDEX IF NOT EXISTS "idx_classenrollments_student_id" ON v_eval_practice."ClassEnrollments"("student_id");
CREATE INDEX IF NOT EXISTS "idx_classenrollments_registration_id" ON v_eval_practice."ClassEnrollments"("registration_id");
CREATE INDEX IF NOT EXISTS "idx_classenrollments_diagnostic_submission_id" ON v_eval_practice."ClassEnrollments"("diagnostic_submission_id");
CREATE INDEX IF NOT EXISTS "idx_classgroups_class_id" ON v_eval_practice."ClassGroups"("class_id");
CREATE INDEX IF NOT EXISTS "idx_classgroupmembers_student_id" ON v_eval_practice."ClassGroupMembers"("student_id");
CREATE INDEX IF NOT EXISTS "idx_submissionanswers_submission_id" ON v_eval_practice."SubmissionAnswers"("submission_id");
CREATE INDEX IF NOT EXISTS "idx_submissionanswers_question_id" ON v_eval_practice."SubmissionAnswers"("question_id");
CREATE INDEX IF NOT EXISTS "idx_proctoringsnapshots_submission_id" ON v_eval_practice."ProctoringSnapshots"("submission_id");
CREATE INDEX IF NOT EXISTS "idx_learningprofiles_skill_id" ON v_eval_practice."LearningProfiles"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_learningroadmaps_student_id" ON v_eval_practice."LearningRoadmaps"("student_id");
CREATE INDEX IF NOT EXISTS "idx_roadmapnodes_roadmap_id" ON v_eval_practice."RoadmapNodes"("roadmap_id");
CREATE INDEX IF NOT EXISTS "idx_roadmapnodes_skill_id" ON v_eval_practice."RoadmapNodes"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_roadmapnodes_material_id" ON v_eval_practice."RoadmapNodes"("material_id");
CREATE INDEX IF NOT EXISTS "idx_roadmapnodes_quiz_exam_id" ON v_eval_practice."RoadmapNodes"("quiz_exam_id");
CREATE INDEX IF NOT EXISTS "idx_roadmapnodes_daily_exam_id" ON v_eval_practice."RoadmapNodes"("daily_exam_id");
CREATE INDEX IF NOT EXISTS "idx_stageprogress_student_id" ON v_eval_practice."StageProgress"("student_id");
CREATE INDEX IF NOT EXISTS "idx_stageprogress_roadmap_node_id" ON v_eval_practice."StageProgress"("roadmap_node_id");
CREATE INDEX IF NOT EXISTS "idx_adaptivequizattempts_stage_progress_id" ON v_eval_practice."AdaptiveQuizAttempts"("stage_progress_id");
CREATE INDEX IF NOT EXISTS "idx_adaptivequizattempts_student_id" ON v_eval_practice."AdaptiveQuizAttempts"("student_id");
CREATE INDEX IF NOT EXISTS "idx_adaptivequizattempts_question_id" ON v_eval_practice."AdaptiveQuizAttempts"("question_id");
CREATE INDEX IF NOT EXISTS "idx_mistakenotebooks_question_id" ON v_eval_practice."MistakeNotebooks"("question_id");
CREATE INDEX IF NOT EXISTS "idx_mistakenotebooks_skill_id" ON v_eval_practice."MistakeNotebooks"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_mistakenotebooks_student_id_next_review_date" ON v_eval_practice."MistakeNotebooks"("student_id", "next_review_date");
CREATE INDEX IF NOT EXISTS "idx_systemalerts_student_id" ON v_eval_practice."SystemAlerts"("student_id");

-- Chỉ mục cho v_eval_outcome
CREATE INDEX IF NOT EXISTS "idx_realexamresults_student_id" ON v_eval_outcome."RealExamResults"("student_id");
CREATE INDEX IF NOT EXISTS "idx_cohortoutcomesummaries_course_id" ON v_eval_outcome."CohortOutcomeSummaries"("course_id");
CREATE INDEX IF NOT EXISTS "idx_cohortoutcomesummaries_campus_id" ON v_eval_outcome."CohortOutcomeSummaries"("campus_id");

-- Chỉ mục bổ sung cho các bảng mới (v_eval_identity, v_eval_practice, v_eval_ai)
CREATE INDEX IF NOT EXISTS "idx_otpverifications_email_type" ON v_eval_identity."OtpVerifications"("email", "type");
CREATE INDEX IF NOT EXISTS "idx_refreshtokens_user_id" ON v_eval_identity."RefreshTokens"("user_id");
CREATE INDEX IF NOT EXISTS "idx_classheatmapsummaries_class_id" ON v_eval_practice."ClassHeatmapSummaries"("class_id");
CREATE INDEX IF NOT EXISTS "idx_classskillheatmaps_class_student" ON v_eval_practice."ClassSkillHeatmaps"("class_id", "student_id");
CREATE INDEX IF NOT EXISTS "idx_scorepredictions_student_id" ON v_eval_practice."ScorePredictions"("student_id");
CREATE INDEX IF NOT EXISTS "idx_notifications_recipient_read" ON v_eval_practice."Notifications"("recipient_user_id", "is_read");
CREATE INDEX IF NOT EXISTS "idx_scoreprescriptions_student_status" ON v_eval_practice."ScorePrescriptions"("student_id", "status");
CREATE INDEX IF NOT EXISTS "idx_scoreprescriptions_roadmap_node_id" ON v_eval_practice."ScorePrescriptions"("roadmap_node_id");
CREATE INDEX IF NOT EXISTS "idx_roadmapnodes_source_type" ON v_eval_practice."RoadmapNodes"("roadmap_id", "source_type");
CREATE INDEX IF NOT EXISTS "idx_knowledgevectorchunks_source_id" ON v_eval_ai."KnowledgeVectorChunks"("source_id");
CREATE INDEX IF NOT EXISTS "idx_pattern_exemplars_archetype" ON v_eval_ai."pattern_exemplars"("archetype_pattern_id");
CREATE INDEX IF NOT EXISTS "idx_pattern_traps_archetype" ON v_eval_ai."pattern_traps"("archetype_pattern_id");
CREATE INDEX IF NOT EXISTS "idx_ai_tutor_logs_student_question" ON v_eval_ai."ai_tutor_interaction_logs"("student_id", "question_id");

-- 59. Đề xuất chuyển lên nhóm/lớp Nâng cao tự động khi bài test định kỳ đạt làm chủ > 80% (Core Flow 2 -> Flow 3).
CREATE TABLE IF NOT EXISTS v_eval_practice."ClassPromotionRecommendations" (
    "recommendation_id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "student_id" uuid NOT NULL,
    "current_class_id" uuid NOT NULL,
    "target_class_id" uuid,
    "domain_code" varchar(50),
    "source_submission_id" uuid,
    "mastery_score" double precision NOT NULL,
    "threshold_score" double precision NOT NULL DEFAULT 0.80,
    "reason" text NOT NULL,
    "status" varchar(30) NOT NULL DEFAULT 'PENDING',
    "reviewed_by" uuid,
    "reviewed_at" timestamptz,
    "review_notes" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "fk_classpromotionrecommendations_current_class_id" FOREIGN KEY ("current_class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE CASCADE,
    CONSTRAINT "fk_classpromotionrecommendations_target_class_id" FOREIGN KEY ("target_class_id") REFERENCES v_eval_practice."Classes"("class_id") ON DELETE SET NULL,
    CHECK (status IN ('PENDING','APPROVED','DISMISSED'))
);
COMMENT ON TABLE v_eval_practice."ClassPromotionRecommendations" IS 'Đề xuất nâng lên nhóm/lớp Nâng cao sau các bài test định kỳ đạt mức làm chủ > 80%.';

CREATE INDEX IF NOT EXISTS "idx_classpromotionrecommendations_student_status" ON v_eval_practice."ClassPromotionRecommendations"("student_id", "status");
CREATE INDEX IF NOT EXISTS "idx_classpromotionrecommendations_class_status" ON v_eval_practice."ClassPromotionRecommendations"("current_class_id", "status");

-- Seed khóa học đợt trước đã quá hạn ghép ngang (tiến độ 80% > trần 30%) phục vụ kiểm chứng chốt chặn tuyển sinh trên UI.
INSERT INTO v_eval_enrollment."Courses"
    ("campus_id", "code", "name", "plan_type", "duration_weeks", "tuition_fee", "total_sessions", "price_per_session", "max_enrollment_progress_pct", "exempt_mastery_threshold", "progress_override_pct", "max_class_size", "is_active")
SELECT '3fa85f64-5717-4562-b3fc-2c963f66afa6'::uuid, 'DGNL-THANG7-TD', 'Khóa Luyện thi ĐGNL Tháng 7 (Thủ Đức)', 'STANDARD', 14, 400000.00, 40, 10000.00, 30.00, 0.85, 80.00, 15, true
WHERE EXISTS (SELECT 1 FROM v_eval_enrollment."Courses" WHERE "campus_id" = '3fa85f64-5717-4562-b3fc-2c963f66afa6'::uuid)
ON CONFLICT ("code") DO NOTHING;

INSERT INTO v_eval_enrollment."Courses"
    ("campus_id", "code", "name", "plan_type", "duration_weeks", "tuition_fee", "total_sessions", "price_per_session", "max_enrollment_progress_pct", "exempt_mastery_threshold", "progress_override_pct", "max_class_size", "is_active")
SELECT '4ba85f64-5717-4562-b3fc-2c963f66afa7'::uuid, 'DGNL-THANG7-Q10', 'Khóa Luyện thi ĐGNL Tháng 7 (Quận 10)', 'STANDARD', 14, 400000.00, 40, 10000.00, 30.00, 0.85, 80.00, 15, true
WHERE EXISTS (SELECT 1 FROM v_eval_enrollment."Courses" WHERE "campus_id" = '4ba85f64-5717-4562-b3fc-2c963f66afa7'::uuid)
ON CONFLICT ("code") DO NOTHING;


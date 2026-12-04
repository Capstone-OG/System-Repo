-- =====================================================================
-- V-EVAL DATABASE 1: IDENTITY SERVICE (v_eval_identity)
-- Kiến trúc: Microservices Database-per-Service (Standalone PostgreSQL / Supabase)
-- Dịch vụ sở hữu: V-Eval-Identity_Service
-- =====================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE SCHEMA IF NOT EXISTS v_eval_identity;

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
-- CHỈ MỤC TỐI ƯU TRUY VẤN (INDEXES)
-- =====================================================================

CREATE INDEX IF NOT EXISTS "idx_userroles_role_id" ON v_eval_identity."UserRoles"("role_id");
CREATE INDEX IF NOT EXISTS "idx_students_campus_id" ON v_eval_identity."Students"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_parentstudentrelations_student_id" ON v_eval_identity."ParentStudentRelations"("student_id");
CREATE INDEX IF NOT EXISTS "idx_teachers_campus_id" ON v_eval_identity."Teachers"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_academicmanagers_campus_id" ON v_eval_identity."AcademicManagers"("campus_id");
CREATE INDEX IF NOT EXISTS "idx_otpverifications_email_type" ON v_eval_identity."OtpVerifications"("email", "type");
CREATE INDEX IF NOT EXISTS "idx_refreshtokens_user_id" ON v_eval_identity."RefreshTokens"("user_id");

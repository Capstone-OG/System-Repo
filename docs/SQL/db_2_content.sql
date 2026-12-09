-- =====================================================================
-- V-EVAL DATABASE 2: CONTENT SERVICE (v_eval_content)
-- Kiến trúc: Microservices Database-per-Service (Standalone PostgreSQL / Supabase)
-- Dịch vụ sở hữu: V-Eval-Content_Service
-- =====================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE SCHEMA IF NOT EXISTS v_eval_content;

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
-- CHỈ MỤC TỐI ƯU TRUY VẤN (INDEXES)
-- =====================================================================

CREATE INDEX IF NOT EXISTS "idx_skills_domain_id" ON v_eval_content."Skills"("domain_id");
CREATE INDEX IF NOT EXISTS "idx_skills_parent_id" ON v_eval_content."Skills"("parent_id");
CREATE INDEX IF NOT EXISTS "idx_skillprerequisites_prerequisite_id" ON v_eval_content."SkillPrerequisites"("prerequisite_id");
CREATE INDEX IF NOT EXISTS "idx_materials_skill_id" ON v_eval_content."Materials"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_questions_skill_id" ON v_eval_content."Questions"("skill_id");
CREATE INDEX IF NOT EXISTS "idx_questions_passage_id" ON v_eval_content."Questions"("passage_id");
CREATE INDEX IF NOT EXISTS "idx_examquestions_question_id" ON v_eval_content."ExamQuestions"("question_id");

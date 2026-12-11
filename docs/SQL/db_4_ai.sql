-- =====================================================================
-- V-EVAL DATABASE 4: AI ENGINE & GRAPHRAG SERVICE (v_eval_ai + pgvector)
-- Kiến trúc: Microservices Database-per-Service (Standalone PostgreSQL / Supabase)
-- Dịch vụ sở hữu: V-Eval-Ai_Engine & rag-service
-- =====================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS vector;

CREATE SCHEMA IF NOT EXISTS v_eval_ai;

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
-- CHỈ MỤC TỐI ƯU TRUY VẤN (INDEXES)
-- =====================================================================

CREATE INDEX IF NOT EXISTS "idx_knowledgevectorchunks_source_id" ON v_eval_ai."KnowledgeVectorChunks"("source_id");
CREATE INDEX IF NOT EXISTS "idx_pattern_exemplars_archetype" ON v_eval_ai."pattern_exemplars"("archetype_pattern_id");
CREATE INDEX IF NOT EXISTS "idx_pattern_traps_archetype" ON v_eval_ai."pattern_traps"("archetype_pattern_id");
CREATE INDEX IF NOT EXISTS "idx_ai_tutor_logs_student_question" ON v_eval_ai."ai_tutor_interaction_logs"("student_id", "question_id");

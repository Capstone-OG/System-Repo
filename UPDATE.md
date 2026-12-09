# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [09/12/2026] - Khắc Phục Lỗi Khóa Ngoại `ai_tutor_interaction_logs` Nhánh `CURRICULUM_MATERIAL`

- **V-Eval-Ai_Engine ([`hybrid_retriever.py`](./All%20Services/V-Eval-Ai_Engine/rag-service/graph/hybrid_retriever.py), [`socratic_tutor.py`](./All%20Services/V-Eval-Ai_Engine/rag-service/routers/socratic_tutor.py), [`test_hybrid_retriever.py`](./All%20Services/V-Eval-Ai_Engine/rag-service/tests/test_hybrid_retriever.py), [`test_socratic_engine.py`](./All%20Services/V-Eval-Ai_Engine/rag-service/tests/test_socratic_engine.py))**:
  - Sửa lỗi `ai_tutor_interaction_logs_archetype_pattern_id_fkey` xảy ra khi Gia sư Socratic truy xuất ngữ cảnh `CURRICULUM_MATERIAL`: bổ sung `SocraticSubgraph.resolved_archetype_pattern_id` (chỉ gắn ID thật thuộc `v_eval_ai.archetype_patterns`) và hàm `_resolve_existing_fk` kiểm tra FK an toàn trước khi `INSERT`, giúp lưu đủ log và trả `interaction_id` thật về Web Client (`py_compile` exit `0`, **49 passed** trên 5 suite pytest).

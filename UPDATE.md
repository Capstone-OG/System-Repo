# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [01/12/2026] - Hoàn Thiện ERD 3 Tầng Không Chồng Chéo & Ngăn 9 Bảng Legacy Tự Sinh Lại Trên Supabase

- **Tài liệu ERD ([V_Eval_ERD.drawio](./docs/SQL/V_Eval_ERD.drawio))**:
  - Cập nhật trang `Conceptual` đồng nhất OS-01 & phân hệ AI (`v_eval_ai`): bỏ `Aspiration`, bổ sung `AIKnowledge` & `AITutorSession` kèm 4 liên kết chuẩn (`22` thực thể, `41` dây, `0` dây chéo/đè bảng).
  - Thiết kế lại bố cục gom cụm cha–con trên trang `Physical` với hành lang `270px`, khoảng cách dây `30px` và vòng cung nhảy `jumpStyle=arc` (`58/58` bảng khớp 1:1 [SQL.sql](./docs/SQL/SQL.sql), `0` dây đè bảng, `0` dây chéo, `0` dây trùng dây, chỉ còn `3` điểm cắt vuông góc).
- **V-Eval-Practice_Service & V-Eval-Ai_Engine + Supabase**:
  - Gỡ 9 lệnh startup auto-DDL legacy trong [Program.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.API/Program.cs) và [main.py](./All%20Services/V-Eval-Ai_Engine/rag-service/main.py), đồng thời cập nhật `/health` của AI Engine sang đọc `v_eval_ai."KnowledgeSources"` & `v_eval_ai."KnowledgeVectorChunks"`.
  - Xóa sạch 9 bảng legacy `0` dòng trên Supabase → Live DB hiện khớp **58/58 bảng nghiệp vụ 1:1** với `SQL.sql` và `V_Eval_ERD.drawio`.

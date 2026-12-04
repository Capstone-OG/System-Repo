# UPDATE LOG - V-EVAL SYSTEM REPO

## [04/12/2026] Tách 4 file SQL độc lập (Database-per-Service) & Đặc tả chi tiết nghiệp vụ 4 Database
- **Tách 4 file SQL chạy độc lập trong `docs/SQL/` (đối soát 100% 60/60 bảng, 75/75 indexes, 0 khóa ngoại vật lý chéo DB với 4 project Supabase đang chạy)**:
  - [db_1_identity.sql](./docs/SQL/db_1_identity.sql): `v_eval_identity` (13 bảng, 7 indexes).
  - [db_2_content.sql](./docs/SQL/db_2_content.sql): `v_eval_content` (9 bảng gồm `TextbookRevisionDrafts`, 10 indexes).
  - [db_3_practice.sql](./docs/SQL/db_3_practice.sql): `v_eval_enrollment` + `v_eval_practice` + `v_eval_outcome` (31 bảng gồm `ClassPromotionRecommendations` & các cột tính học phí động theo buổi, 54 indexes).
  - [db_4_ai.sql](./docs/SQL/db_4_ai.sql): `v_eval_ai` + `pgvector` (7 bảng, 4 indexes).
- **Đặc tả kiến trúc & nghiệp vụ 4 DB**: Bổ sung [Mo_Ta_Kien_Truc_4_DB_Database_Per_Service.md](./docs/SQL/Mo_Ta_Kien_Truc_4_DB_Database_Per_Service.md) mô tả chi tiết ranh giới dữ liệu, sơ đồ Mermaid kết nối 4 DB, toàn bộ 60 bảng theo từng luồng nghiệp vụ và ma trận 7 luồng End-to-End xuyên suốt 4 DB.

# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [02/12/2026] - Tách 4 Project Supabase Độc Lập (Database-per-Service) & Gỡ Sạch Hardcode DB

- **Hạ tầng 4 Project Supabase Độc Lập ([docker-compose.yml](./docker-compose.yml))**:
  - Tách riêng 4 cơ sở dữ liệu Supabase cho 4 service (`Content`, `Identity`, `Practice`, `AI Engine`), migrate và xác nhận đối chiếu khớp `100%` bảng/dòng/chỉ mục trên toàn bộ 4 project; bổ sung biến môi trường `CONTENT_DATABASE_URL` cho container `v-eval-ai-rag`.
- **V-Eval-Practice_Service & V-Eval-Ai_Engine**:
  - Chuyển [V-Eval-Practice_Service.API/appsettings.json](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.API/appsettings.json) sang project Supabase riêng (`Maximum Pool Size=15`).
  - Gỡ sạch 3 chỗ hardcode chuỗi DB trong [TextbookRepository.cs](./All%20Services/V-Eval-Ai_Engine/V-Eval-Ai_Engine.Infrastructure/Repositories/TextbookRepository.cs), [apply_graph_schema.py](./All%20Services/V-Eval-Ai_Engine/rag-service/database/apply_graph_schema.py) và [seed_archetypes.py](./All%20Services/V-Eval-Ai_Engine/rag-service/database/seed_archetypes.py), bổ sung tra cứu liên-DB qua `CONTENT_DATABASE_URL` trong [graph_db.py](./All%20Services/V-Eval-Ai_Engine/rag-service/graph/graph_db.py) & [hybrid_retriever.py](./All%20Services/V-Eval-Ai_Engine/rag-service/graph/hybrid_retriever.py).

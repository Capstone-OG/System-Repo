# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG (SYSTEM-REPO)

## [10/12/2026] - Tích Hợp Luồng Chuyển Toa Bù Điểm `0/1 Knapsack` Thành Chặng Học `P-L-A-R` (`V-Eval-Practice_Service`)

- **`V-Eval-Practice_Service`**:
  - Đồng bộ toàn bộ 23 file tính năng mới từ `V-Eval-Practice_Service_V1`: thêm `ScorePrescription`, `IScorePrescriptionRepository`, `ScorePrescriptionRepository`, endpoint `POST /api/practice/predictions/prescriptions/start-stage`, mở rộng `RoadmapNode` & `StageProgress` (`AttemptNo`), đồng bộ `GetMyRoadmap`, `GetMyRoadmapDag`, `RecalculatePrediction`, `GetMyForecast` và khép vòng lặp `RESOLVED` + tính lại dự báo trong `ReflectCompleteCommandHandler`.
  - Bổ sung DDL tự động an toàn (`CREATE TABLE IF NOT EXISTS` / `ALTER TABLE ADD COLUMN IF NOT EXISTS`) tại `PracticeFlow2SchemaEnsurer.cs` cho bảng `ScorePrescriptions` và các cột mới của `RoadmapNodes` / `StageProgress`.
  - Kiểm thử: `dotnet test` đạt **115/115 Passed** (`0` Failed, `0` Skipped); `dotnet build V-Eval-Practice_Service.API.csproj` đạt **0 Warning(s), 0 Error(s)**.
- **`V-Eval-Web_Client`**:
  - Đồng bộ 5 file từ `V-Eval-Web_Client_v1` (`practiceService.js`, `ScorePredictionPanel.jsx`, `LearningAnalyticsView.jsx`, `App.jsx`, `PlarNodeStudioPanel.jsx`): kết nối Toa bù điểm Knapsack sang `POST /api/practice/predictions/prescriptions/start-stage`, điều hướng thẳng sang chặng `P-L-A-R`, hiển thị nhãn `Chặng bổ sung từ Toa bù điểm` (đã bỏ icon tia sét) và phát `veval:flow6-updated` sau khi hoàn thành pha `Reflect`.
  - Kiểm thử: `npm run build` (`vite build`) thành công trong **2.79s** (`0` lỗi).
- **Tài liệu Demo (`docs/Demo`)**:
  - Tạo tài liệu [Ky Thuat Xep Lop Quan Ly Co So.md](./docs/Demo/Ky%20Thuat%20Xep%20Lop%20Quan%20Ly%20Co%20So.md) giải thích cơ sở lý thuyết, công thức toán học và quy trình 5 bước xếp lớp tự động cấp cơ sở.

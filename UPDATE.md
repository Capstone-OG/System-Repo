# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [01/12/2026] - Đồng Bộ Dữ Liệu Thật Giữa Tổng Quan & Kết Quả Thi Thật & Hoàn Thiện UI Đăng Nhập Trắng – Xanh

- **V-Eval-Practice_Service**:
  - Cập nhật [GetStudentDashboardQueryHandler.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/Analytics/Queries/GetStudentDashboard/GetStudentDashboardQueryHandler.cs) đồng bộ với `OutcomeTrackingService` và Core Flow 6: ưu tiên `TargetScore` từ Identity Profile trước `LearningRoadmap`, ưu tiên `ScorePredictions` mới hơn bài nộp (`PredictedScore`, `PredictedScoreMin..Max`) và bài `COMPLETED` có điểm thật (`ScaleSubmissionScore > 0`), bỏ giá trị giả hardcode `600`.
  - Mở rộng [GetStudentDashboardQueryHandlerTests.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Tests/Features/Analytics/GetStudentDashboardQueryHandlerTests.cs); `dotnet test V-Eval-Practice_Service.sln --no-restore` đạt **53/53 Passed** (`0` lỗi, `0` bỏ qua).
- **V-Eval-Web_Client**:
  - Cập nhật [studentScore.js](./All%20Services/V-Eval-Web_Client/src/utils/studentScore.js), [practiceService.js](./All%20Services/V-Eval-Web_Client/src/services/practiceService.js), [App.jsx](./All%20Services/V-Eval-Web_Client/src/App.jsx), [HeroBanner.jsx](./All%20Services/V-Eval-Web_Client/src/components/dashboard/HeroBanner.jsx) và [StudentSummaryCards.jsx](./All%20Services/V-Eval-Web_Client/src/components/dashboard/StudentSummaryCards.jsx) lấy đồng bộ dữ liệu thật từ `getMyForecast`, `getMyOutcome`, `getDiagnosticHistory` (loại bỏ hardcode `320` / `'275 - 365'` và không tự suy khoảng SEM giả ở client); `node --test tests/*.test.js` đạt **130/130 Passed**; `npm run build` hoàn tất trong **1.61s** (`0` lỗi).
  - Hoàn thiện UI Đăng nhập / Đăng ký Trắng – Xanh dùng [picture_login.png](./img/picture_login.png).

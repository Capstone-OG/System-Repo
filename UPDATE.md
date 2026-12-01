# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [01/12/2026] - Đồng Bộ Trạng Thái Lộ Trình & Dữ Liệu Thật Tổng Quan Học Sinh + UI Đăng Nhập Trắng – Xanh

- **V-Eval-Practice_Service**:
  - Cập nhật [GetStudentDashboardQueryHandler.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/Analytics/Queries/GetStudentDashboard/GetStudentDashboardQueryHandler.cs) ưu tiên `TargetScore` từ Identity Profile, `ScorePredictions` mới nhất và bài `COMPLETED` có điểm thật, bỏ giá trị giả hardcode `600`; `dotnet test V-Eval-Practice_Service.sln --no-restore` đạt **53/53 Passed** (`0` lỗi).
- **V-Eval-Web_Client**:
  - Cập nhật [useStudentActivation.js](./All%20Services/V-Eval-Web_Client/src/hooks/useStudentActivation.js), [DiagnosticOnboardingCard.jsx](./All%20Services/V-Eval-Web_Client/src/components/dashboard/DiagnosticOnboardingCard.jsx), [ConnectedRoadmapPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/roadmap/ConnectedRoadmapPage.jsx), [HeroBanner.jsx](./All%20Services/V-Eval-Web_Client/src/components/dashboard/HeroBanner.jsx) và [App.jsx](./All%20Services/V-Eval-Web_Client/src/App.jsx) đồng bộ trạng thái mở full lộ trình từ dữ liệu thật (`getMyRoadmap` + `getStudentTuitionStatus`), bỏ nhãn giả *"Cần kích hoạt"* / *"Chặng 1 (0/15)"* và sửa nút *"Học ngay Chặng #1"* khi đã qua chặng 1.
  - Tạo [examCountdown.js](./All%20Services/V-Eval-Web_Client/src/utils/examCountdown.js) & [studentScore.js](./All%20Services/V-Eval-Web_Client/src/utils/studentScore.js) đồng bộ điểm, mục tiêu và ngày thi thật; `node --test tests/*.test.js` đạt **133/133 Passed**; `npm run build` hoàn tất trong **1.84s** (`0` lỗi).
  - Hoàn thiện UI Đăng nhập / Đăng ký Trắng – Xanh dùng [picture_login.png](./img/picture_login.png).

# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [29/11/2026] - Sửa Triệt Để Lỗi Phân Loại Miền `GENERAL`, Đồng Bộ Tiêu Đề Nhóm Vi Mô Cũ & Hiển Thị Heatmap Trung Thực Cho Mọi Tài Khoản

- **V-Eval-Content_Service**: Loại bỏ fallback cứng `return "DOM_MATH"` trong `SubjectTaxonomyHelper.cs`, `ContentGrpcService.cs` và `GetDiagnosticTestQuery.cs`; suy luận miền động từ tên môn/chương/kỹ năng (ngăn kỹ năng `Ngữ văn · Cấu trúc câu` thuộc `GENERAL` bị gán nhầm `DOM_MATH`). `dotnet test --no-restore` đạt **22/22 Passed**.
- **V-Eval-Practice_Service**: Cập nhật `MicroGroupDomainHelper.cs` (bỏ từ khóa con `"hóa"` gây nhận nhầm `"tối ưu hóa"`, ưu tiên `SubjectName`, tự dựng lại `GroupName`/`FocusArea` cho nhóm lưu cũ bị lệch môn) và cập nhật `ClassHeatmapAggregatorService.cs` + `GetClassHeatmapQueryHandler.cs` + `ClassHeatmapRepository.cs` (bỏ nhồi điểm giả `0.10`, bổ sung `LearningProfiles`, lọc miền theo `SkillsTree`, tách key cache `heatmap:v2:`). `dotnet test --no-restore` đạt **35/35 Passed**.
- **V-Eval-Web_Client**: Cập nhật `TeacherDashboardView.jsx` (hiển thị `—` cho ô chưa có dữ liệu thay vì `0%`, fallback nhận diện miền từ `specialty`/tên lớp cho mọi tài khoản GV) và `ClassMicroGroupsModal.jsx` (cảnh báo khi sĩ số nhóm lưu cũ lệch sĩ số lớp). `node --test tests/*.test.js` đạt **115/115 Passed**; `npm run build` đạt **0 lỗi (4.03s)**.

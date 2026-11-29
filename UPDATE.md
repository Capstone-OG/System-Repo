# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [29/11/2026] - Sửa Toàn Màn Hình Phòng Thi Thử V-ACT (Student) & Đồng Bộ Phân Loại Miền, Heatmap, Nhóm Vi Mô

- **V-Eval-Web_Client**:
  - Sửa lỗi vào phòng thi thử V-ACT chưa toàn màn hình ở [MockAssessmentPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/MockAssessmentPage.jsx) và [mockExam.js](./All%20Services/V-Eval-Web_Client/src/utils/mockExam.js): render phòng thi qua `createPortal(..., document.body)` (`z-[200]`, khóa scroll nền), xử lý xin quyền Camera trước khi bật `requestFullscreen()` nếu trình duyệt sắp bật popup `prompt`, đồng bộ liên tục `fullscreenchange` và thêm cổng 1 chạm không tính vi phạm khi trình duyệt thoát fullscreen lúc tải đề.
  - Cập nhật `TeacherDashboardView.jsx` (`—` cho ô chưa dữ liệu, suy luận miền từ `specialty`/tên lớp) và `ClassMicroGroupsModal.jsx` (cảnh báo lệch sĩ số nhóm lưu cũ).
  - Kiểm thử mới nhất: `node --test tests/*.test.js` đạt **123/123 Passed**; `npm run build` hoàn tất trong **1.63s** (`0` lỗi).
- **V-Eval-Content_Service**: Loại bỏ fallback cứng `DOM_MATH` trong `SubjectTaxonomyHelper.cs`, `ContentGrpcService.cs` và `GetDiagnosticTestQuery.cs`. `dotnet test --no-restore` đạt **22/22 Passed**.
- **V-Eval-Practice_Service**: Cập nhật `MicroGroupDomainHelper.cs`, `ClassHeatmapAggregatorService.cs`, `GetClassHeatmapQueryHandler.cs`, `ClassHeatmapRepository.cs` (merged Outcome Tracking PR). `dotnet test --no-restore` đạt **46/46 Passed**.

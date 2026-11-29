# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [29/11/2026] - Sửa Toàn Màn Hình & Khóa Layout Không Scroll Phòng Thi V-ACT (Student) + Heatmap & Taxonomy Fixes

- **V-Eval-Web_Client**:
  - Sửa lỗi vào phòng thi thử V-ACT không giữ toàn màn hình và bỏ thanh cuộn thừa ở [MockAssessmentPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/MockAssessmentPage.jsx), [ExamRoom.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/ExamRoom.jsx), [DiagnosticAssessmentPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/DiagnosticAssessmentPage.jsx) và [mockExam.js](./All%20Services/V-Eval-Web_Client/src/utils/mockExam.js): render qua `createPortal(..., document.body)` (`z-[200]`, `lg:overflow-hidden`), thay `calc(100vh-61px)` bằng `flex-1 min-h-0`, gắn khung Camera giám sát vào `sidebarFooter` cột phải để không che chú thích, và xử lý quyền Camera trước `requestFullscreen()` khi cần bật `prompt`.
  - Cập nhật `TeacherDashboardView.jsx` (`—` cho ô chưa dữ liệu, suy luận miền từ `specialty`/tên lớp) và `ClassMicroGroupsModal.jsx` (cảnh báo lệch sĩ số nhóm lưu cũ).
  - Kiểm thử mới nhất: `node --test tests/*.test.js` đạt **123/123 Passed**; `npm run build` hoàn tất trong **1.57s** (`0` lỗi).
- **V-Eval-Content_Service**: Loại bỏ fallback cứng `DOM_MATH` trong `SubjectTaxonomyHelper.cs`, `ContentGrpcService.cs` và `GetDiagnosticTestQuery.cs`. `dotnet test --no-restore` đạt **22/22 Passed**.
- **V-Eval-Practice_Service**: Cập nhật `MicroGroupDomainHelper.cs`, `ClassHeatmapAggregatorService.cs`, `GetClassHeatmapQueryHandler.cs`, `ClassHeatmapRepository.cs` (merged Outcome Tracking PR). `dotnet test --no-restore` đạt **46/46 Passed**.

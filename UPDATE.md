# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [29/11/2026] - Mở Ngay UI Sau Vi Phạm Lần 3, Sửa Toàn Màn Hình & Khóa Scroll Phòng Thi V-ACT + Heatmap/Taxonomy Fixes

- **V-Eval-Web_Client**:
  - Cập nhật [MockAssessmentPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/MockAssessmentPage.jsx) & [mockExam.js](./All%20Services/V-Eval-Web_Client/src/utils/mockExam.js): khi vi phạm đủ 3/3 lần (`tabSwitchCount >= 3`), thoát fullscreen/camera ngay và hiển thị tức thì UI đã khóa & thu bài qua `buildLockedViolationResult` (nút `"Hoàn tất & Quay lại"` bấm được ngay), đồng thời chạy ngầm `mockExamService.submit` để cập nhật điểm/đáp án thật (hoặc `"Thử gửi lại"` nếu lỗi mạng).
  - Kết hợp render `createPortal(..., document.body)`, xử lý quyền Camera trước `requestFullscreen()`, khóa viewport `flex-1 min-h-0` + `lg:overflow-hidden` trong [ExamRoom.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/ExamRoom.jsx) & [DiagnosticAssessmentPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/DiagnosticAssessmentPage.jsx), và gắn Camera vào `sidebarFooter`.
  - Kiểm thử mới nhất: `node --test tests/*.test.js` đạt **124/124 Passed**; `npm run build` hoàn tất trong **1.61s** (`0` lỗi).
- **V-Eval-Content_Service**: Loại bỏ fallback cứng `DOM_MATH` trong `SubjectTaxonomyHelper.cs`, `ContentGrpcService.cs` và `GetDiagnosticTestQuery.cs`. `dotnet test --no-restore` đạt **22/22 Passed**.
- **V-Eval-Practice_Service**: Cập nhật `MicroGroupDomainHelper.cs`, `ClassHeatmapAggregatorService.cs`, `GetClassHeatmapQueryHandler.cs`, `ClassHeatmapRepository.cs` (merged Outcome Tracking PR). `dotnet test --no-restore` đạt **46/46 Passed**.

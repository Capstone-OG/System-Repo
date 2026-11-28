# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [28/11/2026] - Sửa Lỗi Tự Động Xếp Nhóm Vi Mô Đúng Môn/Miền & Quyền Phụ Trách Của Giáo Viên

- **V-Eval-Practice_Service**: Tạo `MicroGroupDomainHelper.cs`, cập nhật `ClassMicroClusterer.cs`, `AutoPartitionMicroGroupsCommandHandler.cs`, `GetClassMicroGroupsQueryHandler.cs`, `GetClassHeatmapQueryHandler.cs` và `ClassesController.cs` để xác định `effectiveDomainCode` từ `Class.DomainCode` và `Teacher.Specialty`, lọc chặt `LearningProfiles` + vector K-Means + `Mastery` đúng môn lớp phụ trách, hỗ trợ `FocusSkillId`/`TargetStudentIds` và kiểm tra quyền `TeacherId`. Thêm `MicroGroupDomainScopingTests.cs`; `dotnet test` đạt **31/31 Passed**; `dotnet build` đạt **0 lỗi, 0 cảnh báo**.
- **V-Eval-Web_Client**: Đồng bộ `domainFilter` theo `focusDomain` lớp đang chọn trong `TeacherDashboardView.jsx`, truyền `domainCode` và tên giảng viên thật sang `ClassMicroGroupsModal.jsx` + `practiceService.autoPartitionMicroGroups`, lọc chuyên đề yếu theo `skillDomainMap`. `node --test tests/*.test.js` đạt **115/115**; `npm run build` đạt 0 lỗi (`3.67s`).

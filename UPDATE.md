# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [29/11/2026] - Sửa Đề Thi Thử V-ACT 120 Câu Bị Fallback 10 Câu + Toàn Màn Hình Không Scroll & Mở Ngay UI Sau Vi Phạm Lần 3

- **V-Eval-Content_Service**:
  - Sửa `GetMilestoneQuiz` trong [ContentGrpcService.cs](./All%20Services/V-Eval-Content_Service/V-Eval-Content_Service.API/Services/ContentGrpcService.cs) qua [MilestoneQuizHelper.cs](./All%20Services/V-Eval-Content_Service/V-Eval-Content_Service.Application/Common/Helpers/MilestoneQuizHelper.cs): dùng `ParseNonEmptyGuid` để `Guid.Empty` đi đúng nhánh tải đề thi theo `ExamId` (thay vì rơi nhầm vào nhánh `SkillId` rồi trả về 0 câu), giữ đúng thứ tự `QuestionOrder` (`1..120`) và trả đúng `exam.DurationMinutes` (`150` phút).
  - Kiểm thử mới nhất: `dotnet test --no-restore` đạt **33/33 Passed**; `V-Eval-Content_Service.API` build **0 lỗi**.
- **V-Eval-Practice_Service**:
  - Cập nhật [StartMockExamCommandHandler.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/MockExams/Commands/StartMockExam/StartMockExamCommandHandler.cs) & [StartMockExamDtos.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/MockExams/DTOs/StartMockExamDtos.cs): gọi `GetMilestoneQuizReadOnlyAsync`, truyền `PassageTitle`/`PassageContent`, bỏ fallback 10 câu giả (`GenerateFallbackMockQuestions`) và tự đồng bộ phiên cũ lưu nhầm 10 câu sang `questions.Count` thật.
  - Kiểm thử mới nhất: `dotnet test --no-restore` đạt **49/49 Passed**; `V-Eval-Practice_Service.API` build **0 cảnh báo, 0 lỗi**.
- **V-Eval-Web_Client**:
  - Sửa toàn màn hình phòng thi thử V-ACT (`createPortal`, quyền Camera trước `requestFullscreen`, layout `flex-1 min-h-0` không scroll, gắn Camera vào `sidebarFooter`) và hiện ngay UI khóa bài ở lần vi phạm 3/3 (`buildLockedViolationResult`) với `submit` chạy ngầm.
  - Kiểm thử mới nhất: `node --test tests/*.test.js` đạt **124/124 Passed**; `npm run build` hoàn tất trong **1.62s** (`0` lỗi).

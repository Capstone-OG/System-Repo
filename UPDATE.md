# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [29/11/2026] - Tinh Gọn Trang Học Phí & Biên Lai Điện Tử, Thiết Kế Lại UI Lịch Sử Thi Thử V-ACT, Sửa Đề 120 Câu & Toàn Màn Hình Zero-Scroll

- **V-Eval-Web_Client**:
  - Tinh gọn giao diện [TuitionPaymentView.jsx](./All%20Services/V-Eval-Web_Client/src/components/payment/TuitionPaymentView.jsx): loại bỏ tên cổng `PayOS`, mã nội bộ và thuật ngữ chuyên ngành; cân đối thẻ đợt học đang kích hoạt, bung full-width thanh lịch 2 đợt & lưới 2 thẻ học phí; thiết kế lại modal biên lai dạng tờ giấy nền ngà (`#FFFDF9`) có đường cắt nét đứt khoét nửa vòng cung trong suốt hai bên.
  - Thiết kế lại UI *Lịch sử làm bài ➔ Thi thử* với [MockExamHistoryTab.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/MockExamHistoryTab.jsx), [StudentHistoryPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/StudentHistoryPage.jsx), [AttemptAnswerReviewList.jsx](./All%20Services/V-Eval-Web_Client/src/components/common/AttemptAnswerReviewList.jsx) và [mockExam.js](./All%20Services/V-Eval-Web_Client/src/utils/mockExam.js): đồng bộ local + Backend (`mergeMockHistoryRecords`), thêm KPI & Hero Summary Banner, khử trùng lặp đáp án (`dedupeReviewQuestions`), sửa tràn ngang cụm câu hỏi và hiển thị `passageContent`.
  - Hoàn thiện phòng thi thử V-ACT toàn màn hình không scroll và mở ngay UI khi thoát lần 3 (`MockAssessmentPage.jsx`, `ExamRoom.jsx`).
  - Kiểm thử mới nhất: `node --test tests/*.test.js` đạt **127/127 Passed**; `npm run build` hoàn tất `0` lỗi.
- **V-Eval-Practice_Service**:
  - Nạp đủ đề thi thử 120 câu qua `GetMilestoneQuizReadOnlyAsync`, bỏ fallback 10 câu giả, tự chữa lành phiên cũ, thêm `DeduplicateAnswers` trong [GetMockExamDetailQueryHandler.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/MockExams/Queries/GetMockExamDetail/GetMockExamDetailQueryHandler.cs) và trả `PassageTitle`/`PassageContent`.
  - Kiểm thử mới nhất: `dotnet test --no-restore` đạt **50/50 Passed**; `V-Eval-Practice_Service.API` build **0 lỗi, 0 cảnh báo**.
- **V-Eval-Content_Service**:
  - Sửa `GetMilestoneQuiz` tránh bẫy `Guid.Empty`, giữ đúng thứ tự `QuestionOrder` (`1..120`) và thời lượng thật `exam.DurationMinutes`. `dotnet test --no-restore` đạt **33/33 Passed**; build **0 lỗi**.

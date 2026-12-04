# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [05/12/2026] - Đồng Bộ `PassageImageUrl` Thi Thử, Thiết Kế Lại Luyện Tập Quiz, Bộ Lọc Kho Đề & Sửa Lỗi Ảnh Studio

- **V-Eval-Practice_Service**:
  - Bổ sung ánh xạ `PassageImageUrl` trong `MockExamQuestionDto` và `StartMockExamCommandHandler` để ảnh cắt của ngữ liệu đọc hiểu hiển thị đầy đủ trong phòng thi thử 120 câu.
- **V-Eval-Web_Client**:
  - Thiết kế lại toàn bộ trang `Luyện tập Quiz` full-width với 2 chế độ `Tạo đề ngẫu nhiên` và `Kho đề có sẵn` (cột lọc trái theo loại đề/môn/số câu, làm đề theo giao diện `ExamRoomBody` không lock màn hình/không proctoring).
  - Bổ sung bộ lọc tag (`Full Mock ĐGNL`, `Tổng hợp ĐGNL`, `Đầu vào`, `Luyện theo môn`, `Luyện chuyên đề`, `Quiz`) và lọc số lượng câu trong Kho Đề Thi (`ExamDatabaseModal.jsx`).
  - Sửa lỗi mất ảnh cắt khi mở Studio sửa câu (`ExamStudioView.jsx`), lỗi chuỗi base64 trong Bản xem thử (`MathText.jsx`) và lỗi `Ctrl+V` dán ra 2 ảnh (`WordStyleFormulaCanvas.jsx`, `useExamWorkspaceController.js`).
  - Kiểm thử: `npm run build` đạt `0` lỗi (`1.68s`).

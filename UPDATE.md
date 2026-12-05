# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [05/12/2026] - Sổ Tay Lỗi Sai Hiển Thị Đáp Án Đã Chọn/Bỏ Trống & Hoàn Thiện 100% Đáp Án, Lời Giải, Kiến Thức Nền (`6,392` Câu / `1,018` Kỹ Năng)

- **V-Eval-Practice_Service**:
  - Bổ sung `GetLatestWrongOptionsByQuestionIdsAsync` trên `MistakeNotebookRepository` (ghép `SubmissionAnswers` + `ExamSubmissions`) và trường `WrongOption` trên `MistakeNotebookItemDto` để trả về chính xác phương án học sinh đã chọn sai hoặc `null` nếu bỏ trống.
- **V-Eval-Web_Client**:
  - Cập nhật `MistakeNotebookSM2View.jsx` hiển thị rõ `Bạn đã chọn: X` (highlight đỏ) hoặc `Bạn chưa chọn đáp án (bỏ trống)` (nhãn vàng), kèm fallback nút `Hỏi Gia sư AI giải thích →` khi chưa có lời giải; `npm run build` sạch (`3.19s`, `0` lỗi).
- **Cơ Sở Dữ Liệu Nội Dung (`v_eval_content."Questions"`, `"Skills"`, `"Materials"`)**:
  - Kiểm toán toàn bộ **6,392 câu hỏi**: bổ sung lời giải chi tiết tiếng Việt chuẩn V-ACT cho **271 câu thiếu lời giải**, khôi phục nguyên vẹn 1 câu bị cắt ngang OCR trong Bộ Đề V-ACT 2019 (`21cbefea-be72-48d3-b873-5c319b0ca56c`), và sửa đáp án câu Lịch sử Hiệp ước 1862 (`49d64cf0-33f7-4a3a-b216-c7f62ecc61bf`, `A -> B`).
  - Chuẩn hóa lại `domain_id` cho **182 kỹ năng** bị gán nhầm sang Toán học (`Giải quyết vấn đề Lịch sử/Địa lý` → `Khoa học xã hội`, `Vật lý/Sinh học` → `Khoa học tự nhiên`, `Ngữ văn/Tiếng Việt/English` → `Sử dụng Ngôn ngữ`).
  - Sinh và nạp tài liệu **Kiến thức nền & Phương pháp giải chuẩn V-ACT** vào `v_eval_content."Materials"` cho toàn bộ **138 kỹ năng** còn thiếu (`0` kỹ năng có câu hỏi bị trống kiến thức nền — đạt **100%**).

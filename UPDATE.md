# UPDATE LOG - V-EVAL SYSTEM REPO

## [04/12/2026] Tối ưu tốc độ Server Cache (`V-Eval-Ai_Engine`) & Frontend (`V-Eval-Web_Client`) + Studio Giáo viên
- **Backend (`V-Eval-Ai_Engine`)**: Bổ sung `IMemoryCache` 15 phút cho `GET /api/ai-engine/textbooks/sources` và `GET /api/ai-engine/textbooks/chunks/{sourceId}` (tự động invalidate khi nạp/xóa SGK).
- **Frontend (`V-Eval-Web_Client`)**:
  - Gỡ bỏ hoàn toàn fallback preset/mock khi đang tải (chỉ hiển thị dữ liệu thật từ DB hoặc cache dữ liệu thật).
  - Tối ưu Khung chương trình (cache 5 phút + tự mở Chương 1 → Bài 1 & chọn sẵn dạng bài đầu cho Giáo viên), Kiến thức nền, Sổ tay lỗi sai (progressive first-load 25 mục) và Nộp thi thử 120 câu chạy nền thoát phòng thi ngay.
  - Hoàn thiện Studio Giáo viên: giãn dài trang tự nhiên, bỏ banner vàng thừa, thêm Tab `4. Lý do đề xuất` tự giãn chiều cao không placeholder và nháy `*` khi chưa điền.

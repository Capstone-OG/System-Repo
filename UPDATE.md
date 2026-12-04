# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [05/12/2026] - Cập Nhật Web Client: Hoàn Thiện Phòng Thi Thử V-ACT, Báo Lỗi Không Gián Đoạn & Theo Dõi Câu Làm Nhanh `< 5s` Đa Vai Trò

- **V-Eval-Web_Client**:
  - Sửa hiển thị biểu đồ cột/tròn (chống nhấp nháy `%`, tách chú thích không đè chữ), hình ảnh, bảng Markdown, công thức `\left[`/`\right]`, lọc chân trang PDF `HẾT ----...` và chặn đồ thị bậc 3 giả trên ngữ liệu Hóa/Lý/Sinh trong phòng thi thử 120 câu.
  - Bổ sung nút `Báo lỗi` (`reportOnly`) trong phòng thi thử gửi về `POST /api/content/questions/{id}/flag` không làm gián đoạn bài thi và bật lại cờ bảo vệ phòng thi (`ENABLE_MOCK_EXAM_PROCTORING = true`).
  - Triển khai theo dõi & lọc câu làm nhanh `< 5s` tối giản (icon đồng hồ vàng + tooltip mô tả) cho **Học sinh**, **Phụ huynh**, **Giảng viên**, **Quản lý cơ sở (Manager)** và **Giám đốc học thuật (Director)**.
  - Kiểm thử: `16/16` unit tests (`mockExam.test.js`) đạt và `npm run build` thành công (`1.81s`, `0` lỗi).

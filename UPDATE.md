# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [01/12/2026] - Thiết Kế Lại Trang Đăng Nhập / Đăng Ký Tone Trắng – Xanh Tối Giản Theo `img/picture_login.png`

- **V-Eval-Web_Client**:
  - Tách và đồng bộ màu Trắng – Xanh từ [picture_login.png](./img/picture_login.png) sang [login_exam_illustration.png](./All%20Services/V-Eval-Web_Client/src/assets/login_exam_illustration.png); thiết kế lại [WebLoginPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/auth/WebLoginPage.jsx), [LoginForm.jsx](./All%20Services/V-Eval-Web_Client/src/components/auth/LoginForm.jsx) & [RegisterForm.jsx](./All%20Services/V-Eval-Web_Client/src/components/auth/RegisterForm.jsx) theo bố cục Phương án 1 với tiêu đề *"TRUNG TÂM LUYỆN THI / ĐÁNH GIÁ NĂNG LỰC"*, tối ưu form Đăng ký 2 cột, ghim cố định chân *"Đã có tài khoản? Đăng nhập"* và bỏ banner lỗi trùng khi validate client để không bị trôi/cắt mất chân card khi hiển thị lỗi.
  - Kiểm thử mới nhất: `node --test tests/*.test.js` đạt **127/127 Passed** (`0` lỗi, `0` bỏ qua); `npm run build` hoàn tất trong **1.58s** (`0` lỗi).

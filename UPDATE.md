# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [01/12/2026] - Thiết Kế Lại Trang Đăng Nhập Tone Trắng – Xanh Tối Giản Theo `img/picture_login.png`

- **V-Eval-Web_Client**:
  - Tách và đồng bộ màu Trắng – Xanh từ [picture_login.png](./img/picture_login.png) sang [login_exam_illustration.png](./All%20Services/V-Eval-Web_Client/src/assets/login_exam_illustration.png); thiết kế lại [WebLoginPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/auth/WebLoginPage.jsx) & [LoginForm.jsx](./All%20Services/V-Eval-Web_Client/src/components/auth/LoginForm.jsx) theo bố cục Phương án 1 (khung nét cọ xanh + thẻ đăng nhập trắng nổi có viền và đổ bóng rõ) và loại bỏ toàn bộ khối nội dung không liên quan đến đăng nhập.
  - Kiểm thử mới nhất: `node --test tests/*.test.js` đạt **127/127 Passed** (`0` lỗi, `0` bỏ qua); `npm run build` hoàn tất trong **1.69s** (`0` lỗi).

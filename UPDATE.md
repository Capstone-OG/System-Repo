# CẬP NHẬT TIẾN ĐỘ HỆ THỐNG - V-EVAL CAPSTONE SYSTEM REPO

## [02/12/2026] - Tinh Gọn Sidebar Trái & Nâng Cấp Viền / Tách Khối Trang Thời Khóa Biểu Học Viên

- **V-Eval-Web_Client**:
  - Cập nhật [Sidebar.jsx](./All%20Services/V-Eval-Web_Client/src/components/layout/Sidebar.jsx) gỡ mục `"Gia sư AI"` ở menu bên trái của học viên (đã có tại bookmark mép phải `StudentBookmarkDrawer.jsx`).
  - Cập nhật [WeeklyScheduleCalendar.jsx](./All%20Services/V-Eval-Web_Client/src/components/dashboard/WeeklyScheduleCalendar.jsx), [weeklySchedule.js](./All%20Services/V-Eval-Web_Client/src/utils/weeklySchedule.js) và [App.jsx](./All%20Services/V-Eval-Web_Client/src/App.jsx): xóa tiêu đề `"Thời khóa biểu & Lớp học Offline"` dư lặp với header, nâng tương phản lưới `border-slate-200`, tách nền header/cột `Ca`/hôm nay, đóng khung thẻ KPI & bộ lọc, và thêm viền 4 cạnh theo trạng thái + `shadow-xs` cho `SessionTile`; `node --test tests/*.test.js` đạt **133/133 Passed** (`0` lỗi); `npm run build` hoàn tất trong **3.31s** (`0` lỗi).

# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [10/12/2026] - Đồng Bộ Phần Trăm Tab `Phân tích năng lực` Khớp Với `Tổng quan` Trên `V-Eval-Web_Client`
- **Vấn đề trước đó**: Khi xem chi tiết bài thi chẩn đoán, tab `Tổng quan` hiển thị `0%` / `100%` theo câu đúng và tổng Phần 1 là `75%` (`18/24` câu), còn tab `Phân tích năng lực` hiển thị `5%` / `98%` (giá trị `pL0` bị kẹp `[0.05, 0.98]`) và trung bình cộng đều `74%`.
- **Cập nhật UI-only trên `V-Eval-Web_Client`** (giữ nguyên logic BKT `pL0` ở Backend):
  - Thêm `resolveProfileSkillMetrics` & `resolveProfileGroupAveragePct` tại [diagnosticDisplay.js](./All%20Services/V-Eval-Web_Client/src/utils/diagnosticDisplay.js) và áp dụng cho [DiagnosticSkillProfile.jsx](./All%20Services/V-Eval-Web_Client/src/components/diagnostic/DiagnosticSkillProfile.jsx).
  - Bổ sung unit test trong [diagnosticDisplay.test.js](./All%20Services/V-Eval-Web_Client/tests/diagnosticDisplay.test.js): `node --test` **241/241 pass**, `npx oxlint --quiet` **0 errors**, `vite build` **1.59s**.

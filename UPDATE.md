# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [09/12/2026] - Tab Đồ Thị DAG Tương Tác (Skill Tree + Node Inspector) Chia Theo 4 Khối Môn Trong Lộ Trình Cá Nhân Hóa

- **V-Eval-Web_Client ([RoadmapDagSkillTree.jsx](./All%20Services/V-Eval-Web_Client/src/components/roadmap/RoadmapDagSkillTree.jsx), [ConnectedRoadmapPage.jsx](./All%20Services/V-Eval-Web_Client/src/components/roadmap/ConnectedRoadmapPage.jsx))**:
  - Thêm tab **`Sơ đồ DAG`** ngay cạnh **`Tất cả`** trong Lộ trình cá nhân hóa, chia rõ theo 4 khối môn ĐGNL (**Toán & Tư duy Logic**, **Sử dụng Ngôn ngữ**, **Khoa học Tự nhiên**, **Khoa học Xã hội**).
  - Nâng cấp thành đồ thị DAG tương tác thực thụ: phân nhánh theo tầng Topological, cạnh cong Bezier có mũi tên định hướng, kéo thả (`drag-to-pan`), Zoom `50–140%`, `Fit-to-View`, và highlight chuỗi tiên quyết (ancestors/descendants) khi bấm/hover node.
  - Bổ sung bảng **Node Detail Inspector** bên phải: thanh đo độ thành thạo BKT (mốc `85%`), lý do đạt được / lý do đang khóa, chi tiết nội dung học + 4 bước P-L-A-R, danh sách node tiên quyết & node mở khóa kế tiếp (`npm run build` **1.75s**, `0` lỗi).

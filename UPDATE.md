# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [05/12/2026] - Sổ Tay Quyển Vở Kẻ Dòng & Chữ Viết Tay, Popup Ôn Tập 2 Cột, Modal Báo Lỗi Mới, Tối Ưu SM-2 & Chuẩn Hóa 100% Ngân Hàng Đề

- **V-Eval-Practice_Service**:
  - Tối ưu `GetDailyReviewQueryHandler.cs` khử N+1 gRPC tuần tự bằng gom nhóm `SkillId` duy nhất + gọi song song `SemaphoreSlim(6)` & `Task.WhenAll`, tránh trùng biến thể trong cùng phiên.
- **V-Eval-Web_Client**:
  - Thiết kế lại trang chi tiết Sổ tay lỗi sai (`MistakeNotebookSM2View.jsx`, `index.html`, `index.css`): giấy vàng nhạt kẻ dòng ngang, viền bìa xanh rêu mỏng `7px` (`#7B9268`), thẻ nội dung nền trắng đặc, chữ viết tay tiếng Việt `Patrick Hand` màu đen đậm cho ghi chú cá nhân, bổ sung hiển thị `Ngữ liệu / Bảng số liệu` (`ExamRichContent`) và nút `Báo lỗi`.
  - Nâng cấp Popup Ôn Tập SM-2 thành bố cục 2 cột cân đối (`max-w-4xl`), sửa truyền `reviewQuestionId`, thêm nút `Thu gọn` & cache `DAILY_REVIEW_CACHE`; thiết kế lại `FlagQuestionModal.jsx` sắc gọn (`rounded-xl`, lưới lý do 2 cột); `npm run build` sạch (`2.47s`, `0` lỗi).
- **Cơ Sở Dữ Liệu Nội Dung & Sổ Tay (`v_eval_content`, `v_eval_practice`)**:
  - Thẩm định 6,392 câu hỏi: sửa `117` đáp án bị lệch, làm sạch `298` lời giải nháp; hoàn thiện `100%` câu hỏi và `1,018/1,018` tài liệu kiến thức nền (`Materials`).
  - Rà soát & map lại đúng `skill_id` cho **`298` câu hỏi** bị sai môn/sai chủ đề hoặc nằm ở skill gom chung (cộng thêm `13` câu tiếng Việt nằm trong skill Tiếng Anh trước đó) và đồng bộ lại **`983` bản ghi** trong `v_eval_practice."MistakeNotebooks"`.

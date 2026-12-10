# Report #7 Comprehensive Audit — Chapter III: Software Requirement Specification (FA26SE090)

> **Scope Audited:** Chapter III (`1. Product Overview` through `5.3 Application Messages List`, Lines 590–1758 of `Report7_Final Project Report.md`) + Attached Diagrams (`Figure 02` Context Diagram, `Figure 03` Use Case Diagram) + Missing Diagrams (`Figure 04`–`Figure 11`).  
> **Safety Notice:** The master report `docs/Report7_Final Project Report.md` was **not** modified.

---

## Phần A — Bảng trạng thái toàn bộ mục con Chương III

| Mục con | Trạng thái | Tóm tắt ngắn vấn đề |
| :--- | :---: | :--- |
| **III.1 Product Overview (`Figure 02` Context Diagram)** | **Cần sửa (Nghiêm trọng)** | Ảnh `Figure 02` ghi trùng 2 hộp **`Academic Manager`** (mất hẳn `Academic Director`), **4 mũi tên output của `Student` bị vẽ ngược chiều** (chỉ vào hệ thống thay vì chỉ ra Student), và thiếu hệ thống ngoài **`PayOS Payment Gateway`**. |
| **III.2.1 Actor** | Cần sửa | Bảng có 6 vai trò + `Guest`, nhưng mô tả `Teacher` vẫn ghi `Campus instructor / Mentor`, `Student` thiếu tự thanh toán PayOS, `Academic Manager` & `Academic Director` thiếu luồng duyệt lộ trình 3 cấp. |
| **III.2.2 Use Case Diagram (`Figure 03`)** | **Cần sửa (Nghiêm trọng)** | Ảnh `Figure 03` thiếu Use Case **PayOS Tuition Payment**, bị trùng `"Take a V-ACT practice test"` & `"Take a practice test"`, có 2 UC xuất PDF/Excel không có trong code, ghi `"AI-generated answer"` (trái nguyên tắc Socratic), và thiếu luồng **Duyệt lộ trình 3 cấp** + **Điểm danh**. |
| **III.2.3 Use Case Description (`UC01`–`UC66`)** | Cần sửa | Dùng `Admin` thay vì `Administrator` (`UC55`–`UC63`); `UC31` chỉ cho `Parent` thanh toán (thiếu `Student`); thiếu UC **Điểm danh buổi học (`Attendance`)** của `Teacher` và **Duyệt lộ trình cấp cơ sở (`Campus Roadmap Approval`)** của `Academic Manager`; lỗi khoảng trắng đúp `mock  exam` ở `UC48`. |
| **III.3.1.1 Screen Flow (`3.1.1.1`–`3.1.1.6`)** | **Cần sửa (Nghiêm trọng)** | **Thiếu toàn bộ 7 ảnh sơ đồ (`Figure 04`–`Figure 10`)** — chỉ có dòng chữ tiêu đề trần, chưa chèn hình; tiêu đề còn dùng `Admin` và `Mentor & Teacher`; thiếu Mobile Screen Flow cho `Parent` (dù `2.1` và Chương I cam kết Parent dùng Companion Mobile App). |
| **III.3.1.2 Screen Description (`SCR-00`–`SCR-40`)** | **Cần sửa (Nghiêm trọng)** | Trộn lẫn `Mentor` / `Lead Mentor` / `Admin`; `SCR-05` ghi nạp học bạ lớp 11–12; `SCR-20` ghi mô phỏng `"What-If"` (code không có); `SCR-24` chỉ có Mentor duyệt `APPROVED` (lệch luồng 3 cấp); `SCR-25` ghi `<= 6 students` (code thật `3–5`); thiếu màn hình **Thời khóa biểu & Điểm danh**, **Đợt học & Khóa học**, và **Quản lý Cơ sở (Campuses)** của Admin; thừa dấu chấm `. .` ở `SCR-07`. |
| **III.3.1.3 Screen Authorization** | Cần sửa | Cột vai trò ghi `Admin` và `Mentor / Teacher`; tên `SCR-11` lệch với bảng `3.1.2`; thiếu quyền duyệt lộ trình của `Academic Manager` & `Academic Director`; thiếu màn hình `Manage Campuses`, `Attendance`. |
| **III.3.1.4 Non-screen Functions (`#1`–`#6`)** | Cần sửa | Mục `#4` ghi chia nhóm `<= 6 peers` (code thật `ClassMicroClusterer.cs` là **`3–5` học sinh**); mục `#3` ghi mốc `1–2 days` / `3 days` lệch với `3.4.4` (`1, 3, 5 days`). |
| **III.3.1.5 Conceptual ERD (`Figure 11`)** | **Cần sửa (Nghiêm trọng)** | **Thiếu ảnh sơ đồ `Figure 11`** (chỉ có dòng chữ trần), đồng thời làm trùng số `Figure 09, 10, 11` với Chương IV (dòng 1767, 1773, 1787). |
| **III.3.2.1 Login** | Cần sửa | Dòng Actors liệt kê tách rời cả `Mentor, Teacher` và `Admin` (thành 8 actors thay vì Guest + 6 roles chuẩn). |
| **III.3.2.2 Logout** | Đạt | Khớp nút `"Đăng xuất"` và cơ chế thu hồi refresh token. |
| **III.3.2.3 Forgot Password / Reset** | Cần sửa | Mới chỉ mô tả bước nhập `email` gửi OTP, thiếu bước xác thực OTP (`verify-reset-otp`) và đặt mật khẩu mới (`reset-password`) đã có trong `AuthController.cs`. |
| **III.3.2.4 Register Account** | Cần sửa | Thiếu trường chọn loại tài khoản (`role`: Học sinh / Phụ huynh) trên `RegisterForm.jsx`. |
| **III.3.2.5 Verify Account OTP** | Đạt | Khớp nút xác thực, mã OTP **6 chữ số**, hiệu lực **10 phút** (`RegisterUserCommand.cs:L130`). |
| **III.3.2.6 Manage Profile** | Cần sửa | Nút thật trên `AccountSettingsPage.jsx` là **`"Lưu Thay Đổi Hồ Sơ"`** (doc ghi `"Lưu thay đổi"`); giới hạn `studyHoursDay` trong code thật là **`0.5` đến `8.0` giờ/ngày** (doc ghi `0.5 to 12.0`). |
| **III.3.2.7 Change Password** | Đạt | Khớp validation mật khẩu hiện tại, mật khẩu mới `>= 8` ký tự (hoa, thường, số, ký tự đặc biệt). |
| **III.3.3.1 Target Setting & Survey** | Cần sửa | Giao diện thật tích hợp trong `AccountSettingsPage.jsx` (nút `"Lưu Thay Đổi Hồ Sơ"`, `schoolName`, `targetScore` `300–1200`, `examDate`, `studyHoursDay` `0.5–8h`); phần lưu mốc đối chiếu `Aspiration` và nhập điểm thi thật sau khóa học `RealExamResult` (schema `v_eval_outcome` để trung tâm đo hiệu quả đào tạo) cần bổ sung nốt API/UI tương ứng khớp Conceptual ERD. |
| **III.3.3.2 Take Diagnostic Test** | Cần sửa | Nút thật trên UI là **`"Đánh giá đầu vào"` → `"Bắt Đầu Làm Bài Kiểm Tra"`** (doc ghi `"Bắt đầu làm bài kiểm tra năng lực"`); bổ sung rõ thời gian **45 phút**. |
| **III.3.3.3 View Competency Profile** | Cần sửa | Actors ghi `Student, Mentor` (đổi `Mentor` → `Teacher`). |
| **III.3.3.4 Generate Personalized Roadmap** | Cần sửa | Trong code mới nhất (`SubmitDiagnosticCommandHandler.cs`), lộ trình tự sinh ở chế độ **Non-blocking `ACTIVE`** (`IsTeacherApproved = false`, học sinh đóng học phí xong học ngay không bị chặn), kết hợp Studio tinh chỉnh 3 cấp (`DRAFT_PENDING_TEACHER -> PENDING_MANAGER_APPROVAL -> PENDING_DIRECTOR_APPROVAL -> ACTIVE`). |
| **III.3.3.5 View Roadmap & Study Schedule** | Cần sửa | Menu thật trên `Sidebar.jsx` của Học sinh là **`"Lộ trình của tôi"`** (gồm 4 mục con: `Lộ trình cá nhân hóa`, `Luyện tập (P-L-A-R)`, `Kiến thức nền`, `Sổ tay lỗi sai (SM-2)`) và tách riêng menu **`"Thời khóa biểu & Điểm danh"`**. |
| **III.3.3.6 Learning Stage (P-L-A-R Cycle)** | Cần sửa | Khớp 4 bước và rào cản video `>= 80%`, nhưng nên ghi rõ nút kích hoạt thật **`"Học chặng này"`** và nút hoàn thành **`"Hoàn Thành Chặng & Mở Khóa Chặng Kế Tiếp"`**. |
| **III.3.3.7 Adaptive Quiz Session** | Cần sửa | Menu thật là **`"Luyện tập"`** (`Sidebar.jsx`), ngưỡng hoàn thành chặng trong P-L-A-R là độ làm chủ BKT `>= 0.85` (`85%`). |
| **III.3.3.8 Socratic AI Tutor** | Cần sửa | Nút thật trên UI là **`"Hỏi Gia sư AI"`** / menu **`"Gia sư AI"`**; bổ sung tính năng **`"Báo lỗi & Đổi câu"`** tự động khóa cờ `IsFlagged = true` ở DB để cách ly câu lỗi khỏi bộ chọn câu hỏi (`ContentGrpcService.cs`). |
| **III.3.3.9 Proctored Mock Exam** | Cần sửa | Menu/nút thật là **`"Kiểm tra & Thi thử"` → `"Thi thử V-ACT"` → `"Bắt Đầu Thi Thử (120 Câu)"`** (doc ghi `"Vào phòng thi thử"`). Khớp 120 câu / 150 phút và `> 3` lần rời tab. |
| **III.3.3.10 Mistake Notebook** | Cần sửa | Nằm tại menu bên trái **`"Lộ trình của tôi"` → `"Sổ tay lỗi sai (SM-2)"`** (kèm nút mở nhanh từ `"Lịch sử làm bài"` / `"Báo cáo học tập"`); đổi `Mentor` → `Teacher`; bổ sung ôn tập biến thể SM-2 động. |
| **III.3.3.11 Knapsack Remedial Prescription** | Cần sửa | Nằm trong mục **`"Báo cáo học tập"`** (không có nút tên `"Tạo toa thuốc ôn tập"` riêng lẻ với input `15–240 minutes` như doc mô tả). |
| **III.3.3.12 Score Forecast & What-If** | Cần sửa | Menu thật là **`"Báo cáo học tập"`**; đổi `Mentor` → `Teacher`; code thật hiển thị khoảng điểm dự báo từ API (`forecastRange.js`), không có màn hình kéo thả `"What-If"` riêng. *(Lưu ý: Chương III.3 đang thiếu hẳn mục **Student Tuition Checkout via PayOS** và **Student Offline Timetable View**).* |
| **III.3.4.1 Pair Student Account** | **Cần sửa (Nghiêm trọng)** | Nút thật là **`"+ Liên kết thêm con"` → `"Liên Kết Ngay"`**; thời hạn mã trong doc ghi **`15 minutes`**, nhưng code thật trong `UserRepository.cs:L259` là **`30 minutes`** (`PARENT_LINK_CODE`) và yêu cầu liên kết là **`24 hours`** (`L512`) — lệch số phút với cả Chương I & code! |
| **III.3.4.2 Tuition & Learning Package Payment** | Cần sửa | Nút thật trên `TuitionPaymentView.jsx` là **`"Nộp Học Phí Qua PayOS"`** (doc ghi `"Thanh toán trực tuyến"`), gắn `BR-07` sai (BR-07 là học bạ THPT, không liên quan học phí!). |
| **III.3.4.3 View Child Progress Dashboard** | Đạt | Khớp trang `"Tổng quan đồng hành"` & `"Tiến độ & Kết quả của con"` (Web & Mobile). |
| **III.3.4.4 Receive Inactivity & Early Warning Alerts** | Cần sửa | Trang thật là **`"Cảnh báo & Trao đổi Giáo viên"`**, có thêm xác nhận lịch **Họp 3 bên** cùng Giảng viên & Quản lý cơ sở. |
| **III.3.5.1 Mentor Cohort Dashboard** | Cần sửa | Đổi tiêu đề & Actor từ `Mentor` → **`Teacher`**, menu thật là **`"Lớp học & Tiến độ"`** (hỗ trợ chuyển đổi chế độ `Ma trận` / `Thẻ học sinh` và mở `TeacherStudentDrillDownModal`). |
| **III.3.5.2 Roadmap Kickoff & Approval** | **Cần sửa (Nghiêm trọng)** | Code mới nhất kết hợp **Non-Blocking Pedagogical Approval** (`Teacher` bấm `"Phê duyệt Lộ trình"` kèm `TeacherKickoffNote` đồng bộ sang Học sinh & Phụ huynh trong khi học sinh vẫn được học ngay) và **Studio tinh chỉnh cấu trúc 3 cấp** (`DRAFT_PENDING_TEACHER` → `"Gửi Quản Lý Cơ Sở Phê Duyệt"` `PENDING_MANAGER_APPROVAL` → `Academic Manager` / `Academic Director`). |
| **III.3.5.3 Micro-cohort Management** | Cần sửa | Nút thật của `Teacher` là **`"Xếp Nhóm Học Tập (3–5 Em)"` → `"Tự Động Xếp Nhóm Theo Chuyên Đề"`**; sĩ số nhóm trong code thật là **`3–5` học sinh** (doc ghi `<= 6`); không có `Academic Manager` ở chức năng chia nhóm bàn vi mô này. |
| **III.3.5.4 Mentoring Session Management** | Cần sửa | Lỗi dính chữ `:Schedule`; menu thật là **`"Thời khóa biểu & Điểm danh"`** với nút **`"Điểm danh"` → `"Lưu điểm danh"`** (4 trạng thái: `Có mặt`, `Đi muộn`, `Vắng mặt`, `Nghỉ có phép`). |
| **III.3.5.5 Exam Review & Cognitive Error Tagging** | Cần sửa | Tab thật là **`"Kiểm Tra Bài Thi Bất Thường"`** với 2 nút quyết định **`"Xác nhận Công nhận Bài thi"`** hoặc **`"Xác nhận Hủy Bài thi Vi phạm"`**; gắn nhầm `BR-07`. |
| **III.3.5.6 Intervention Task List** | Cần sửa | Tab thật trong `"Lớp học & Tiến độ"` là **`"Học Sinh Cần Hỗ Trợ"`** (xử lý Tier 1 `YELLOW` & Tier 2 `UNREALISTIC_GOAL` theo `EarlyWarningsMentorPanel.jsx`, còn Tier 3 `RED` chuyển cấp lên Academic Manager). |
| **III.3.6.1 Mentor Workload & Assignment** | Cần sửa | Đổi `Mentor` → **`Teacher`**; menu thật là **`"Lớp học, Lịch học & Phân công GV"`**, nút **`"Xác Nhận Phân Công"`**; trần 20 là **20 học sinh/lớp** (`MaxCapacity = 20`), không phải trần tổng học sinh của 1 giáo viên. *(Thiếu mô tả tạo **Đợt học (`+ Tạo Đợt Học`)** & **Khóa học (`+ Tạo Khóa Học`)** + xếp lịch phòng chống trùng `409 Conflict`).* |
| **III.3.6.2 Automated Class Placement Approval** | Cần sửa | Menu thật là **`"Xếp lớp Đầu vào & Phân cụm AI"`**, nút thật là **`"Chạy Mô Phỏng Ma Trận 12 Lớp (Preview)"`** & **`"Phê Duyệt & Xuất Bản 12 Lớp (Publish)"`** (Ma trận **4 Miền × 3 Cấp bậc**, trần 20 HS/lớp tự tách lớp). *(Thiếu mục **`3.6.x` Duyệt Lộ Trình Cơ Sở (`PENDING_MANAGER_APPROVAL -> ACTIVE` hoặc `Escalate`)** của Academic Manager).* |
| **III.3.6.3 View Campus Comparative Heatmap** | Đạt | Khớp `"Tổng quan & Đối sánh Cơ sở"` (Manager) và `"Tổng quan Các Cơ sở"` (Director). |
| **III.3.6.4 Tier-3 Escalation Case Management** | Cần sửa | Menu thật là **`"Cảnh báo Cấp 3 & Họp 3 bên"`**; đổi `mentor` → `teacher`. |
| **III.3.6.5 Academic Operations Dashboard** | Cần sửa | Đổi `mentor SLA` → `teacher SLA`. |
| **III.3.7.1 Pattern Taxonomy Management** | Cần sửa | Menu thật là **`"Quản lý Khung Chương trình"`** (4 tầng chuẩn `Domain -> Chapter -> Lesson -> Pattern`, kiểm tra chu trình Tarjan). |
| **III.3.7.2 Question Verification Queue** | Cần sửa | Menu thật của Director gồm **`"Sách giáo khoa (SGK)"`** (`1. Sách Giáo Khoa Chuẩn`, `2. Nạp Tài Liệu SGK`, `3. Studio Biên Soạn SGK`) và **`"Kho Đề Thi"`** (`1. Kho Đề`, `2. Phân Tích Đề`, `3. Studio Biên Soạn`). |
| **III.3.7.3 Knowledge Error Resolution** | Cần sửa | Menu thật là **`"Kiểm duyệt Gia sư AI"`** (toàn quyền duyệt đề xuất của Teacher và câu hỏi bị gắn cờ `IsFlagged`); bổ sung quyền phê duyệt lộ trình ngoại lệ **`"Phê duyệt Lộ trình HS"`** (`PENDING_DIRECTOR_APPROVAL -> ACTIVE`). |
| **III.3.7.4 Configure Psychometric Parameters** | Cần sửa | Hiện cấu hình hệ thống nằm ở trang **`"Cấu hình hệ thống"`** của `Administrator` (`Sidebar.jsx:L385`), không có tab riêng trên Sidebar của `Academic Director`. |
| **III.3.8.1`–`3.8.5 System Administration** | Cần sửa | Đổi Actor `Admin` → **`Administrator`**; đồng bộ tên menu thật trên `Sidebar.jsx` (`"Tổng quan hệ thống"`, `"Quản lý tài khoản"`, `"Vai trò & Phân quyền"`, `"Cơ sở đào tạo"`, `"Cấu hình hệ thống"`, `"Giám sát & Sao lưu"`); xóa bullet rỗng `*   ` ở dòng `1571`. |
| **III.3.9.1`–`3.9.3 Autonomous AI Subsystem** | Cần sửa | `3.9.1` ghi trạng thái `DRAFT` (code mới khởi tạo Non-blocking `ACTIVE` kèm `IsTeacherApproved = false` và `DRAFT_PENDING_TEACHER` khi tinh chỉnh cấu trúc); `3.9.3` dùng ký hiệu LaTeX `$...$` có `\max\limits_{}` dễ lỗi hiển thị Markdown. |
| **III.4.1 External Interfaces** | Cần sửa | Ghi `Mentors` (đổi sang `Teachers`); cổng thanh toán ghi chung `(e.g., PayOS, VNPay, or SePay)` và chỉ nhắc `parents` — nên ghi đích danh **PayOS VietQR** cho cả **Students and Parents** khớp Chương I–II. |
| **III.4.2 Quality Attributes (`4.2.1`–`4.2.4`)** | Cần sửa | Dùng `Mentors` / `Admin` thay vì `Teachers` / `Administrator`; `4.2.4` ghi `WSS (secure WebSockets)` trong khi hệ thống stream AI qua **HTTPS + SSE (Server-Sent Events)**, không dùng WebSocket. |
| **III.5.1 Business Rules (`BR-01`–`BR-25`)** | **Cần sửa (Nghiêm trọng)** | Lệch nhiều quy tắc so với code thật: **`BR-08`** vẫn ghi Mentor duyệt 1 cấp (thật là **3 cấp Teacher -> Manager -> Director**); **`BR-16`** ghi trần `15–20` HS/Mentor (thật là **20 HS/lớp**); **`BR-17`** ghi nhóm `<= 6` (thật là **`3–5` HS/nhóm**); thiếu Business Rule cho **PayOS IPN idempotency** và **chống trùng lịch phòng/GV (`409 Conflict`)**. |
| **III.5.2 Common Requirements (`5.2.1`–`5.2.3`)** | Cần sửa | `5.2.1` liệt kê **7 vai trò** (`Admin, Academic Director, Academic Manager, Mentor, Teacher, Student, Parent`); `5.2.3` giới hạn upload `25MB` (trong khi `Content_Service/Program.cs:L21` cấu hình tới `250 MB`). |
| **III.5.3 Application Messages List (`MSG01`–`MSG13`)** | Cần sửa | `MSG12` vẫn ghi từ **`Lead Mentor`** (cần đổi thành **`Giảng viên phụ trách`**); nên bổ sung 1–2 message thực tế cho **PayOS thành công** và **Trùng lịch phòng/giảng viên (`409`)**. |

---

## Phần B — Bảng chi tiết các lỗi cần sửa

| Vị trí / Mục & Số dòng | Nội dung trong Doc / Ảnh Diagram | Thực tế trong Code / Tiêu chí vi phạm | Bằng chứng file code | Mức độ | Gợi ý hướng sửa cụ thể |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **III.1 `Figure 02` Context Diagram** (L594–595 & Ảnh đính kèm #2) | 1) Hộp góc trên bên phải ghi **`Academic Manager`** (trùng với hộp giữa bên phải → mất `Academic Director`).<br>2) 4 mũi tên dưới hộp **`Student`** (`Personalized Study Roadmaps`, `Adaptive Lessons...`, `Mock Exam Results...`, `Socratic Explanations...`) đều chỉ mũi tên **VÀO** hệ thống.<br>3) Thiếu external entity **`PayOS Payment Gateway`**. | 1) Vi phạm 6 vai trò chuẩn.<br>2) Sai hướng luồng dữ liệu DFD mức 0 (4 luồng này là dữ liệu hệ thống trả RA cho Student).<br>3) Code có tích hợp PayOS Checkout + IPN Webhook thật. | `SystemRoles.cs:L5-10`, `PayOsService.cs`, `TuitionPaymentView.jsx` | **Nghiêm trọng** | Sửa lại ảnh `Figure 02`: (1) Đổi tên hộp trên-phải thành **`Academic Director`**; (2) Đảo ngược đầu mũi tên của 4 luồng trả kết quả trỏ **vào hộp `Student`**; (3) Thêm hộp **`PayOS Payment Gateway`** ở góc dưới nối 2 chiều (`VietQR Payment Links` / `Signed IPN Webhooks`), bổ sung luồng thanh toán ở `Student` & `Parent`. |
| **III.2.2 `Figure 03` Use Case Diagram** (L613–615 & Ảnh đính kèm #1) | 1) Không có UC thanh toán học phí PayOS.<br>2) Trùng 2 UC `"Take a V-ACT practice test"` và `"Take a practice test"`.<br>3) Có `"Export learning reports (PDF/Excel)"` & `"Export Progress Report for Parents (PDF)"`.<br>4) Ghi `"See detailed explanation & AI-generated answer"`.<br>5) Thiếu Duyệt lộ trình 3 cấp & Điểm danh buổi học. | 1) Thiếu tính năng cốt lõi đã làm.<br>2) Trùng lặp UC.<br>3) Code Học sinh/Phụ huynh không xuất PDF/Excel.<br>4) Vi phạm `BR-12` (AI Socratic không giải hộ/lộ đáp án).<br>5) Lệch code `RoadmapApprovalWorkflow.cs` và `SchedulesController.cs`. | `TuitionPaymentView.jsx`, `RoadmapApprovalWorkflow.cs`, `SchedulesController.cs:L150` | **Nghiêm trọng** | Vẽ cập nhật `Figure 03`: bỏ 2 UC Export PDF/Excel của Student/Parent; gộp UC thi trùng thành `"Take Diagnostic Test (30Q)"` & `"Take Proctored Mock Exam (120Q)"`; sửa `"AI-generated answer"` → `"Receive Socratic AI Hints"`; thêm `"Pay Course Tuition (PayOS)"` (Student, Parent), `"Record Session Attendance"` (Teacher), và 3 UC duyệt lộ trình (`Teacher` / `Academic Manager` / `Academic Director`). |
| **III.2.1, 2.3, 3.1–5.3** (Toàn Chương III) | Dùng lẫn lộn **`Mentor`**, **`Lead Mentor`**, **`Mentor & Teacher`**, **`Admin`** (thậm chí `3.2.1` L865 và `5.2.1` L1726 tách thành **7 vai trò**). | Hệ thống chỉ có đúng **6 vai trò** định danh trong JWT & DB: `Student`, `Parent`, `Teacher`, `Academic Manager`, `Academic Director`, `Administrator`. | `All Services/V-Eval-Identity_Service/.../SystemRoles.cs:L5-19`, `Sidebar.jsx` | **Nghiêm trọng** | Find & Replace toàn bộ Chương III: `Lead Mentor` / `Mentor & Teacher` / `Mentor / Teacher` / `Mentor` → **`Teacher`**; `Admin` (khi chỉ tên Actor/Role) → **`Administrator`**. |
| **III.3.1.1 & III.3.1.5** (L694–720, L855–857) vs **Chương IV** (L1767–1787) | `Figure 04` đến `Figure 11` **chưa có ảnh** (chỉ có dòng chữ trần). Đồng thời sang Chương IV lại đánh số lại từ **`Figure 09`, `Figure 10`, `Figure 11`** → **bị trùng số Figure 09–11**! | Vi phạm tính đầy đủ và đánh số hình chuẩn FPTU Report #7. | `Report7_Final Project Report.md:L696-720, L857, L1767-1787` | **Nghiêm trọng** | Vẽ và chèn đủ **8 ảnh thiếu** (`Figure 04`–`Figure 11`, kèm luồng Mobile cho Parent — xem chi tiết **Phần C** bên dưới), sau đó đánh lại số toàn bộ Figure từ Chương IV trở đi tịnh tiến lên (bắt đầu từ `Figure 12` hoặc `Figure 13`). |
| **III.3.4.1 Pair Student Account** (L1249) | `Must match an active student account and be valid within 15 minutes` | Trong code thật: mã PIN 6 ký tự học sinh tạo (`PARENT_LINK_CODE`) có hạn **30 phút** (`AddMinutes(30)`), còn mã xác nhận yêu cầu liên kết có hạn **24 giờ** (`AddHours(24)`), UI hiển thị hiệu lực 24h — **không có chỗ nào 15 phút**. | `UserRepository.cs:L259` (`AddMinutes(30)`), `L512` (`AddHours(24)`), `ParentDashboardView.jsx:L272` | **Nghiêm trọng** | Sửa `valid within 15 minutes` thành khớp cơ chế thật (hoặc đồng bộ thông báo/thời hạn giữa `UserRepository.cs` và tài liệu: ghi rõ 6-character pairing code với hiệu lực theo cấu hình hệ thống `30 minutes` cho PIN trực tiếp / `24 hours` cho link request). |
| **III.3.1.2 (`SCR-24`), III.3.3.4, III.3.5.2, III.3.9.1, III.5.1 (`BR-08`)** (L765, L1106, L1309–1324, L1598, L1703) | Lộ trình mới ở trạng thái `DRAFT`, chỉ `Lead Mentor` bấm `"Phê duyệt lộ trình"` chuyển sang `APPROVED`. | Code thực tế triển khai **Non-Blocking Hybrid Approval**: (1) Sau bài Diagnostic, lộ trình khởi tạo `ACTIVE` (`IsTeacherApproved = false`) để học sinh đóng học phí xong học ngay không bị chặn, đồng thời `Teacher` xác nhận định hướng (`PUT /roadmaps/{id}/approve`, lưu `TeacherKickoffNote` đồng bộ tới Học sinh & Phụ huynh); (2) Khi tinh chỉnh cấu trúc chặng trên `RoadmapApprovalStudioView.jsx`, áp dụng luồng **3 cấp**: `DRAFT_PENDING_TEACHER` → `PENDING_MANAGER_APPROVAL` (`CampusId`) → `PENDING_DIRECTOR_APPROVAL` (ngoại lệ) → `ACTIVE`. | `SubmitDiagnosticCommandHandler.cs:L597-609`, `StartStageCommandHandler.cs:L60-65`, `RoadmapApprovalWorkflow.cs:L47-610` | **Nghiêm trọng** | Cập nhật `SCR-18`, `SCR-23`, `3.3.4`, `3.4.3`, `3.5.2`, `3.9.1`, `BR-08` và bổ sung chức năng duyệt lộ trình cấp cơ sở vào mục `3.6` (Academic Manager) & `3.7` (Academic Director). |
| **III.3.1.2 (`SCR-25`), III.3.1.4 (`#4`), III.3.5.3, III.5.1 (`BR-17`)** (L766, L851, L1331–1335, L1712) | Ghi quy mô nhóm vi mô là **`<= 6 students`**. | Thuật toán chia nhóm thực tế quy định chặt **`3–5` học sinh/nhóm** (`Lớp học cần tối thiểu 3 học sinh để có thể chia nhóm học tập vi mô (3 - 5 bạn/nhóm)`), nút UI ghi rõ `"Xếp Nhóm Học Tập (3–5 Em)"`. | `ClassMicroClusterer.cs:L35-58`, `TeacherDashboardView.jsx:L317` | **Nghiêm trọng** | Đổi toàn bộ `<= 6 students` thành **`3–5 students per micro-group`** để khớp 100% với Chương I, Chương VI và code C#/React. |
| **III.3.6.1 & III.5.1 (`BR-16`)** (L1399, L1711) | `Total active students assigned to a Lead Mentor must not exceed 20` / `maximum of 15–20 assigned students per Mentor`. | Trong code thật, trần **`20`** là **sĩ số tối đa của 1 lớp học (`Class.MaxCapacity = 20`)** — vượt 20 học sinh hệ thống tự tách lớp mới, còn 1 Giảng viên có thể dạy nhiều lớp (UI Manager hiển thị `khuyến nghị 4 lớp/GV`). | `Class.cs:L17`, `AutoClusterThematicClassesCommand.cs:L12`, `AcademicManagerDashboardView.jsx` | **Nghiêm trọng** | Sửa `3.6.1` và `BR-16`: trần `MaxCapacity = 20 students per class` (tự động tách lớp khi vượt 20), và kiểm tra chống trùng giờ dạy/phòng học (`409 Conflict`) khi phân công Giảng viên. |
| **III.3.1.2 (`SCR-05`), III.5.1 (`BR-07`)** (L731, L1702) | Ghi người dùng nạp bảng điểm / học bạ lớp 11–12 (`Grade 11–12 academic transcripts`) vào `SCR-05 Manage Profile`. | `AccountSettingsPage.jsx` chỉ lưu Họ tên, SĐT, Trường THPT, Cơ sở, Điểm mục tiêu (`300–1200`), Ngày thi, Số giờ học/ngày (`0.5–8.0h`); tab `"Học bạ điện tử"` hiển thị kết quả học tập trên V-Eval, **không có tính năng upload bảng điểm lớp 11–12**. | `AccountSettingsPage.jsx:L363-385, L737-750` | Nhỏ | Chỉnh `SCR-05` & `BR-07` từ "upload học bạ THPT lớp 11–12" sang "ghi nhận thông tin trường THPT và mục tiêu điểm thi nội bộ làm tham chiếu sư phạm (không đưa vào công thức IRT)". |
| **III.3.2.6 & III.3.3.1** (L981–998, L1035–1059) | `3.2.6` ghi nút `"Lưu thay đổi"`, `studyHoursDay: 0.5–12.0`; `3.3.1` tách riêng nút `"Lưu nguyện vọng mục tiêu"`, bắt nhập `targetMajors (1–3)` và `weeklyStudyHours (5–50)`. | Trên UI thật (`AccountSettingsPage.jsx`), cả hai nằm chung trong trang Cài đặt tài khoản với nút **`"Lưu Thay Đổi Hồ Sơ"`**, validate `studyHoursDay` từ **`0.5` đến `8.0` giờ/ngày**, `targetScore` `300–1200`, không bắt buộc `1–3 targetMajors`. | `AccountSettingsPage.jsx:L363, L894` | Nhỏ | Đồng bộ tên nút `"Lưu Thay Đổi Hồ Sơ"` và khoảng validate `0.5–8.0 hours/day` giữa `3.2.6` và `3.3.1`. |
| **III.3.3.2, 3.3.5, 3.3.8, 3.3.9, 3.3.11, 3.3.12, 3.4.2, 3.5.5, 3.6.2** | Tên nút bấm / menu tiếng Việt trong `Function trigger` bị cũ (`"Bắt đầu làm bài kiểm tra năng lực"`, `"Vào phòng thi thử"`, `"Tạo toa thuốc ôn tập"`, `"Thanh toán trực tuyến"`, `"Xếp lớp tự động"`...). | Khác với nhãn thực tế trên `Sidebar.jsx` và các màn hình React hiện tại (lệch với Chương VI User Manual đã sửa). | `Sidebar.jsx:L653-669`, `DiagnosticExamModal.jsx:L220`, `StudentMockExamPage.jsx:L708`, `TuitionPaymentView.jsx:L752`, `AcademicManagerDashboardView.jsx:L2264-2274` | Nhỏ | Đồng bộ nhãn tiếng Việt thật: `"Đánh giá đầu vào"` / `"Bắt Đầu Làm Bài Kiểm Tra"`, `"Lộ trình của tôi"`, `"Hỏi Gia sư AI"`, `"Thi thử V-ACT"` / `"Bắt Đầu Thi Thử (120 Câu)"`, `"Báo cáo học tập"`, `"Nộp Học Phí Qua PayOS"`, `"Xác nhận Công nhận Bài thi"` / `"Xác nhận Hủy Bài thi Vi phạm"`, `"Chạy Mô Phỏng Ma Trận 12 Lớp (Preview)"` / `"Phê Duyệt & Xuất Bản 12 Lớp (Publish)"`. |
| **III.3.4.2 & III.3.5.5** (L1269, L1367) | Gắn `Business rules: BR-07` cho Thanh toán học phí (`3.4.2`) và Duyệt bài thi (`3.5.5`). | `BR-07` quy định về học bạ THPT, hoàn toàn không liên quan đến Thanh toán hay Duyệt bài thi! | `Report7_Final Project Report.md:L1702` | Nhỏ | Bổ sung `BR-26` (PayOS IPN signature & idempotency) cho `3.4.2`, và chỉ giữ `BR-21, BR-22` cho `3.5.5`. |
| **III.4.2.4 Security** (L1687) | `encrypted using TLS 1.3 over HTTPS and WSS (secure WebSockets)` | Hệ thống dùng **HTTPS REST + Server-Sent Events (SSE)** cho Socratic AI streaming và gRPC HTTP/2 nội bộ, không dùng WebSocket (`WSS`). | `socratic_tutor.py:L22` (`StreamingResponse`), `ContentGrpcClient.cs` | Nhỏ | Đổi `and WSS (secure WebSockets)` → `and HTTPS Server-Sent Events (SSE) / HTTP/2 gRPC`. |
| **III.3.1.2 `SCR-07` (L733), III.2.3 `UC48` (L668), III.3.5.4 (L1343), III.3.8.4 (L1571), III.5.3 `MSG12` (L1756)** | Lỗi câu chữ & trình bày lẻ: `users. .` (2 dấu chấm), `mock  exam` (2 dấu cách), `Purpose:Schedule` (thiếu dấu cách), bullet rỗng `*   ` ở L1571, `Lead Mentor` trong `MSG12`. | Lỗi format / chính tả văn bản. | `Report7_Final Project Report.md` | Nhỏ | Xóa dấu chấm thừa, thêm khoảng trắng, xóa dòng bullet rỗng L1571, đổi `Lead Mentor` ở `MSG12` thành `Giảng viên phụ trách`. |

---

## Phần C — Danh sách ảnh thiếu & Đặc tả hướng dẫn vẽ chuẩn (`Figure 04` – `Figure 11`)

> **Quy ước đánh số Figure:** Sau khi chèn đủ `Figure 04`–`Figure 11` (hoặc `Figure 12` nếu tách riêng Parent Mobile Screen Flow), nhớ cập nhật lại số thứ tự các hình từ **Chương IV** trở đi (hiện Chương IV đang đánh trùng `Figure 09`, `Figure 10`, `Figure 11`).

---

### 1. `Figure 04` — Administrator - Web Application Screen Flow (`3.1.1.1`)
- **Chuẩn vẽ áp dụng:** **Screen Flow Diagram** — Các hộp chữ nhật bo góc biểu diễn **Màn hình (Screen)**, mũi tên một chiều/hai chiều biểu diễn **Luồng điều hướng** kèm nhãn hành động (click menu / button).
- **Danh sách Node / Màn hình từ code thật (`Sidebar.jsx:L380-387`, `AdminWorkspace.jsx`, `AccountProvisioningView.jsx`):**
  1. `Login Screen` (`WebLoginPage.jsx`)
  2. `System Overview Dashboard` (`"Tổng quan hệ thống"`)
  3. `Account Management` (`"Quản lý tài khoản"` — cấp tài khoản, khóa/mở khóa)
  4. `Roles & Permissions` (`"Vai trò & Phân quyền"` — 6 vai trò RBAC)
  5. `Campus Directory` (`"Cơ sở đào tạo"` — CRUD cơ sở)
  6. `System Settings` (`"Cấu hình hệ thống"` — thông số chung & dịch vụ AI/PayOS)
  7. `Operations & Backup Monitoring` (`"Giám sát & Sao lưu"` — nhật ký & sức khỏe dịch vụ)
  8. `Account Settings & Security` (`"Cài đặt tài khoản"` — hồ sơ cá nhân & đổi mật khẩu)
- **Các đường nối / Luồng chuyển trang:**
  - `Login Screen` --`[JWT role = ADMINISTRATOR]`--> `System Overview Dashboard`
  - Từ `System Overview Dashboard` (qua Left Sidebar) nối 2 chiều tới 5 màn hình quản trị: `Account Management`, `Roles & Permissions`, `Campus Directory`, `System Settings`, `Operations & Backup Monitoring`.
  - Từ Top-Right Navbar Avatar nối tới `Account Settings & Security` và `--[Click "Đăng xuất"]--> Login Screen`.
- **Lưu ý tránh lỗi khi vẽ:** Ghi đúng tên vai trò **`Administrator`** (không ghi `Admin` cộc lốc); không vẽ màn hình duyệt đề thi hay học tập của học sinh vào luồng này.

---

### 2. `Figure 05` — Academic Director - Web Application Screen Flow (`3.1.1.2`)
- **Chuẩn vẽ áp dụng:** **Screen Flow Diagram**.
- **Danh sách Node / Màn hình từ code thật (`Sidebar.jsx:L259-325`):**
  1. `Login Screen`
  2. `Cross-Campus Overview` (`"Tổng quan Các Cơ sở"` — chế độ đối sánh `ALL` chỉ đọc)
  3. `Branch Class Drill-Down View` (khi bấm `"Xem lớp cơ sở này"`)
  4. `Student Roadmap Approval (Cross-Campus)` (`"Phê duyệt Lộ trình HS"` — xử lý ca ngoại lệ `PENDING_DIRECTOR_APPROVAL` & audit `ACTIVE`)
  5. `AI Tutor Moderation` (`"Kiểm duyệt Gia sư AI"` — duyệt ghi đè tri thức RAG & câu hỏi bị cắm cờ)
  6. `Curriculum DAG Studio` (`"Quản lý Khung Chương trình"` — cây 4 tầng & kiểm tra chu trình Tarjan)
  7. `Textbook Management (SGK)` (`"Sách giáo khoa (SGK)"`: `1. Sách Giáo Khoa Chuẩn`, `2. Nạp Tài Liệu SGK`, `3. Studio Biên Soạn SGK`)
  8. `Exam Bank & Studio` (`"Kho Đề Thi"`: `1. Kho Đề`, `2. Phân Tích Đề`, `3. Studio Biên Soạn`)
  9. `Account Settings & Security`
- **Các đường nối / Luồng chuyển trang:**
  - `Login Screen` --`[JWT role = ACADEMIC_DIRECTOR]`--> `Cross-Campus Overview`
  - `Cross-Campus Overview` --`[Click "Xem lớp cơ sở này"]`--> `Branch Class Drill-Down View` --`[Click "Quay lại Tất cả các cơ sở"]`--> `Cross-Campus Overview`
  - Sidebar điều hướng tới `Student Roadmap Approval`, `AI Tutor Moderation`, `Curriculum DAG Studio`, cụm 3 màn con `SGK`, và cụm 3 màn con `Kho Đề Thi`.
- **Lưu ý tránh lỗi khi vẽ:** Nhấn mạnh `Cross-Campus Overview` là **Read-Only** (Director không tạo lớp hay xếp phòng của cơ sở).

---

### 3. `Figure 06` — Academic Manager - Web Application Screen Flow (`3.1.1.3`)
- **Chuẩn vẽ áp dụng:** **Screen Flow Diagram**.
- **Danh sách Node / Màn hình từ code thật (`Sidebar.jsx:L331-375`, `AcademicManagerDashboardView.jsx`):**
  1. `Login Screen`
  2. `Campus Overview & Comparison` (`"Tổng quan & Đối sánh Cơ sở"` — heatmap lớp thuộc cơ sở)
  3. `Classes, Timetable & Teacher Assignment` (`"Lớp học, Lịch học & Phân công GV"` — tạo Đợt học, tạo Khóa học/Học phí, mở lớp trần 20 HS, phân công GV, xếp lịch phòng chống trùng `409`)
  4. `Campus Roadmap Approval` (`"Duyệt Lộ Trình Cơ Sở"` — duyệt `PENDING_MANAGER_APPROVAL -> ACTIVE`, trả lại GV, hoặc `Chuyển Giám Đốc Duyệt`)
  5. `Placement & AI Clustering` (`"Xếp lớp Đầu vào & Phân cụm AI"` — mô phỏng & xuất bản Ma trận `4 Miền × 3 Cấp bậc`)
  6. `Tier-3 Alerts & 3-Way Meetings` (`"Cảnh báo Cấp 3 & Họp 3 bên"`)
  7. `Account Settings & Security`
- **Các đường nối / Luồng chuyển trang:**
  - `Login Screen` --`[JWT role = ACADEMIC_MANAGER]`--> `Campus Overview & Comparison`
  - Sidebar điều hướng giữa 5 màn hình vận hành cơ sở (`#2` → `#6`); từ `Placement & AI Clustering` --`[Publish 12-Class Matrix]`--> cập nhật danh sách lớp tại `Classes, Timetable & Teacher Assignment`.
- **Lưu ý tránh lỗi khi vẽ:** Không vẽ mục biên soạn SGK/Đề thi cho Manager; ghi rõ phạm vi dữ liệu khóa theo `CampusId`.

---

### 4. `Figure 07` — Teacher - Web Application Screen Flow (`3.1.1.4`)
- **Chuẩn vẽ áp dụng:** **Screen Flow Diagram** *(sửa tiêu đề mục `3.1.1.4` từ `Mentor & Teacher` thành `Teacher - Web Application Screen Flow`)*.
- **Danh sách Node / Màn hình từ code thật (`Sidebar.jsx:L126-214`, `TeacherDashboardView.jsx`, `TeacherStudentDrillDownModal.jsx`, `TeacherScheduleView.jsx`, `AiTutorModerationView.jsx`):**
  1. `Login Screen`
  2. `Class & Progress Hub` (`"Lớp học & Tiến độ"` — chế độ `Ma trận` / `Thẻ học sinh`) gồm 3 tab con + 3 modal:
     - Tab `Topic Mastery Heatmap` (`"Tiến Độ Học Tập Theo Chuyên Đề"`) --`[Click "Xếp Nhóm Học Tập (3–5 Em)"]`--> `Micro-Group & Worksheet Modal`, và `--[Click học sinh / "Chi tiết bài làm"]--> Student Drill-Down & Kickoff Note Modal` (`"Phê duyệt Lộ trình"` non-blocking)
     - Tab `At-Risk Students` (`"Học Sinh Cần Hỗ Trợ"` — cảnh báo Cấp 1–2)
     - Tab `Flagged Mock Exam Audit` (`"Kiểm Tra Bài Thi Bất Thường"` — mở `Proctoring Review Modal` duyệt/hủy bài `UNDER_REVIEW`)
  3. `Student Draft Roadmap Studio` (`"Duyệt lộ trình học sinh"` — tinh chỉnh sâu cấu trúc chặng & bấm `"Gửi Quản Lý Cơ Sở Phê Duyệt"`)
  4. `Timetable & Attendance` (`"Thời khóa biểu & Điểm danh"` — xem lịch tuần & bấm `"Điểm danh"` -> `"Lưu điểm danh"`)
  5. `Student Attempt History` (`"Lịch sử làm bài"`)
  6. `Curriculum, Standard SGK & Published Exam Lookup` (`"Khung chương trình"`, `"Sách giáo khoa (SGK)"`, `"Kho đề thi đã xuất bản"` — tra cứu chuẩn)
  7. `AI Tutor Pedagogical Moderation` (`"Kiểm duyệt gia sư AI"` — chỉ hiển thị đàm thoại thuộc lớp phụ trách bị học sinh báo cáo `student_reported === true`, gửi đề xuất `"Gửi Đề Xuất Lời Giải / Bẫy Cho Ban Chuyên Môn"`)
  8. `Account Settings & Security`
- **Các đường nối / Luồng chuyển trang:**
  - `Login Screen` --`[JWT role = TEACHER]`--> `Class & Progress Hub`
  - Từ `Class & Progress Hub` mở ra 3 tab con và 3 modal (`Micro-Group 3–5 Students Modal`, `Student Drill-Down & Kickoff Note Modal`, `Proctoring Review Modal`); Sidebar điều hướng tới các màn `#3` → `#7`.
- **Lưu ý tránh lỗi khi vẽ:** Ghi đúng **`3–5 students`** (không ghi `<= 6`), dùng từ **`Teacher`** xuyên suốt, và không vẽ Studio xuất bản đề thi gốc cho Teacher (thuộc quyền Academic Director).

---

### 5. `Figure 08` — Student - Web Application Screen Flow (`3.1.1.5 - Web`)
- **Chuẩn vẽ áp dụng:** **Screen Flow Diagram**.
- **Danh sách Node / Màn hình từ code thật (`Sidebar.jsx:L552-612`):**
  1. `Public Landing Page` (`Welcome` — `"Đăng ký"` / `"Đăng nhập"`)
  2. `Register & 6-Digit Email OTP Screen` / `Login & Forgot Password Screen`
  3. `Learning Overview Dashboard` (`"Tổng quan Học tập"`)
  4. `Assessments Group` (`"Kiểm tra & Thi thử"`): `Diagnostic Assessment (30Q / 45m)` (`"Đánh giá đầu vào"` -> `Diagnostic Radar Result`), `Proctored Mock Exam Room (120Q / 150m)` (`"Thi thử V-ACT"` -> `Mock Score Breakdown / UNDER_REVIEW`), và `Topic Quiz Practice` (`"Luyện tập Quiz"`)
  5. `My Roadmap Group` (`"Lộ trình của tôi"`): `Personalized Roadmap` (`"Lộ trình cá nhân hóa"` — kèm thẻ định hướng từ Giáo viên), `P-L-A-R Learning Studio` (`"Luyện tập (P-L-A-R)"`: `Preview -> Learn >=80% Video -> Apply ZPD / Remedial -> Reflect >=85%`), `Foundation Knowledge` (`"Kiến thức nền"`), và `Mistake Notebook (SM-2)` (`"Sổ tay lỗi sai (SM-2)"`)
  6. `Adaptive ZPD Practice Modal` (`"Luyện tập"`)
  7. `Socratic AI Tutor Drawer/Modal` (`"Gia sư AI"` / nút `"Hỏi Gia sư AI"` + `"Báo lỗi & Đổi câu"` khóa cờ `IsFlagged`)
  8. `Attempt History` (`"Lịch sử làm bài"`)
  9. `Learning Analytics & Score Forecast` (`"Báo cáo học tập"` — dự báo điểm & gợi ý Knapsack)
  10. `Offline Timetable & Attendance View` (`"Thời khóa biểu & Điểm danh"`)
  11. `Tuition & Course Packages (PayOS VietQR)` (`"Học phí & Gói học"`)
  12. `Account Settings & Pairing Code` (`Avatar -> "Cài đặt tài khoản"` — chọn cơ sở, điểm mục tiêu, tạo mã liên kết Phụ huynh 6 ký tự)
- **Các đường nối / Luồng chuyển trang:**
  - `Public Landing Page` -> `Register & OTP` -> `Login` -> `Learning Overview Dashboard`.
  - Luồng kích hoạt chính: `Dashboard` -> `Diagnostic Assessment (30Q)` -> `Diagnostic Radar Result` -> `Personalized Roadmap` (Non-blocking `ACTIVE` sau khi đóng học phí tại `Tuition & Course Packages`) -> `P-L-A-R Learning Studio`.
  - Từ cả `P-L-A-R`, `Attempt History` và `Mistake Notebook (SM-2)` đều có mũi tên mở `Socratic AI Tutor`.
- **Lưu ý tránh lỗi khi vẽ:** Nhớ vẽ nhánh `Offline Timetable & Attendance` và `Tuition & Course Packages (PayOS)` để khớp với `FE-12` (Student Timetable) và `FE-13` (Student PayOS Checkout) ở bản sửa Chương I.

---

### 6. `Figure 09` — Student - Companion Mobile Screen Flow (`3.1.1.5 - Mobile`)
- **Chuẩn vẽ áp dụng:** **Screen Flow Diagram (Read-Only Companion Scope)**.
- **Danh sách Node / Màn hình (khớp chặt giới hạn `LI-07` ở Chương I):**
  1. `Mobile Login Screen`
  2. `Home & Readiness Summary Tab` (điểm dự báo hiện tại, mục tiêu `/1200`, chuỗi Streak)
  3. `Roadmap Progress View Tab` (danh sách chặng & % hoàn thành — *chỉ xem*)
  4. `Study & Offline Timetable Tab` (lịch học offline tuần, phòng học, trạng thái điểm danh)
  5. `Notifications & Early Warnings Tab` (nhắc nhở học tập, thông báo lịch học/điểm thi)
  6. `Read-Only Profile & Pairing Code Tab` (chỉ xem thông tin cá nhân & mã liên kết Phụ huynh sẵn có, đăng xuất — không chỉnh sửa mục tiêu trên Mobile để tuân thủ `LI-07`)
- **Các đường nối / Luồng chuyển trang:**
  - `Mobile Login Screen` --`[JWT role = STUDENT]`--> Bottom Tab Bar điều hướng giữa 5 tab chỉ đọc (`#2` → `#6`).
- **Lưu ý tránh lỗi khi vẽ:** **TUYỆT ĐỐI KHÔNG vẽ** màn hình làm đề thi 120 câu Proctoring, không vẽ chat AI Socratic hay quản trị vào Mobile Flow (vì `LI-07` đã cam kết Mobile chỉ dùng để theo dõi tiến độ, lịch học, dự báo điểm và thông báo!).

---

### 7. `Figure 10` — Parent - Web & Companion Mobile Screen Flow (`3.1.1.6`)
- **Chuẩn vẽ áp dụng:** **Screen Flow Diagram** *(có thể gom chung hoặc chia 2 khung con `Web Portal` & `Companion Mobile` trong cùng `Figure 10` để không làm nhảy thêm số Figure)*.
- **Danh sách Node / Màn hình từ code thật (`Sidebar.jsx:L80-124`, `ParentDashboardView.jsx`, `TuitionPaymentView.jsx`):**
  1. `Public Landing / Login & Register (OTP) Screen`
  2. `Parent Companion Dashboard` (`"Tổng quan"` — chỉ số sẵn sàng thi, giờ học tuần, thông tin GV phụ trách & thẻ `"Định hướng Lộ trình từ Giáo viên phụ trách"`)
  3. `Link Child Account Modal` (`"+ Liên kết thêm con"` — nhập mã 6 ký tự, chọn mối quan hệ -> `"Liên Kết Ngay"`)
  4. `Child Progress & Results` (`"Tiến độ & Kết quả của con"` — biểu đồ năng lực 4 miền, lịch sử điểm & tiến độ lộ trình)
  5. `Early Warnings & Teacher Communication` (`"Cảnh báo & Trao đổi Giáo viên"` — xem cảnh báo sớm & xác nhận lịch Họp 3 bên)
  6. `Tuition & Transaction History (PayOS VietQR)` (`"Học phí & Lịch sử giao dịch"` — bấm `"Nộp Học Phí Qua PayOS"`, quét mã VietQR, xem `"Lịch Sử Đăng Ký & Hóa Đơn Điện Tử Thực Tế"` — *chỉ trên Web*)
  7. `Account Settings & Security`
- **Các đường nối / Luồng chuyển trang:**
  - `Login` --`[Chưa liên kết con]`--> bật `Link Child Account Modal` --`[Liên kết thành công]`--> `Parent Companion Dashboard`.
  - Sidebar Web điều hướng giữa 4 màn chính (`#2`, `#4`, `#5`, `#6`); Mobile App hiển thị chế độ xem nhanh của `#2`, `#4`, `#5`.
- **Lưu ý tránh lỗi khi vẽ:** Ghi chú rõ thanh toán PayOS thực hiện trên **Parent Web Portal**, còn theo dõi tiến độ & cảnh báo có trên cả Web và Mobile.

---

### 8. `Figure 11` — Conceptual ERD (`3.1.5`)
- **Chuẩn vẽ áp dụng:** **Conceptual Entity-Relationship Diagram (Chuẩn Crow's Foot mức Khái niệm)** — **CHỈ vẽ tên Thực thể (Entity) + Đường quan hệ có bản số (`1:1`, `1:N`, `M:N`)**; **KHÔNG vẽ** kiểu dữ liệu vật lý (`uuid`, `varchar`, `vector(768)`) hay khóa ngoại `FK` chi tiết (phần đó để dành cho Physical ERD ở Chương IV.5).
- **Danh sách Thực thể chuẩn đối chiếu từ `./docs/SQL/SQL.sql` & bản vẽ Conceptual ERD của nhóm (chia theo 5 phân hệ nghiệp vụ):**
  - *Nhóm Identity & Campus (2 thực thể gốc)*: `Campus`, `User` *(tự tham chiếu `parent-student` cho Phụ huynh – Học sinh)*
  - *Nhóm Curriculum & Content (5 thực thể)*: `CompetencyDomain` *(đổi từ `Subject` trên hình)*, `Skill` *(2 vòng tự tham chiếu `parent-child` & `prerequisite`)*, `Material`, `Question`, `Exam`
  - *Nhóm Enrollment & PayOS (4 thực thể)*: `AcademicTerm`, `Course`, `Registration`, `Payment`
  - *Nhóm Adaptive Practice & Classes (10 thực thể)*: `Class`, `Session`, `MicroGroup`, `Roadmap`, `RoadmapNode`, `QuizAttempt`, `ExamSubmission`, `MistakeNotebook`, `DailyActivity`, `Alert`
  - *Nhóm Training Outcome & Effectiveness (3 thực thể — dùng để đo hiệu quả đào tạo của trung tâm)*: `Aspiration`, `ReadinessAssessment`, `RealExamResult`
- **Checklist 6 chỉnh sửa bắt buộc trên file Draw.io hiện tại của nhóm trước khi xuất ảnh chèn báo cáo:**
  1. **Đổi tên hộp `Subject` → `CompetencyDomain`**: khớp bảng `v_eval_content."CompetencyDomains"` trong `./docs/SQL/SQL.sql` và tránh xung đột với 4 tầng `Domain -> Chapter -> Lesson -> Pattern`.
  2. **Sửa bản số `Aspiration` — `RealExamResult` (góc trên trái)**: đổi từ `1 — 0..N` sang **`0..N — 0..N` (hai đầu chân chim)** vì 1 kỳ thi thật đối chiếu được cho nhiều mục tiêu ban đầu (`AdmissionResults` trong `./docs/SQL/SQL.sql`).
  3. **Sửa bản số `Question` — `Exam` (góc phải)**: đổi từ `1 — 0..N` sang **`0..N — 0..N` (hai đầu chân chim)** khớp bảng `ExamQuestions`.
  4. **Thêm 3 thực thể cốt lõi đang thiếu trên hình**:
     - `AcademicTerm`: nối `Campus (1) — (0..N) AcademicTerm`, `AcademicTerm (1) — (0..N) Registration`, `AcademicTerm (1) — (0..N) Class`.
     - `Material`: nối `Skill (1) — (0..N) Material` và `Material (1) — (0..N) RoadmapNode`.
     - `MistakeNotebook`: nối `User (1) — (0..N) MistakeNotebook` và `Question (1) — (0..N) MistakeNotebook`.
  5. **Thêm 2 đường nối thiếu ở hàng dưới cùng**:
     - `User (0..N) — (0..N) MicroGroup` (thành viên nhóm vi mô 3–5 học sinh — `ClassGroupMembers`).
     - `User (0..N) — (0..N) Session` (điểm danh buổi học — `SessionAttendances`).
  6. **Tăng độ tương phản nét vẽ & gắn nhãn tự nối**: chỉnh các đường đang bị xám mờ (`Course -- Campus`, `Payment -- User`, `Question -- Exam`, `Registration -- Roadmap`) về cùng nét đậm `1pt–1.5pt`, và thêm chữ chú thích nhỏ trên 2 vòng tự nối của `Skill` (`parent-child` & `prerequisite`) + vòng tự nối của `User` (`parent-student`).
  *(Ghi chú kỹ thuật cho nhóm: Nhớ bổ sung nốt API & UI nhập `RealExamResult` / `Aspiration` và thẻ thống kê mức tăng điểm sau khóa học để khớp 100% với 3 thực thể nhóm Outcome trên sơ đồ).*

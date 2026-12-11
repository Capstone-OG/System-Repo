# VI. Gói Bàn Giao & Hướng Dẫn Sử Dụng (Release Package & User Guides)

## 1. Gói Sản Phẩm Bàn Giao (Deliverable Package)

Bảng dưới đây liệt kê toàn bộ mã nguồn trên GitHub, kịch bản cơ sở dữ liệu, tài liệu kiểm thử và tài liệu báo cáo bàn giao cho phiên bản **v1.0** của dự án **V-Eval (FA26SE090 – Nhóm GFA26SE44, GVHD: Nguyễn Trọng Tài)**.

| STT | Hạng mục bàn giao (Deliverable Item) | Mô tả (Description) |
| :-: | :--- | :--- |
| 1 | Schedule / Task Tracking | Google Sheet & Jira (`FA26SE090_GFA26SE44_TaskTracking`) |
| 2 | Backend & AI Microservices Source Code | GitHub Organization `https://github.com/Capstone-OG` (nhánh `main`, tag `v1.0`): `System-Repo`, `V-Eval-Gateway`, `V-Eval-Identity_Service`, `V-Eval-Content_Service`, `V-Eval-Practice_Service`, `V-Eval-Ai_Engine` (.NET + FastAPI `rag-service`) |
| 3 | Web Application Source Code | GitHub: `https://github.com/Capstone-OG/v-eval-web-client` (nhánh `main`, tag `v1.0` – React 19 + Vite SPA) |
| 4 | Companion Mobile Application Source Code | GitHub: `https://github.com/Capstone-OG/v-eval-mobile-app` (nhánh `main`, tag `v1.0` – React Native / Expo) |
| 5 | Database Script(s) | `docs/SQL/SQL.sql` trong `System-Repo` (Kịch bản PostgreSQL 16 + `pgvector` đa schema và dữ liệu nền) |
| 6 | Final Report Document | `FA26SE090_GFA26SE44_TaiNT_FinalReport.docx` (v1.0) |
| 7 | Test Cases Document | `FA26SE090_Test_Report.xlsx` (244 test cases trên 7 module)<br>`FA26SE090_Unit_Test.xlsx` |
| 8 | Slide | `FA26SE090_GFA26SE44_TaiNT_Slide.pptx` (v1.0) |

---

## 2. Hướng Dẫn Cài Đặt (Installation Guides)

### 2.1 Yêu Cầu Hệ Thống (System Requirements)

#### Môi trường Máy chủ / Triển khai cục bộ (Server / Local)

| Thành phần | Yêu cầu tối thiểu | Khuyến nghị |
| :--- | :--- | :--- |
| Hệ điều hành | Windows 10/11 (64-bit) hoặc Ubuntu 22.04 LTS | Ubuntu 22.04 LTS (VPS) hoặc Windows 11 kèm WSL2 |
| CPU | 4 nhân (x64) | 8 nhân (để build Docker và chạy FastAPI RAG ổn định) |
| RAM | 8 GB | 16 GB |
| Ổ cứng trống | 15 GB | 30 GB SSD (chứa Docker image, cache NuGet/npm, file PDF tải lên) |
| Container | Docker Engine 24+ & Docker Compose v2 | Docker Desktop / Docker Engine bản mới nhất |
| Runtime Backend (chạy local) | .NET 9 SDK, Python 3.11+ | .NET 9.0.x SDK, Python 3.11/3.12 |
| Runtime Frontend (chạy local) | Node.js 20 LTS, npm 10+ | Node.js 22 LTS |
| CSDL & Cache | PostgreSQL 16 có `pgvector` (Supabase), Redis 7 | Supabase PostgreSQL 16 + Redis |

#### Yêu cầu Thiết bị Người dùng cuối (Client)

| Loại thiết bị | Yêu cầu |
| :--- | :--- |
| Trình duyệt Web | Google Chrome 115+, Microsoft Edge 115+, hoặc Safari 16+ (bật JavaScript, hỗ trợ Fullscreen API) |
| Phần cứng (Thi thử) | Có Webcam hoạt động để chụp ảnh giám sát định kỳ khi thi thử 120 câu (`FE-09`) |
| Mạng Internet | Kết nối Wi-Fi hoặc 4G ổn định (phục vụ stream Gia sư AI qua SSE và tự động lưu bài thi) |
| Ứng dụng Mobile đi kèm | Android 10 trở lên (xem tiến độ, lịch học, dự báo điểm và thông báo cho Học sinh & Phụ huynh) |

---

### 2.2 Hướng Dẫn Cài Đặt (Installation Instruction)

#### 2.2.1 Thiết Lập Cơ Sở Dữ Liệu (PostgreSQL 16 + pgvector / Supabase)
1. Khởi tạo máy chủ PostgreSQL 16 (cài local hoặc tạo project trên Supabase) và bật extension vector:
   ```sql
   CREATE EXTENSION IF NOT EXISTS vector;
   ```
2. Clone `System-Repo` từ GitHub (`https://github.com/Capstone-OG/System-Repo`) và chạy tệp `docs/SQL/SQL.sql` để tạo 5 schema (`v_eval_identity`, `v_eval_content`, `v_eval_practice`, `v_eval_enrollment`, `v_eval_ai`) cùng toàn bộ bảng dữ liệu.
3. Khi các service .NET 9 khởi động lần đầu, hệ thống tự kiểm tra schema và gieo dữ liệu nền (cơ sở, khóa học mẫu).

#### 2.2.2 Thiết Lập Backend & AI Microservices
1. Clone repository điều phối gốc và kéo các service con vào thư mục `All Services/`:
   ```bash
   git clone https://github.com/Capstone-OG/System-Repo.git Capstone
   cd Capstone
   ```
   Chạy script trong `Scripts/setup/` (Windows) hoặc clone các repo (`V-Eval-Gateway`, `V-Eval-Identity_Service`, `V-Eval-Content_Service`, `V-Eval-Practice_Service`, `V-Eval-Ai_Engine`, `V-Eval-Web_Client`) vào `All Services/`.
2. Tạo tệp `.env` từ `.env.example` ở thư mục gốc và điền thông số kết nối:
   ```bash
   cp .env.example .env
   ```
   Cấu hình `GEMINI_API_KEY` (và khóa xoay vòng `GEMINI_KEY_1`..`GEMINI_KEY_4`, `OPENAI_API_KEY` tùy chọn), `BREVO_SMTP_KEY` (gửi email OTP/cảnh báo), `DATABASE_URL` và bộ khóa PayOS (`ClientId`, `ApiKey`, `ChecksumKey`) trong `V-Eval-Practice_Service`. Chạy `sync_config.bat` / `./sync_config.sh` nếu cần đồng bộ cấu hình dùng chung.
3. **Khởi chạy bằng Docker Compose (Khuyến nghị)**:
   ```bash
   docker compose up -d --build
   ```
4. **Chạy trực tiếp Local (không qua Docker)**:
   - Khởi chạy các service .NET 9 (`V-Eval-Identity_Service.API`, `V-Eval-Content_Service.API`, `V-Eval-Practice_Service.API`, `V-Eval-Ai_Engine`, `V-Eval-Gateway`) bằng lệnh `dotnet run` (hoặc script trong `Scripts/run_local/`).
   - Khởi chạy Python AI RAG Service tại `All Services/V-Eval-Ai_Engine/rag-service`:
     ```bash
     pip install -r requirements.txt
     uvicorn main:app --host 0.0.0.0 --port 8000
     ```
5. Kiểm tra hoạt động qua cổng Gateway `http://localhost:5212` và tài liệu API FastAPI `http://localhost:8000/docs`.

#### 2.2.3 Thiết Lập Ứng Dụng Web (Web Application)
1. Cài đặt **Node.js 20+ LTS** (`https://nodejs.org/en`).
2. Vào thư mục `All Services/V-Eval-Web_Client` (hoặc clone `https://github.com/Capstone-OG/v-eval-web-client`):
   ```bash
   cd "All Services/V-Eval-Web_Client"
   npm install
   ```
3. Cấu hình URL Gateway trong `.env` (`VITE_API_BASE_URL=http://localhost:5212` cho local hoặc `https://api.veval.io.vn` cho server).
4. Chạy local dev bằng `npm run dev` (mở `http://localhost:5173`), hoặc chạy `npm run build` để tạo thư mục `dist/` cho container Nginx.

#### 2.2.4 Thiết Lập Ứng Dụng Di Động Đi Kèm (Companion Mobile Application)
1. Cài đặt **Expo Go** trên điện thoại Android/iOS (Google Play / App Store) và đảm bảo máy đã cài **Node.js 20+ LTS**.
2. Clone `https://github.com/Capstone-OG/v-eval-mobile-app` và cài đặt gói phụ thuộc:
   ```bash
   git clone https://github.com/Capstone-OG/v-eval-mobile-app.git
   cd v-eval-mobile-app
   npm install
   ```
3. Trỏ cấu hình API về địa chỉ Gateway (`https://api.veval.io.vn` hoặc IP LAN cổng `5212`), chạy `npm start` và mở Expo Go quét mã QR trên terminal.

#### 2.2.5 Triển Khai Trên Máy Chủ VPS & Ánh Xạ Tên Miền (Docker + Cloudflare Tunnel)
Khi triển khai lên VPS Ubuntu 22.04:
1. Build gói tĩnh Web Client (`npm run build`) và khởi chạy toàn bộ container bằng `./start_docker.sh` hoặc `docker compose up -d --build`.
2. Cấu hình container Cloudflare Tunnel (`veval-tunnel` trong `docker-compose.yml`) ánh xạ cổng `5173` ra `https://veval.io.vn` và cổng Gateway `5212` ra `https://api.veval.io.vn`.
3. Kiểm tra trạng thái container bằng `docker compose ps` theo bảng cổng dưới đây:

| Dịch vụ | Tên Container | Cổng (Port) | Chức năng / Địa chỉ kiểm tra |
| :--- | :--- | :---: | :--- |
| Web Client (React 19 + Nginx) | `v_eval_web_client` | `5173` (ánh xạ cổng `80`) | `http://localhost:5173` (Production: `https://veval.io.vn`) |
| API Gateway (YARP) | `v_eval_gateway` | `5212` | `http://localhost:5212` (Production: `https://api.veval.io.vn`) |
| Identity Service | `v_eval_identity_service` | `5155` (HTTP), `5156` (gRPC) | Đăng nhập, JWT, OTP, Cơ sở, Liên kết Phụ huynh – Học sinh |
| Content Service | `v_eval_content_service` | `5249` (HTTP), `5250` (gRPC) | Khung kiến thức DAG, SGK, Ngân hàng câu hỏi & Đề thi |
| Practice Service | `v_eval_practice_service` | `5002` (Docker) / `5261` (Local) | Thi đầu vào IRT, Lộ trình, P-L-A-R, Thi thử, PayOS, TKB |
| AI Engine (.NET) | `v_eval_ai_engine` | `5104` | Điều phối OCR Vision & nạp đề thi / SGK |
| AI RAG Service (FastAPI) | `v_eval_ai_rag` | `8000` | `http://localhost:8000/docs` – Gia sư AI SSE, IRT/BKT |

---

## 3. Hướng Dẫn Sử Dụng (User Manual)

### 3.1 Tổng Quan Hệ Thống (Overview)

**V-Eval** là nền tảng luyện thi Đánh giá Năng lực ĐHQG-HCM (ĐGNL / V-ACT) chạy trên trình duyệt Web, đi kèm ứng dụng di động (Companion Mobile App) giúp Học sinh và Phụ huynh theo dõi nhanh tiến độ. Thay vì áp dụng một giáo trình cố định cho mọi học sinh, hệ thống đánh giá năng lực đầu vào qua bài thi 30 câu, xếp lớp theo cơ sở, sinh lộ trình học cá nhân hóa và kết hợp giữa tự học online với các buổi chữa đề offline cùng giảng viên.

Cả 6 vai trò đều đăng nhập tại một cổng duy nhất; sau khi xác thực JWT, hệ thống tự động đưa người dùng vào đúng không gian làm việc của vai trò đó:

| Vai trò | Phạm vi chức năng chính trên giao diện |
| :--- | :--- |
| **Học sinh (Student)** | Thi khảo sát đầu vào 30 câu, xem lộ trình cá nhân, học 4 bước P-L-A-R, hỏi Gia sư AI Socratic, thi thử 120 câu có giám sát, ôn Sổ tay lỗi sai SM-2, xem TKB offline, dự báo điểm và nộp học phí. |
| **Phụ huynh (Parent)** | Liên kết tài khoản con bằng mã 6 ký tự, xem tiến độ và mức sẵn sàng thi, nhận cảnh báo sớm & trao đổi giáo viên, thanh toán học phí qua PayOS VietQR và xem biên lai điện tử. |
| **Giảng viên (Teacher)** | Xem Ma trận nhiệt năng lực lớp phụ trách, chia nhóm vi mô 3–5 học sinh & phát phiếu bài tập, điểm danh buổi học offline, thẩm định bài thi thử bị cắm cờ, xử lý cảnh báo sớm và soạn học liệu/góp ý AI. |
| **Quản lý cơ sở (Academic Manager)** | Quản lý Đợt học & Khóa học/Học phí của cơ sở, chạy xếp lớp Ma trận 4 Miền × 3 Cấp bậc, phân công giảng viên, xếp lịch tuần chống trùng phòng và xử lý cảnh báo Cấp 3 (họp 3 bên). |
| **Giám đốc Học thuật (Academic Director)** | Giám sát đối sánh chất lượng liên cơ sở (`ALL`, chế độ chỉ đọc), quản trị Khung chương trình DAG, duyệt xuất bản SGK & Ngân hàng đề thi, và kiểm duyệt kho tri thức Gia sư AI. |
| **Quản trị viên (Administrator)** | Quản lý tài khoản & phân quyền RBAC, quản lý danh mục cơ sở, cấu hình tham số hệ thống/hạn mức AI và theo dõi nhật ký vận hành. |

`[Chèn Hình 58: Sơ đồ tổng quan luồng chức năng 6 vai trò trên V-Eval]`

---

### 3.2 Luồng 1 (Workflow 1) – Tuyển Sinh, Liên Kết Phụ Huynh & Thanh Toán Học Phí (PayOS VietQR)

- **Mục đích**: Công bố đợt học và gói học phí theo cơ sở, đăng ký & liên kết tài khoản Học sinh – Phụ huynh và tự động mở khóa quyền học ngay sau khi thanh toán PayOS VietQR.
- **Vai trò tham gia**: Quản lý cơ sở (Academic Manager), Học sinh (Student), Phụ huynh (Parent), Cổng thanh toán PayOS.

**Bước 1 – [Quản lý cơ sở] Cấu hình Đợt học & Khóa học theo cơ sở**
1. Đăng nhập tài khoản **Academic Manager** → chọn **"Lớp học, Lịch học & Phân công GV"** trên thanh menu trái.
2. Tại mục **Đợt học**, bấm **"+ Tạo Đợt Học"** (hoặc bấm biểu tượng sửa trên đợt sẵn có), điền mã đợt, tên đợt học, ngày bắt đầu – kết thúc rồi bấm lưu.
3. Tại mục **Khóa học & Mức học phí**, bấm **"+ Tạo Khóa Học"**, nhập mã khóa, tên khóa, thời lượng, mức học phí và sĩ số tối đa (20 HS/lớp) rồi lưu. Dữ liệu lập tức đồng bộ sang cổng Học phí của Học sinh và Phụ huynh thuộc cơ sở đó.

`[Chèn Hình 59: Giao diện Quản lý cơ sở – Cấu hình Đợt học & Khóa học/Học phí]`

**Bước 2 – [Học sinh / Phụ huynh] Đăng ký tài khoản & Xác thực OTP Email**
1. Truy cập `https://veval.io.vn` và bấm **"Đăng ký"** trên thanh điều hướng.
2. Chọn loại tài khoản (**Học sinh** hoặc **Phụ huynh**), điền họ tên, email, số điện thoại và mật khẩu (tối thiểu 8 ký tự gồm chữ hoa, chữ thường, số, ký tự đặc biệt) rồi gửi đăng ký.
3. Mở email nhận **mã OTP 6 chữ số**, nhập vào màn hình xác thực và xác nhận để kích hoạt tài khoản.

`[Chèn Hình 60: Giao diện Đăng ký tài khoản & Xác thực OTP 6 chữ số qua Email]`

**Bước 3 – [Học sinh] Thiết lập Cơ sở, Điểm mục tiêu & Tạo Mã liên kết Phụ huynh**
1. Bấm **"Đăng nhập"** bằng tài khoản Học sinh vừa kích hoạt, sau đó bấm vào **Avatar góc trên bên phải** → **"Cài đặt tài khoản"** (*Cài đặt Tài khoản & Hồ sơ Năng lực*).
2. Kiểm tra **Cơ sở đăng ký**, nhập **Điểm mục tiêu** (300–1200) rồi bấm **"Lưu Thay Đổi Hồ Sơ"**.
3. Tại mục **"Mã Liên Kết Học Bạ Của Học Sinh"**, sao chép hoặc bấm biểu tượng làm mới (**"Tạo mã liên kết mới"**) để sinh **Mã liên kết 6 ký tự** (hiệu lực 24 giờ) và gửi cho Phụ huynh.

`[Chèn Hình 61: Cài đặt tài khoản Học sinh – Chọn Cơ sở, Điểm mục tiêu & Mã liên kết 6 ký tự]`

**Bước 4 – [Phụ huynh] Liên kết tài khoản con**
1. Đăng nhập tài khoản **Phụ huynh** để vào trang **"Tổng quan đồng hành"**.
2. Bấm nút **"+ Liên kết thêm con"** trên thanh công cụ (hoặc dùng khung liên kết hiển thị ngay cho tài khoản Phụ huynh mới).
3. Nhập **mã liên kết 6 ký tự**, chọn mối quan hệ (*Ba*, *Mẹ* hoặc *Người giám hộ*) rồi bấm **"Liên Kết Ngay"**. Thẻ thông tin của con sẽ hiển thị ngay trên bảng tổng quan.

`[Chèn Hình 62: Cổng Phụ huynh – Modal Liên kết tài khoản con bằng mã 6 ký tự]`

**Bước 5 – [Phụ huynh] Thanh toán học phí PayOS VietQR & Kiểm tra Hóa đơn điện tử**
1. Chọn mục **"Học phí & Lịch sử giao dịch"** trên menu trái.
2. Kiểm tra banner Đợt tuyển sinh đang mở cùng danh sách khóa học của cơ sở con, sau đó bấm **"Nộp Học Phí Qua PayOS"** tại gói học tương ứng.
3. Quét mã **VietQR** bằng ứng dụng ngân hàng bất kỳ. Sau 1–3 giây, Webhook PayOS xác nhận thành công, mở khóa toàn bộ lộ trình của con và lưu biên lai tại mục **"Lịch Sử Đăng Ký & Hóa Đơn Điện Tử Thực Tế"**.

`[Chèn Hình 63: Cổng Phụ huynh – Thanh toán PayOS VietQR & Lịch sử hóa đơn điện tử]`

---

### 3.3 Luồng 2 (Workflow 2) – Khảo Sát Đầu Vào 30 Câu, Xếp Lớp Cơ Sở & Sinh Lộ Trình Cá Nhân

- **Mục đích**: Đo năng lực gốc của học sinh trên 4 miền V-ACT, tự động khởi tạo lộ trình học theo thứ tự tiên quyết và xếp lớp kèm lịch học tuần không trùng phòng.
- **Vai trò tham gia**: Học sinh (Student), Hệ thống Practice/AI, Quản lý cơ sở (Academic Manager).

**Bước 1 – [Học sinh] Làm bài Khảo sát Chẩn đoán 30 câu**
1. Đăng nhập tài khoản **Học sinh** → mở nhóm **"Kiểm tra & Thi thử"** trên menu trái → chọn **"Đánh giá đầu vào"** (hoặc bấm **"Bắt đầu đánh giá"** trên thẻ khởi đầu tại **"Tổng quan Học tập"**).
2. Đọc quy chế bài thi (30 câu hỏi, 45 phút trên các miền Ngôn ngữ, Toán/Logic, Giải quyết vấn đề) và bấm **"Bắt Đầu Làm Bài Kiểm Tra"**.
3. Chọn đáp án từng câu; dùng bảng câu hỏi bên phải để chuyển nhanh hoặc gắn cờ câu phân vân (đáp án tự lưu tạm nếu tải lại trang). Hoàn tất xong bấm **"Nộp bài"** và xác nhận.

`[Chèn Hình 64: Cổng Học sinh – Giao diện làm bài Đánh giá đầu vào 30 câu]`

**Bước 2 – [Học sinh] Xem điểm quy đổi & Biểu đồ Radar 4 miền**
1. Sau khi nộp bài, xem trang kết quả gồm điểm quy đổi (`/1200`), biểu đồ **Radar 4 miền**, danh sách kỹ năng yếu cần ưu tiên và mức lớp đề xuất.
2. Chuyển sang mục **"Lộ trình của tôi"** để xem dàn kiến thức đã khởi tạo.

`[Chèn Hình 65: Cổng Học sinh – Kết quả Đánh giá đầu vào & Biểu đồ Radar 4 miền]`

**Bước 3 – [Học sinh] Xem Lộ trình học cá nhân hóa (DAG)**
1. Chọn **"Lộ trình của tôi"** trên menu trái.
2. Quan sát các chặng học được sắp xếp theo môn/chương kèm phần trăm độ làm chủ (`P(L)`) và các kỹ năng đã thành thạo được hệ thống tự động cắt tỉa.
3. Dùng các bộ lọc (*Ưu tiên học*, *Chưa đánh giá*, *Đã đạt*) để chọn chặng cần học trước.

`[Chèn Hình 66: Cổng Học sinh – Lộ trình của tôi (Cây kiến thức DAG)]`

**Bước 4 – [Quản lý cơ sở] Chạy Xếp lớp Ma trận 4×3 & Xếp lịch học tuần**
1. Đăng nhập **Academic Manager** → mở **"Xếp lớp Đầu vào & Phân cụm AI"**.
2. Bấm **"Chạy Mô Phỏng Ma Trận 12 Lớp (Preview)"** để xem trước phân bổ 4 Miền × 3 Cấp bậc (bảo toàn học sinh cũ và tự tách lớp nếu vượt 20 HS/lớp), sau đó bấm **"Phê Duyệt & Xuất Bản 12 Lớp (Publish)"**.
3. Sang mục **"Lớp học, Lịch học & Phân công GV"**, gán Giảng viên cho từng lớp (**"Xác Nhận Phân Công"**) và thêm khung lịch phòng học hằng tuần. Nếu trùng phòng hoặc trùng giờ giảng viên, hệ thống chặn lưu ngay (`409 Conflict`).

`[Chèn Hình 67: Giao diện Quản lý cơ sở – Xếp lớp Ma trận 4×3 & Xếp lịch phòng học]`

**Bước 5 – [Học sinh] Xem lớp được xếp & Thời khóa biểu Offline**
1. Quay lại cổng **Học sinh** → mở **"Thời khóa biểu & Điểm danh"**.
2. Kiểm tra tên lớp được phân công, phòng học, giảng viên phụ trách và lịch các buổi chữa đề offline sắp tới.

`[Chèn Hình 68: Cổng Học sinh – Lớp được xếp & Thời khóa biểu buổi học Offline]`

---

### 3.4 Luồng 3 (Workflow 3) – Học Thích Ứng P-L-A-R, Gia Sư AI Socratic & Kiểm Duyệt Tri Thức

- **Mục đích**: Dẫn dắt học sinh tự học đạt chuẩn thành thạo qua 4 bước P-L-A-R, Gia sư AI gợi mở và Sổ tay lỗi sai SM-2, đồng thời giúp Giảng viên và Giám đốc Học thuật biên soạn học liệu & kiểm soát độ chính xác của AI.
- **Vai trò tham gia**: Học sinh (Student), Gia sư AI Socratic, Giảng viên (Teacher), Giám đốc Học thuật (Academic Director).

**Bước 1 – [Học sinh] Hoàn thành P-L-A-R Bước 1 (Preview) & Bước 2 (Learn)**
1. Từ **"Lộ trình của tôi"**, chọn một chặng đang mở khóa để vào không gian học P-L-A-R.
2. Tại **Bước 1 (Preview)**, làm 3 câu hỏi khởi động nhanh và nộp bài để mở khóa phần lý thuyết.
3. Tại **Bước 2 (Learn)**, đọc tóm tắt lý thuyết và xem tối thiểu **80%** thời lượng video bài giảng; thanh tiến độ video chuyển xanh và mở khóa Bước 3.

`[Chèn Hình 69: Cổng Học sinh – Học P-L-A-R Bước Preview & Learn (Rào cản 80% Video)]`

**Bước 2 – [Học sinh] Hoàn thành P-L-A-R Bước 3 (Apply) & Bước 4 (Reflect)**
1. Tại **Bước 3 (Apply)**, làm lần lượt các câu hỏi thích ứng ZPD (hoặc luyện nhanh tại mục **"Luyện tập"** trên menu trái). Nộp dưới 5 giây sẽ hiện cảnh báo đoán mò (không cộng độ làm chủ); sai 3 câu liên tiếp mở **Gói cứu trợ (Remedial)**.
2. Khi độ làm chủ đạt **85%**, chuyển sang **Bước 4 (Reflect)**, hoàn thành phần tổng kết và bấm **"Hoàn Thành Chặng & Mở Khóa Chặng Kế Tiếp"**.

`[Chèn Hình 70: Cổng Học sinh – Học P-L-A-R Bước Apply (ZPD / Remedial) & Hoàn thành Reflect]`

**Bước 3 – [Học sinh] Hỏi Gia sư AI Socratic**
1. Khi gặp câu khó, bấm **"Hỏi Gia sư AI"** ngay dưới đề bài (hoặc bấm **"Gia sư AI"** trên menu trái).
2. Nhập câu hỏi hoặc chọn gợi ý nhanh. AI stream từng bước gợi mở bám theo kiến thức SGK mà không tiết lộ chữ cái đáp án (`A/B/C/D`).
3. Nếu phát hiện đề bài có sai sót, bấm **"Báo lỗi & Đổi câu"** để gửi phản hồi cho giảng viên rà soát.

`[Chèn Hình 71: Cổng Học sinh – Khung chat Gia sư AI Socratic gợi mở từng bước]`

**Bước 4 – [Học sinh] Ôn Sổ tay lỗi sai theo lịch SM-2**
1. Chọn **"Lịch sử làm bài"** trên menu trái và mở tab **"Sổ Tay Câu Làm Sai & Lịch Nhắc Ôn Tập Định Kỳ"** (*Sổ tay ôn tập thông minh*).
2. Làm các câu hỏi biến thể tương đương đến hạn. Trả lời đúng tự động giãn chu kỳ (`1 → 3 → 7 ngày`, đạt **`MASTERED`** sau 3 lần đúng liên tiếp); trả lời sai tự reset về `1 ngày`.

`[Chèn Hình 72: Cổng Học sinh – Sổ tay lỗi sai & Ôn tập biến thể SM-2]`

**Bước 5 – [Giảng viên → Giám đốc Học thuật] Kiểm duyệt câu hỏi báo lỗi & Tri thức Gia sư AI**
1. **Giảng viên**: Mở **"Kiểm duyệt gia sư AI"** trên menu trái để rà soát các câu hỏi hoặc gợi ý AI vừa bị học sinh báo lỗi ở Bước 3 (`"Báo lỗi & Đổi câu"`), xác minh sai sót và gửi đề xuất hiệu chỉnh lời giải/bẫy tư duy.
2. **Giám đốc Học thuật**: Mở **"Kiểm duyệt Gia sư AI"**, đối soát đề xuất của giảng viên và phê duyệt bản ghi đè chính thức để kho tri thức RAG cập nhật ngay cho các phiên học tiếp theo.

`[Chèn Hình 73: Giảng viên & Giám đốc Học thuật – Kiểm duyệt câu hỏi báo lỗi & Tri thức AI]`

---

### 3.5 Luồng 4 (Workflow 4) – Thi Thử V-ACT 120 Câu Giám Sát & Hậu Kiểm Liêm Chính

- **Mục đích**: Mô phỏng kỳ thi ĐGNL ĐHQG-HCM chuẩn 120 câu / 150 phút có giám sát trình duyệt và cho phép Giảng viên hậu kiểm các bài thi bất thường trước khi chốt điểm.
- **Vai trò tham gia**: Học sinh (Student), Hệ thống Proctoring, Giảng viên (Teacher).

**Bước 1 – [Học sinh] Chọn đề, Cấp quyền Webcam & Vào chế độ Toàn màn hình**
1. Mở nhóm **"Kiểm tra & Thi thử"** trên menu trái và chọn **"Thi thử V-ACT"**.
2. Chọn đề thi chuẩn **120 câu / 150 phút**, cấp quyền **Webcam** ở bước kiểm tra thiết bị rồi bấm **"Bắt Đầu Thi Thử (120 Câu)"** để khóa toàn màn hình và bắt đầu đếm ngược thời gian.

`[Chèn Hình 74: Cổng Học sinh – Kiểm tra Webcam & Bắt đầu Thi thử 120 câu]`

**Bước 2 – [Học sinh] Làm bài thi thử 120 câu có giám sát**
1. Di chuyển và làm bài qua 3 phần thi (40 Ngôn ngữ, 30 Toán/Logic, 50 Giải quyết vấn đề) bằng bảng câu hỏi trong khi hệ thống chụp ảnh webcam nén (`< 300 KB`) định kỳ dưới nền.
2. Không chuyển tab hoặc thoát toàn màn hình — mỗi lần vi phạm sẽ hiện hộp thoại cảnh báo (**"Quay Lại Toàn Màn Hình & Tiếp Tục Thi"**) và tăng bộ đếm (`1/3`, `2/3`, `3/3`). Vượt quá 3 lần vi phạm, bài thi tự chuyển sang trạng thái **`UNDER_REVIEW`** khi nộp.

`[Chèn Hình 75: Cổng Học sinh – Phòng thi 120 câu Toàn màn hình & Cảnh báo vi phạm]`

**Bước 3 – [Học sinh] Nộp bài & Xem bảng điểm 3 phần (hoặc Thông báo chờ hậu kiểm)**
1. Bấm **"Nộp bài"** → **"Nộp bài & Chấm điểm"** trong hộp thoại xác nhận (hoặc hệ thống tự nộp khi hết 150 phút).
2. Với bài hợp lệ (`<= 3` lần rời tab), xem ngay điểm 3 phần (`/400`, `/300`, `/500`) và chi tiết câu sai (tự đẩy vào Sổ tay lỗi sai). Bài bị cắm cờ sẽ hiển thị thông báo **`UNDER_REVIEW`** chờ Giảng viên kiểm tra.

`[Chèn Hình 76: Cổng Học sinh – Kết quả 3 phần thi thử / Thông báo UNDER_REVIEW]`

**Bước 4 – [Giảng viên] Hậu kiểm bài thi bị cắm cờ**
1. Đăng nhập **Giảng viên** → mở **"Lớp học & Tiến độ"** → chuyển sang tab **"Kiểm Tra Bài Thi Bất Thường"**.
2. Bấm vào bài thi ở trạng thái **`UNDER_REVIEW`** để mở cửa sổ đối soát gồm mốc thời gian rời tab và chuỗi ảnh webcam đã ghi nhận.
3. Nhập biên bản giải trình và bấm **"Xác nhận Công nhận Bài thi"** để công bố điểm chính thức hoặc **"Xác nhận Hủy Bài thi Vi phạm"** để hủy bài thi.

`[Chèn Hình 77: Cổng Giảng viên – Modal Hậu kiểm Proctoring (Ảnh Webcam & Chốt kết quả)]`

---

### 3.6 Luồng 5 (Workflow 5) – Phân Tích Năng Lực, Chữa Đề Nhóm Nhỏ & Cảnh Báo Sớm 3 Bên

- **Mục đích**: Chuyển hóa dữ liệu tự học online thành dự báo điểm, bản đồ nhiệt năng lực lớp học, buổi chữa đề nhóm nhỏ 3–5 học sinh và vòng lặp xử lý cảnh báo sớm 3 cấp trên toàn hệ thống.
- **Vai trò tham gia**: Background Workers hệ thống, Học sinh, Phụ huynh, Giảng viên, Quản lý cơ sở, Giám đốc Học thuật, Quản trị viên.

**Bước 1 – [Học sinh & Phụ huynh] Xem Dự báo điểm 95% SEM & Tiến độ học tập**
1. **Học sinh**: Mở **"Báo cáo học tập"** trên menu trái để xem khoảng điểm dự báo V-ACT (độ tin cậy 95% SEM), biểu đồ tiến bộ và danh sách chuyên đề ôn tập ưu tiên.
2. **Phụ huynh**: Mở **"Tổng quan đồng hành"** và **"Tiến độ & Kết quả của con"** (trên Web hoặc Companion Mobile App) để theo dõi chỉ số sẵn sàng thi, giờ tự học trong tuần, điểm thi gần nhất và thông tin liên hệ giảng viên.

`[Chèn Hình 78: Dự báo điểm 95% SEM (Học sinh) & Bảng theo dõi tiến độ (Phụ huynh Web/Mobile)]`

**Bước 2 – [Giảng viên] Xem Heatmap lớp học, Chia nhóm 3–5 HS & Phát phiếu bài tập**
1. Đăng nhập **Giảng viên** → mở **"Lớp học & Tiến độ"** → tab **"Tiến Độ Học Tập Theo Chuyên Đề"**.
2. Chọn lớp phụ trách để xem Ma trận nhiệt năng lực và nhận diện các chuyên đề màu đỏ/vàng dưới 50% độ làm chủ.
3. Bấm nút màu vàng **"Xếp Nhóm Học Tập (3–5 Em)"**, sau đó bấm **"Tự Động Xếp Nhóm Theo Chuyên Đề"** để gom học sinh có chung lỗ hổng thành từng bàn 3–5 em và phát phiếu ôn tập chuyên biệt cho buổi chữa đề offline.

`[Chèn Hình 79: Cổng Giảng viên – Bản đồ nhiệt lớp học & Chia nhóm 3–5 HS phát phiếu bài tập]`

**Bước 3 – [Giảng viên] Điểm danh buổi học Offline**
1. Mở **"Thời khóa biểu & Điểm danh"** trên menu trái và bấm **"Điểm danh"** tại buổi học tương ứng.
2. Đánh dấu trạng thái từng học sinh (**Có mặt**, **Đi muộn**, **Vắng mặt**, **Nghỉ có phép**) rồi bấm **"Lưu điểm danh"**. Học sinh vắng không phép từ 2 buổi trở lên sẽ tự động sinh cảnh báo chuyên cần.

`[Chèn Hình 80: Cổng Giảng viên – Màn hình Điểm danh buổi học Offline]`

**Bước 4 – [Giảng viên → Quản lý cơ sở & Phụ huynh] Xử lý Cảnh báo sớm 3 cấp**
1. **Giảng viên**: Mở **"Lớp học & Tiến độ"** → tab **"Học Sinh Cần Hỗ Trợ"**, xem các cảnh báo Cấp 1–2 (`YELLOW`, `RED`, `UNREALISTIC_GOAL`), nhập ghi chú kèm cặp và cập nhật trạng thái.
2. **Quản lý cơ sở**: Với cảnh báo quá hạn (> 7 ngày) hoặc Cấp 3, mở **"Cảnh báo Cấp 3 & Họp 3 bên"**, xem lịch sử học tập và tạo/xác nhận lịch họp 3 bên.
3. **Phụ huynh**: Mở **"Cảnh báo & Trao đổi Giáo viên"** để đọc nội dung cảnh báo, xem trao đổi từ giảng viên và xác nhận tham gia buổi họp 3 bên.

`[Chèn Hình 81: Xử lý Cảnh báo sớm 3 cấp (Giảng viên, Quản lý cơ sở & Phụ huynh)]`

---

### 3.7 Luồng 6 (Workflow 6) – Xuất Bản Học Liệu Chuyên Môn & Quản Trị Hệ Thống Đa Cơ Sở

- **Mục đích**: Xây dựng và xuất bản khung chương trình DAG, sách giáo khoa và ngân hàng đề thi chuẩn V-ACT, đồng thời giám sát chất lượng liên cơ sở và quản trị định danh/thanh toán toàn hệ thống.
- **Vai trò tham gia**: Giảng viên (Teacher), Giám đốc Học thuật (Academic Director), Quản trị viên (Administrator).

**Bước 1 – [Giảng viên & Giám đốc Học thuật] Biên soạn Khung chương trình DAG & Sách giáo khoa (SGK)**
1. Mở **"Khung chương trình"** (Giảng viên) hoặc **"Quản lý Khung Chương trình"** (Giám đốc Học thuật) để quản lý môn, chương, kỹ năng và liên kết tiên quyết (hệ thống kiểm tra DAG không chu trình bằng thuật toán Tarjan).
2. Mở nhóm **"Sách giáo khoa (SGK)"** để nạp tài liệu PDF (**"2. Nạp Tài Liệu SGK"**), biên tập nội dung chuẩn hóa (**"3. Studio Biên Soạn SGK"**) và xuất bản bản chính thức tại **"1. Sách Giáo Khoa Chuẩn"**.

`[Chèn Hình 82: Quản lý Khung chương trình DAG & Studio biên soạn Sách giáo khoa (SGK)]`

**Bước 2 – [Giảng viên & Giám đốc Học thuật] Tách đề PDF & Xuất bản Ngân hàng đề (AI Bloom)**
1. Mở nhóm **"Đề thi & AI Bloom"** trên menu trái → chọn **"2. Parse PDF & AI Bloom"** để tải đề PDF thô lên cho hệ thống tự động tách câu hỏi và gán nhãn mức độ Bloom.
2. Hiệu chỉnh chi tiết tại **"3. Studio Biên Soạn Đề"**, sau đó phê duyệt xuất bản đề thi đầu vào hoặc đề thi thử 120 câu vào **"1. Kho Đề & Xem Đề Thi"**.

`[Chèn Hình 83: Tách đề PDF, gán nhãn AI Bloom & Xuất bản Kho đề thi chính thức]`

**Bước 3 – [Giám đốc Học thuật & Quản trị viên] Giám sát liên cơ sở & Quản trị IAM**
1. **Giám đốc Học thuật**: Mở **"Tổng quan Các Cơ sở"**, xem bảng đối sánh **Tất cả các cơ sở (`ALL`)** (chế độ chỉ đọc) và bấm **"Xem lớp cơ sở này"** để soi chi tiết từng chi nhánh (bấm **"Quay lại Tất cả các cơ sở"** để quay về).
2. **Quản trị viên (Admin)**: Mở **"Quản trị Định danh & IAM"** (cùng **"Giám sát Đa Cơ sở (Multi-Campus)"** / **"Đối soát Cổng Thanh toán PayOS"**) để cấp phát tài khoản đa vai trò, quản lý RBAC/cơ sở và đối soát giao dịch thanh toán.

`[Chèn Hình 84: Đối sánh Liên cơ sở (Giám đốc Học thuật) & Giao diện Quản trị IAM (Admin)]`

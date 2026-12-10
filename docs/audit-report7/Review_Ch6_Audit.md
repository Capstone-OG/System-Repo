# Đánh Giá Chuyên Sâu Chương VI: Release Package & User Guides (Chuẩn Đồ Án SE – FPT)

> **Phạm vi rà soát**: Toàn bộ nội dung chữ **Chapter VI – Release Package & User Guides** (dòng `2196–2531` trong [Report7_Final Project Report.md](./Report7_Final%20Project%20Report.md)), đối chiếu trực tiếp với `docker-compose.yml`, `.env.example`, `Scripts/`, `docs/SQL/SQL.sql`, `Sidebar.jsx` và các modal/page trong `V-Eval-Web_Client`.

---

## 1. Điểm sai lệch / mâu thuẫn với hệ thống thật

| # | Vị trí | Nội dung hiện tại | Sai lệch so với hệ thống thật | Mức độ |
| :-: | :--- | :--- | :--- | :---: |
| 1 | **`2.1 System Requirements` (dòng `2228`)** | `Database & Cache`: `PostgreSQL 16 with pgvector (Supabase), Redis 7` | **Không dùng Redis 7**: Trong `docker-compose.yml` và toàn bộ 5 service .NET 9 không có container/package Redis; hệ thống dùng **`.NET IMemoryCache`** (in-memory caching cho heatmap). | **Cao** |
| 2 | **`2.2.1 Setting up Database` (dòng `2244`)** | Chỉ liệt kê 4 schema: `(v_eval_identity, v_eval_content, v_eval_practice, v_eval_ai)` | `SQL.sql` thực tế có **6 schemas / 63 tables**, bị thiếu **`v_eval_enrollment`** (PayOS & CourseRegistrations) và **`v_eval_outcome`** (`UC49` Post-Exam Outcomes). | **Cao** |
| 3 | **`1. Deliverable Package` (dòng `2210`)** | `FA26SE090_Test_Report.xlsx (244 test cases across 7 modules)` | Sau khi bổ sung `UC49` (`STU_77`, `STU_78`, `DIR_31`, `MGR_23`), tổng UAT test cases hiện là **`248 test cases`** (và tổng automated tests trong repo là `269`). | **Trung bình** |
| 4 | **`2.2.2` Biến môi trường `.env` (dòng `2250`)** | Bảo copy `.env.example` ở root để điền `GEMINI_KEY_1..4`, `BREVO_SMTP_KEY`, `DATABASE_URL`, `PayOS` | File `.env.example` ở root thực tế **chỉ có 3 biến** (`GEMINI_API_KEY`, `GOOGLE_API_KEY`, `OPENAI_API_KEY`). Các cấu hình `DATABASE_URL`, `BREVO_SMTP_KEY`, và `PayOS` (`ClientId`, `ApiKey`, `ChecksumKey`) nằm ở cấu hình/env của từng service tương ứng và đồng bộ qua `sync_config.bat` / `sync_config.sh`. | **Trung bình** |
| 5 | **`3.7 Step 2` Tên menu Đề thi (dòng `2520–2521`)** | `"Đề thi & AI Bloom"`, `"2. Parse PDF & AI Bloom"`, `"3. Studio Biên Soạn Đề"`, `"1. Kho Đề & Xem Đề Thi"` | Trong `Sidebar.jsx` thực tế, nhóm menu là **`"Kho Đề Thi"`** gồm 3 mục con: **`"1. Kho Đề"`**, **`"2. Phân Tích Đề"`**, **`"3. Studio Biên Soạn"`**. | **Trung bình** |
| 6 | **`3.2 Step 2 & 5`, `3.4 Step 4`, `3.5 Step 1 & 3` Nhãn UI** | `click "Đăng ký"`, `"Nộp Học Phí Qua PayOS"`, `"Lịch Sử Đăng Ký & Hóa Đơn Điện Tử Thực Tế"`, `"Bắt Đầu Thi Thử (120 Câu)"`, `Click "Lịch sử làm bài"` để mở SM-2 | Trong code thật: tab đăng ký là **`"Đăng ký mới"`** (`AuthModal.jsx`); trang học phí dùng **`"Thanh toán chuyển khoản QR"`** và **`"Lịch Sử Giao Dịch & Biên Lai Học Phí"`** (`TuitionPaymentView.jsx`); Student có mục riêng **`"Sổ tay lỗi sai (SM-2)"`** (`Sidebar.jsx`); nút thi thử là **`"Bắt đầu làm bài"`** và modal nộp bài là **`"Xác Nhận Nộp Bài Thi Thử?"`** (`MockAssessmentPage.jsx`). | **Trung bình** |
| 7 | **`1. Deliverable Package` Mobile App (dòng `2207`)** | Liệt kê `v-eval-mobile-app` ngang hàng các repo trong `All Services/` | Trong workspace `All Services/` hiện chỉ có 6 repo (`V-Eval-Gateway`, `Identity`, `Content`, `Practice`, `Ai_Engine`, `Web_Client`); nên ghi chú rõ Mobile App là repo companion read-only tách rời, không nằm trong `docker-compose.yml`. | **Nhẹ** |

---

## 2. Điểm thiếu hoặc viết dư / lỗi cấu trúc Google Docs

1. **Thiếu hướng dẫn sử dụng `UC49 – Post-Exam Outcome Tracking` trong `3. User Manual`**:
   - Bảng Role ở `3.1` (dòng `2298–2303`) và các Workflow ở `3.6–3.7` chưa nhắc tới màn hình **`"Kết quả thi thật ĐGNL"`** (`"Cập nhật điểm thi thật"` cho Student) và **`"Đánh giá Hiệu quả Đào tạo"`** (cho Academic Manager theo cơ sở và Academic Director toàn trường, ẩn thống kê khi `N < 5`).
2. **Sai cấp Heading (`#` thay vì `##`)**:
   - Các mục `1. Deliverable Package`, `2. Installation Guides`, `3. User Manual` đang dùng `#` ngang cấp với `# VI. Release Package & User Guides`, cần hạ xuống `Heading 2` trong Google Docs.
3. **Sót ký tự escape Markdown (`\`)**:
   - Có nhiều dấu `\` dư từ quá trình xuất Markdown (`https\://`, `v\_eval\_identity`, `\<= 3`, `\> 7`, `1\.`), cần xóa sạch trước khi dán vào Google Docs.

---

## 3. Các đoạn cần chỉnh sửa (Copy dán thẳng vào Google Docs)

### A. Sửa `1. Deliverable Package` (dòng `7` của bảng)

> | 7 | Test Cases Document | `FA26SE090_Test_Report.xlsx` (248 test cases across 7 modules); `FA26SE090_Unit_Test.xlsx` (155 documented unit test cases across 18 functions, aligned with 269 automated tests) |

---

### B. Sửa `2.1 System Requirements` (dòng `Database & Cache`)

> | Database & Cache | PostgreSQL 16 with pgvector (6 schemas / 63 tables), `.NET IMemoryCache` | Managed Supabase PostgreSQL 16 + `.NET IMemoryCache` |

---

### C. Sửa `2.2.1 Setting up Database` (bước 2)

> 2. Clone `System-Repo` from GitHub (`https://github.com/Capstone-OG/System-Repo`) and execute `docs/SQL/SQL.sql` against the database to create the 6 isolated schemas (`v_eval_identity`, `v_eval_content`, `v_eval_enrollment`, `v_eval_practice`, `v_eval_outcome`, `v_eval_ai`) and 63 tables.

---

### D. Sửa `2.2.2 Setting up Backend & AI Microservices` (bước 2)

> 2. Copy `.env.example` to `.env` at the root directory (`cp .env.example .env`) and configure AI keys (`GEMINI_API_KEY`, optional `GOOGLE_API_KEY`, `OPENAI_API_KEY`). Configure service-specific settings (`DATABASE_URL` / PostgreSQL connection strings, `BREVO_SMTP_KEY`, and PayOS credentials `ClientId`, `ApiKey`, `ChecksumKey` in `V-Eval-Practice_Service`) and run `sync_config.bat` (Windows) or `./sync_config.sh` (Linux) when syncing shared settings.

---

### E. Sửa & bổ sung trong `3. User Manual`

1. **Mục `3.2 Step 2` (bước 1)**:
   > 1. Go to `https://veval.io.vn` and click `"Đăng ký mới"` in the authentication modal.

2. **Mục `3.2 Step 5` (bước 2–3)**:
   > 2. Review the active academic term banner and the campus course list, then select `"Thanh toán chuyển khoản QR"` on the selected course package.
   > 3. Scan the displayed VietQR code with any Vietnamese banking app and complete the transfer. Within 1–3 seconds, PayOS IPN confirms payment, unlocks the student's full roadmap, and adds the receipt under `"Lịch Sử Giao Dịch & Biên Lai Học Phí"`.

3. **Mục `3.4 Step 4` (bước 1)**:
   > 1. Click `"Sổ tay lỗi sai (SM-2)"` on the left sidebar (or open the `"Sổ Tay Câu Làm Sai & Lịch Nhắc Ôn Tập Định Kỳ"` tab in `"Lịch sử làm bài"`).

4. **Mục `3.5 Step 1` (bước 2) & `Step 3` (bước 1)**:
   > **Step 1 – [Student] Select Exam, Grant Webcam & Start Fullscreen Mode**
   > 2. Select an official 120-question / 150-minute mock exam, grant browser Webcam permission during the pre-exam check, and click `"Bắt đầu làm bài"` to enter fullscreen mode and start the countdown timer.
   >
   > **Step 3 – [Student] Submit & View Score Breakdown**
   > 1. Click `"Nộp bài"` and confirm in the `"Xác Nhận Nộp Bài Thi Thử?"` modal (or wait for the 150-minute timer to expire).

5. **Mục `3.6` — Bổ sung `Step 5` cuối Workflow 5 (`Post-Exam Outcome Tracking – UC49`)**:
   > **Step 5 – [Student, Academic Manager & Academic Director] Record & Evaluate Official V-ACT Outcomes**
   > 1. Student: Open `"Kết quả thi thật ĐGNL"` on the left sidebar, click `"Cập nhật điểm thi thật"`, select the exam phase (`Đợt 1` / `Đợt 2`), exam date, and official score (0–1200), then save to compare against baseline and forecast snapshots.
   > 2. Academic Manager & Academic Director: Open `"Đánh giá Hiệu quả Đào tạo"` to inspect cohort score gains (campus-scoped for Manager; cross-campus read-only for Director). Aggregate statistics are automatically suppressed when a cohort has fewer than 5 records (`N < 5`).

6. **Mục `3.7 Step 2` (bước 1–2)**:
   > 1. Expand `"Kho Đề Thi"` on the left sidebar and open `"2. Phân Tích Đề"` to upload raw exam PDFs for automated question extraction and Bloom-level tagging.
   > 2. Refine questions in `"3. Studio Biên Soạn"`, then approve and publish official diagnostic or 120-question mock exams in `"1. Kho Đề"`.

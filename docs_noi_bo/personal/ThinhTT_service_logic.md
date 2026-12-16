# TỔNG HỢP LOGIC NGHIỆP VỤ & HÀM CỐT LÕI THEO TỪNG SERVICE - THINHTT

> [!IMPORTANT]
> **Tác giả**: Trần Thái Thịnh (`ThinhTT` / `Thinhtran2412`)  
> **Mục đích**: Tài liệu tra cứu nhanh phục vụ bảo vệ & nghiệm thu kiến trúc — tổ chức **mỗi thẻ `<details>` là 1 Service**, loại bỏ toàn bộ địa chỉ file, tập trung 100% vào **bài toán nghiệp vụ, cách xử lý logic và các hàm/endpoint/handler cốt lõi**.

---

<details>
<summary>1. V-Eval AI Engine (Ingestion, Vision OCR, Curriculum AI & Vector Store)</summary>

### A. Bài toán nghiệp vụ phụ trách
- Bóc tách tự động sách giáo khoa GDPT 2018 (PDF scan/vector/Word) thành cây phân cấp **Miền tri thức -> Chương -> Bài -> Dạng bài** kèm 4 khối sư phạm (Bloom L1–L4, 4 bước giải KaTeX, bẫy sai lầm, mẹo Casio).
- Bóc tách & tự động giải (Auto-Solve) đề thi ĐGNL 120–150 câu từ PDF, gắn ảnh cắt theo tọa độ không gian và phân loại câu hỏi vào đúng node kỹ năng.
- Nạp tri thức SGK quy mô lớn (tối đa 250MB) bất đồng bộ theo cơ chế **HTTP 202 Accepted + Resumable Checkpoint**, cắt đoạn gối đầu (Sliding Window Chunking) và lập chỉ mục vector 768 chiều vào PostgreSQL (`pgvector`).

### B. Cách xử lý logic nghiệp vụ & kỹ thuật nổi bật
1. **Vision OCR 2 tầng & tối ưu băng thông**:
   - Nếu PDF là ảnh scan: bốc trực tiếp `RawBytes` nhị phân, giải mã bằng `SkiaSharp` không cần render lại.
   - Nếu PDF vector: render ảnh nhẹ (`56 DPI` cho bóc tách giáo trình, `96 DPI` cho trang scan lỗi font InDesign), nén JPEG `52–62%` (< 50KB/ảnh) và lấy mẫu trang đều giữ 2 đầu mút (`Uniform Sampling`).
   - Cache cục bộ theo mã băm **SHA-256** (`Single-Pass CryptoStream` tính hash ngay trong 1 lượt đọc-ghi) để chống nạp trùng và tiết kiệm 100% token.
2. **Chống sập đa tầng (Multi-Key & Multi-Cloud Cascade Failover)**:
   - Xoay vòng Multi-Key + Multi-Model Gemini: lỗi `401/403/429` đổi API Key; lỗi `500/503/504` hạ Model nhẹ hơn; toàn bộ Gemini sập thì chuyển tiếp sang OpenAI (`gpt-4o-mini` / `o3-mini`); đề thi còn có tầng 3 chạy offline bằng `PdfPig`.
   - Che API Key bằng `MaskKey` khi ghi log và gắn timeout kép bằng `CreateLinkedTokenSource`.
3. **Bảo vệ JSON & chuẩn hóa KaTeX 2 tầng**:
   - **Tầng A (Trước & trong Deserialize)**: gọt markdown fences, sửa trailing comma, escape kép LaTeX bằng State Machine Tokenizer, vá ngoặc cắt cụt (`SanitizeAndRepairGeminiJson`, `RepairTruncatedJson`), dự phòng `JsonNode` lỏng lẻo (`TryParseCurriculumFromLooseJson`) và quét Regex (`ExtractCurriculumViaRegex`).
   - **Tầng B (Sau Deserialize)**: phục hồi ký tự điều khiển ASCII bị nuốt, bảo vệ khối `[MATH_GRAPH]`/`[VARIATION_TABLE]` bằng placeholder trước khi chuẩn hóa KaTeX (`NormalizeCurriculumLatex`).
4. **Chống đứt gãy ngữ cảnh RAG (Chunk Boundary)**:
   - Cắt trượt gối đầu `CHUNK_SIZE = 1000`, `CHUNK_OVERLAP = 200`, lưu tức thời từng trang vào DB (`SavePageChunkAsync`) để nạp tiếp từ trang dừng nếu mạng ngắt, và mở rộng ngữ cảnh lân cận `chunk_index - 1`, `chunk_index + 1` khi truy xuất.

### C. Bảng hàm & endpoint cốt lõi

| Hàm / Endpoint chính | Logic nghiệp vụ xử lý |
| :--- | :--- |
| `ExtractCurriculumAsync` | Điều phối tổng thể bóc tách giáo trình từ PDF/DOCX/Text: kiểm tra cache SHA-256, trích ảnh Vision 56 DPI, xoay vòng Gemini Multi-Key/Model, kiểm định Quality Gate (`>= 3` dạng bài) và failover sang OpenAI. |
| `AnalyzePatternAsync` & `GeneratePatternQuestionsAsync` | Phân tích chuyên sâu từng Dạng bài (4 khối sư phạm, phân tách STEM có Casio vs Xã hội không Casio) và sinh câu hỏi trắc nghiệm 4 lựa chọn bám sát kỹ năng. |
| `ExtractDownscaledPageImages` & `TryLoadPreIngestedTextFromCache` | Cắt lát ảnh 2 tầng tối ưu dung lượng bằng `SkiaSharp` và tái sử dụng kết quả đã bóc tách theo mã băm SHA-256. |
| `SanitizeAndRepairGeminiJson`, `TryParseCurriculumFromLooseJson`, `ExtractCurriculumViaRegex`, `NormalizeCurriculumLatex` | Chuỗi 2 tầng chống vỡ JSON khi LLM sinh LaTeX và chuẩn hóa công thức Toán/Hóa, bảo vệ thẻ đồ thị trước khi trả cho Frontend. |
| `ParsePdfAsync` & `ParseExamWithPageBatchedVisionAsync` | Bóc tách đề thi 3 tầng (Gemini Vision theo lô 2 trang -> OpenAI Vision -> Local `PdfPig` offline), hợp nhất lô trang chống trùng lặp (`MergeBatchExamResults`, `ScoreQuestionQuality`). |
| `MapImagesToExam` & `ClassifyQuestionsToNodesAsync` | So khớp tọa độ không gian (Bounding Box) gắn ảnh cắt từ PDF vào đúng câu hỏi/đoạn đọc hiểu và phân loại câu hỏi vào đúng node kỹ năng GDPT 2018. |
| `POST /api/ai-engine/curriculum/extract`, `/analyze-pattern`, `/generate-questions` | Nhóm Minimal API tiếp nhận đa phương thức (file upload / JSON text), kiểm thực đầu vào và quản lý vòng đời `Stream` an toàn. |
| `POST /api/ai-engine/textbooks/upload-pdf`, `GET /jobs/{jobId}`, `GET /active-job`, `GET /checkpoint/{fileHash}` | Tiếp nhận file SGK tới 250MB, tính SHA-256 Single-Pass, tách tác vụ nền độc lập DI Scope (`IServiceScopeFactory`), trả ngay `HTTP 202 Accepted` và cung cấp polling tiến độ thời gian thực. |
| `GetOrCreateSourceAsync`, `SavePageChunkAsync`, `SaveTextbookAndChunksAsync`, `GetChunksBySourceIdAsync` | Quản lý bảng cha-con `KnowledgeSources` & `KnowledgeVectorChunks` theo Transaction ACID (tự `RollbackAsync` khi lỗi), hỗ trợ Resumable Checkpoint và truy xuất ngữ cảnh liên trang. |
| `GenerateEmbeddingAsync` & `UpsertVectorAsync` / `SearchSimilarAsync` | Tạo vector 768 chiều và truy vấn tương đồng cosine bằng `pgvector` trên PostgreSQL. |
| `ChatSocraticTutor` & `IndexTheoreticalDocument` (gRPC) | Streaming gợi mở Socratic từng bước (`IAsyncEnumerable<string>`) và lập chỉ mục tài liệu lý thuyết nội bộ qua gRPC. |

</details>

---

<details>
<summary>2. V-Eval Content Service (Curriculum Tree, Ngân hàng Câu hỏi & Kho Đề thi)</summary>

### A. Bài toán nghiệp vụ phụ trách
- Quản trị toàn bộ cây khung chương trình GDPT 2018 (Miền năng lực -> Chương -> Bài -> Dạng bài + điều kiện tiên quyết DAG + học liệu + câu hỏi).
- Quản trị trọn vòng đời **Ngân hàng câu hỏi** theo `SkillId`, 6 mức độ Bloom (L1–L6), độ phân hóa IRT và **Kho đề thi** (đề Full Mock, đề khảo sát `DIAGNOSTIC`, đề luyện môn/chuyên đề, phiếu bài tập thích ứng).
- Cung cấp 5 RPC gRPC tốc độ cao cho các service khác (`Practice Service`) lấy cây kỹ năng, đáp án chấm điểm và đề luyện tập.

### B. Cách xử lý logic nghiệp vụ & kỹ thuật nổi bật
1. **Tối ưu Supabase Egress (> 95% băng thông) & chống Cartesian Explosion**:
   - Tách 3 truy vấn độc lập + `QuerySplittingBehavior.SplitQuery` + `.AsNoTracking()`, ghép cây trên RAM bằng `Dictionary` độ phức tạp `O(1)`.
   - Chạy `GroupBy(q => q.SkillId)` ngay trong PostgreSQL để lấy tổng số lượng + duy nhất 1 `SampleQuestionId` đại diện thay vì tải toàn bộ ngân hàng câu hỏi.
   - Cache toàn cây vào `IMemoryCache` (TTL 30 phút) kết hợp **Double-Checked Locking bằng `SemaphoreSlim(1, 1)`** chống Thundering Herd; tự động hủy cache (`ContentCacheKeys.InvalidateCatalog`) ngay khi có thay đổi CRUD.
2. **Đóng gói phiếu bài tập thích ứng (Core Flow 2)**:
   - Tự động chọn câu hỏi theo danh sách `SkillIds` và dải độ khó Bloom (`minBloomLevel..maxBloomLevel`), cô lập môn học/ngôn ngữ (`IsContentLanguageMismatch`), chống câu hỏi Tiếng Anh lọt vào đề Toán/Văn.
3. **Chuẩn hóa dữ liệu JSON linh hoạt**:
   - Bộ chuyển đổi `FlexibleCharJsonConverter` xử lý an toàn trường `CorrectOption` nhận cả chuỗi `"A"`, `"A."` hay ký tự `'A'` không gây lỗi deserialization.

### C. Bảng hàm & endpoint cốt lõi

| Hàm / Endpoint / Handler chính | Logic nghiệp vụ xử lý |
| :--- | :--- |
| `GetCurriculumTreeQueryHandler` | Dựng cây phân cấp 3 tầng tối ưu Egress (>95%), cô lập môn/chương, lọc ngôn ngữ qua `SubjectTaxonomyHelper` và ghép bằng `Dictionary`. |
| `CurriculumController` (`GetCurriculumTree`, `ImportCurriculum`, `UpdatePattern`, `CreateNode`/`UpdateNode`/`DeleteNode`) | Quản trị CRUD toàn cây chương trình, giữ RAM Cache 30 phút bằng `SemaphoreSlim(1, 1)` và đồng bộ dữ liệu từ SGK Studio. |
| `CreateQuizExamCommandHandler` (`POST /api/content/exams/quiz`) | Đóng gói tự động phiếu bài tập thích ứng từ `SkillIds` và khoảng mức Bloom phục vụ giao bài cho nhóm vi mô hoặc học sinh yếu kỹ năng. |
| `ImportMockExamCommandHandler`, `PublishMockExamCommandHandler`, `DeleteMockExamCommandHandler`, `GetMockExamsQueryHandler`, `GetMockExamByIdQueryHandler` | Quản trị trọn vòng đời đề thi: import đề từ AI Engine (Passages, câu đơn, ảnh, đáp án), duyệt xuất bản (`Published`), xóa và truy xuất chi tiết đề. |
| `CreateQuestionCommandHandler`, `UpdateQuestionCommandHandler`, `DeleteQuestionCommandHandler`, `GetQuestionByIdQueryHandler`, `GetQuestionsBySkillQueryHandler` | Quản trị CRUD ngân hàng câu hỏi theo `SkillId`, độ khó Bloom L1–L6 và tham số phân hóa IRT (`itemDiscriminationA`, `discriminationTier`, `discriminationReason`) — kết nối trực tiếp với AI Studio. |
| `GetDiagnosticTest` (`GET /api/content/diagnostic-test`) | Truy xuất đề khảo sát năng lực đầu vào (`DIAGNOSTIC`) cân bằng 4 miền kiến thức từ CSDL thực tế. |
| `GetSkillsTree`, `GetQuestionsByDifficulty`, `GetExamAnswerKey`, `GetQuestionDetail`, `GetMilestoneQuiz` (gRPC) | Cung cấp 5 RPC nội bộ tốc độ cao cho `Practice Service` chấm điểm, lấy đề chặng PLAR và dựng đồ thị tiên quyết. |
| `ResolveDomainCode`, `InferSubjectName`, `IsContentLanguageMismatch` | Chuẩn hóa mã môn học/miền năng lực và phát hiện câu hỏi lạc ngôn ngữ. |
| `FlexibleCharJsonConverter` | Tự động chuẩn hóa dữ liệu đáp án `CorrectOption` về đúng 1 ký tự `A/B/C/D` khi parse JSON. |

</details>

---

<details>
<summary>3. V-Eval Practice Service (Core Flow 2, PLAR, Chấm điểm, Cảnh báo sớm & PayOS)</summary>

### A. Bài toán nghiệp vụ phụ trách
- Chấm bài khảo sát đầu vào (`SubmitDiagnostic`), cập nhật năng lực kỹ năng theo mô hình **Bayesian Knowledge Tracing (BKT)** và khởi tạo lộ trình cá nhân hóa **PLAR** (4 pha học tập + ZPD chọn câu hỏi thích ứng).
- Phân cụm học sinh trong lớp thành các **nhóm vi mô (Micro-Groups)** cùng lỗ hổng kỹ năng để giảng viên giao phiếu bài tập bổ trợ hàng loạt.
- Quản lý sổ tay câu sai ôn tập ngắt quãng **SM-2**, quét cảnh báo sớm học sinh có nguy cơ tụt lại (`BR-04`), quản lý lớp/lịch học, lịch sử thi thử và luồng thanh toán học phí **PayOS VietQR**.

### B. Cách xử lý logic nghiệp vụ & kỹ thuật nổi bật
1. **Phân cụm lớp học theo lỗ hổng chung (`ClassMicroClusterer`)**:
   - Gom nhóm học sinh có chung kỹ năng yếu (`mastery < ngưỡng`), tính mức độ ưu tiên can thiệp và gợi ý đúng kỹ năng cần bồi dưỡng cho từng cụm.
2. **Chấm điểm & đồng bộ BKT + Sổ tay câu sai (`SubmitDiagnosticCommandHandler`, `MistakeNotebook`)**:
   - Lấy bảng đáp án chuẩn qua gRPC từ `Content Service`, chấm điểm chính xác theo từng miền năng lực, cập nhật xác suất thành thạo BKT và tự động đưa câu làm sai vào `MistakeNotebook` kèm lịch ôn SM-2 (`IntervalDays`, `EaseFactor`, `NextReviewAt`).
3. **Giao phiếu bài tập nhóm vi mô (`AssignGroupWorksheetCommandHandler`)**:
   - Gọi `Content Service` tạo phiếu quiz thích ứng theo các kỹ năng yếu của cụm, sau đó phân phát đồng loạt cho toàn bộ học sinh trong nhóm vi mô và gửi thông báo.
4. **Cảnh báo sớm tự động & Thanh toán PayOS VietQR**:
   - Background Worker quét định kỳ học sinh có chuỗi điểm thấp / bỏ học để phát cảnh báo sớm cho Giảng viên & Phụ huynh.
   - Tích hợp PayOS VietQR tạo link/mã QR thanh toán thực tế, xác thực webhook chữ ký HMAC và mở khóa trạng thái kích hoạt học tập tự động.

### C. Bảng hàm & handler cốt lõi

| Hàm / Handler / Worker chính | Logic nghiệp vụ xử lý |
| :--- | :--- |
| `ClusterWeakStudents` (`ClassMicroClusterer`) | Thuật toán gom nhóm vi mô học sinh trong lớp có chung lỗ hổng kỹ năng để giảng viên can thiệp theo nhóm thay vì đại trà. |
| `SubmitDiagnosticCommandHandler` | Chấm bài khảo sát đầu vào qua đáp án gRPC, tính điểm 4 miền năng lực, cập nhật BKT mastery và khởi tạo dữ liệu phân tích năng lực ban đầu. |
| `AssignGroupWorksheetCommandHandler` | Điều phối tạo phiếu bài tập thích ứng từ `Content Service` và giao đồng loạt cho tập học sinh trong nhóm vi mô. |
| `RecordMistake` & `ApplySm2Review` (`MistakeNotebook`) | Lưu trữ câu làm sai, ghi chú lỗi tư duy và tính chu kỳ nhắc ôn tập ngắt quãng theo thuật toán SuperMemo-2 (SM-2). |
| `GenerateRoadmapCommandHandler`, `RoadmapApprovalWorkflow`, `MilestoneBinder` | Sinh lộ trình cá nhân hóa PLAR dựa trên kết quả đầu vào & đồ thị tiên quyết DAG, gắn học liệu/kỹ năng cho từng chặng và hỗ trợ giảng viên phê duyệt lộ trình. |
| `ZpdQuestionSelector` & Stage Handlers | Chọn câu hỏi trong vùng phát triển gần (ZPD) theo xác suất BKT hiện tại và điều phối vòng lặp 4 pha học tập trên từng chặng PLAR. |
| `EarlyWarningSweepWorker`, `EarlyWarningSweepService`, `NotificationDispatcher` | Quét định kỳ phát hiện học sinh có nguy cơ tụt lại theo quy tắc BR-04 và phát thông báo đa kênh. |
| `CreatePayOsPaymentLink`, `HandlePayOsWebhook`, `GetTuitionQuote` | Tính báo giá gói học phí ĐGNL, tạo giao dịch PayOS VietQR, xác thực chữ ký webhook và kích hoạt quyền học tự động. |
| `BktEngineTests` | Bộ kiểm thử đơn vị xác minh công thức cập nhật xác suất thành thạo BKT khi học sinh trả lời đúng/sai liên tiếp. |

</details>

---

<details>
<summary>4. V-Eval Gateway (YARP Reverse Proxy, Bảo mật JWT Claims, Rate Limiting & Tracing)</summary>

### A. Bài toán nghiệp vụ phụ trách
- Đóng vai trò điểm vào duy nhất (Single Entry Point) định tuyến toàn bộ lưu lượng API tới 4 microservice (`Identity`, `Content`, `Practice`, `AI Engine`).
- Xác thực JWT tập trung tại biên mạng, trích xuất Claims thành header nội bộ tin cậy, giới hạn lưu lượng chống spam/DDoS và gắn mã truy vết `X-Correlation-Id` xuyên suốt toàn hệ thống.

### B. Cách xử lý logic nghiệp vụ & kỹ thuật nổi bật
1. **Tiêm Claims an toàn chống giả mạo (`ClaimsHeaderTransform`)**:
   - **Xóa sạch** mọi header nhạy cảm (`X-User-Id`, `X-User-Email`, `X-User-Roles`, `X-Campus-Id`) do client cố tình gửi lên trước khi gán lại giá trị xác thực từ JWT Token hợp lệ -> chặn tuyệt đối tấn công Header Spoofing.
2. **Giới hạn tần suất phân tầng (`RateLimiterExtensions`)**:
   - Phân tách hạn ngạch theo nhóm endpoint (Auth chống brute-force đăng nhập/OTP, AI chống đốt token, API chuẩn cho nghiệp vụ thường), trả mã `429 Too Many Requests` chuẩn hóa.
3. **Truy vết đầu-cuối (`CorrelationIdMiddleware`)**:
   - Tự động tái sử dụng hoặc sinh mới `X-Correlation-Id` (GUID) cho mỗi request, gắn vào `LogContext` và trả lại trong response header để tra cứu log xuyên microservice.

### C. Bảng hàm & middleware cốt lõi

| Hàm / Middleware chính | Logic nghiệp vụ xử lý |
| :--- | :--- |
| `Apply` (`ClaimsHeaderTransform` & `GatewayTransformProvider`) | Strip toàn bộ header `X-User-*` từ client (chống giả mạo danh tính), sau đó trích xuất Claims từ JWT đã xác thực để truyền xuống downstream microservices. |
| `AddGatewayRateLimiting` (`RateLimiterExtensions`) | Thiết lập chính sách Rate Limiter phân tầng (Fixed/Sliding Window) bảo vệ các endpoint Auth, AI và nghiệp vụ cốt lõi. |
| `InvokeAsync` (`CorrelationIdMiddleware`) | Sinh/chuyển tiếp `X-Correlation-Id` xuyên suốt chuỗi request-response và đẩy vào ngữ cảnh ghi log tập trung. |
| `AddGatewayAuthentication`, `GlobalExceptionMiddleware`, `RequestLoggingMiddleware` | Xác thực JWT Bearer tập trung, bắt ngoại lệ toàn cục trả về chuẩn RFC7807 và ghi nhật ký thời gian phản hồi từng tuyến YARP. |

</details>

---

<details>
<summary>5. V-Eval Identity Service (IAM, Cấp phát Tài khoản, OTP Email & Liên kết Phụ huynh)</summary>

### A. Bài toán nghiệp vụ phụ trách
- Quản lý định danh, xác thực JWT + Refresh Token, phân quyền 6 vai trò (`STUDENT`, `PARENT`, `TEACHER`, `ACADEMIC_MANAGER`, `ACADEMIC_DIRECTOR`, `ADMIN`) và quản lý danh mục cơ sở đào tạo.
- Cấp phát tài khoản nội bộ, Soft Delete (`ToggleStatus`), quy trình Quên mật khẩu 3 bước bằng OTP 6 số qua Brevo SMTP, kiểm thực email DNS MX và liên kết 2 chiều Phụ huynh – Học sinh.
- Cung cấp gRPC nội bộ tra cứu nhanh thông tin người dùng/cơ sở cho các service khác.

### B. Cách xử lý logic nghiệp vụ & kỹ thuật nổi bật
1. **Result Pattern chuẩn hóa (`Result<T>`)**:
   - Đóng gói kết quả nghiệp vụ thành công/thất bại (`Success`/`Failure`, mã lỗi, thông điệp) xuyên suốt tầng Application, tránh ném Exception cho luồng lỗi nghiệp vụ thông thường.
2. **Kiểm thực Email đa tầng & OTP thực tế**:
   - Kiểm tra định dạng RFC 5322, tự động phát hiện và gợi ý sửa lỗi gõ phổ biến (`@mail.com` -> `@gmail.com`), tra cứu bản ghi DNS MX thực tế trước khi cho đăng ký/cấp tài khoản.
   - Gửi email OTP 6 số thực tế qua Brevo SMTP (`MailKit`, STARTTLS port 587) với thời hạn hiệu lực ngắn và đối soát 3 bước (`ForgotPassword` -> `VerifyResetOtp` -> `ResetPassword`).
3. **Liên kết Phụ huynh – Học sinh an toàn**:
   - Sinh mã học sinh tất định dạng `VE-XXXXXX` (`ComputeStudentAccountCode`), cho phép phụ huynh nhập mã gửi yêu cầu kết nối và học sinh/hệ thống xác nhận 2 chiều.

### C. Bảng hàm & handler cốt lõi

| Hàm / Endpoint / Handler chính | Logic nghiệp vụ xử lý |
| :--- | :--- |
| `ProvisionUserCommandHandler` | Cấp phát tài khoản mới theo vai trò & cơ sở, kiểm tra trùng email, mã hóa mật khẩu an toàn và khởi tạo profile tương ứng (`Student`/`Teacher`/`Director`/`Parent`). |
| `AuthController` (`ValidateEmail`, `Register`, `VerifyAccount`, `Login`, `RefreshToken`, `ForgotPassword`, `VerifyResetOtp`, `ResetPassword`) | Xử lý trọn vòng đời xác thực JWT, làm mới phiên đăng nhập và quy trình đặt lại mật khẩu 3 bước qua OTP 6 số. |
| `UsersController` (`GetCurrentUser`, `GetUsers`, `ProvisionUser`, `ToggleStatus`, `UpdateProfile`, `ChangePassword`, `ConnectParentByCode`) | Quản trị danh sách người dùng, Soft Delete bật/tắt trạng thái hoạt động, cập nhật hồ sơ cá nhân và liên kết phụ huynh. |
| `SendRegistrationOtpEmailAsync` & `SendForgotPasswordOtpEmailAsync` | Gửi email OTP thực tế qua Brevo SMTP Relay (`MailKit` STARTTLS 587) bằng template HTML chuẩn thương hiệu. |
| `ValidateFormatAndRules` & `ValidateEmailComprehensiveAsync` | Kiểm thực định dạng email, gợi ý sửa typo domain và xác minh bản ghi DNS MX trực tuyến. |
| `GetStudentParentLinkOverview`, `ConnectParentByCode`, `CreateParentLinkRequest`, `RespondParentLinkRequest` | Quản lý trạng thái và luồng yêu cầu kết nối 2 chiều giữa tài khoản Phụ huynh và Học sinh. |
| `ComputeStudentAccountCode` & `GetByEmailWithRolesAsync` | Sinh mã định danh học sinh `VE-XXXXXX` và truy vấn gộp User + Role + Profile. |
| `IdentityGrpcService` | Cung cấp RPC nội bộ trả về hồ sơ người dùng, vai trò và cơ sở cho `Practice Service` và `Content Service`. |

</details>

---

<details>
<summary>6. V-Eval Web Client (React 19, Studio SGK, Kho Đề AI, Sổ tay Học sinh & 6 Cổng Vai trò)</summary>

### A. Bài toán nghiệp vụ phụ trách
- Xây dựng giao diện React 19 phân tách độc lập 6 cổng vai trò (`STUDENT`, `PARENT`, `TEACHER`, `ACADEMIC_MANAGER`, `ACADEMIC_DIRECTOR`, `ADMIN`) đảm bảo cô lập tuyệt đối (`rolePageIsolation`).
- Xây dựng **Studio SGK & Kho Đề Thi**: tra cứu cây chương trình, nạp PDF Vision AI, trình soạn thảo học thuật toàn màn hình (KaTeX, MathLab, bảng biến thiên, bảng/biểu đồ), AI sinh câu hỏi lưu thẳng DB và AI sinh câu hỏi trực tiếp trong đề đang soạn.
- Xây dựng **Không gian Học sinh phong cách Sổ tay**: lộ trình PLAR, phiếu bài tập hiển thị chuẩn bảng & biểu đồ Recharts, sổ tay câu sai SM-2, thanh toán PayOS VietQR và liên kết phụ huynh.
- Xây dựng **Tổng quan Quản trị viên** (dữ liệu & nhật ký hệ thống thực tế) và **Ma trận nhiệt Giảng viên** + phân cụm nhóm vi mô giao phiếu bổ trợ.

### B. Cách xử lý logic nghiệp vụ & kỹ thuật nổi bật
1. **Engine hiển thị Toán – Bảng – Biểu đồ không lỗi (`examParserUtils`, `examTextRepair`, `ExamRichContent`)**:
   - Sửa lỗi hỏng dòng bảng Markdown (`/[ \t]{2,}/g` giữ nguyên xuống dòng `\n`), bảo vệ dấu trị tuyệt đối `|x - A| + |x - B|` không bị nhận nhầm thành bảng Markdown nhiều cột.
   - Render đồng thời công thức KaTeX, bảng biến thiên (`VariationTable`), bảng 2 tầng (`rowspan`/`colspan`) và biểu đồ thống kê tương tác `Recharts` (có chiều cao cố định tránh lỗi 0px trong container linh hoạt).
2. **Tách bạch 2 luồng AI Sinh Câu Hỏi rõ ràng**:
   - **Luồng Ngân hàng DB** (`ExamBloomAiGeneratorTab`): lọc kỹ năng -> xem đúng nguồn `Ngân hàng DB` -> sinh câu hỏi 6 mức độ -> chỉnh sửa bằng **`Sửa Studio`** -> bấm **`Lưu vào DB`** gọi thẳng `POST /api/content/questions` (hoặc `PUT` khi sửa câu cũ) và reload kho ngay lập tức.
   - **Luồng Tạo đề trực tiếp** (`ExamAiQuestionGeneratorModal`): mở popup ngay trên đề đang soạn -> chọn kỹ năng, nhiều hình thức, phân bổ số câu trên nhiều mức độ cùng lúc -> AI sinh và chèn thẳng vào đề (`singleQuestions`) không nhảy sang trang khác; hỗ trợ phân loại `DIAGNOSTIC` và AI sinh lời giải tự động.
3. **API Client tự phục hồi phiên (`apiClient`)**:
   - Interceptor tự động gắn Bearer Token, hàng đợi chống gọi trùng khi nhiều request cùng gặp `401` (Single-Flight Refresh Token), tự động phát lại các request chờ sau khi làm mới token thành công.

### C. Bảng hàm & luồng xử lý cốt lõi

| Hàm / Thành phần chính | Logic nghiệp vụ xử lý |
| :--- | :--- |
| `apiClient` (Request/Response Interceptors & Refresh Queue) | Tự động đính kèm JWT, gom hàng đợi khi token hết hạn (`401`), gọi `RefreshToken` duy nhất 1 lần rồi phát lại toàn bộ request đang chờ. |
| `splitExamContentBlocks`, `isMarkdownTableLine`, `parseTwoTierMarkdownTable`, `stripMathForTableCheck` | Phân tách nội dung đề/lời giải thành khối văn bản KaTeX, bảng 2 tầng và biểu đồ; chặn nhận nhầm dấu trị tuyệt đối `|x - A|` trong toán học thành bảng. |
| `buildExamStudioPattern` & `applyExamStudioQuestionUpdate` | Cầu nối 2 chiều chuyển đổi câu hỏi đề thi / câu hỏi DB sang cấu trúc Studio toàn màn hình (KaTeX, đồ thị, đáp án A–D, độ phân hóa IRT) và ghi ngược kết quả sau khi lưu. |
| `handleGenerateBloomQuestions`, `handleSaveDraftToDb`, `handleSaveAllPendingToDb`, `handleStudioSaveSuccess` | Điều phối AI sinh câu hỏi theo 6 mức độ, kiểm duyệt/chỉnh sửa bằng Studio, insert trực tiếp vào Ngân hàng DB (`createQuestion`/`updateQuestion`) và tự động đồng bộ lại số lượng từng mức độ. |
| `handleGenerate`, `handleRegenerateSingle`, `insertDraftsIntoExam` (In-Exam AI Modal) | Sinh câu hỏi đa mức độ & nhiều hình thức ngay trong popup trên đề đang soạn, tạo lại từng câu riêng lẻ và chèn trực tiếp vào đề. |
| `handleAutoGenerateExplanations` | Tự động gọi AI viết lời giải chi tiết KaTeX cho toàn bộ câu hỏi chưa có lời giải trong đề và cập nhật đồng bộ cả câu đơn lẫn chùm đọc hiểu. |
| `useExamWorkspaceController` & `examStateBridge` | Quản lý trạng thái dùng chung xuyên suốt 3 trang Kho Đề (`exam-bank`, `exam-ingest`, `exam-studio`), giữ nguyên tiến trình polling PDF khi chuyển tab. |
| `VariationTable` & `HierarchicalMathPalette` | Vẽ bảng biến thiên giải tích tự động (chiều mũi tên, cực trị, tiệm cận) và cung cấp bảng chèn nhanh công thức Toán – Lý – Hóa cho Studio. |
| `ClassMicroGroupsModal` & `TeacherHeatmapProView` | Trực quan hóa ma trận nhiệt năng lực lớp học theo kỹ năng và điều phối giao phiếu bài tập bổ trợ hàng loạt cho từng nhóm vi mô. |
| `StudentRoadmapWorkspace`, `PlarNodeStudioPanel`, `MistakeNotebookSM2View` | Vận hành không gian học tập phong cách sổ tay: học theo chặng PLAR, làm phiếu bài tập hiển thị bảng/biểu đồ tương tác và ôn tập câu sai theo lịch SM-2. |
| `AdminDashboard`, `AdminAccountProvisioningView`, `ForgotPasswordModal`, `validateEmailFormat` | Hiển thị thống kê & nhật ký hệ thống thực tế, quản trị tài khoản Soft Delete, luồng quên mật khẩu OTP 6 ô và kiểm thực email DNS MX. |
| `StudentTuitionPaymentView`, `PayOsCheckoutModal`, `StudentParentLinkCard` | Thanh toán học phí VietQR PayOS polling tự động 3s mở khóa lộ trình và liên kết Phụ huynh – Học sinh qua mã `VE-XXXXXX`. |

</details>

---

<details>
<summary>7. CI/CD, Docker Compose & System Scripts (Hạ tầng Vận hành Toàn hệ thống)</summary>

### A. Bài toán nghiệp vụ phụ trách
- Điều phối khởi chạy đồng bộ toàn bộ hệ sinh thái 5 microservices + Frontend + Redis bằng Docker hoặc môi trường local Windows.
- Tự động hóa kéo code (`pull`), kiểm tra trạng thái & đẩy code hàng loạt (`push`) trên đa repository theo chuẩn an toàn Windows Batch.

### B. Cách xử lý logic & hàm/tác vụ chính

| Thành phần / Tác vụ chính | Logic nghiệp vụ xử lý |
| :--- | :--- |
| Cấu hình điều phối đa dịch vụ (`docker-compose`) | Dựng mạng nội bộ thống nhất kết nối `Gateway`, `Identity`, `Content`, `Practice`, `AI Engine`, `Web Client` và `Redis`, quản lý biến môi trường, cổng kết nối và thứ tự phụ thuộc (`depends_on`). |
| Tác vụ kéo đồng bộ đa repo (`pull`) | Quét tuần tự toàn bộ repository thành viên, kiểm tra nhánh hiện tại và thực thi kéo code an toàn không làm mất cấu hình cục bộ. |
| Tác vụ đẩy code đa repo (`push`) | Kiểm tra thay đổi trên từng repo, hỗ trợ commit/push đồng bộ theo quy chuẩn nhánh làm việc. |
| Tác vụ khởi chạy local (`run_local`) | Khởi động đồng thời các backend .NET, AI Engine và Vite Dev Server trên từng cửa sổ độc lập phục vụ phát triển và kiểm thử cục bộ. |

</details>

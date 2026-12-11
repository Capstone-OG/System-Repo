- ### Slide 7 — 6 luồng nghiệp vụ chính (Khôi & Lộc · 1.5 phút)

- ### **Luồng 1 – Chẩn đoán đầu vào (Khôi)**

""Nhóm em xin trình bày 6 luồng nghiệp vụ chính, đi theo đúng hành trình của một học sinh, Sau đây nhóm em xin đi s121111111111111212121âu vào từng luồng nghiệp vụ chính, 

"Nhóm em xin đi sâu vào **Luồng 1 – Chẩn đoán đầu vào**. Khi học sinh nộp bài 30 câu, hệ thống loại bỏ các câu khoanh lụi dưới 5 giây và đưa dữ liệu sạch vào mô hình **2PL IRT** ($P(\theta )=\frac{1}{1+{e}^{-a(\theta -b)}}$) để ước lượng năng lực thực dựa trên độ khó $b$ và độ phân biệt $a$. Ví dụ với em **Nguyễn Gia Bảo**, nhờ làm đúng câu khó $b=1.2,a=1.5$, năng lực Toán của em đạt $\theta =+1.15$, tương đương **82%** trên biểu đồ Radar 4 miền. Mời thầy cô xem phần demo của bạn Thịnh và Nhân." 

#### **Bước 1 – Chuẩn bị học liệu (hỗ trợ luồng 1, 2 · Thịnh)**

* ### Bước 0.1 — Tải tệp PDF đề 30 câu

* **Giao diện Web:** Phân Tích Đề  
* **Thao tác:** Tải tệp PDF đề 30 câu mẫu lên rồi bấm bắt đầu phân tích.  
    
* **Lời thoại:** *"Để có được nguồn kiến thức chuẩn mực cho học sinh thì trước đó em muốn cho các thầy các cô xem qua phần chuyển hoá tài liệu và đưa tài liệu này đi vào thực tế và mang đến cho học sinh một cách trực quan nhất*  
  *Ở vai trò Giám đốc học thuật, vì bộ SGK đã nạp sẵn nên em demo trực tiếp quy trình nạp tệp PDF đề 30 câu. AI tự động tách 30 câu hỏi để qua đó tương quan thấy được sách giáo khoa sẽ được nạp cho hệ thống như thế nào.*


* ### Bước 0.2 — Rà soát và hiệu chuẩn tham số 2PL IRT

* **Giao diện Web:** Studio Biên Soạn  
* **Thao tác:** Mở kết quả bóc tách, chỉnh nhanh độ khó (b) và độ phân biệt (a) của 1 câu hỏi.  
    
* **Lời thoại:** *"Nếu trong quá trình bóc tách dữ liệu AI mắc bất kì lỗi sai xót nào thì chính hệ thống sẽ hỗ trợ  Studio Biên Soạn, Giám đốc kiểm duyệt nội dung và có thể chỉnh sửa biên soạn trực tiếp nhằm mang độ chính xác và có trách nhiệm đến cho học sinh.*


* ### Bước 0.3 — Gắn vào DAG 4 tầng và xuất bản

* **Giao diện Web:** Đồ thị Tri thức DAG 4 Tầng → Kho Đề  
* **Thao tác:** Gắn đề/câu hỏi vào DAG 4 tầng (kiểm tra không vòng lặp Tarjan) rồi bấm Xuất bản.  
    
* **Lời thoại:** *"Đến với trọng tâm khung DAG 4 tầng thì đây chính là nơi chúng em hệ thống được toàn bộ kiến thức của mình bằng 1 hệ thống đã được phân loại sẵn các môn các dạng được chia theo chặng cụ thể để linh hoạt cho chính học sinh giúp học sinh có thể cải thiện được những điều mình còn thiếu sót mà không phải là 1 phần kiến thức chung chung và thiếu sự phân hoá nữa.*   
    
* *\-\> Tiếp theo em mời bạn Nhân demo tiếp phần chuẩn đoán năng lực đầu vào*

##### **Bước 2 – Thực hiện thi & Xem kết quả chẩn đoán 2PL IRT (Nhân)**

* **2.1 Tình huống học sinh mới vào làm bài (Tài khoản mới chưa thi)**  
  * **Giao diện Web:** Màn hình làm bài thi chẩn đoán 30 câu.  
  * **Thao tác:** Mở giao diện bài thi 30 câu (45 phút), thao tác thử chuyển tab để thấy cảnh báo và bấm chọn nhanh 1 câu dưới 5 giây.  
  * **Lời thoại (Nhân):** "Khi mới đăng ký, học sinh sẽ làm bài thi chẩn đoán 30 câu trong 45 phút. Trong lúc làm, nếu học sinh rời tab, hệ thống lập tức ghi nhận cảnh báo; đồng thời những câu trả lời quá nhanh dưới 5 giây cũng bị đánh dấu nghi ngờ khoanh lụi để loại bỏ nhiễu."  
* **2.2 Xem kết quả năng lực trên biểu đồ Radar 4 miền (Cửa sổ 2 – Học sinh Nguyễn Gia Bảo)**  
  * **Giao diện Web:** Tổng quan Học tập & Khảo thí & Chẩn đoán  
  * **Thao tác:** Chuyển sang tài khoản **Nguyễn Gia Bảo**, mở biểu đồ **Radar 4 miền** và bấm vào Lịch sử làm bài để chỉ rõ điểm quy đổi từng miền (Toán **82%** / $\theta =+1.15$, Đọc hiểu **48%** / $\theta =-0.45$, Khoa học **70%**, Giải quyết vấn đề **65%**).  
  * **Lời thoại (Nhân):** "Để tiết kiệm thời gian, em mở sẵn hồ sơ của bạn Nguyễn Gia Bảo đã hoàn thành bài chẩn đoán này. Từ dữ liệu bài làm 30 câu, mô hình 2PL IRT tính ra năng lực từng miền và vẽ thành biểu đồ Radar 4 miền như thầy cô đang thấy: Bảo rất mạnh Tư duy Toán học (82%), nhưng đang hổng phần Ngôn ngữ Đọc hiểu (48%). Chúng ta cũng có thể bấm vào lịch sử để xem chi tiết từng câu đúng sai. Đây là cơ sở dữ liệu đầu vào để sang Luồng 2, mời bạn Khôi trình bày cách hệ thống tính học phí và mở lộ trình cho Bảo."

\====================== **Hết Core 1** \======================

- ### **Luồng 2 – Thiết lập mục tiêu và kích hoạt lộ trình (Khôi)**

"**Luồng 2 – Thiết lập mục tiêu và kích hoạt lộ trình:** Học sinh đặt mục tiêu và đóng phí qua **PayOS**; hệ thống kiểm tra đồ thị kỹ năng, lược bỏ phần đã vững và xếp lớp.

* **Về học phí:** Hệ thống áp dụng **ngưỡng đóng cổng tuyển sinh 30% tiến độ**, tính đơn giá **300.000đ/buổi** cho chính khóa và ưu đãi **50% (150.000đ/buổi)** cho các buổi học bù kiến thức cũ theo công thức:  
  \$\$\\text{Học phí} \= (\\text{Buổi còn lại} \- \\text{Buổi miễn}\_{\\ge 85\\%}) \\times 300.000 \+ \\text{Buổi bù}\_{\< 70\\%} \\times 150.000\$\$  
  Với khóa chuẩn 40 buổi (trọn khóa 12 triệu): khóa mở từ **tháng 7 năm trước** đã chạy 80% nên hệ thống **đóng cổng** không cho ghép ngang. Còn em **Khánh Vy** (test đầu vào đạt chuẩn 25% và cần học 75% kỹ năng):  
  * Nếu vào **Đợt 1** (đã qua 12 buổi \= 30%, còn 28 buổi): em được miễn **7 buổi** trong 28 buổi còn lại và học bù **9 buổi** kiến thức hổng đã qua, đóng $21\times 300.000+9\times 150.000=7.650.000VNĐ$ — mức giá ưu đãi để khuyến khích học sinh ghép ngang lấp đầy các lớp mới khai giảng.  
  * Nếu vào **Đợt 2** (khóa mới 0%, còn nguyên 40 buổi): em được miễn thẳng **10 buổi** và không cần học bù, đóng $30\times 300.000=9.000.000VNĐ$ để học trọn vẹn từ đầu với giảng viên.  
* **Về gom nhóm K-Means:** Hệ thống gom các em cùng lỗ hổng kiến thức vào một lớp khi đăng ký, và tự động **đề xuất chuyển lên nhóm Nâng cao** nếu các bài test định kỳ sau đó đạt mức làm chủ trên 80%."

Ngay sau đây, mời thầy cô theo dõi bạn **Nhân** và bạn **Lộc** demo quy trình đóng phí, xếp lớp và kích hoạt lộ trình trên dữ liệu thực tế."

#### **Bước 3.1 – Cập nhật hồ sơ, kiểm tra cổng tuyển sinh & Xem bảng học phí (Nhân)**

* **Giao diện Web:** `Màn hình chọn khóa & Chờ kích hoạt học phí`  
* **Thao tác:**  
  1. Chỉ vào form thông tin mục tiêu của **Trần Ngọc Khánh Vy** (Trường nguyện vọng, thời gian học/ngày, ngày dự kiến thi).  
  2. Chỉ vào danh sách khóa học: chỉ rõ **Khóa 1 (mở từ tháng 7 năm trước)** đang hiển thị trạng thái *"Đã đạt 80% tiến độ – Đóng cổng tuyển sinh (vượt ngưỡng 30%)"*, còn **Khóa 2 (Khóa mới 40 buổi)** hiển thị mức phí đã tính toán sẵn là **9.600.000 VNĐ** (đã lược bỏ 8 buổi vững trên 85%).  
  3. Bấm thử vào tab *Lộ trình học* để thấy hệ thống báo khóa chưa kích hoạt.  
* **Lời thoại (Nhân):**  
  *"Sau khi có kết quả chẩn đoán đầu vào, bước tiếp theo học sinh cập nhật hồ sơ mục tiêu gồm trường nguyện vọng, thời gian học mỗi ngày và ngày dự kiến thi để hệ thống thiết kế lộ trình. Trên màn hình chọn khóa của bạn Khánh Vy, thầy cô có thể thấy rõ quy tắc nghiệp vụ mà bạn Khôi vừa nêu: **Khóa 1 mở từ tháng 7 năm trước** đã đi qua 80% chương trình nên hệ thống tự động đóng cổng nhận học viên. Vy chọn đăng ký **Khóa 2 (khóa mới)**, và sau khi trừ đi 8 buổi kiến thức em đã vững, mức học phí thực đóng được tính ra là **9.600.000 VNĐ**. Hiện tại khi chưa thanh toán thì toàn bộ lộ trình của Vy vẫn bị khóa."*

#### ***Bước 3.2 – Phụ huynh thanh toán học phí qua PayOS (Nhân)***

* ***Giao diện Web:** Học phí & Lịch sử giao dịch*  
* ***Thao tác:***  
  1. *Chuyển sang tài khoản phụ huynh của Khánh Vy là **Trần Văn Hải**.*  
  2. *Mở hóa đơn **9.600.000 VNĐ** (hiển thị chi tiết: Khóa tiêu chuẩn 40 buổi – Miễn giảm 8 buổi đạt chuẩn \= 32 buổi × 300.000đ).*  
  3. *Thực hiện xác nhận thanh toán qua cổng **PayOS** $\rightarrow$ trạng thái hóa đơn chuyển sang Đã thanh toán.*  
* ***Lời thoại (Lộc):***  
  *"Bây giờ em chuyển sang Cửa sổ 7 là tài khoản của phụ huynh Trần Văn Hải, ba của Khánh Vy. Phụ huynh xem được bảng kê chi tiết số buổi đã được lược bỏ và thực hiện đóng học phí **9.600.000 VNĐ** qua cổng thanh toán **PayOS**. Ngay sau khi PayOS xác thực giao dịch thành công, trạng thái hồ sơ của Khánh Vy lập tức chuyển sang sẵn sàng xếp lớp."*

#### **Bước 3.3 – Xếp lớp Ma trận 4×3 & Điều phối cơ sở (Lộc)**

* **Giao diện Web:** `Xếp lớp Đầu vào & Phân cụm AI` (tài khoản Academic Manager)
* **1. Happy Case — Bấm mô phỏng, giải thích quy đổi & xuất bản lớp:**
  * **Thao tác 1:** Bấm **Chạy Mô Phỏng Ma Trận 12 Lớp (Preview)** → Chỉ lần lượt vào cụm **Sử dụng Ngôn ngữ (DOM_LANG)** và **Toán & Tư duy Logic (DOM_MATH)** với 3 cấp lớp **Cơ bản 01**, **Tăng tốc 01**, **Nâng cao 01** trên màn hình.
  * **Lời thoại (Lộc):**
    *"Tại cơ sở Thủ Đức, sau khi học sinh hoàn tất học phí và bài test đầu vào 30 câu, Quản lý cơ sở bấm **Chạy Mô Phỏng Ma Trận 12 Lớp**. Từ chỉ số năng lực $\theta$ do 2PL IRT ước lượng, hệ thống dùng hàm Sigmoid `1 / (1 + e⁻ᶿ)` (chặn biên 5%–98%) quy đổi sang xác suất nắm vững từng kỹ năng rồi tính trung bình theo từng miền. Học sinh được phân vào đúng 3 ngưỡng: **dưới 50%** vào lớp **Cơ bản**, từ **50% đến dưới 75%** vào **Tăng tốc**, và từ **75% trở lên** vào **Nâng cao**. Như thầy cô thấy ở các thẻ trên màn hình, các lớp đều hiển thị độ nắm vững trung bình của miền và trạng thái **Đủ điều kiện mở lớp**; lúc này quản lý chỉ cần bấm **Phê Duyệt & Xuất Bản 12 Lớp** rồi **Gán Giáo Viên Phụ Trách**."*
* **2. Unhappy Case — Xử lý tràn sĩ số 20/20 HS:**
  * **Thao tác 2:** Chỉ vào badge **20/20 HS** và **+9 mới** ở lớp **Cơ bản 01** (hoặc mở nhanh modal **Xếp / Chuyển HS**).
  * **Lời thoại (Lộc):**
    *"Về kiểm soát sĩ số, hệ thống giới hạn mỗi lớp tối đa **20 học sinh**. Khi lớp **Cơ bản 01** đã chạm trần **20/20 HS**, nếu có thêm học sinh thứ 21 ở cùng trình độ, hệ thống không nhồi chung một lớp mà tự động tách sang lớp song song **Cơ bản 02** để đảm bảo chất lượng kèm cặp trên lớp."*

#### **Bước 3.4 – Lộ trình đã kích hoạt & Lược bỏ kỹ năng (Lộc)**

* **Giao diện Web:** Tài khoản học sinh (**Nguyễn Gia Bảo**) → `Lộ trình của tôi` (Cây tri thức)
* **1. Happy Case — Lược bỏ kỹ năng đã vững (≥ 85%) & Ghi chú giảng viên:**
  * **Thao tác 1:** Mở **Lộ trình của tôi**, chỉ vào các chặng màu xanh có nhãn **Đã vững** (`SKIPPED_PRUNED`) và khung **Định hướng từ Giáo viên phụ trách**.
  * **Lời thoại (Lộc):**
    *"Chuyển sang màn hình **Lộ trình của tôi** của em Nguyễn Gia Bảo ngay sau khi lộ trình được kích hoạt. Những kỹ năng Toán mà từ bài đầu vào Bảo đã đạt xác suất nắm vững từ **85% trở lên** được hệ thống tự động lược bỏ và gắn nhãn **Đã vững**, giúp em tiết kiệm thời gian để tập trung vào phần còn yếu như Đọc hiểu. Đồng thời trên màn hình hiển thị ngay **Định hướng từ Giáo viên phụ trách** gửi riêng cho em."*
* **2. Unhappy Case — Chặn học nhảy cóc (LOCKED):**
  * **Thao tác 2:** Bấm thử vào 1 chặng phía sau đang có trạng thái khóa (**LOCKED**).
  * **Lời thoại chuyển tiếp (Lộc):**
    *"Còn các chặng phía sau đều đang bị khóa (**LOCKED**) theo đồ thị tiên quyết DAG; học sinh bắt buộc hoàn thành chặng trước thì chặng kế tiếp mới mở, tránh tình trạng học nhảy cóc. Ngay sau đây, em xin trình bày tiếp **Luồng 3 – Học và luyện thi**."*

*\====================== **Hết Core 2** \======================*

- ### **Luồng 3 – Học và luyện thi (Lộc)**

**Lời thoại của Lộc (trình bày Slide Luồng 3 & dẫn vào Demo):**
"Tiếp theo, em xin trình bày **Luồng 3 – Học và luyện thi**, quy trình cốt lõi diễn ra hằng ngày của học sinh sau khi lộ trình đã được kích hoạt:
1. Đầu tiên, học sinh lựa chọn **học theo từng chặng P-L-A-R** hoặc **làm bài thi thử 120 câu**.
2. Nếu chọn học, hệ thống kiểm tra điều kiện tiên quyết của bài giảng trước khi cho phép truy cập; nếu chọn thi thử, hệ thống tự động khóa toàn màn hình và bật giám sát webcam trong suốt thời gian làm bài.
3. Trong quá trình luyện tập, hệ thống áp dụng vùng phát triển gần (**ZPD**) để chọn câu hỏi vừa sức, đồng thời mô hình **BKT** cập nhật xác suất làm chủ kỹ năng theo thời gian thực sau mỗi lượt trả lời.
4. Dựa trên kết quả này, nếu đạt ngưỡng làm chủ (≥ 85%), hệ thống mở khóa chặng kế tiếp; các câu làm sai được tự động nạp vào **Sổ tay SM-2** để nhắc ôn theo chu kỳ; còn bài thi có dấu hiệu bất thường sẽ bị gắn cờ để giảng viên hậu kiểm.
5. Cuối cùng, hệ thống đề xuất hoạt động học tiếp theo phù hợp nhất, tạo thành một vòng lặp học tập thích ứng khép kín.

Ngay sau đây, mời thầy cô theo dõi phần demo trực tiếp quy trình này trên giao diện Học sinh và Giảng viên do bạn **Nhân** và bạn **Khôi** thực hiện." 

  #### ***PHẦN B: DEMO THỰC TẾ TRÊN HỆ THỐNG (Nhân & Khôi · \~3 phút)***

  #### **Bước 4.1 – Luyện tập theo chu trình P-L-A-R & Cập nhật BKT (Nhân)**

* **Giao diện Web:** `Chi tiết Chặng học P-L-A-R`  
* **Thao tác:**  
  1. Mở một chặng học đang mở của **Nguyễn Gia Bảo**, chỉ vào 4 bước **P-L-A-R** (*Preview – Learn – Apply – Reflect*).  
  2. Trả lời thử 1 câu hỏi trong phần *Apply* và chỉ vào thanh tiến độ làm chủ kỹ năng nhảy số ngay lập tức (từ `78%` lên `86%`), đồng thời chỉ vào một chặng kế tiếp đang có biểu tượng **ổ khóa** (bị chặn do chưa đủ điều kiện tiên quyết).  
* **Lời thoại (Nhân):**  
  *"Trên màn hình của học sinh Gia Bảo, mỗi chặng học được tổ chức chặt chẽ theo chu trình **P-L-A-R** gồm 4 bước: Xem trước – Học kiến thức – Vận dụng – Củng cố. Khi Bảo làm bài tập, hệ thống chọn câu hỏi có độ khó vừa sức và dùng mô hình **BKT** mà bạn Lộc vừa nêu để cập nhật mức độ làm chủ kỹ năng ngay sau từng câu trả lời — như thầy cô thấy thanh tiến độ của Bảo vừa nhảy từ 78% lên **86%**, vượt ngưỡng 80% để mở chặng mới. Với những chặng chưa đủ điều kiện, hệ thống tự động khóa để đảm bảo học sinh nắm vững nền tảng trước khi học nâng cao."*

  ##### **Bước 4.2 – Báo lỗi câu hỏi ngay trong lúc học (Nhân · 0.5 phút · Cửa sổ 2: Học sinh Nguyễn Gia Bảo)**

* **Giao diện Web:** Nút `Báo lỗi & Đổi câu` ngay tại khung bài tập.  
* **Thao tác:** Bấm nút **Báo lỗi**, chọn lý do (ví dụ *"Sai đáp án hiển thị"*), nhập ghi chú ngắn và bấm gửi; câu hỏi lập tức được đổi sang câu khác tương đương để học sinh học tiếp không bị gián đoạn.  
* **Lời thoại (Nhân):**  
  *"Trong quá trình luyện tập, nếu học sinh phát hiện câu hỏi có sai sót về đề bài hoặc đáp án, em có thể bấm ngay nút **Báo lỗi & Đổi câu** tại đây. Hệ thống lập tức đổi sang câu khác để Bảo học tiếp, đồng thời đẩy phản ánh này về cho giảng viên hiệu chỉnh và Quản lý cơ sở phê duyệt."*

  ##### **Bước 4.3 – Ôn tập qua Sổ tay lỗi sai SM-2 (Thịnh)**

* **Giao diện Web:** `Lịch sử & Sổ tay lỗi sai`  
* **Thao tác:** Mở tab **Sổ tay lỗi sai**, chỉ vào danh sách các câu Bảo từng làm sai kèm cột **Lịch nhắc ôn SM-2** (ví dụ: *Mức độ nhớ: Khó – Nhắc lại sau 1 ngày / 3 ngày*) và bấm thử nút *Ôn tập ngay*.  
* **Lời thoại (Thịnh):**  
  *"Khi học sinh làm bài mà trả lời sai, hệ thống sẽ tự động gom hết về Sổ tay lỗi sai này và dùng thuật toán SM-2 để tự tính ngày nhắc ôn lại.* *Trên màn hình này tụi em chia làm 2 phần rất rõ:*  
> * *Phần ở trên là Ôn tập theo từng dạng bài — hệ thống gom sẵn các câu sai cùng một dạng lại với nhau, ví dụ như Toán hay Hóa đang có nhiều câu cần ôn lại lúc.*  
> * *Phần ở dưới là Danh sách chi tiết từng câu sai — ở đây học sinh lọc được câu nào Cần ôn / Đã thuộc, đặc biệt là lọc được theo nguyên nhân sai như Chưa vững lý thuyết, Đọc sót đề, kèm sẵn ngày hẹn ôn lại.*  
> * *\-\> Đi sâu hơn theo từng dạng bài thì học sinh sẽ được làm 1 danh sách những bài tập cùng dạng để bổ trợ kiến thức cho học sinh và làm đúng 3 câu liên tiếp trở lên thì học sinh sẽ được xem như đã hiểu bài*   
> * *\-\> vào sổ tay thì đây sẽ là nơi học sinh được xem xét kĩ hơn mình đã sai câu nào dạng nào và lời giải chi tiết cho câu đó , học sinh có thể tự note lại và xem xét lại những điểm mình đã sai như 1 dấu mốc trong hành trình học hỏi của mình*

  ##### **Bước 4.4 – Thi thử 120 câu & Giảng viên hậu kiểm bài bị gắn cờ (Thịnh)**

* **Giao diện Web:** `Hậu kiểm thi thử`  
* **Thao tác:**  
  1. Chuyển sang Cửa sổ 4 của giảng viên **Nguyễn Thành Nhân**, mở danh sách bài thi thử 120 câu.  
  2. Bấm vào hồ sơ thi của học sinh **Huỳnh Tấn Đạt** (đang có nhãn đỏ *"Bị gắn cờ bất thường"*).  
  3. Mở xem **Nhật ký vi phạm** (hiển thị chi tiết: *Rời tab trình duyệt 3 lần vào phút thứ 18, 34, 52*) và **Ảnh chụp webcam đối chiếu**, sau đó bấm **Xác nhận hậu kiểm**.  
* **Lời thoại (Thịnh):**  
  *"Bên cạnh việc học hằng ngày, học sinh sẽ làm các bài thi thử 120 câu mô phỏng kỳ thi thật. Trong suốt thời gian làm bài, hệ thống bật cơ chế giám sát tự động: nếu học sinh thoát tab quá 3 lần hoặc rời khỏi khung hình camera, hệ thống sẽ ghi nhận nhật ký, chụp ảnh webcam, tự động thu bài và gắn cờ cảnh báo.*   
    
* *Tại Cửa sổ 4 của giảng viên, em mở bài thi của học sinh **Huỳnh Tấn Đạt**, kiểm tra rõ thời điểm rời tab cùng ảnh chụp camera đính kèm và bấm **Xác nhận hậu kiểm** để chốt kết quả trung thực cho bài thi. Ngay sau đây, em xin chuyển tiếp sang **Luồng 4 – Gia sư AI Socratic**."*

\====================== **Hết Core 3** \======================

- ### **Luồng 4 – Gia sư AI (Khôi)**

"Tiếp theo, em xin trình bày **Luồng 4 – Gia sư AI**.

Trong quá trình học, khi gặp bài khó, học sinh gửi câu hỏi thắc mắc lên hệ thống. Ngay lập tức, Gia sư AI tiếp nhận và lọc kiểm duyệt nội dung đầu vào để chặn các câu hỏi ngoài phạm vi học tập hoặc cố tình hỏi thẳng đáp án. Với câu hỏi hợp lệ, hệ thống truy xuất kiến thức chuẩn từ bộ sách giáo khoa **GDPT 2018** thông qua **GraphRAG**, sau đó đưa câu trả lời qua **lớp kiểm định 2 tầng** để đảm bảo không bịa đặt kiến thức và không làm lộ lời giải cuối cùng. Cuối cùng, toàn bộ lịch sử hội thoại được lưu lại và các gợi ý tư duy được trả về từng bước theo thời gian thực để học sinh tự giải tiếp.

* Giao diện Web: cửa sổ Hỏi Gia sư AI  
* Lời thoại: Khi gặp bài khó, học sinh có thể mở Gia sư Socratic AI ngay tại câu hỏi này. Thay vì trả lời lan man, hệ thống truy xuất kiến thức chuẩn từ sách giáo khoa GDPT 2018 qua GraphRAG để đưa ra gợi ý định hướng bước đầu tiên.   
* Bây giờ em thử đóng vai học sinh lười suy nghĩ, nhắn xin thẳng đáp án luôn. Nhờ lớp kiểm định chống tiết lộ lời giải, gia sư kiên quyết từ chối cho đáp án cuối cùng và tiếp tục đặt câu hỏi gợi mở từng bước để học sinh tự tư duy. 

\====================== **Hết Core 4** \======================

### **CORE 5: LUỒNG 5 – PHÂN NHÓM VÀ HỖ TRỢ TRÊN LỚP**

#### **PHẦN A: MỞ ĐẦU LÝ THUYẾT, THUẬT TOÁN K-MEANS & DỮ LIỆU GOM NHÓM (Lộc · \~45 giây)**

*(Lộc trình bày slide Luồng 5 trước khi chuyển sang phần demo của Khôi và Lộc)*

**Lời thoại của Lộc (trình bày Slide Luồng 5 & dẫn vào Demo):**
"Tiếp theo, em xin trình bày **Luồng 5 – Phân nhóm và hỗ trợ trên lớp**, giúp kết nối dữ liệu tự học trực tuyến với hoạt động giảng dạy tại cơ sở:
1. Quy trình bắt đầu bằng việc thu thập đồng thời **kết quả làm bài** trên hệ thống và **dữ liệu điểm danh** chuyên cần tại lớp.
2. Khi giảng viên hoặc quản lý cơ sở truy cập, hệ thống xác thực phân quyền chặt chẽ theo đúng lớp học và chi nhánh phụ trách.
3. Sau khi xác nhận quyền, dữ liệu được tổng hợp thành **Bản đồ nhiệt năng lực (Heatmap)** để phát hiện nhanh các chuyên đề lớp đang yếu, đồng thời thuật toán **K-Means** gom các học sinh có lỗ hổng kiến thức tương đồng thành từng cụm.
4. Dựa trên các cụm gợi ý đó, giảng viên lưu thành từng nhóm nhỏ từ **3 đến 5 em** và giao phiếu bài tập chuyên biệt cho từng nhóm.
5. Cuối cùng, danh sách nhóm và phiếu bài tập được đồng bộ tức thì lên cả nền tảng Web và ứng dụng di động để học sinh, phụ huynh và giảng viên cùng theo dõi.

Ngay sau đây, mời thầy cô theo dõi bạn **Khôi** và em demo trực tiếp quy trình này trên giao diện Giảng viên và Quản lý cơ sở."

#### **PHẦN B: DEMO THỰC TẾ TRÊN HỆ THỐNG (Khôi & Lộc · \~2.5 phút)**

##### **Bước 6.1 – Bản đồ nhiệt lớp học (Khôi · 0.5 phút · Cửa sổ 4: Giảng viên Nguyễn Thành Nhân)**

* **Giao diện Web:** Lớp học & Tiến độ (chế độ Ma trận)  
* **Thao tác:**  
  1. Mở màn hình quản lý lớp của giảng viên **Nguyễn Thành Nhân**, chỉ rõ bộ lọc chỉ hiển thị đúng các lớp thầy Nhân phụ trách (cơ chế kiểm tra phân quyền).  
  2. Di chuột vào các ô **màu đỏ (dưới 50% làm chủ)** trên Bản đồ nhiệt (cụ thể cột chuyên đề *Đọc hiểu Suy luận* của nhóm Gia Bảo đang hiển thị 44% màu đỏ).  
* **Lời thoại (Khôi):**  
  *"Trên Cửa sổ 4 của giảng viên Nguyễn Thành Nhân, nhờ cơ chế phân quyền theo lớp và cơ sở, giảng viên chỉ thấy đúng lớp mình phụ trách. Nhìn vào **Bản đồ nhiệt** dạng ma trận này, thầy cô nhận ra ngay lỗ hổng chung của lớp qua các ô cảnh báo màu đỏ dưới 50% làm chủ — chẳng hạn chuyên đề Đọc hiểu của nhóm bạn Gia Bảo đang ở mức 44%."*

##### **Bước 6.2 – Chạy gom nhóm K-Means (3–5 em), giao phiếu bài tập & đề xuất sửa lộ trình (Khôi · 1 phút · Cửa sổ 4: Giảng viên Nguyễn Thành Nhân)**

* **Giao diện Web:** Phân nhóm K-Means & Chi tiết lộ trình  
* **Thao tác:**  
  1. Bấm nút **Chạy phân cụm K-Means**, chỉ vào 4 cụm hiện ra trên màn hình (**Nhóm 1: 5 em – yếu Đọc hiểu 44%**, **Nhóm 2: 4 em – yếu Hàm số 42%**, Nhóm 3, Nhóm 4\) khớp với dữ liệu bạn Lộc vừa nêu.  
  2. Bấm **Lưu nhóm & Giao phiếu bài tập** cho Nhóm 1 (chọn phiếu bài tập *Đọc hiểu Suy luận mức Trung bình*).  
  3. Mở nhanh panel **Đề xuất điều chỉnh lộ trình** cho 1 học sinh và bấm gửi bản nháp lên Quản lý cơ sở.  
* **Lời thoại (Khôi):**  
  *"Để không dạy cào bằng cả lớp, giảng viên bấm chạy thuật toán **K-Means**. Như thầy cô thấy, hệ thống tự động gom các em có cùng điểm yếu lại thành 4 nhóm nhỏ từ 3 đến 5 em — ví dụ Nhóm 1 gồm 5 bạn cùng yếu Đọc hiểu ở mức 44%. Giảng viên chỉ cần lưu nhóm và giao đúng phiếu bài tập chuyên biệt cho từng nhóm, dữ liệu lập tức đồng bộ về ứng dụng của học sinh. Ngoài ra, nếu thấy lộ trình của học sinh nào cần điều chỉnh, giảng viên cũng tạo bản nháp gửi lên Quản lý cơ sở tại đây."*

##### **Bước 6.3 – Xem lịch sử bài làm & Đề xuất sửa sách giáo khoa (Thịnh)**

* **Giao diện Web:** Lịch sử làm bài & Sách giáo khoa  
* **Thao tác:** Lướt nhanh qua 3 tab bài làm (*Bài đầu vào*, *Bài hằng ngày*, *Bài thi thử*) của học sinh và mở biểu mẫu **Đề xuất hiệu chỉnh nội dung sách** gửi lên Giám đốc học thuật.  
* **Lời thoại (Thịnh):**  
  *"cũng chính Tại màn hình này, giảng viên cũng theo dõi xuyên suốt lịch sử cả 3 loại bài làm của học sinh gồm bài đầu vào, bài luyện hằng ngày và bài thi thử; đồng thời có thể gửi đề xuất chỉnh sửa học liệu **trực tiếp lên Giám đốc học thuật nếu phát hiện điểm chưa tối ưu trong tài liệu."***

##### **Bước 6.4 – Xếp lịch học chống trùng ca & Duyệt bản nháp lộ trình (Thịnh)**

* **Giao diện Web:** Lớp học, Lịch học & Phân công GV $\rightarrow$ Phê duyệt lộ trình  
* **Thao tác:**  
  1. Chuyển sang Cửa sổ 5 của Quản lý cơ sở **Nguyễn Thị Minh Châu**, chỉ vào bảng phân ca 4 ca học trong ngày.  
  2. Thử kéo/đổi một lớp sang **Phòng P.202 đã có lớp khác học cùng ca** $\rightarrow$ hệ thống bật thông báo **chặn lỗi trùng phòng/trùng ca**.  
  3. Mở tab **Phê duyệt lộ trình**, bấm **Duyệt** bản nháp sửa lộ trình mà giảng viên Nguyễn Thành Nhân vừa gửi lên ở Bước 6.2.  
* **Lời thoại ((Thịnh)):**  
  *"Chuyển sang Cửa sổ 5 của Quản lý cơ sở: đây là người trực tiếp sắp lịch học và phân công giảng viên, còn giảng viên chỉ có quyền xem lịch và điểm danh. Khi em thử đổi một lớp sang phòng đã có lớp khác học cùng ca, hệ thống lập tức chặn lại để chống trùng lịch. Bên cạnh đó, bản nháp sửa lộ trình do giảng viên gửi lên ở bước trước cũng được Quản lý cơ sở xem xét và phê duyệt ngay tại đây; chỉ những trường hợp ngoại lệ vượt khung mới cần chuyển tiếp lên Giám đốc học thuật. Sau đây, mời bạn **Khôi** trình bày luồng cuối cùng — **Luồng 6: Dự báo và cảnh báo sớm**."*

\====================== **Hết Core 5** \======================

- ### **Luồng 6 – Dự báo và cảnh báo sớm (Lộc)**

**Lời thoại của Lộc (trình bày Slide Luồng 6 & dẫn vào Demo):**
"Cuối cùng, em xin trình bày **Luồng 6 – Dự báo và cảnh báo sớm**, giúp lượng hóa nguy cơ hụt mục tiêu và can thiệp kịp thời:
1. Luồng xử lý được kích hoạt ngay **sau mỗi bài thi thử** hoặc theo **chu kỳ quét định kỳ** hằng tuần của hệ thống.
2. Hệ thống đối chiếu điểm hiện tại với **điểm mục tiêu** của học sinh, kết hợp cùng **số giờ học thực tế trong 7 ngày gần nhất**.
3. Từ đó, mô hình ước lượng khoảng điểm phản ánh năng lực hiện tại ở mức tin cậy **95% theo Sai số đo lường chuẩn (SEM – Standard Error of Measurement)**, được tính từ độ dài đề và độ ổn định qua các lần thi gần nhất; đồng thời áp dụng thuật toán tối ưu **Knapsack ROI** để chọn ra các chuyên đề mang lại mức tăng điểm cao nhất trong đúng quỹ giờ ôn tập khả dụng của học sinh.
4. Các đề xuất được lưu thành **toa bù điểm ưu tiên**, đi kèm hệ thống **cảnh báo sớm 3 tầng** tùy theo mức độ chênh lệch và chuyên cần.
5. Cuối cùng, thông báo được gửi tới giảng viên và phụ huynh; đối với các trường hợp **Cấp 3** nghiêm trọng, Quản lý cơ sở sẽ trực tiếp lập lịch **họp 3 bên** để phối hợp hỗ trợ học sinh kịp thời.

Ngay sau đây, mời thầy cô theo dõi em và bạn **Khôi** demo trực tiếp quy trình dự báo, cảnh báo 3 tầng và xác nhận lịch họp trên hệ thống."

#### **PHẦN B: DEMO THỰC TẾ TRÊN HỆ THỐNG (Lộc & Khôi · \~2.5 phút)**

##### **Bước 7.1 – Xem dự báo 95% SEM & Toa bù điểm Knapsack (Lộc · 0.5 phút · Cửa sổ 2: Học sinh Nguyễn Gia Bảo)**

* **Giao diện Web:** Báo cáo & Dự báo  
* **Thao tác:**  
  1. Mở màn hình *Báo cáo & Dự báo* của **Nguyễn Gia Bảo**, chỉ vào biểu đồ vùng tin cậy 95% hiển thị con số **\[836 – 894 điểm\]** so với đường kẻ ngang mục tiêu **920 điểm**.  
  2. Chỉ xuống bảng **Toa bù điểm Knapsack ROI** bên dưới (liệt kê 3 chuyên đề ưu tiên kèm số giờ cần ôn và mức điểm kỳ vọng tăng thêm).  
* **Lời thoại (Lộc):**  
  *"Đây là trang Báo cáo và Dự báo của học sinh Gia Bảo. Từ dữ liệu học và thi thực tế, hệ thống tính ra khoảng điểm với độ tin cậy 95% là **836 đến 894 điểm**, giúp Bảo thấy rõ mình đang cách mục tiêu 920 điểm bao xa. Bên dưới là toa bù điểm, trong đó thuật toán **Knapsack** đã chọn sẵn những dạng bài đáng ôn nhất để Bảo tăng điểm tối đa trong quỹ thời gian đang có."*

##### **Bước 7.2 – Giảng viên tiếp nhận & xử lý Cảnh báo Cấp 1–2 (Khôi · 0.7 phút · Cửa sổ 4: Giảng viên Nguyễn Thành Nhân)**

* **Giao diện Web:** Danh sách Cảnh báo Sớm (trên giao diện Giảng viên)  
* **Thao tác:**  
  1. Chuyển sang Cửa sổ 4 của giảng viên **Nguyễn Thành Nhân**, mở tab *Cảnh báo sớm*.  
  2. Chỉ vào dòng cảnh báo **Cấp 1** của học sinh *Lê Minh Khôi* (ghi rõ dữ liệu: *Học 7,0/10 giờ tuần qua – đạt 70%*) và dòng cảnh báo **Cấp 2** của *Nguyễn Gia Bảo* (*Điểm dự báo hụt 26–55 điểm so với mục tiêu 920*).  
  3. Bấm vào trường hợp của Gia Bảo, nhập ghi chú định hướng ôn tập theo toa Knapsack và bấm **Gửi nhắc nhở**.  
  4. Chỉ vào nhãn trạng thái của **Huỳnh Tấn Đạt** đã tự động chuyển sang màu đỏ **Cấp 3 – Chuyển Quản lý cơ sở**.  
* **Lời thoại (Khôi):**  
  *"Từ các chỉ số theo dõi giờ học và dự báo điểm đó, hệ thống tự động phân loại cảnh báo thành 3 cấp độ. Tại màn hình của giảng viên, em trực tiếp tiếp nhận và xử lý các cảnh báo Cấp 1 và Cấp 2: chẳng hạn Cấp 1 với em Lê Minh Khôi mới học 7/10 giờ tuần qua, và Cấp 2 với em Gia Bảo khi khoảng điểm dự báo đang hụt so với mục tiêu 920\. Em ghi nhận hướng nhắc nhở bám sát toa bù điểm Knapsack ngay tại đây để đồng hành cùng Bảo. Còn với trường hợp nghiêm trọng ở **Cấp 3** như em **Huỳnh Tấn Đạt** — thiếu giờ học kéo dài chỉ đạt 2,5/10 giờ/tuần kèm vi phạm thi thử — hệ thống tự động đẩy lên cho Quản lý cơ sở chủ trì can thiệp như phần của bạn Lộc ngay sau đây."*

##### **Bước 7.3 – Quản lý cơ sở lập lịch Họp 3 bên cho Cảnh báo Cấp 3 (Lộc · 0.6 phút · Cửa sổ 5: Quản lý cơ sở Nguyễn Thị Minh Châu)**

* **Giao diện Web:** Cảnh báo Cấp 3 & Họp 3 bên  
* **Thao tác:**  
  1. Chuyển sang Cửa sổ 5 của Quản lý cơ sở **Nguyễn Thị Minh Châu**, mở hồ sơ cảnh báo Cấp 3 của **Huỳnh Tấn Đạt** (hiển thị đầy đủ dữ liệu: *Chuyên cần 25%, học 2,5/10 giờ/tuần, tụt 85 điểm so với mục tiêu*).  
  2. Bấm nút **Lập lịch họp 3 bên**, chọn thời gian họp, hình thức họp và bấm **Gửi thông báo**.  
* **Lời thoại (Lộc):**  
  *"Tại Cửa sổ 5 của Quản lý cơ sở, hồ sơ của học sinh Huỳnh Tấn Đạt đang báo động đỏ ở mức **Cảnh báo Cấp 3**, tức là trường hợp cần trung tâm trực tiếp can thiệp. Quản lý cơ sở mở chi tiết dữ liệu giờ học và mức tụt điểm của Đạt, sau đó bấm **Lập lịch họp 3 bên** ngay tại đây; thông báo lập tức được đẩy sang tài khoản của phụ huynh."*

##### **Bước 7.4 – Phụ huynh theo dõi dữ liệu & xác nhận lịch họp (Lộc · 0.7 phút · Cửa sổ 6: Phụ huynh Huỳnh Văn Sơn)**

* **Giao diện Web:** Tổng quan đồng hành $\rightarrow$ Cảnh báo & Trao đổi Giáo viên  
* **Thao tác:**  
  1. Chuyển sang Cửa sổ 6 của phụ huynh **Huỳnh Văn Sơn** (ba của Huỳnh Tấn Đạt).  
  2. Chỉ vào biểu đồ giờ học thực tế (2,5/10 giờ) và phần ghi chú của giảng viên gửi về, sau đó bấm nút **Xác nhận tham gia lịch họp**.  
* **Lời thoại (Lộc):**  
  *"Cuối cùng, em mở Cửa sổ 6 là tài khoản của phụ huynh Huỳnh Văn Sơn, ba của Đạt. Tại đây phụ huynh nắm bắt được toàn bộ số liệu minh bạch về tiến độ, thời lượng học thực tế cũng như ghi chú từ giảng viên để hiểu con đang gặp khó ở đâu, sau đó bấm **Xác nhận lịch họp** mà Quản lý cơ sở vừa tạo. Nhờ vậy, gia đình, giảng viên và trung tâm cùng phối hợp hỗ trợ Đạt kịp thời, khép lại trọn vẹn 6 luồng nghiệp vụ khép kín của hệ thống V-Eval. Nhóm em xin cảm ơn thầy cô đã lắng nghe và rất mong nhận được góp ý từ hội đồng ạ\!"*  
- 
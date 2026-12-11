# MÔ TẢ KỸ THUẬT & CƠ SỞ LÝ THUYẾT: CHỨC NĂNG XẾP LỚP TỰ ĐỘNG (QUẢN LÝ CƠ SỞ)

## 1. Tổng quan bài toán & Lý do lựa chọn kỹ thuật

Bài thi Đánh giá Năng lực ĐHQG-HCM (V-ACT) gồm **4 miền năng lực độc lập**: *Sử dụng Ngôn ngữ (`DOM_LANG`)*, *Toán & Tư duy Logic (`DOM_MATH`)*, *Khoa học Tự nhiên (`DOM_NAT_SCI`)* và *Khoa học Xã hội (`DOM_SOC_SCI`)*. Trong thực tế, trình độ của một học sinh thường không đồng đều giữa các miền (ví dụ mạnh Toán nhưng yếu Ngôn ngữ), nên không thể xếp chung một lớp cố định cho cả 4 môn.

Ở cấp độ **Quản lý cơ sở (tầng vĩ mô)**, thay vì dùng thuật toán phân cụm không giám sát K-Means thuần (vốn chỉ gán 1 học sinh vào 1 cụm duy nhất, ranh giới cụm thay đổi mỗi khi có học sinh mới và khó giữ cố định trần sĩ số), hệ thống sử dụng tổ hợp **3 kỹ thuật tất định có kiểm soát**:

1. **Vector hóa năng lực đa miền từ BKT (*Multi-Domain Competency Vectorization*)**.
2. **Phân tầng năng lực theo ngưỡng chuẩn hóa (*Rule-based Competency Stratification*)**.
3. **Đóng gói lớp theo thứ tự năng lực có ràng buộc trần sĩ số (*Ordered Capacity-Constrained Bin-Filling*)**, kết hợp đo lường độ đồng đều nội lớp bằng **`Centroid`** và **`WCSS`**.

---

## 2. Cơ sở lý thuyết của các kỹ thuật sử dụng

### 2.1. Vector hóa năng lực đa miền (*Multi-Domain Competency Vectorization*)

- **Lý thuyết**: Mỗi học sinh được biểu diễn như một điểm trong không gian đặc trưng 4 chiều `[0, 1]^4`, trong đó mỗi chiều là mức độ làm chủ trung bình trên một miền năng lực, tổng hợp từ xác suất thành thạo từng kỹ năng (`MasteryScore` trong `LearningProfiles`, khởi tạo từ bài chẩn đoán đầu vào 30 câu).
- **Công thức**: Với học sinh `i` và miền `d` thuộc `{DOM_LANG, DOM_MATH, DOM_NAT_SCI, DOM_SOC_SCI}`:

$$
x_{i,d} = \begin{cases} \dfrac{1}{|S_{i,d}|} \displaystyle\sum_{s \in S_{i,d}} \text{MasteryScore}_{i,s}, & \text{nếu } |S_{i,d}| > 0 \\[10pt] 0.50, & \text{nếu thiếu dữ liệu miền } d \end{cases}
$$

- **Chú thích ký hiệu**:
  - $i$: học sinh thứ $i$; $d$: một trong 4 miền năng lực V-ACT.
  - $S_{i,d}$: tập hợp các kỹ năng thuộc miền $d$ mà học sinh $i$ đã có điểm trong `LearningProfiles`.
  - $|S_{i,d}|$: số lượng kỹ năng có trong tập $S_{i,d}$ (dấu $|\cdot|$ là số phần tử của tập hợp).
  - $\text{MasteryScore}_{i,s}$: mức độ làm chủ ($0.0 \to 1.0$) của học sinh $i$ trên kỹ năng $s$.
  - $x_{i,d}$: điểm năng lực trung bình miền $d$ của học sinh $i$ *(ví dụ: ở miền Toán học sinh có 3 kỹ năng $0.40$, $0.50$, $0.60$ thì $|S_{i,d}| = 3$ và $x_{i,d} = \frac{0.40 + 0.50 + 0.60}{3} = 0.50$)*.

Vector năng lực 4 miền của học sinh `i`:

$$
\vec{x}_i = \left[x_{i,\text{Lang}},\; x_{i,\text{Math}},\; x_{i,\text{NatSci}},\; x_{i,\text{SocSci}}\right] \in [0, 1]^4
$$

- Học sinh chưa làm bài đầu vào 30 câu (rỗng `LearningProfiles`) bị loại trừ khỏi tập xếp lớp.

---

### 2.2. Phân tầng theo ngưỡng chuẩn hóa (*Rule-based Competency Stratification*)

- **Lý thuyết**: Là phương pháp phân chia tổng thể thành các tầng (*strata*) rời nhau dựa trên các mốc tiêu chuẩn sư phạm cố định (*Criterion-Referenced Thresholds*), đảm bảo tính minh bạch, nhất quán và lặp lại được (*deterministic*) qua nhiều đợt tuyển sinh.
- **Áp dụng trong V-Eval**: Với 2 ngưỡng mặc định `foundationThreshold = 0.50` và `advancedThreshold = 0.75`, mỗi miền được chia thành 3 bậc:

$$
\text{Tier}(x_{i,d}) = \begin{cases} \text{Cơ bản (FOUNDATION)}, & x_{i,d} < 0.50 \\[4pt] \text{Tăng tốc (ACCELERATED)}, & 0.50 \le x_{i,d} < 0.75 \\[4pt] \text{Nâng cao (ADVANCED)}, & x_{i,d} \ge 0.75 \end{cases}
$$

- Tổ hợp **4 Miền × 3 Cấp bậc** hình thành **12 lớp chuẩn** tại mỗi cơ sở; mỗi học sinh đủ điều kiện được phân bổ vào đúng 4 lớp tương ứng 4 miền.

---

### 2.3. Đóng gói theo thứ tự năng lực & trần sĩ số (*Ordered Capacity-Constrained Bin-Filling*)

- **Lý thuyết**: Khi một tầng có số lượng học sinh vượt quá sức chứa tối đa `MaxCapacity = 20`, bài toán trở thành chia tập ứng viên thành các lớp (*bins*) có ràng buộc dung lượng `[5, 20]`. Việc **sắp xếp tăng dần theo điểm miền** trước khi cắt lát giúp tối thiểu hóa độ chênh lệch trình độ bên trong mỗi lớp con:

$$
x_{(1),d} \le x_{(2),d} \le \dots \le x_{(n),d}
$$

- **Cơ chế bảo toàn vận hành (`PreserveExistingEnrollments`)**: Áp dụng chiến lược tham lam đổ đầy chỗ trống (*Greedy Slot-Filling*) — giữ nguyên danh sách học sinh cũ đang học, tính số chỗ trống của lớp hiện có:

$$
\text{freeSlots} = \max\left(0,\; C_{\max} - |E_{\text{cũ}}|\right)
$$

- **Chú thích ký hiệu**: $C_{\max}$ là trần sĩ số tối đa mỗi lớp ($20\text{ HS}$); $|E_{\text{cũ}}|$ là số học sinh cũ đang học sẵn trong lớp đó; $\text{freeSlots}$ là số chỗ trống còn lại để đổ học sinh mới vào.

Ưu tiên đổ học sinh mới vào chỗ trống trước, phần dư mới cắt lát từng khúc tối đa 20 học sinh để mở lớp tiếp theo (`02`, `03`...).

---

### 2.4. Chỉ số đánh giá độ đồng đều nội lớp (`AverageDomainMastery`, `Centroid`, `WCSS`)

Sau khi đóng gói từng lớp gồm `m` học sinh thuộc miền `d`, hệ thống tính 3 chỉ số thống kê để Quản lý cơ sở kiểm soát chất lượng phân lớp:

**1. Độ nắm vững trung bình miền (`AverageDomainMastery`)**:

$$
\bar{x}_d = \frac{1}{m}\sum_{i=1}^{m} x_{i,d}
$$

**2. Vector trọng tâm 4 chiều (`Centroid`)**:

$$
\vec{\mu} = \frac{1}{m}\sum_{i=1}^{m} \vec{x}_i = \left[\frac{1}{m}\sum_{i=1}^{m} x_{i,0},\; \frac{1}{m}\sum_{i=1}^{m} x_{i,1},\; \frac{1}{m}\sum_{i=1}^{m} x_{i,2},\; \frac{1}{m}\sum_{i=1}^{m} x_{i,3}\right]
$$

**3. Tổng bình phương sai lệch nội lớp (`WCSS` — *Within-Cluster Sum of Squares*)**:

$$
\text{WCSS}_d = \sum_{i=1}^{m} \left(x_{i,d} - \bar{x}_d\right)^2
$$

*(Giá trị `WCSS` càng nhỏ phản ánh độ đồng đều trình độ trong lớp càng cao).*

---

## 3. Quy trình vận hành & Cách triển khai 5 bước trên hệ thống

Khi Quản lý cơ sở kích hoạt chức năng xếp lớp tự động trên giao diện, hệ thống xử lý xuyên suốt qua 5 bước sau:

### Bước 1: Kiểm tra phân quyền cơ sở & ràng buộc đầu vào
- **Cô lập dữ liệu theo cơ sở**: Hệ thống đối chiếu mã cơ sở của Quản lý với cơ sở đang thao tác; nếu truy cập chéo cơ sở sẽ bị chặn ngay (`403`).
- **Kiểm tra khung sĩ số & ngưỡng phân tầng**: Đảm bảo sĩ số mở lớp hợp lệ (tối thiểu `5 HS`, tối đa `20 HS/lớp`) và chốt hai mốc ngưỡng phân tầng chuẩn là **`50%`** (Cơ bản) và **`75%`** (Nâng cao).

### Bước 2: Tổng hợp dữ liệu năng lực & lọc học sinh hợp lệ
- **Lấy danh sách học sinh cơ sở**: Truy xuất toàn bộ học sinh đang ghi danh tại cơ sở đó.
- **Ánh xạ kỹ năng theo 4 miền**: Hệ thống gọi gRPC sang dịch vụ Nội dung (`Content Service`) để biết từng kỹ năng thuộc miền năng lực nào trong 4 miền V-ACT.
- **Lọc đầu vào & dựng hồ sơ 4 chiều**: Đọc điểm làm chủ kỹ năng từ `LearningProfiles` của từng học sinh:
  - Những học sinh **chưa làm bài kiểm tra đầu vào 30 câu** (chưa có dữ liệu năng lực) được loại ra và thống kê rõ số lượng bị loại trừ.
  - Với học sinh hợp lệ, hệ thống tính trung bình điểm làm chủ trên từng miền để tạo thành **vector năng lực 4 miền** (nếu thiếu dữ liệu ở một miền đơn lẻ thì tạm gán mức trung tính `50%`).

### Bước 3: Phân tầng 4 Miền × 3 Cấp bậc & sắp xếp ứng viên theo điểm
- **Tách học sinh cũ khi bật chế độ bảo toàn**: Trên từng miền, hệ thống rà soát các lớp đang hoạt động để giữ nguyên những học sinh đã có lớp, chỉ lọc ra các học sinh mới chưa được xếp lớp ở miền đó.
- **Phân loại vào 12 ô `(Miền, Cấp bậc)`**: Dựa trên điểm miền của học sinh mới để xếp vào đúng bậc (`< 50%` vào Cơ bản, `50% – < 75%` vào Tăng tốc, `>= 75%` vào Nâng cao).
- **Sắp xếp tăng dần theo điểm miền**: Trong mỗi ô `(Miền, Cấp bậc)`, sắp xếp danh sách ứng viên từ điểm thấp đến điểm cao để khi tách lớp ở Bước 4, những học sinh có trình độ gần nhau nhất sẽ được gom vào chung một lớp.

### Bước 4: Đóng gói lớp theo trần 20 học sinh & gắn trạng thái
- **Pha A — Ưu tiên đổ đầy lớp cũ còn chỗ**: Với các lớp đang mở thuộc đúng miền và cấp bậc đó, hệ thống tính số chỗ còn trống (so với trần `20 HS`) rồi bổ sung học sinh mới vào trước, giữ nguyên toàn bộ học sinh cũ.
- **Pha B — Mở thêm lớp mới cho phần học sinh dư**: Nếu vẫn còn học sinh mới chưa có chỗ (hoặc chưa có lớp nào ở bậc đó), hệ thống chia từng nhóm tối đa **`20 HS/lớp`** và tự động đánh số thứ tự lớp (`01`, `02`...).
- **Gắn trạng thái vận hành cho từng lớp**:
  - Từ `5 HS` trở lên → **Đủ điều kiện mở lớp** (`READY`).
  - Từ `1 – 4 HS` → **Đang gom lớp** (`PENDING_MIN_CAPACITY`).
  - `0 HS` → **Chưa có học sinh** (`EMPTY`).

### Bước 5: Thống kê độ đồng đều, Xem trước mô phỏng & Xuất bản
- **Đo chất lượng lớp**: Với mỗi lớp sau khi đóng gói, hệ thống tính **Độ nắm vững trung bình miền**, **Trọng tâm 4 miền (`Centroid`)** và **Độ phân tán nội lớp (`WCSS`)** để Quản lý cơ sở đánh giá mức độ đồng đều của lớp.
- **Quy trình duyệt 2 nhịp trên giao diện**:
  1. **Xem trước mô phỏng (`DryRun`)**: Hiển thị trực quan ma trận 12 thẻ lớp (sĩ số `/20 HS`, số học sinh mới bổ sung, trạng thái mở lớp và thanh `%` năng lực trung bình) mà chưa ghi vào cơ sở dữ liệu.
  2. **Xuất bản chính thức**: Sau khi rà soát hợp lệ, Quản lý cơ sở bấm xuất bản để hệ thống lưu danh sách lớp và ghi danh học sinh vào cơ sở dữ liệu, sau đó thực hiện **Gán Giáo Viên Phụ Trách** cho từng lớp.

---

## 4. Ví dụ tính tay minh họa (7 học sinh — Miền Toán)

| Học sinh | Trạng thái đầu vào | Vector 4 miền `[Lang, Math, NatSci, SocSci]` | Ghi chú |
| :--- | :--- | :--- | :--- |
| **HS1 (An)** | Đã ở lớp cũ `Toán - Tăng tốc 01` | `[0.78, 0.56, 0.62, 0.52]` | HS cũ ở miền Toán |
| **HS2 (Bình)** | Mới thi đầu vào | `[0.42, 0.34, 0.48, 0.40]` | Đủ 4 miền |
| **HS3 (Chi)** | Mới thi đầu vào *(thiếu KHXH)* | `[0.65, 0.46, 0.76, 0.50]` | KHXH tự điền `0.50` |
| **HS4 (Dũng)** | Mới thi đầu vào | `[0.82, 0.64, 0.70, 0.58]` | Đủ 4 miền |
| **HS5 (Em)** | Mới thi đầu vào | `[0.88, 0.80, 0.84, 0.76]` | Đủ 4 miền |
| **HS6 (Phúc)** | Mới thi đầu vào | `[0.90, 0.86, 0.80, 0.82]` | Đủ 4 miền |
| **HS7 (Giang)** | Chưa thi đầu vào 30 câu | *(Rỗng `LearningProfiles`)* | **Bị loại (`Excluded = 1`)** |

**Kết quả trên miền Toán (`DOM_MATH` — cột thứ 2):**

- **`Toán - Cơ bản 01` (`< 0.50`)**: gồm `HS2 (0.34)`, `HS3 (0.46)` → `2/20 HS` (`PENDING_MIN_CAPACITY`).

$$
\bar{x}_{\text{Math}} = \frac{0.34 + 0.46}{2} = 0.40 \quad (40\%)
$$

$$
\text{WCSS} = (0.34 - 0.40)^2 + (0.46 - 0.40)^2 = 0.0036 + 0.0036 = 0.0072
$$

$$
\text{Centroid} = [0.535,\; 0.40,\; 0.62,\; 0.45]
$$

- **`Toán - Tăng tốc 01` (`0.50 <= x < 0.75`)**: Pha A giữ nguyên `HS1 (0.56)` và đổ `HS4 (0.64)` vào chỗ trống → `2/20 HS` (`+1 mới`, `PENDING_MIN_CAPACITY`).

$$
\bar{x}_{\text{Math}} = \frac{0.56 + 0.64}{2} = 0.60 \quad (60\%), \qquad \text{WCSS} = 0.0032, \qquad \text{Centroid} = [0.80,\; 0.60,\; 0.66,\; 0.55]
$$

- **`Toán - Nâng cao 01` (`>= 0.75`)**: gồm `HS5 (0.80)`, `HS6 (0.86)` → `2/20 HS` (`PENDING_MIN_CAPACITY`).

$$
\bar{x}_{\text{Math}} = 0.83 \quad (83\%), \qquad \text{WCSS} = 0.0018, \qquad \text{Centroid} = [0.89,\; 0.83,\; 0.82,\; 0.79]
$$

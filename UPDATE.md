# CẬP NHẬT TIẾN ĐỘ (UPDATE) - V-EVAL SYSTEM REPO

## [06/12/2026] - Hoàn Thiện 100% Sơ Đồ ERD 3 Tầng (60 Bảng / 608 Cột SQL) & Tái Thiết Kế Công Thức Học Phí

- **Sơ đồ ERD 3 tầng ([V_Eval_ERD.drawio](./docs/SQL/md%20file/V_Eval_ERD.drawio)) — 6 tab hoàn chỉnh (0 bảng trơ, 0 dây chéo, 0 đè bảng, 0 thiếu cột)**:
  - **`1. Conceptual`**: Tinh gọn còn **24 thực thể / 34 quan hệ cốt lõi** (bổ sung `TextbookRevision`, `ClassPromotion`; gỡ bỏ 11 dây trùng/bắc cầu và `User --> User`, `Alert --> Skill`).
  - **`2. Logical`** (1 tab thống nhất): Đồng bộ đủ **60/60 bảng, 608/608 cột SQL** và **118 dây quan hệ** màu đen chuẩn (`#000000`), định tuyến trực giao phân tán 4 cạnh (`>= 42px` giãn làn, đệm `64px`).
  - **`3.1–3.4 Physical`** (tách 4 tab Database-per-Service): `3.1 DB1 Identity` (13 bảng, 14/14 FK + dây nét đứt `OtpVerifications -> Users`), `3.2 DB2 Content` (9 bảng, 9/9 FK), `3.3 DB3 Practice` (31 bảng, 25/25 FK + 5 hộp External DB nét đứt & 11 dây `REF`), `3.4 DB4 AI Engine` (7 bảng, 6/6 FK).
- **V-Eval-Practice_Service ([TuitionQuoteCalculator.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/Payments/TuitionQuoteCalculator.cs), [CreatePaymentLinkCommandHandler.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Application/Features/Payments/Commands/CreatePaymentLink/CreatePaymentLinkCommandHandler.cs), [TuitionQuoteAndFlow2Tests.cs](./All%20Services/V-Eval-Practice_Service/V-Eval-Practice_Service.Tests/Commands/Payments/TuitionQuoteAndFlow2Tests.cs))**:
  - Bỏ miễn giảm `>= 85%` (`ExemptSessions = 0`) và phụ thu `video record` (`MakeupSessions = 0`, `MakeupUnitPrice = 0`); khóa mới giữ nguyên giá `` `UnitPrice * TotalSessions` ``, khóa đang học trong ngưỡng `<= 30%` trừ thẳng buổi đã qua (`dotnet test` **87/87 Passed**).
- **V-Eval-Web_Client ([tuitionFlow2.js](./All%20Services/V-Eval-Web_Client/src/utils/tuitionFlow2.js), [TuitionPaymentView.jsx](./All%20Services/V-Eval-Web_Client/src/components/payment/TuitionPaymentView.jsx), [tuitionFlow2.test.js](./All%20Services/V-Eval-Web_Client/tests/tuitionFlow2.test.js))**:
  - Cập nhật UI thẻ học phí & `PayOsCheckoutModal` đồng bộ với công thức trừ thẳng buổi đã qua (`node --test tests/*.test.js` **176/176 pass**, `oxlint` **0 errors**, `vite build` **1.64s**).

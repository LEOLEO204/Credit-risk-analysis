# Phân tích Rủi ro Tín dụng & Chấm điểm Khách hàng
**Credit Risk Analysis & Scoring Project**
**Tổng quan dự án (Project Overview)**

Trong lĩnh vực ngân hàng, rủi ro tín dụng là một trong những nguyên nhân chính dẫn đến tổn thất tài chính. Việc cấp tín dụng cho khách hàng có xác suất vỡ nợ cao mà không có cơ chế kiểm soát phù hợp sẽ làm gia tăng nợ xấu và ảnh hưởng trực tiếp đến lợi nhuận của tổ chức tài chính.

**Dự án Credit Risk Analysis & Scoring Project** được xây dựng nhằm mô phỏng quy trình phân tích rủi ro tín dụng trong ngân hàng, tập trung vào:

- Phân tích hành vi vỡ nợ của khách hàng

- Xác định các yếu tố rủi ro chính

- Xây dựng mô hình chấm điểm rủi ro dựa trên luật (rule-based)

- Đánh giá tác động kinh doanh khi áp dụng mô hình vào quyết định cấp tín dụng

- Dự án ưu tiên tư duy kinh doanh và khả năng giải thích, thay vì sử dụng các mô hình machine learning phức tạp.

**Mục tiêu kinh doanh (Business Objectives)**

- Phân tích tỷ lệ vỡ nợ (Default Rate) của toàn bộ danh mục tín dụng

- Xác định các yếu tố ảnh hưởng mạnh đến rủi ro vỡ nợ

- Phân nhóm khách hàng theo mức độ rủi ro

- Xây dựng mô hình chấm điểm rủi ro tín dụng dựa trên logic nghiệp vụ

- Đánh giá khả năng giảm tổn thất tín dụng khi từ chối khách hàng rủi ro cao

**1. Bối cảnh & Vấn đề kinh doanh (Business Context & Problem)**
# Bối cảnh

- Ngân hàng không thể từ chối toàn bộ khách hàng rủi ro

- Tuy nhiên, việc cấp tín dụng không kiểm soát sẽ làm tăng nợ xấu

Cần một giải pháp:

- Đơn giản

- Dễ giải thích

- Áp dụng được trong thực tế

# Vấn đề đặt ra

- Làm thế nào để giảm tổn thất tín dụng bằng cách loại bỏ một phần nhỏ khách hàng rủi ro cao,
trong khi vẫn giữ được phần lớn danh mục cho vay?

**2. Câu hỏi phân tích chính (Key Business Questions)**

- Tỷ lệ vỡ nợ hiện tại của danh mục tín dụng là bao nhiêu?

- Nhóm khách hàng nào có rủi ro vỡ nợ cao nhất?

- Những đặc điểm nào ảnh hưởng nhiều nhất đến khả năng vỡ nợ?

- Việc từ chối khách hàng rủi ro cao giúp giảm tổn thất bao nhiêu?

**3. Dữ liệu sử dụng (Dataset)**

- Nguồn dữ liệu: German Credit Dataset

- Số lượng bản ghi: 1.000 khách hàng

# Biến mục tiêu:

- is_default = 1 → Khách hàng vỡ nợ

- is_default = 0 → Khách hàng không vỡ nợ

# Các biến chính:

- credit_amount (Số tiền vay)

- duration (Thời hạn vay)

- checking_status (Trạng thái tài khoản)

- Savings_status (Tình trạng tài khoản tiết kiệm)

- Credit history (Lịch sử tín dụng)

- employment & job (Mức độ ổn định công việc & Loại nghề nghiệp)

- purpose (Mục đích vay)

**4. Công cụ & Công nghệ (Tools & Technologies)**
- SQL Server

- Làm sạch và chuẩn hóa dữ liệu

- Phân tích EDA

- Xây dựng logic chấm điểm rủi ro

- Đánh giá mô hình & tác động kinh doanh

- Power BI

- Trực quan hóa KPI danh mục tín dụng

- Phân tích phân khúc rủi ro

- Dashboard cho góc nhìn quản lý

**5. Cấu trúc dự án (Project Structure)**
credit-risk-analysis/
│
├── data/
│   └── german_credit_data.csv
│
├── sql/
│   ├── 01_create_views.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_eda_risk_analysis.sql
│   ├── 04_risk_scoring.sql
│   ├── 05_model_evaluation.sql
│   └── 06_business_summary.sql
│
├── reports/
│   ├── Portfolio_Overview.pbix
│   ├── Default_Risk_Analysis.pbix
│   └── Model_Performance_&_Business_Impact.pbix
│
└── README.md



**6. Chuẩn bị dữ liệu (Data Preparation)**

- Tạo view phân tích vw_german_credit_clean

- Chuyển biến mục tiêu từ class sang is_default

- Kiểm tra và xử lý missing values

- Chuẩn hóa giá trị các biến phân loại

- Loại bỏ các nhóm có số lượng mẫu nhỏ để đảm bảo ý nghĩa thống kê

**7. Phân tích khám phá dữ liệu (Exploratory Data Analysis – EDA)**

# Phân tích tỷ lệ vỡ nợ theo:

- Số tiền vay

- Thời hạn vay

- Lịch sử tín dụng

- Checking & savings account

- Nghề nghiệp & chất lượng công việc

- Mục đích vay

# Với mỗi phân khúc:

- Số lượng khách hàng

- Số khách hàng vỡ nợ

- Tỷ lệ vỡ nợ

# Insight chính

#Khách hàng có:

- Tài khoản thanh toán kém

- Lịch sử tín dụng xấu

- Thời hạn vay dài

- Tiết kiệm thấp


👉 Có tỷ lệ vỡ nợ cao hơn rõ rệt so với trung bình danh mục.

**8. Mô hình chấm điểm rủi ro (Risk Scoring Model)**

# Mô hình chấm điểm rủi ro được xây dựng dựa trên quy tắc nghiệp vụ.

# Thành phần điểm rủi ro:

- Checking account status

- Credit history

- Loan duration

- Credit amount

- Savings level


- purpose

# Phân loại khách hàng:

- LOW RISK

- LOW–MEDIUM RISK

- MEDIUM RISK

- HIGH RISK

# Ưu điểm:

- Dễ giải thích

- Phù hợp với môi trường ngân hàng

- Không phụ thuộc vào machine learning

**9. Đánh giá mô hình & Mô phỏng kinh doanh**
# Model Evaluation & Business Simulation
- Đánh giá mô hình

- Confusion Matrix (TP, TN, FP, FN)

- Accuracy, Precision, Recall

- Mô phỏng kinh doanh

# Kịch bản: Từ chối khách hàng HIGH RISK

- So sánh trước và sau khi áp dụng mô hình

#Kết quả

- Nhóm HIGH RISK chiếm tỷ lệ nhỏ khách hàng

- Nhưng đóng góp phần lớn tổn thất tiềm năng

# Việc loại bỏ nhóm này giúp:

- Giảm đáng kể rủi ro tín dụng

- Vẫn giữ được phần lớn quy mô cho vay

**10. Dashboard Power BI**

# Dashboard bao gồm:

- Tổng quan danh mục tín dụng (Portfolio KPIs)

- Tỷ lệ vỡ nợ theo nhóm rủi ro

- Dư nợ & tổn thất tiềm năng

- Phân tích phân khúc rủi ro

- Hiệu quả mô hình & ROI

**11. Kết luận (Conclusion)**

# Dự án cho thấy rằng:

- Với SQL + Power BI + tư duy kinh doanh

- Không cần mô hình phức tạp

# Vẫn có thể:

- Quản trị rủi ro tín dụng hiệu quả

- Hỗ trợ ra quyết định minh bạch

- Giảm tổn thất tài chính cho ngân hàng
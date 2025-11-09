<!-- 3b5c6d83-1f74-4ad0-a2d5-edab9aa0d566 8a93d66b-1ce0-42ee-8fcf-eed5cafd7b04 -->
# Kế hoạch Phân Tích Thống Kê cho Ad Click Dataset

## Mục tiêu

Phân tích toàn diện dataset ad_click_dataset.csv cho bài tập lớn môn Xác suất Thống kê, bao gồm các phần từ cơ bản đến nâng cao.

## Các phần cần thực hiện

### 1. Thống kê mô tả (Descriptive Statistics)

- Tổng quan dataset: số lượng quan sát, số biến, kiểu dữ liệu
- Thống kê mô tả cho biến định lượng (age): mean, median, mode, variance, standard deviation, min, max, quartiles
- Thống kê mô tả cho biến định tính: frequency table, proportion cho các biến categorical
- Phân tích dữ liệu thiếu (missing data): tỷ lệ, phân bố
- Trực quan hóa: histogram, boxplot, bar chart, pie chart

### 2. Xác suất và Phân phối (Probability & Distribution)

- Tính xác suất click (P(click=1))
- Phân phối xác suất của biến click
- Phân phối xác suất có điều kiện: P(click|gender), P(click|device_type), P(click|ad_position), etc.
- Kiểm tra phân phối chuẩn của biến age (Shapiro-Wilk test, Q-Q plot)
- Kiểm tra phân phối binomial cho biến click

### 3. Ước lượng và Khoảng tin cậy (Estimation & Confidence Intervals)

- Ước lượng điểm cho tỷ lệ click (proportion)
- Khoảng tin cậy 95% cho tỷ lệ click
- Khoảng tin cậy 95% cho trung bình độ tuổi (nếu phân phối chuẩn)
- So sánh khoảng tin cậy giữa các nhóm (theo gender, device_type, etc.)

### 4. Kiểm định giả thuyết (Hypothesis Testing)

- **Kiểm định tỷ lệ**: Kiểm định xem tỷ lệ click có khác một giá trị cụ thể không (z-test)
- **Kiểm định trung bình**: Kiểm định trung bình độ tuổi giữa nhóm click và không click (t-test)
- **Kiểm định Chi-square**: 
- Kiểm định độc lập giữa click và gender
- Kiểm định độc lập giữa click và device_type
- Kiểm định độc lập giữa click và ad_position
- Kiểm định độc lập giữa click và browsing_history
- Kiểm định độc lập giữa click và time_of_day
- **Kiểm định ANOVA**: So sánh trung bình độ tuổi giữa các nhóm click (nếu có nhiều nhóm)
- **Fisher's Exact Test**: Cho bảng 2x2 khi số mẫu nhỏ

### 5. Phân tích tương quan (Correlation Analysis)

- Tính hệ số tương quan Pearson giữa age và click (point-biserial correlation)
- Tính hệ số tương quan Cramér's V cho các biến categorical
- Ma trận tương quan và visualization

### 6. Phân tích hồi quy (Regression Analysis)

- **Hồi quy Logistic**: Dự đoán xác suất click dựa trên các biến độc lập
- Mô hình đơn giản: logit(click) = β₀ + β₁*age
- Mô hình đầy đủ: logit(click) = β₀ + β₁*age + β₂*gender + β₃*device_type + ...
- Kiểm định hệ số hồi quy (Wald test)
- Odds ratio và giải thích
- Goodness of fit test (Hosmer-Lemeshow test)
- **Hồi quy tuyến tính**: Phân tích mối quan hệ giữa age và các biến khác (nếu phù hợp)

### 7. Phân tích phương sai (ANOVA)

- One-way ANOVA: So sánh trung bình độ tuổi giữa các nhóm device_type
- Two-way ANOVA: Tương tác giữa device_type và ad_position (nếu có biến định lượng phù hợp)
- Post-hoc tests (Tukey HSD) nếu ANOVA có ý nghĩa thống kê

### 8. Phân tích nâng cao

- **Phân tích phương sai của tỷ lệ** (Test for proportions): So sánh tỷ lệ click giữa nhiều nhóm
- **Log-linear models**: Phân tích mối quan hệ giữa nhiều biến categorical
- **Generalized Linear Models (GLM)**: Mở rộng của hồi quy logistic

### 9. Trực quan hóa và báo cáo

- Tạo các biểu đồ trực quan cho tất cả các phân tích
- Tổng hợp kết quả vào báo cáo
- Giải thích kết quả và đưa ra kết luận

## File sẽ tạo/chỉnh sửa

- `index.r`: Script R chính chứa tất cả các phân tích
- `plots/`: Thư mục chứa các biểu đồ (đã tồn tại, sẽ bổ sung thêm)
- Có thể tạo file báo cáo markdown nếu cần

## Thư viện R cần thiết

- `dplyr`, `ggplot2`: Xử lý dữ liệu và trực quan hóa
- `stats`: Kiểm định giả thuyết cơ bản
- `corrplot`: Ma trận tương quan
- `VIM`: Xử lý dữ liệu thiếu
- `car`: Kiểm định ANOVA nâng cao
- `DescTools`: Các công cụ thống kê mô tả và kiểm định bổ sung
- `pROC`: ROC curve và AUC
- `ResourceSelection`: Hosmer-Lemeshow test
- `vcd`: Visualization cho categorical data

## Lưu ý

- Xử lý dữ liệu thiếu trước khi phân tích
- Kiểm tra giả định của các kiểm định (normality, homogeneity of variance, etc.)
- Giải thích kết quả một cách khoa học và có ý nghĩa thực tế
- Tránh p-hacking, báo cáo tất cả các kết quả dù có ý nghĩa thống kê hay không

### To-dos

- [ ] Thực hiện thống kê mô tả: tổng quan dataset, thống kê cho biến định lượng và định tính, phân tích dữ liệu thiếu, trực quan hóa cơ bản
- [ ] Phân tích xác suất và phân phối: tính xác suất click, phân phối có điều kiện, kiểm tra phân phối chuẩn
- [ ] Ước lượng và khoảng tin cậy: ước lượng điểm, khoảng tin cậy 95% cho tỷ lệ và trung bình
- [ ] Kiểm định giả thuyết: z-test, t-test, chi-square test, Fisher exact test cho các mối quan hệ
- [ ] Phân tích tương quan: Pearson, Cramér V, ma trận tương quan và visualization
- [ ] Phân tích hồi quy: hồi quy logistic đơn giản và đầy đủ, kiểm định hệ số, odds ratio, goodness of fit
- [ ] Phân tích phương sai: one-way ANOVA, two-way ANOVA, post-hoc tests
- [ ] Tạo trực quan hóa và tổng hợp kết quả vào báo cáo với giải thích chi tiết
# Phân Tích Dataset Ad Click

Dự án phân tích dữ liệu quảng cáo click sử dụng R để khám phá, trực quan hóa và xây dựng mô hình dự đoán khả năng người dùng click vào quảng cáo.

## 📋 Mô Tả

Dự án này thực hiện phân tích toàn diện trên dataset ad click với các mục tiêu:
- Khám phá và hiểu dữ liệu (EDA)
- Xử lý dữ liệu thiếu
- Phân tích thống kê mô tả
- Trực quan hóa dữ liệu
- Xây dựng mô hình machine learning để dự đoán click
- Đánh giá hiệu suất mô hình

## 📊 Dataset

Dataset `ad_click_dataset.csv` chứa thông tin về:
- **id**: ID người dùng
- **full_name**: Tên người dùng
- **age**: Độ tuổi
- **gender**: Giới tính (Male, Female, Non-Binary)
- **device_type**: Loại thiết bị (Desktop, Mobile, Tablet)
- **ad_position**: Vị trí quảng cáo (Top, Side, Bottom)
- **browsing_history**: Lịch sử duyệt web (Shopping, Education, Entertainment, Social Media, News)
- **time_of_day**: Thời gian trong ngày (Morning, Afternoon, Evening, Night)
- **click**: Biến mục tiêu (0 = không click, 1 = click)

## 🛠️ Công Nghệ Sử Dụng

### Ngôn Ngữ
- **R** - Ngôn ngữ lập trình thống kê và phân tích dữ liệu

### Thư Viện R

1. **dplyr** - Thao tác và chuyển đổi dữ liệu
   ```r
   install.packages("dplyr")
   ```

2. **ggplot2** - Tạo biểu đồ và trực quan hóa dữ liệu
   ```r
   install.packages("ggplot2")
   ```

3. **corrplot** - Vẽ biểu đồ correlation matrix
   ```r
   install.packages("corrplot")
   ```

4. **VIM** - Xử lý và trực quan hóa dữ liệu thiếu
   ```r
   install.packages("VIM")
   ```

5. **caret** - Classification and Regression Training
   ```r
   install.packages("caret")
   ```

6. **randomForest** - Xây dựng mô hình Random Forest
   ```r
   install.packages("randomForest")
   ```

7. **ROCR** - Đánh giá và vẽ ROC curve
   ```r
   install.packages("ROCR")
   ```

8. **nnet** - Xây dựng mô hình Neural Network
   ```r
   install.packages("nnet")
   ```

9. **pROC** - Công cụ nâng cao cho ROC curve và AUC
   ```r
   install.packages("pROC")
   ```

## 📦 Cài Đặt

### Yêu Cầu Hệ Thống
- R (phiên bản 3.6.0 trở lên)
- RStudio (khuyến nghị, không bắt buộc)

### Cài Đặt Các Package

Mở R hoặc RStudio và chạy lệnh sau để cài đặt tất cả các package cần thiết:

```r
# Cài đặt tất cả các package cần thiết
install.packages(c("dplyr", "ggplot2", "corrplot", "VIM", "caret", "randomForest", "ROCR", "nnet", "pROC"))

# Hoặc cài đặt từng package
install.packages("dplyr")
install.packages("ggplot2")
install.packages("corrplot")
install.packages("VIM")
install.packages("caret")
install.packages("randomForest")
install.packages("ROCR")
install.packages("nnet")
install.packages("pROC")
```

## 🚀 Cách Sử Dụng

### Chạy Script

1. **Mở terminal/command prompt** và di chuyển đến thư mục dự án:
   ```bash
   cd /Users/dzy/BK/test/xstk_R
   ```

2. **Chạy script R**:
   ```bash
   Rscript index.r
   ```

   Hoặc mở file `index.r` trong RStudio và nhấn `Run` hoặc `Ctrl+Enter` (Windows/Linux) / `Cmd+Enter` (Mac).

### Kết Quả

Sau khi chạy script, bạn sẽ nhận được:

1. **Output trong console**:
   - Thông tin tổng quan về dataset
   - Phân tích dữ liệu thiếu
   - Thống kê mô tả theo các biến
   - Kết quả mô hình machine learning
   - Các chỉ số đánh giá (Accuracy, Precision, Recall, F1, AUC)

2. **Các biểu đồ** được lưu trong thư mục `plots/`:
   - `click_distribution.png` - Phân bố click
   - `click_by_gender.png` - Tỷ lệ click theo giới tính
   - `click_by_device.png` - Tỷ lệ click theo thiết bị
   - `click_by_position.png` - Tỷ lệ click theo vị trí quảng cáo
   - `click_by_time.png` - Tỷ lệ click theo thời gian
   - `age_distribution.png` - Phân bố độ tuổi
   - `click_by_history.png` - Tỷ lệ click theo lịch sử duyệt web
   - `variable_importance.png` - Độ quan trọng của các biến (Random Forest)
   - `logistic_coefficients.png` - Top coefficients của Logistic Regression
   - `model_comparison.png` - So sánh tất cả các mô hình
   - `roc_curves_comparison.png` - ROC curves của tất cả mô hình

## 📁 Cấu Trúc Dự Án

```
xstk_R/
├── README.md                 # File hướng dẫn này
├── index.r                   # Script R chính
├── ad_click_dataset.csv      # Dataset
└── plots/                    # Thư mục chứa các biểu đồ (tự động tạo)
    ├── click_distribution.png
    ├── click_by_gender.png
    ├── click_by_device.png
    ├── click_by_position.png
    ├── click_by_time.png
    ├── age_distribution.png
    ├── click_by_history.png
    ├── variable_importance.png
    ├── logistic_coefficients.png
    ├── model_comparison.png
    └── roc_curves_comparison.png
```

## 📈 Các Phân Tích Được Thực Hiện

### 1. Khám Phá Dữ Liệu (EDA)
- Thông tin tổng quan về dataset
- Cấu trúc và kiểu dữ liệu
- Thống kê mô tả cơ bản

### 2. Xử Lý Dữ Liệu Thiếu
- Đếm số lượng và tỷ lệ dữ liệu thiếu
- Xử lý dữ liệu thiếu cho các biến số (thay thế bằng giá trị trung bình)
- Xử lý dữ liệu thiếu cho các biến phân loại (thay thế bằng "Unknown")

### 3. Phân Tích Thống Kê
- Phân tích biến mục tiêu (click)
- Phân tích theo giới tính
- Phân tích theo loại thiết bị
- Phân tích theo vị trí quảng cáo
- Phân tích theo lịch sử duyệt web
- Phân tích theo thời gian trong ngày
- Phân tích theo độ tuổi

### 4. Trực Quan Hóa
- Biểu đồ phân bố click
- Biểu đồ so sánh tỷ lệ click theo các biến phân loại
- Biểu đồ phân bố độ tuổi
- Biểu đồ độ quan trọng của biến
- ROC curve

### 5. Machine Learning
Dự án sử dụng **3 mô hình** để dự đoán click:

#### 5.1. Random Forest
- Mô hình ensemble learning sử dụng nhiều cây quyết định
- Xử lý tốt dữ liệu phân loại và số
- Cung cấp độ quan trọng của các biến
- Tham số: ntree = 100

#### 5.2. Logistic Regression
- Mô hình tuyến tính cho bài toán classification
- Dễ giải thích với coefficients
- Nhanh và hiệu quả
- Sử dụng hàm sigmoid để dự đoán xác suất

#### 5.3. Neural Network
- Mô hình deep learning với 1 hidden layer
- 10 neurons trong hidden layer
- Regularization với decay = 0.1
- Chuẩn hóa dữ liệu trước khi training

#### Đánh Giá và So Sánh
- Chia dữ liệu train/test (70/30)
- Đánh giá tất cả mô hình với các metrics:
  - **Accuracy** (Độ chính xác)
  - **Precision** (Độ chính xác dự đoán)
  - **Recall** (Độ nhạy)
  - **F1 Score** (Trung bình điều hòa)
  - **AUC** (Area Under Curve)
- So sánh kết quả giữa các mô hình
- Xác định mô hình tốt nhất dựa trên AUC

### 6. Phân Tích Kết Hợp
- Phân tích tỷ lệ click theo kết hợp thiết bị và vị trí
- Phân tích tỷ lệ click theo kết hợp thời gian và lịch sử duyệt web

## 🔍 Giải Thích Kết Quả

### Các Chỉ Số Đánh Giá Mô Hình

- **Accuracy**: Tỷ lệ dự đoán đúng trên tổng số dự đoán
- **Precision**: Trong số các dự đoán click, có bao nhiêu là đúng
- **Recall**: Trong số các click thực tế, mô hình phát hiện được bao nhiêu
- **F1 Score**: Trung bình điều hòa của Precision và Recall
- **AUC**: Diện tích dưới đường ROC curve, càng gần 1 càng tốt (tối đa là 1)

### Độ Quan Trọng Biến

Mô hình Random Forest sẽ xác định các biến nào quan trọng nhất trong việc dự đoán click. Biến có MeanDecreaseGini cao hơn có tác động lớn hơn đến kết quả dự đoán.

## 📝 Ghi Chú

- Dataset có thể chứa dữ liệu thiếu, script đã xử lý tự động
- Mô hình Random Forest được sử dụng với 100 cây (ntree = 100)
- Dữ liệu được chia tỷ lệ 70% train và 30% test
- Tất cả các biểu đồ được lưu tự động trong thư mục `plots/`

## 🤝 Đóng Góp

Nếu bạn muốn cải thiện dự án, vui lòng:
1. Fork dự án
2. Tạo branch mới (`git checkout -b feature/AmazingFeature`)
3. Commit các thay đổi (`git commit -m 'Add some AmazingFeature'`)
4. Push lên branch (`git push origin feature/AmazingFeature`)
5. Mở Pull Request

## 📄 License

Dự án này là mã nguồn mở và có sẵn dưới [MIT License](https://opensource.org/licenses/MIT).

## 👤 Tác Giả

Dự án được phát triển cho mục đích học tập và phân tích dữ liệu.

---

**Lưu ý**: Đảm bảo bạn đã cài đặt tất cả các package R cần thiết trước khi chạy script. Nếu gặp lỗi, hãy kiểm tra lại việc cài đặt package.


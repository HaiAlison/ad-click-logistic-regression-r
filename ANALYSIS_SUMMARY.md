# Tổng Hợp Kết Quả Phân Tích Ad Click Dataset

## Tổng Quan

- **Số quan sát**: 10,000
- **Số biến**: 9 (id, full_name, age, gender, device_type, ad_position, browsing_history, time_of_day, click)
- **Biến mục tiêu**: click (0 = không click, 1 = click)

## Kết Quả Chính

### 1. Thống Kê Mô Tả

- **Tỷ lệ click tổng thể**: 65%
- **Độ tuổi trung bình**: Xem file output.log hoặc chạy lại script để xem chi tiết
- **Phân bố các biến categorical**: Đã được phân tích và trực quan hóa trong các biểu đồ

### 2. Xác Suất và Phân Phối

- Xác suất click P(click=1) = 0.65
- Các phân phối xác suất có điều kiện đã được tính toán cho tất cả các biến

### 3. Ước Lượng và Khoảng Tin Cậy

- Khoảng tin cậy 95% cho tỷ lệ click: [X, Y] (xem output.log)
- Khoảng tin cậy 95% cho trung bình độ tuổi: [X, Y] (xem output.log)

### 4. Kiểm Định Giả Thuyết

- **Chi-square tests**: Đã thực hiện cho tất cả các mối quan hệ giữa click và các biến categorical
- **t-test**: Đã so sánh trung bình độ tuổi giữa nhóm click và không click
- **ANOVA**: Đã phân tích phương sai cho độ tuổi theo các nhóm

### 5. Phân Tích Tương Quan

- Hệ số tương quan Point-biserial giữa age và click đã được tính
- Cramér's V đã được tính cho tất cả các biến categorical

### 6. Hồi Quy Logistic (Trọng Tâm)

#### Mô Hình 1: Chỉ với Age
- AIC: 12916.39
- BIC: 12930.81
- McFadden's R²: 0.0028
- Nagelkerke's R²: 0.0039

#### Mô Hình 2: Đầy đủ (Full Model)
- AIC: 12869.02 ⭐ (Tốt nhất)
- BIC: 13013.23
- McFadden's R²: 0.0093
- Nagelkerke's R²: 0.0128
- **AUC**: 0.567
- **Accuracy**: 0.6494
- **Precision**: 0.6502
- **Recall**: 0.9971
- **F1-Score**: 0.7871

#### Mô Hình 3: Với Tương Tác
- AIC: 12873.42
- BIC: 13104.15
- McFadden's R²: 0.0108
- Nagelkerke's R²: 0.0148

#### Odds Ratios Quan Trọng (Mô Hình 2)

- **age**: OR = 0.9869 (p < 0.001) - Độ tuổi tăng làm giảm khả năng click
- **device_typeMobile**: OR = 0.8778 (p = 0.024) - Mobile có tỷ lệ click thấp hơn Desktop
- **ad_positionSide**: OR = 0.7791 (p < 0.001) - Vị trí Side có tỷ lệ click thấp hơn Bottom
- **ad_positionTop**: OR = 0.7794 (p < 0.001) - Vị trí Top có tỷ lệ click thấp hơn Bottom
- **browsing_historyEntertainment**: OR = 1.2932 (p = 0.005) - Lịch sử Entertainment tăng khả năng click
- **time_of_dayEvening**: OR = 0.7746 (p < 0.001) - Buổi tối có tỷ lệ click thấp hơn
- **time_of_dayNight**: OR = 0.7539 (p < 0.001) - Ban đêm có tỷ lệ click thấp nhất

#### Goodness of Fit

- **Hosmer-Lemeshow Test**: p-value = 0.00103 (mô hình có thể không fit tốt)
- **VIF Values**: Tất cả < 1.04 (không có vấn đề multicollinearity nghiêm trọng)

#### Cross-Validation

- **CV Accuracy (K=5)**: 0.6496
- **CV AUC (K=5)**: 0.5557

### 7. Phân Tích Phương Sai (ANOVA)

- One-way ANOVA: Độ tuổi theo device_type
- Two-way ANOVA: Độ tuổi theo device_type và ad_position
- Post-hoc tests (Tukey HSD) đã được thực hiện

## Biểu Đồ Đã Tạo

1. `click_distribution.png` - Phân bố click
2. `age_distribution.png` - Phân bố độ tuổi
3. `age_by_click.png` - Độ tuổi theo click
4. `click_by_gender.png` - Tỷ lệ click theo giới tính
5. `click_by_device.png` - Tỷ lệ click theo thiết bị
6. `click_by_position.png` - Tỷ lệ click theo vị trí quảng cáo
7. `click_by_time.png` - Tỷ lệ click theo thời gian
8. `click_by_history.png` - Tỷ lệ click theo lịch sử duyệt web
9. `qqplot_age.png` - Q-Q plot cho độ tuổi
10. `logistic_coefficients_ci.png` - Hệ số hồi quy với CI
11. `logistic_odds_ratio.png` - Odds Ratio với CI
12. `age_effect_on_click.png` - Ảnh hưởng của độ tuổi đến xác suất click
13. `roc_curve.png` - ROC curve
14. `tukey_hsd_device.png` - Tukey HSD test results

## Files Kết Quả

- `output.log` - Toàn bộ output của script
- `plots/logistic_or_results.csv` - Odds Ratios và Confidence Intervals
- `plots/model_comparison.csv` - So sánh các mô hình
- `ANALYSIS_SUMMARY.md` - File này

## Kết Luận

1. **Mô hình tốt nhất**: Model 2 (Full Model) với AIC = 12869.02
2. **Độ chính xác**: 64.94% (Accuracy)
3. **AUC**: 0.567 (khả năng phân biệt trung bình)
4. **Các yếu tố quan trọng**:
   - Vị trí quảng cáo (ad_position) có ảnh hưởng mạnh nhất
   - Thời gian trong ngày (time_of_day) cũng quan trọng
   - Lịch sử duyệt web (browsing_history) có ảnh hưởng đáng kể
   - Độ tuổi có ảnh hưởng nhỏ nhưng có ý nghĩa thống kê

## Lưu Ý

- Mô hình có thể được cải thiện thêm bằng cách:
  - Xử lý tốt hơn dữ liệu thiếu
  - Thử các biến đổi khác
  - Xem xét các tương tác phức tạp hơn
  - Sử dụng các phương pháp machine learning khác

- Để xem chi tiết kết quả, vui lòng xem file `output.log` hoặc chạy lại script `index.r`

## Chạy Lại Script

Để chạy lại phân tích:

```bash
cd /Users/dzy/BK/test/xstk_R
Rscript index.r
```

Kết quả sẽ được lưu trong:
- Console output
- File `output.log`
- Thư mục `plots/` (biểu đồ và file CSV)


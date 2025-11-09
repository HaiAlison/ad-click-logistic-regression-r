# =============================================================================
# PHÂN TÍCH THỐNG KÊ CHO AD CLICK DATASET
# Bài tập lớn môn Xác suất Thống kê
# =============================================================================

# =============================================================================
# 1. THIẾT LẬP MÔI TRƯỜNG
# =============================================================================

# Tạo thư mục plots nếu chưa tồn tại
if (!dir.exists("plots")) {
  dir.create("plots")
}

# Thiết lập CRAN mirror
options(repos = c(CRAN = "https://cran.rstudio.com/"))

# Cài đặt và load các thư viện cần thiết
required_packages <- c(
  "dplyr", "ggplot2", "corrplot", "VIM", "car", 
  "DescTools", "pROC", "ResourceSelection", "vcd",
  "broom", "gridExtra", "RColorBrewer"
)

# Kiểm tra và cài đặt packages
for (pkg in required_packages) {
  if (!require(pkg, character.only = TRUE, quietly = TRUE)) {
    tryCatch({
      install.packages(pkg, dependencies = TRUE, repos = "https://cran.rstudio.com/")
      library(pkg, character.only = TRUE)
    }, error = function(e) {
      cat("Warning: Could not install package", pkg, "\n")
    })
  }
}

# Thiết lập theme cho ggplot
theme_set(theme_minimal(base_size = 12))

# =============================================================================
# 2. ĐỌC VÀ KHÁM PHÁ DỮ LIỆU
# =============================================================================

cat("=== ĐỌC DỮ LIỆU ===\n")
data <- read.csv("ad_click_dataset.csv", stringsAsFactors = FALSE)

# Tổng quan về dataset
cat("\n=== TỔNG QUAN DATASET ===\n")
cat("Số quan sát:", nrow(data), "\n")
cat("Số biến:", ncol(data), "\n")
cat("\nCấu trúc dữ liệu:\n")
str(data)

cat("\n=== THÔNG TIN CƠ BẢN ===\n")
summary(data)

# =============================================================================
# 3. XỬ LÝ DỮ LIỆU THIẾU
# =============================================================================

cat("\n=== PHÂN TÍCH DỮ LIỆU THIẾU ===\n")
missing_summary <- data.frame(
  Variable = names(data),
  Missing_Count = sapply(data, function(x) sum(is.na(x) | x == "")),
  Missing_Percent = round(sapply(data, function(x) sum(is.na(x) | x == "")) / nrow(data) * 100, 2)
)
print(missing_summary)

# Xử lý dữ liệu thiếu
data_clean <- data

# Xử lý missing cho age (thay bằng median)
data_clean$age[is.na(data_clean$age)] <- median(data_clean$age, na.rm = TRUE)

# Xử lý missing cho các biến categorical (thay bằng "Unknown")
categorical_vars <- c("gender", "device_type", "ad_position", "browsing_history", "time_of_day")
for (var in categorical_vars) {
  data_clean[[var]][data_clean[[var]] == "" | is.na(data_clean[[var]])] <- "Unknown"
}

# Chuyển đổi các biến categorical thành factor
data_clean$gender <- as.factor(data_clean$gender)
data_clean$device_type <- as.factor(data_clean$device_type)
data_clean$ad_position <- as.factor(data_clean$ad_position)
data_clean$browsing_history <- as.factor(data_clean$browsing_history)
data_clean$time_of_day <- as.factor(data_clean$time_of_day)
data_clean$click <- as.factor(data_clean$click)

cat("\n=== SAU KHI XỬ LÝ DỮ LIỆU THIẾU ===\n")
cat("Số quan sát còn lại:", nrow(data_clean), "\n")

# =============================================================================
# 4. THỐNG KÊ MÔ TẢ
# =============================================================================

cat("\n=== THỐNG KÊ MÔ TẢ ===\n")

# 4.1. Thống kê mô tả cho biến định lượng (age)
cat("\n--- Thống kê mô tả cho AGE ---\n")
age_stats <- data_clean %>%
  summarise(
    Mean = mean(age, na.rm = TRUE),
    Median = median(age, na.rm = TRUE),
    SD = sd(age, na.rm = TRUE),
    Variance = var(age, na.rm = TRUE),
    Min = min(age, na.rm = TRUE),
    Max = max(age, na.rm = TRUE),
    Q1 = quantile(age, 0.25, na.rm = TRUE),
    Q3 = quantile(age, 0.75, na.rm = TRUE),
    IQR = IQR(age, na.rm = TRUE)
  )
print(age_stats)

# 4.2. Thống kê mô tả cho biến định tính
cat("\n--- Phân bố CLICK ---\n")
click_dist <- table(data_clean$click)
print(click_dist)
print(prop.table(click_dist))

cat("\n--- Phân bố GENDER ---\n")
gender_dist <- table(data_clean$gender)
print(gender_dist)
print(prop.table(gender_dist))

cat("\n--- Phân bố DEVICE_TYPE ---\n")
device_dist <- table(data_clean$device_type)
print(device_dist)
print(prop.table(device_dist))

cat("\n--- Phân bố AD_POSITION ---\n")
position_dist <- table(data_clean$ad_position)
print(position_dist)
print(prop.table(position_dist))

cat("\n--- Phân bố BROWSING_HISTORY ---\n")
history_dist <- table(data_clean$browsing_history)
print(history_dist)
print(prop.table(history_dist))

cat("\n--- Phân bố TIME_OF_DAY ---\n")
time_dist <- table(data_clean$time_of_day)
print(time_dist)
print(prop.table(time_dist))

# 4.3. Trực quan hóa cơ bản
cat("\n=== TẠO BIỂU ĐỒ ===\n")

# Phân bố click
p1 <- ggplot(data_clean, aes(x = click, fill = click)) +
  geom_bar() +
  labs(title = "Phân bố Click", x = "Click", y = "Số lượng") +
  theme(legend.position = "none")
ggsave("plots/click_distribution.png", p1, width = 8, height = 6, dpi = 300)

# Phân bố age
p2 <- ggplot(data_clean, aes(x = age)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "white") +
  labs(title = "Phân bố Độ tuổi", x = "Độ tuổi", y = "Tần số")
ggsave("plots/age_distribution.png", p2, width = 8, height = 6, dpi = 300)

# Boxplot age theo click
p3 <- ggplot(data_clean, aes(x = click, y = age, fill = click)) +
  geom_boxplot() +
  labs(title = "Phân bố Độ tuổi theo Click", x = "Click", y = "Độ tuổi") +
  theme(legend.position = "none")
ggsave("plots/age_by_click.png", p3, width = 8, height = 6, dpi = 300)

# Click theo gender
p4 <- ggplot(data_clean, aes(x = gender, fill = click)) +
  geom_bar(position = "fill") +
  labs(title = "Tỷ lệ Click theo Giới tính", x = "Giới tính", y = "Tỷ lệ") +
  scale_y_continuous(labels = scales::percent)
ggsave("plots/click_by_gender.png", p4, width = 10, height = 6, dpi = 300)

# Click theo device type
p5 <- ggplot(data_clean, aes(x = device_type, fill = click)) +
  geom_bar(position = "fill") +
  labs(title = "Tỷ lệ Click theo Loại Thiết bị", x = "Loại Thiết bị", y = "Tỷ lệ") +
  scale_y_continuous(labels = scales::percent)
ggsave("plots/click_by_device.png", p5, width = 10, height = 6, dpi = 300)

# Click theo ad position
p6 <- ggplot(data_clean, aes(x = ad_position, fill = click)) +
  geom_bar(position = "fill") +
  labs(title = "Tỷ lệ Click theo Vị trí Quảng cáo", x = "Vị trí Quảng cáo", y = "Tỷ lệ") +
  scale_y_continuous(labels = scales::percent)
ggsave("plots/click_by_position.png", p6, width = 10, height = 6, dpi = 300)

# Click theo time of day
p7 <- ggplot(data_clean, aes(x = time_of_day, fill = click)) +
  geom_bar(position = "fill") +
  labs(title = "Tỷ lệ Click theo Thời gian", x = "Thời gian", y = "Tỷ lệ") +
  scale_y_continuous(labels = scales::percent)
ggsave("plots/click_by_time.png", p7, width = 10, height = 6, dpi = 300)

# Click theo browsing history
p8 <- ggplot(data_clean, aes(x = browsing_history, fill = click)) +
  geom_bar(position = "fill") +
  labs(title = "Tỷ lệ Click theo Lịch sử Duyệt web", x = "Lịch sử Duyệt web", y = "Tỷ lệ") +
  scale_y_continuous(labels = scales::percent) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
ggsave("plots/click_by_history.png", p8, width = 12, height = 6, dpi = 300)

cat("Đã tạo các biểu đồ cơ bản!\n")

# =============================================================================
# 5. XÁC SUẤT VÀ PHÂN PHỐI
# =============================================================================

cat("\n=== PHÂN TÍCH XÁC SUẤT VÀ PHÂN PHỐI ===\n")

# 5.1. Xác suất click
p_click <- mean(data_clean$click == "1")
cat("Xác suất click P(click=1):", round(p_click, 4), "\n")
cat("Xác suất không click P(click=0):", round(1 - p_click, 4), "\n")

# 5.2. Phân phối xác suất có điều kiện
cat("\n--- Xác suất có điều kiện ---\n")

# P(click|gender)
cat("\nP(click|gender):\n")
click_by_gender <- prop.table(table(data_clean$gender, data_clean$click), margin = 1)
print(round(click_by_gender, 4))

# P(click|device_type)
cat("\nP(click|device_type):\n")
click_by_device <- prop.table(table(data_clean$device_type, data_clean$click), margin = 1)
print(round(click_by_device, 4))

# P(click|ad_position)
cat("\nP(click|ad_position):\n")
click_by_position <- prop.table(table(data_clean$ad_position, data_clean$click), margin = 1)
print(round(click_by_position, 4))

# P(click|time_of_day)
cat("\nP(click|time_of_day):\n")
click_by_time <- prop.table(table(data_clean$time_of_day, data_clean$click), margin = 1)
print(round(click_by_time, 4))

# P(click|browsing_history)
cat("\nP(click|browsing_history):\n")
click_by_history <- prop.table(table(data_clean$browsing_history, data_clean$click), margin = 1)
print(round(click_by_history, 4))

# 5.3. Kiểm tra phân phối chuẩn của age
cat("\n--- Kiểm tra phân phối chuẩn của AGE ---\n")
shapiro_test <- shapiro.test(sample(data_clean$age, min(5000, nrow(data_clean))))
cat("Shapiro-Wilk test:\n")
print(shapiro_test)

# Q-Q plot cho age
png("plots/qqplot_age.png", width = 8, height = 6, units = "in", res = 300)
qqnorm(data_clean$age, main = "Q-Q Plot cho Độ tuổi")
qqline(data_clean$age, col = "red")
dev.off()

# 5.4. Kiểm tra phân phối binomial cho click
cat("\n--- Kiểm tra phân phối Binomial cho CLICK ---\n")
n <- nrow(data_clean)
x <- sum(data_clean$click == "1")
cat("Số lần thành công (click=1):", x, "\n")
cat("Tỷ lệ thành công:", round(x/n, 4), "\n")
cat("Kỳ vọng (n*p):", n * p_click, "\n")
cat("Phương sai (n*p*(1-p)):", n * p_click * (1 - p_click), "\n")

# =============================================================================
# 6. ƯỚC LƯỢNG VÀ KHOẢNG TIN CẬY
# =============================================================================

cat("\n=== ƯỚC LƯỢNG VÀ KHOẢNG TIN CẬY ===\n")

# 6.1. Ước lượng điểm cho tỷ lệ click
cat("\n--- Ước lượng điểm cho tỷ lệ click ---\n")
p_hat <- p_click
cat("Ước lượng điểm p̂:", round(p_hat, 4), "\n")

# 6.2. Khoảng tin cậy 95% cho tỷ lệ click
cat("\n--- Khoảng tin cậy 95% cho tỷ lệ click ---\n")
n_total <- nrow(data_clean)
z_alpha <- qnorm(0.975)
se_p <- sqrt(p_hat * (1 - p_hat) / n_total)
ci_lower <- p_hat - z_alpha * se_p
ci_upper <- p_hat + z_alpha * se_p
cat("Khoảng tin cậy 95%: [", round(ci_lower, 4), ", ", round(ci_upper, 4), "]\n")

# Sử dụng hàm prop.test
prop_test <- prop.test(x, n_total, conf.level = 0.95)
cat("\nKết quả từ prop.test:\n")
print(prop_test)

# 6.3. Khoảng tin cậy 95% cho trung bình độ tuổi
cat("\n--- Khoảng tin cậy 95% cho trung bình độ tuổi ---\n")
mean_age <- mean(data_clean$age)
se_age <- sd(data_clean$age) / sqrt(n_total)
t_critical <- qt(0.975, df = n_total - 1)
ci_age_lower <- mean_age - t_critical * se_age
ci_age_upper <- mean_age + t_critical * se_age
cat("Trung bình độ tuổi:", round(mean_age, 2), "\n")
cat("Khoảng tin cậy 95%: [", round(ci_age_lower, 2), ", ", round(ci_age_upper, 2), "]\n")

# Sử dụng hàm t.test
t_test_age <- t.test(data_clean$age, conf.level = 0.95)
cat("\nKết quả từ t.test:\n")
print(t_test_age)

# 6.4. So sánh khoảng tin cậy giữa các nhóm
cat("\n--- Khoảng tin cậy cho tỷ lệ click theo gender ---\n")
for (g in levels(data_clean$gender)) {
  subset_data <- data_clean[data_clean$gender == g, ]
  x_g <- sum(subset_data$click == "1")
  n_g <- nrow(subset_data)
  if (n_g > 0) {
    p_g <- x_g / n_g
    se_g <- sqrt(p_g * (1 - p_g) / n_g)
    ci_lower_g <- p_g - z_alpha * se_g
    ci_upper_g <- p_g + z_alpha * se_g
    cat(g, ": p̂ =", round(p_g, 4), 
        ", CI 95% = [", round(ci_lower_g, 4), ", ", round(ci_upper_g, 4), "]\n")
  }
}

# =============================================================================
# 7. KIỂM ĐỊNH GIẢ THUYẾT
# =============================================================================

cat("\n=== KIỂM ĐỊNH GIẢ THUYẾT ===\n")

# 7.1. Kiểm định tỷ lệ (z-test)
cat("\n--- Kiểm định tỷ lệ: H0: p = 0.5 ---\n")
z_test_prop <- prop.test(x, n_total, p = 0.5, alternative = "two.sided")
print(z_test_prop)

# 7.2. Kiểm định trung bình (t-test)
cat("\n--- Kiểm định trung bình độ tuổi giữa nhóm click và không click ---\n")
age_click <- data_clean$age[data_clean$click == "1"]
age_no_click <- data_clean$age[data_clean$click == "0"]
t_test_age_groups <- t.test(age_click, age_no_click)
print(t_test_age_groups)

# 7.3. Kiểm định Chi-square
cat("\n--- Kiểm định Chi-square cho độc lập ---\n")

# Click và gender
cat("\n1. Kiểm định Chi-square: Click vs Gender\n")
chisq_gender <- chisq.test(table(data_clean$click, data_clean$gender))
print(chisq_gender)

# Click và device_type
cat("\n2. Kiểm định Chi-square: Click vs Device Type\n")
chisq_device <- chisq.test(table(data_clean$click, data_clean$device_type))
print(chisq_device)

# Click và ad_position
cat("\n3. Kiểm định Chi-square: Click vs Ad Position\n")
chisq_position <- chisq.test(table(data_clean$click, data_clean$ad_position))
print(chisq_position)

# Click và browsing_history
cat("\n4. Kiểm định Chi-square: Click vs Browsing History\n")
chisq_history <- chisq.test(table(data_clean$click, data_clean$browsing_history))
print(chisq_history)

# Click và time_of_day
cat("\n5. Kiểm định Chi-square: Click vs Time of Day\n")
chisq_time <- chisq.test(table(data_clean$click, data_clean$time_of_day))
print(chisq_time)

# 7.4. Fisher's Exact Test (cho bảng 2x2 nhỏ)
cat("\n--- Fisher's Exact Test (ví dụ: Click vs Gender với 2 nhóm) ---\n")
# Chọn 2 nhóm gender phổ biến nhất
gender_levels <- names(sort(table(data_clean$gender), decreasing = TRUE))
if (length(gender_levels) >= 2) {
  data_gender_subset <- data_clean[data_clean$gender %in% gender_levels[1:2], ]
  fisher_test <- fisher.test(table(data_gender_subset$click, data_gender_subset$gender))
  print(fisher_test)
}

# 7.5. Kiểm định ANOVA
cat("\n--- One-way ANOVA: So sánh trung bình độ tuổi giữa các nhóm device_type ---\n")
anova_device <- aov(age ~ device_type, data = data_clean)
print(summary(anova_device))

# =============================================================================
# 8. PHÂN TÍCH TƯƠNG QUAN
# =============================================================================

cat("\n=== PHÂN TÍCH TƯƠNG QUAN ===\n")

# 8.1. Tương quan Pearson giữa age và click (point-biserial)
cat("\n--- Tương quan Point-biserial: Age và Click ---\n")
cor_age_click <- cor(data_clean$age, as.numeric(data_clean$click) - 1)
cat("Hệ số tương quan:", round(cor_age_click, 4), "\n")

# Kiểm định ý nghĩa
cor_test <- cor.test(data_clean$age, as.numeric(data_clean$click) - 1)
print(cor_test)

# 8.2. Tương quan Cramér's V cho các biến categorical
cat("\n--- Tương quan Cramér's V ---\n")

# Click vs Gender
cramers_v_gender <- CramerV(table(data_clean$click, data_clean$gender))
cat("Cramér's V (Click vs Gender):", round(cramers_v_gender, 4), "\n")

# Click vs Device Type
cramers_v_device <- CramerV(table(data_clean$click, data_clean$device_type))
cat("Cramér's V (Click vs Device Type):", round(cramers_v_device, 4), "\n")

# Click vs Ad Position
cramers_v_position <- CramerV(table(data_clean$click, data_clean$ad_position))
cat("Cramér's V (Click vs Ad Position):", round(cramers_v_position, 4), "\n")

# Click vs Browsing History
cramers_v_history <- CramerV(table(data_clean$click, data_clean$browsing_history))
cat("Cramér's V (Click vs Browsing History):", round(cramers_v_history, 4), "\n")

# Click vs Time of Day
cramers_v_time <- CramerV(table(data_clean$click, data_clean$time_of_day))
cat("Cramér's V (Click vs Time of Day):", round(cramers_v_time, 4), "\n")

# 8.3. Ma trận tương quan (cho các biến số)
cat("\n--- Ma trận tương quan ---\n")
numeric_data <- data_clean %>% select(age)
cor_matrix <- cor(numeric_data, use = "complete.obs")
print(cor_matrix)

# =============================================================================
# 9. PHÂN TÍCH HỒI QUY LOGISTIC (TRỌNG TÂM)
# =============================================================================

cat("\n=== PHÂN TÍCH HỒI QUY LOGISTIC ===\n")

# Chuẩn bị dữ liệu cho logistic regression
# Chuyển click về dạng số (0, 1)
data_clean$click_num <- as.numeric(data_clean$click) - 1

# 9.1. Mô hình Logistic Regression đơn giản (chỉ với age)
cat("\n--- Mô hình 1: Logistic Regression đơn giản (Age) ---\n")
model1 <- glm(click_num ~ age, data = data_clean, family = binomial(link = "logit"))
summary_model1 <- summary(model1)
print(summary_model1)

# 9.2. Mô hình Logistic Regression đầy đủ
cat("\n--- Mô hình 2: Logistic Regression đầy đủ ---\n")
model2 <- glm(click_num ~ age + gender + device_type + ad_position + 
              browsing_history + time_of_day, 
              data = data_clean, family = binomial(link = "logit"))
summary_model2 <- summary(model2)
print(summary_model2)

# 9.3. Likelihood Ratio Test
cat("\n--- Likelihood Ratio Test: So sánh mô hình 1 và 2 ---\n")
lr_test <- anova(model1, model2, test = "Chisq")
print(lr_test)

# 9.4. Odds Ratio và Confidence Intervals
cat("\n--- Odds Ratio và Confidence Intervals (Mô hình 2) ---\n")
coef_model2 <- coef(model2)
or_model2 <- exp(coef_model2)
ci_model2 <- exp(confint(model2))

or_results <- data.frame(
  Variable = names(coef_model2),
  Coefficient = round(coef_model2, 4),
  OR = round(or_model2, 4),
  CI_Lower = round(ci_model2[, 1], 4),
  CI_Upper = round(ci_model2[, 2], 4),
  P_value = round(summary_model2$coefficients[, 4], 4)
)
print(or_results)

# Lưu kết quả
write.csv(or_results, "plots/logistic_or_results.csv", row.names = FALSE)

# 9.5. Goodness of Fit
cat("\n--- Goodness of Fit ---\n")

# Deviance
cat("Deviance (Model 1):", model1$deviance, "\n")
cat("Deviance (Model 2):", model2$deviance, "\n")

# AIC
cat("AIC (Model 1):", AIC(model1), "\n")
cat("AIC (Model 2):", AIC(model2), "\n")

# BIC
cat("BIC (Model 1):", BIC(model1), "\n")
cat("BIC (Model 2):", BIC(model2), "\n")

# Pseudo R-squared
# McFadden's R²
r2_mcfadden_m1 <- 1 - (model1$deviance / model1$null.deviance)
r2_mcfadden_m2 <- 1 - (model2$deviance / model2$null.deviance)
cat("\nMcFadden's R² (Model 1):", round(r2_mcfadden_m1, 4), "\n")
cat("McFadden's R² (Model 2):", round(r2_mcfadden_m2, 4), "\n")

# Nagelkerke's R²
n <- nrow(data_clean)
r2_nagelkerke_m1 <- r2_mcfadden_m1 / (1 - exp(-model1$null.deviance / n))
r2_nagelkerke_m2 <- r2_mcfadden_m2 / (1 - exp(-model2$null.deviance / n))
cat("Nagelkerke's R² (Model 1):", round(r2_nagelkerke_m1, 4), "\n")
cat("Nagelkerke's R² (Model 2):", round(r2_nagelkerke_m2, 4), "\n")

# Cox & Snell's R²
r2_coxsnell_m1 <- 1 - exp(-(model1$null.deviance - model1$deviance) / n)
r2_coxsnell_m2 <- 1 - exp(-(model2$null.deviance - model2$deviance) / n)
cat("Cox & Snell's R² (Model 1):", round(r2_coxsnell_m1, 4), "\n")
cat("Cox & Snell's R² (Model 2):", round(r2_coxsnell_m2, 4), "\n")

# Hosmer-Lemeshow Test
cat("\n--- Hosmer-Lemeshow Test (Model 2) ---\n")
hl_test <- hoslem.test(model2$y, fitted(model2), g = 10)
print(hl_test)

# 9.6. Model Diagnostics
cat("\n--- Model Diagnostics ---\n")

# VIF (Variance Inflation Factor) - kiểm tra multicollinearity
# Chỉ áp dụng cho các biến không có missing hoàn toàn
tryCatch({
  vif_values <- vif(model2)
  cat("VIF Values:\n")
  print(vif_values)
}, error = function(e) {
  cat("Không thể tính VIF do dữ liệu có vấn đề.\n")
})

# 9.7. Dự đoán và đánh giá hiệu suất
cat("\n--- Dự đoán và Đánh giá Hiệu suất ---\n")

# Dự đoán xác suất
pred_probs_m2 <- predict(model2, type = "response")
pred_class_m2 <- ifelse(pred_probs_m2 > 0.5, 1, 0)

# Confusion Matrix
conf_matrix <- table(Predicted = pred_class_m2, Actual = data_clean$click_num)
cat("Confusion Matrix:\n")
print(conf_matrix)

# Tính các chỉ số
TP <- conf_matrix[2, 2]
TN <- conf_matrix[1, 1]
FP <- conf_matrix[2, 1]
FN <- conf_matrix[1, 2]

accuracy <- (TP + TN) / (TP + TN + FP + FN)
precision <- TP / (TP + FP)
recall <- TP / (TP + FN)
specificity <- TN / (TN + FP)
f1_score <- 2 * (precision * recall) / (precision + recall)

cat("\nCác chỉ số đánh giá:\n")
cat("Accuracy:", round(accuracy, 4), "\n")
cat("Precision:", round(precision, 4), "\n")
cat("Recall (Sensitivity):", round(recall, 4), "\n")
cat("Specificity:", round(specificity, 4), "\n")
cat("F1-Score:", round(f1_score, 4), "\n")

# ROC Curve và AUC
roc_obj <- roc(data_clean$click_num, pred_probs_m2)
auc_value <- auc(roc_obj)
cat("AUC:", round(as.numeric(auc_value), 4), "\n")

# Vẽ ROC curve
png("plots/roc_curve.png", width = 8, height = 6, units = "in", res = 300)
plot(roc_obj, main = "ROC Curve - Logistic Regression Model 2", 
     col = "steelblue", lwd = 2)
abline(a = 0, b = 1, lty = 2, col = "red")
text(0.5, 0.3, paste("AUC =", round(as.numeric(auc_value), 4)), cex = 1.2)
dev.off()

# 9.8. Cross-validation
cat("\n--- Cross-validation (K-fold, K=5) ---\n")
set.seed(123)
n_folds <- 5
folds <- sample(rep(1:n_folds, length.out = nrow(data_clean)))

cv_accuracy <- numeric(n_folds)
cv_auc <- numeric(n_folds)

for (k in 1:n_folds) {
  train_data <- data_clean[folds != k, ]
  test_data <- data_clean[folds == k, ]
  
  # Fit model
  cv_model <- glm(click_num ~ age + gender + device_type + ad_position + 
                  browsing_history + time_of_day, 
                  data = train_data, family = binomial(link = "logit"))
  
  # Predict
  cv_pred_probs <- predict(cv_model, newdata = test_data, type = "response")
  cv_pred_class <- ifelse(cv_pred_probs > 0.5, 1, 0)
  
  # Calculate accuracy
  cv_accuracy[k] <- mean(cv_pred_class == test_data$click_num)
  
  # Calculate AUC
  tryCatch({
    cv_roc <- roc(test_data$click_num, cv_pred_probs, quiet = TRUE)
    cv_auc[k] <- as.numeric(auc(cv_roc))
  }, error = function(e) {
    cv_auc[k] <- NA
  })
}

cat("Cross-validation Accuracy (mean):", round(mean(cv_accuracy), 4), "\n")
cat("Cross-validation AUC (mean):", round(mean(cv_auc, na.rm = TRUE), 4), "\n")

# 9.9. Trực quan hóa Logistic Regression
cat("\n--- Tạo biểu đồ cho Logistic Regression ---\n")

# Biểu đồ hệ số
coef_df <- data.frame(
  Variable = names(coef(model2)),
  Coefficient = coef(model2),
  CI_Lower = confint(model2)[, 1],
  CI_Upper = confint(model2)[, 2]
)

# Loại bỏ intercept để dễ nhìn
coef_df_no_int <- coef_df[-1, ]

p_coef <- ggplot(coef_df_no_int, aes(x = reorder(Variable, Coefficient), y = Coefficient)) +
  geom_point(size = 3, color = "steelblue") +
  geom_errorbar(aes(ymin = CI_Lower, ymax = CI_Upper), width = 0.2, color = "steelblue") +
  geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
  coord_flip() +
  labs(title = "Hệ số Hồi quy Logistic với Confidence Intervals",
       x = "Biến", y = "Hệ số") +
  theme_minimal()
ggsave("plots/logistic_coefficients_ci.png", p_coef, width = 10, height = 8, dpi = 300)

# Biểu đồ Odds Ratio
or_df <- data.frame(
  Variable = names(or_model2)[-1],
  OR = or_model2[-1],
  CI_Lower = ci_model2[-1, 1],
  CI_Upper = ci_model2[-1, 2]
)

p_or <- ggplot(or_df, aes(x = reorder(Variable, OR), y = OR)) +
  geom_point(size = 3, color = "darkgreen") +
  geom_errorbar(aes(ymin = CI_Lower, ymax = CI_Upper), width = 0.2, color = "darkgreen") +
  geom_hline(yintercept = 1, linetype = "dashed", color = "red") +
  coord_flip() +
  labs(title = "Odds Ratio với Confidence Intervals",
       x = "Biến", y = "Odds Ratio") +
  theme_minimal()
ggsave("plots/logistic_odds_ratio.png", p_or, width = 10, height = 8, dpi = 300)

# Biểu đồ ảnh hưởng của age đến xác suất click
age_range <- seq(min(data_clean$age), max(data_clean$age), length.out = 100)
# Dùng giá trị mode cho các biến categorical
pred_data_age <- data.frame(
  age = age_range,
  gender = names(sort(table(data_clean$gender), decreasing = TRUE))[1],
  device_type = names(sort(table(data_clean$device_type), decreasing = TRUE))[1],
  ad_position = names(sort(table(data_clean$ad_position), decreasing = TRUE))[1],
  browsing_history = names(sort(table(data_clean$browsing_history), decreasing = TRUE))[1],
  time_of_day = names(sort(table(data_clean$time_of_day), decreasing = TRUE))[1]
)

pred_age_probs <- predict(model2, newdata = pred_data_age, type = "response")
pred_age_df <- data.frame(age = age_range, probability = pred_age_probs)

p_age_effect <- ggplot(pred_age_df, aes(x = age, y = probability)) +
  geom_line(color = "steelblue", size = 1.2) +
  labs(title = "Ảnh hưởng của Độ tuổi đến Xác suất Click",
       x = "Độ tuổi", y = "Xác suất Click") +
  theme_minimal()
ggsave("plots/age_effect_on_click.png", p_age_effect, width = 8, height = 6, dpi = 300)

cat("Đã tạo các biểu đồ cho Logistic Regression!\n")

# =============================================================================
# 10. PHÂN TÍCH PHƯƠNG SAI (ANOVA)
# =============================================================================

cat("\n=== PHÂN TÍCH PHƯƠNG SAI (ANOVA) ===\n")

# 10.1. One-way ANOVA: Age theo device_type
cat("\n--- One-way ANOVA: Age theo Device Type ---\n")
anova_device <- aov(age ~ device_type, data = data_clean)
print(summary(anova_device))

# Post-hoc test (Tukey HSD)
if (summary(anova_device)[[1]][["Pr(>F)"]][1] < 0.05) {
  cat("\n--- Post-hoc Test (Tukey HSD) ---\n")
  tukey_result <- TukeyHSD(anova_device)
  print(tukey_result)
  
  # Vẽ biểu đồ
  png("plots/tukey_hsd_device.png", width = 10, height = 6, units = "in", res = 300)
  plot(tukey_result)
  dev.off()
}

# 10.2. Two-way ANOVA: Age theo device_type và ad_position
cat("\n--- Two-way ANOVA: Age theo Device Type và Ad Position ---\n")
anova_twoway <- aov(age ~ device_type * ad_position, data = data_clean)
print(summary(anova_twoway))

# Kiểm tra tương tác
cat("\n--- Kiểm tra Tương tác ---\n")
anova_interaction <- aov(age ~ device_type + ad_position + device_type:ad_position, data = data_clean)
print(summary(anova_interaction))

# =============================================================================
# 11. PHÂN TÍCH NÂNG CAO
# =============================================================================

cat("\n=== PHÂN TÍCH NÂNG CAO ===\n")

# 11.1. Test for proportions: So sánh tỷ lệ click giữa các nhóm
cat("\n--- Test for Proportions: So sánh tỷ lệ click giữa các nhóm Device Type ---\n")
device_levels <- levels(data_clean$device_type)
n_devices <- length(device_levels)

# Tạo bảng số liệu
click_by_device_table <- table(data_clean$device_type, data_clean$click)
print(click_by_device_table)

# Test for proportions
prop_test_device <- prop.test(click_by_device_table[, 2], 
                              rowSums(click_by_device_table))
print(prop_test_device)

# 11.2. Phân tích tương tác trong Logistic Regression
cat("\n--- Mô hình 3: Logistic Regression với tương tác ---\n")
# Thử một số tương tác quan trọng
model3 <- glm(click_num ~ age + gender + device_type + ad_position + 
              browsing_history + time_of_day +
              device_type:ad_position + age:gender,
              data = data_clean, family = binomial(link = "logit"))
summary_model3 <- summary(model3)
print(summary_model3)

# So sánh với mô hình 2
lr_test_m2_m3 <- anova(model2, model3, test = "Chisq")
cat("\n--- Likelihood Ratio Test: Model 2 vs Model 3 ---\n")
print(lr_test_m2_m3)

# =============================================================================
# 12. TỔNG HỢP KẾT QUẢ
# =============================================================================

cat("\n=== TỔNG HỢP KẾT QUẢ ===\n")

# Tạo bảng tổng hợp các mô hình
model_comparison <- data.frame(
  Model = c("Model 1 (Age only)", "Model 2 (Full)", "Model 3 (With interactions)"),
  AIC = c(AIC(model1), AIC(model2), AIC(model3)),
  BIC = c(BIC(model1), BIC(model2), BIC(model3)),
  Deviance = c(model1$deviance, model2$deviance, model3$deviance),
  McFadden_R2 = c(r2_mcfadden_m1, r2_mcfadden_m2, 
                  1 - (model3$deviance / model3$null.deviance)),
  Nagelkerke_R2 = c(r2_nagelkerke_m1, r2_nagelkerke_m2,
                    (1 - (model3$deviance / model3$null.deviance)) / 
                    (1 - exp(-model3$null.deviance / n)))
)

print(model_comparison)
write.csv(model_comparison, "plots/model_comparison.csv", row.names = FALSE)

# Lưu tóm tắt kết quả
cat("\n=== KẾT LUẬN ===\n")
cat("1. Tỷ lệ click tổng thể:", round(p_click * 100, 2), "%\n")
cat("2. Mô hình tốt nhất (theo AIC):", model_comparison$Model[which.min(model_comparison$AIC)], "\n")
cat("3. AUC của mô hình 2:", round(as.numeric(auc_value), 4), "\n")
cat("4. Accuracy của mô hình 2:", round(accuracy, 4), "\n")

cat("\n=== HOÀN THÀNH PHÂN TÍCH ===\n")
cat("Tất cả kết quả đã được lưu trong thư mục plots/\n")


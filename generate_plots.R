# Rグラフ生成スクリプト
# 各種基本グラフを生成してimagesフォルダに保存

# 日本語フォント設定（環境に応じて調整が必要）
if (Sys.info()["sysname"] == "Darwin") {
  par(family = "HiraKakuProN-W3")
} else if (Sys.info()["sysname"] == "Windows") {
  par(family = "Japan1GothicBBB")
}

# 1. 散布図
png("images/scatter_plot.png", width = 800, height = 600, res = 100)
x <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
y <- c(2, 4, 5, 7, 8, 10, 11, 14, 15, 18)
plot(x, y,
     main = "Scatter Plot Example",
     xlab = "X Variable",
     ylab = "Y Variable",
     col = "blue",
     pch = 19,
     cex = 1.5)
abline(lm(y ~ x), col = "red", lwd = 2)
grid(col = "lightgray", lty = "dotted")
dev.off()

# 2. 折れ線グラフ
png("images/line_plot.png", width = 800, height = 600, res = 100)
months <- c("Jan", "Feb", "Mar", "Apr", "May", "Jun")
sales <- c(100, 120, 140, 110, 160, 180)
plot(sales,
     type = "o",
     main = "Monthly Sales Trend",
     xlab = "Month",
     ylab = "Sales (10,000 JPY)",
     col = "darkgreen",
     lwd = 2,
     pch = 16,
     xaxt = "n",
     ylim = c(80, 200))
axis(1, at = 1:6, labels = months)
grid(col = "lightgray", lty = "dotted")
dev.off()

# 3. 棒グラフ
png("images/bar_plot.png", width = 800, height = 600, res = 100)
products <- c("Product A", "Product B", "Product C", "Product D", "Product E")
sales_bar <- c(45, 38, 52, 41, 35)
barplot(sales_bar,
        names.arg = products,
        main = "Sales by Product",
        xlab = "Product",
        ylab = "Sales (Million JPY)",
        col = rainbow(5),
        ylim = c(0, 60),
        las = 1)
text(x = seq(0.7, 5.5, by = 1.2),
     y = sales_bar + 2,
     labels = sales_bar,
     cex = 0.8)
grid(col = "lightgray", lty = "dotted", ny = NULL, nx = NA)
dev.off()

# 4. ヒストグラム
png("images/histogram.png", width = 800, height = 600, res = 100)
set.seed(123)
data <- rnorm(1000, mean = 100, sd = 15)
hist(data,
     main = "Distribution of Data",
     xlab = "Value",
     ylab = "Frequency",
     col = "skyblue",
     border = "white",
     breaks = 30)
box()
dev.off()

# 5. 確率密度ヒストグラム
png("images/histogram_density.png", width = 800, height = 600, res = 100)
hist(data,
     main = "Probability Density Distribution",
     xlab = "Value",
     ylab = "Density",
     col = "lightgreen",
     border = "white",
     freq = FALSE,
     breaks = 30)
curve(dnorm(x, mean = mean(data), sd = sd(data)),
      add = TRUE,
      col = "red",
      lwd = 2)
box()
dev.off()

# 6. 箱ひげ図
png("images/boxplot.png", width = 800, height = 600, res = 100)
set.seed(456)
group_A <- rnorm(50, mean = 100, sd = 10)
group_B <- rnorm(50, mean = 110, sd = 15)
group_C <- rnorm(50, mean = 95, sd = 12)
df <- data.frame(
  Value = c(group_A, group_B, group_C),
  Group = rep(c("A", "B", "C"), each = 50)
)
boxplot(Value ~ Group,
        data = df,
        main = "Distribution Comparison by Group",
        xlab = "Group",
        ylab = "Value",
        col = c("lightblue", "lightgreen", "lightyellow"),
        notch = TRUE)
means <- tapply(df$Value, df$Group, mean)
points(1:3, means, col = "red", pch = 18, cex = 1.5)
grid(col = "lightgray", lty = "dotted")
dev.off()

# 7. 円グラフ
png("images/pie_chart.png", width = 800, height = 600, res = 100)
categories <- c("Category A", "Category B", "Category C", "Category D", "Category E")
values <- c(35, 25, 20, 15, 5)
percentages <- round(values/sum(values) * 100, 1)
labels <- paste(categories, "\n", percentages, "%", sep = "")
pie(values,
    labels = labels,
    main = "Composition Ratio by Category",
    col = rainbow(5),
    clockwise = TRUE,
    init.angle = 90)
dev.off()

# 8. 複数系列の折れ線グラフ
png("images/multiple_lines.png", width = 800, height = 600, res = 100)
years <- 2019:2023
product_A <- c(100, 120, 135, 142, 160)
product_B <- c(80, 95, 110, 125, 145)
product_C <- c(60, 65, 72, 85, 98)
plot(years, product_A,
     type = "o",
     col = "blue",
     pch = 19,
     lwd = 2,
     ylim = c(50, 180),
     main = "Sales Trend by Product (2019-2023)",
     xlab = "Year",
     ylab = "Sales (Million JPY)")
lines(years, product_B, type = "o", col = "red", pch = 17, lwd = 2)
lines(years, product_C, type = "o", col = "green", pch = 15, lwd = 2)
grid(col = "lightgray", lty = "dotted")
legend("topleft",
       legend = c("Product A", "Product B", "Product C"),
       col = c("blue", "red", "green"),
       pch = c(19, 17, 15),
       lwd = 2,
       bg = "white")
dev.off()

# 9. 横向き棒グラフ
png("images/horizontal_bar.png", width = 800, height = 600, res = 100)
barplot(sales_bar,
        names.arg = products,
        main = "Sales by Product (Horizontal)",
        xlab = "Sales (Million JPY)",
        horiz = TRUE,
        col = heat.colors(5),
        las = 1,
        xlim = c(0, 60))
grid(col = "lightgray", lty = "dotted", nx = NULL, ny = NA)
dev.off()

# 10. 複合グラフ（棒グラフと折れ線グラフ）
png("images/combined_plot.png", width = 800, height = 600, res = 100)
months <- c("Jan", "Feb", "Mar", "Apr", "May", "Jun")
sales_combined <- c(120, 135, 155, 142, 168, 185)
growth_rate <- c(5, 12.5, 14.8, -8.4, 18.3, 10.1)
barplot(sales_combined,
        names.arg = months,
        col = "lightblue",
        ylim = c(0, 200),
        ylab = "Sales (Million JPY)",
        main = "Monthly Sales and Growth Rate")
par(new = TRUE)
plot(1:6, growth_rate,
     type = "o",
     col = "red",
     lwd = 2,
     pch = 16,
     axes = FALSE,
     xlab = "",
     ylab = "",
     ylim = c(-20, 30))
axis(4, col = "red", col.axis = "red")
mtext("Growth Rate (%)", side = 4, line = 3, col = "red")
legend("topleft",
       legend = c("Sales", "Growth Rate"),
       col = c("lightblue", "red"),
       pch = c(15, 16),
       bg = "white")
dev.off()

# 11. マーカーの種類
png("images/plot_markers.png", width = 800, height = 600, res = 100)
plot(1:25, pch = 1:25, cex = 2,
     main = "Marker Types (pch 1-25)",
     xlab = "Index",
     ylab = "Value",
     col = "darkblue")
text(1:25, 1:25, labels = 1:25, pos = 3, cex = 0.7)
grid(col = "lightgray", lty = "dotted")
dev.off()

# 12. 線の種類
png("images/line_types.png", width = 800, height = 600, res = 100)
x <- 1:10
plot(x, type = "n", ylim = c(0, 7),
     main = "Line Types (lty)",
     xlab = "X",
     ylab = "Line Type Number")
for(i in 1:6) {
  lines(x, rep(i, 10), lty = i, lwd = 2)
  text(10.5, i, paste("lty =", i), adj = 0)
}
grid(col = "lightgray", lty = "dotted")
dev.off()

# 13. 2x2レイアウトの例
png("images/layout_2x2.png", width = 800, height = 600, res = 100)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 2))
hist(rnorm(100), main = "Histogram", col = "lightblue")
plot(1:10, (1:10)^2, type = "l", main = "Quadratic Function", col = "red", lwd = 2)
barplot(c(3, 7, 4, 8, 5), main = "Bar Chart", col = rainbow(5))
pie(c(30, 25, 20, 15, 10), main = "Pie Chart", col = cm.colors(5))
par(mfrow = c(1, 1))
dev.off()

# 14. 相関行列のヒートマップ
png("images/heatmap.png", width = 800, height = 600, res = 100)
data(iris)
iris_numeric <- iris[, 1:4]
cor_matrix <- cor(iris_numeric)
heatmap(cor_matrix,
        main = "Iris Dataset Correlation Matrix",
        col = heat.colors(20),
        symm = TRUE,
        margins = c(10, 10))
dev.off()

print("All plots have been generated successfully in the 'images' folder!")
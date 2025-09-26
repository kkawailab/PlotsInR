# Rによる基本的なグラフ作成チュートリアル

## 目次
1. [はじめに](#はじめに)
2. [環境構築](#環境構築)
3. [基本的なグラフの種類](#基本的なグラフの種類)
   - [散布図 (Scatter Plot)](#散布図-scatter-plot)
   - [折れ線グラフ (Line Plot)](#折れ線グラフ-line-plot)
   - [棒グラフ (Bar Plot)](#棒グラフ-bar-plot)
   - [ヒストグラム (Histogram)](#ヒストグラム-histogram)
   - [箱ひげ図 (Box Plot)](#箱ひげ図-box-plot)
   - [円グラフ (Pie Chart)](#円グラフ-pie-chart)
4. [グラフのカスタマイズ](#グラフのカスタマイズ)
5. [実践的な例](#実践的な例)
6. [参考リソース](#参考リソース)

## はじめに

このチュートリアルでは、R言語を使用した基本的なグラフ作成方法について学びます。データの可視化は、データ分析において重要なステップであり、Rは強力なグラフ作成機能を提供しています。

## 環境構築

### Rのインストール

1. [R公式サイト](https://www.r-project.org/)から最新版をダウンロード
2. お使いのOSに合わせてインストーラーを実行

### RStudio（推奨）

1. [RStudio](https://www.rstudio.com/products/rstudio/download/)をダウンロード
2. インストール後、RStudioを起動

### 基本的なRコマンド

```r
# Rのバージョン確認
version

# 作業ディレクトリの確認
getwd()

# 作業ディレクトリの変更
setwd("パス/to/directory")

# パッケージのインストール
install.packages("ggplot2")

# パッケージの読み込み
library(ggplot2)
```

## 基本的なグラフの種類

### 散布図 (Scatter Plot)

2つの連続変数の関係を表示するのに最適です。

```r
# サンプルデータの作成
x <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
y <- c(2, 4, 5, 7, 8, 10, 11, 14, 15, 18)

# 基本的な散布図
plot(x, y,
     main = "散布図の例",
     xlab = "X軸ラベル",
     ylab = "Y軸ラベル",
     col = "blue",
     pch = 19)

# 回帰線の追加
abline(lm(y ~ x), col = "red", lwd = 2)
```

![散布図の例](images/scatter_plot.png)

### 折れ線グラフ (Line Plot)

時系列データや連続的な変化を表示するのに適しています。

```r
# データの作成
months <- c("1月", "2月", "3月", "4月", "5月", "6月")
sales <- c(100, 120, 140, 110, 160, 180)

# 折れ線グラフ
plot(sales,
     type = "o",  # "o"は点と線の両方を表示
     main = "月別売上推移",
     xlab = "月",
     ylab = "売上（万円）",
     col = "darkgreen",
     lwd = 2,
     pch = 16,
     xaxt = "n")  # x軸の目盛りを非表示

# カスタムx軸ラベル
axis(1, at = 1:6, labels = months)

# グリッドの追加
grid(col = "lightgray", lty = "dotted")
```

![折れ線グラフの例](images/line_plot.png)

### 棒グラフ (Bar Plot)

カテゴリカルデータの比較に最適です。

```r
# データの作成
products <- c("製品A", "製品B", "製品C", "製品D", "製品E")
sales <- c(45, 38, 52, 41, 35)

# 基本的な棒グラフ
barplot(sales,
        names.arg = products,
        main = "製品別売上高",
        xlab = "製品",
        ylab = "売上（百万円）",
        col = rainbow(5),
        ylim = c(0, 60))

# 値をバーの上に表示
text(x = seq(0.7, 5.5, by = 1.2),
     y = sales + 2,
     labels = sales,
     cex = 0.8)

# 横向き棒グラフ
barplot(sales,
        names.arg = products,
        main = "製品別売上高（横向き）",
        xlab = "売上（百万円）",
        horiz = TRUE,
        col = heat.colors(5),
        las = 1)  # ラベルの向きを調整
```

![棒グラフの例](images/bar_plot.png)

![横向き棒グラフ](images/horizontal_bar.png)

### ヒストグラム (Histogram)

データの分布を確認するのに使用します。

```r
# 正規分布に従うランダムデータの生成
set.seed(123)  # 再現性のため
data <- rnorm(1000, mean = 100, sd = 15)

# 基本的なヒストグラム
hist(data,
     main = "データの分布",
     xlab = "値",
     ylab = "頻度",
     col = "skyblue",
     border = "white",
     breaks = 30)  # ビンの数

![ヒストグラム](images/histogram.png)

# 確率密度のヒストグラム
hist(data,
     main = "確率密度分布",
     xlab = "値",
     ylab = "確率密度",
     col = "lightgreen",
     border = "white",
     freq = FALSE,  # 確率密度表示
     breaks = 30)

# 正規分布曲線の追加
curve(dnorm(x, mean = mean(data), sd = sd(data)),
      add = TRUE,
      col = "red",
      lwd = 2)
```

![確率密度分布](images/histogram_density.png)

### 箱ひげ図 (Box Plot)

データの分布と外れ値を視覚的に表現します。

```r
# 複数グループのデータ作成
set.seed(456)
group_A <- rnorm(50, mean = 100, sd = 10)
group_B <- rnorm(50, mean = 110, sd = 15)
group_C <- rnorm(50, mean = 95, sd = 12)

# データフレームに整形
df <- data.frame(
  値 = c(group_A, group_B, group_C),
  グループ = rep(c("A", "B", "C"), each = 50)
)

# 箱ひげ図
boxplot(値 ~ グループ,
        data = df,
        main = "グループ別の分布比較",
        xlab = "グループ",
        ylab = "値",
        col = c("lightblue", "lightgreen", "lightyellow"),
        notch = TRUE)  # ノッチ（信頼区間）を表示

# 平均値を追加
means <- tapply(df$値, df$グループ, mean)
points(1:3, means, col = "red", pch = 18, cex = 1.5)
```

![箱ひげ図](images/boxplot.png)

### 円グラフ (Pie Chart)

割合や構成比を表示します（ただし、使用は慎重に）。

```r
# データの作成
categories <- c("カテゴリA", "カテゴリB", "カテゴリC", "カテゴリD", "カテゴリE")
values <- c(35, 25, 20, 15, 5)

# パーセンテージの計算
percentages <- round(values/sum(values) * 100, 1)
labels <- paste(categories, "\n", percentages, "%", sep = "")

# 円グラフ
pie(values,
    labels = labels,
    main = "カテゴリ別構成比",
    col = rainbow(5),
    clockwise = TRUE,
    init.angle = 90)

# 凡例の追加
legend("topright",
       legend = categories,
       fill = rainbow(5),
       cex = 0.8)
```

![円グラフ](images/pie_chart.png)

## グラフのカスタマイズ

### 色の設定

```r
# 色の指定方法
plot(1:10, col = "red")           # 色名
plot(1:10, col = "#FF5733")       # HEXコード
plot(1:10, col = rgb(1, 0, 0))   # RGB値

# カラーパレット
rainbow(7)        # 虹色
heat.colors(5)    # 暖色系
terrain.colors(5) # 地形色
cm.colors(5)      # シアン・マゼンタ
```

### マーカーの種類 (pch)

```r
# pchパラメータの例
plot(1:25, pch = 1:25, cex = 2,
     main = "マーカーの種類（pch 1-25）")
text(1:25, 1:25, labels = 1:25, pos = 3, cex = 0.7)
```

![マーカーの種類](images/plot_markers.png)

### 線の種類 (lty)

```r
# 線種の例
x <- 1:10
plot(x, type = "n", ylim = c(0, 7),
     main = "線の種類（lty）")
for(i in 1:6) {
  lines(x, rep(i, 10), lty = i, lwd = 2)
  text(10.5, i, paste("lty =", i), adj = 0)
}
```

![線の種類](images/line_types.png)

### レイアウトの分割

```r
# 2x2のグラフレイアウト
par(mfrow = c(2, 2))

# グラフ1
hist(rnorm(100), main = "ヒストグラム", col = "lightblue")

# グラフ2
plot(1:10, (1:10)^2, type = "l", main = "二次関数", col = "red", lwd = 2)

# グラフ3
barplot(c(3, 7, 4, 8, 5), main = "棒グラフ", col = rainbow(5))

# グラフ4
pie(c(30, 25, 20, 15, 10), main = "円グラフ", col = pastel.colors(5))

# レイアウトをリセット
par(mfrow = c(1, 1))
```

![2x2レイアウト](images/layout_2x2.png)

## 実践的な例

### 例1: 複数の系列を持つ折れ線グラフ

```r
# データの準備
years <- 2019:2023
product_A <- c(100, 120, 135, 142, 160)
product_B <- c(80, 95, 110, 125, 145)
product_C <- c(60, 65, 72, 85, 98)

# グラフの作成
plot(years, product_A,
     type = "o",
     col = "blue",
     pch = 19,
     lwd = 2,
     ylim = c(50, 180),
     main = "製品別売上推移（2019-2023）",
     xlab = "年",
     ylab = "売上（百万円）")

# 他の系列を追加
lines(years, product_B, type = "o", col = "red", pch = 17, lwd = 2)
lines(years, product_C, type = "o", col = "green", pch = 15, lwd = 2)

# グリッドの追加
grid(col = "lightgray", lty = "dotted")

# 凡例
legend("topleft",
       legend = c("製品A", "製品B", "製品C"),
       col = c("blue", "red", "green"),
       pch = c(19, 17, 15),
       lwd = 2,
       bg = "white")
```

![複数系列の折れ線グラフ](images/multiple_lines.png)

### 例2: 相関行列の可視化

```r
# irisデータセットを使用
data(iris)

# 数値列のみ抽出
iris_numeric <- iris[, 1:4]

# 相関行列の計算
cor_matrix <- cor(iris_numeric)

# ヒートマップ風の表示
heatmap(cor_matrix,
        main = "アヤメデータの相関行列",
        col = heat.colors(20),
        symm = TRUE,
        margins = c(10, 10))
```

![相関行列のヒートマップ](images/heatmap.png)

### 例3: 複合グラフ（棒グラフと折れ線グラフ）

```r
# データの準備
months <- c("Jan", "Feb", "Mar", "Apr", "May", "Jun")
sales <- c(120, 135, 155, 142, 168, 185)
growth_rate <- c(5, 12.5, 14.8, -8.4, 18.3, 10.1)

# 最初の軸で棒グラフ
barplot(sales,
        names.arg = months,
        col = "lightblue",
        ylim = c(0, 200),
        ylab = "売上（百万円）",
        main = "月別売上と成長率")

# 2軸目の準備
par(new = TRUE)

# 折れ線グラフ（2軸目）
plot(1:6, growth_rate,
     type = "o",
     col = "red",
     lwd = 2,
     pch = 16,
     axes = FALSE,
     xlab = "",
     ylab = "",
     ylim = c(-20, 30))

# 2軸目の軸を追加
axis(4, col = "red", col.axis = "red")
mtext("成長率（%）", side = 4, line = 3, col = "red")

# 凡例
legend("topleft",
       legend = c("売上", "成長率"),
       col = c("lightblue", "red"),
       pch = c(15, 16),
       bg = "white")
```

![複合グラフ](images/combined_plot.png)

## 高度なグラフ作成（ggplot2）

より洗練されたグラフを作成する場合は、`ggplot2`パッケージの使用を推奨します。

```r
# ggplot2のインストールと読み込み
install.packages("ggplot2")
library(ggplot2)

# 基本的な散布図
ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width, color = Species)) +
  geom_point(size = 3) +
  theme_minimal() +
  labs(title = "アヤメの萼片の長さと幅",
       x = "萼片の長さ (cm)",
       y = "萼片の幅 (cm)")

# ファセット（グループ別グラフ）
ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width)) +
  geom_point(aes(color = Species)) +
  facet_wrap(~ Species) +
  theme_bw() +
  labs(title = "品種別散布図")
```

## グラフの保存

```r
# PNG形式で保存
png("my_plot.png", width = 800, height = 600)
plot(1:10, main = "サンプルグラフ")
dev.off()

# PDF形式で保存
pdf("my_plot.pdf", width = 8, height = 6)
plot(1:10, main = "サンプルグラフ")
dev.off()

# 複数ページのPDF
pdf("multiple_plots.pdf")
for(i in 1:3) {
  plot(1:10, main = paste("グラフ", i))
}
dev.off()
```

## よく使うパラメータ一覧

| パラメータ | 説明 | 例 |
|------------|------|-----|
| `main` | グラフのタイトル | `main = "売上推移"` |
| `xlab` | X軸ラベル | `xlab = "月"` |
| `ylab` | Y軸ラベル | `ylab = "売上（円）"` |
| `col` | 色 | `col = "blue"` |
| `pch` | 点の種類 | `pch = 19` |
| `lty` | 線の種類 | `lty = 2` |
| `lwd` | 線の太さ | `lwd = 2` |
| `cex` | 文字/点のサイズ | `cex = 1.5` |
| `xlim` | X軸の範囲 | `xlim = c(0, 100)` |
| `ylim` | Y軸の範囲 | `ylim = c(0, 200)` |
| `type` | プロットタイプ | `type = "o"` |

## トラブルシューティング

### 日本語が文字化けする場合

```r
# Macの場合
par(family = "HiraKakuProN-W3")

# Windowsの場合
par(family = "Japan1GothicBBB")

# または
Sys.setlocale("LC_ALL", "Japanese")
```

### グラフが小さすぎる/大きすぎる場合

```r
# グラフィックデバイスのサイズ調整
dev.new(width = 10, height = 8)

# RStudioの場合
# Plotsペインの「Export」→「Save as Image」でサイズ調整可能
```

## 参考リソース

- [R公式ドキュメント](https://www.r-project.org/other-docs.html)
- [ggplot2公式サイト](https://ggplot2.tidyverse.org/)
- [R Graphics Cookbook](http://www.cookbook-r.com/Graphs/)
- [CRAN Task Views](https://cran.r-project.org/web/views/)
- [R-bloggers](https://www.r-bloggers.com/)

## まとめ

このチュートリアルでは、Rの基本的なグラフ作成機能について学びました。主なポイント：

1. **基本グラフ関数**: `plot()`, `barplot()`, `hist()`, `boxplot()`, `pie()`
2. **カスタマイズ**: 色、マーカー、線種、レイアウトの調整
3. **複合グラフ**: 複数の要素を組み合わせた高度な可視化
4. **保存方法**: PNG, PDF形式でのエクスポート

データ可視化は実践を通じて上達します。様々なデータセットで試してみましょう！

---

**License**: MIT
**Author**: R Plotting Tutorial
**Last Updated**: 2024
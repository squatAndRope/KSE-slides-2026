Read a CSV, deal with missing values, three base R plots, save a figure and a table. This notebook runs **R**.

## Setup · the data 🧪

Run once: it writes `r-practice/expression.csv` (the same table as the pandas homework, with two holes in it).

```code
dir.create("r-practice", showWarnings = FALSE)
writeLines(c(
  "sample,tissue,gene,tpm,reads",
  "S01,liver,ALB,8120.5,1520300",
  "S02,liver,ALB,7950.2,1488210",
  "S03,liver,TP53,12.4,2310",
  "S04,liver,GAPDH,950.0,178900",
  "S05,brain,ALB,2.1,410",
  "S06,brain,TP53,,3620",
  "S07,brain,GAPDH,1210.7,231000",
  "S08,brain,SNAP25,640.3,121500",
  "S09,brain,SNAP25,702.8,133900",
  "S10,muscle,ALB,1.5,280",
  "S11,muscle,TP53,9.7,1850",
  "S12,muscle,GAPDH,2380.1,",
  "S13,muscle,ACTA1,5120.0,975600",
  "S14,muscle,ACTA1,4890.6,930200"
), "r-practice/expression.csv")
```

## Task 1 · Read and look 👀

Read the file into `expr`, then look at it with `head()`, `str()` and `summary()`.

```code
expr <- ...
...
```

```code
# ✅ Check
stopifnot(nrow(expr) == 14, ncol(expr) == 5)
cat("✅ correct!\n")
```

## Task 2 · Missing values 🕳️

1. `n_missing_tpm`: how many `NA` in `tpm`
2. `mean_tpm`: the mean TPM, skipping the holes
3. `complete`: only the rows **without any** `NA` (hint: `complete.cases(expr)`)

```code
n_missing_tpm <- ...
mean_tpm <- ...
complete <- ...
```

```code
# ✅ Check
stopifnot(n_missing_tpm == 1, round(mean_tpm, 1) == 2460.8)
stopifnot(nrow(complete) == 12)
cat("✅ correct!\n")
```

## Task 3 · Three plots 📊

1. A histogram of `log10(tpm + 1)`
2. A scatter plot: `reads` (x) vs `tpm` (y), with axis labels
3. A boxplot of `log10(tpm + 1)` per `tissue`

```code
...
```

## Task 4 · Save a figure 💾

Save the boxplot to `r-practice/tpm_by_tissue.png` (800 × 600). Don't forget `dev.off()`!

```code
...
```

```code
# ✅ Check
stopifnot(file.exists("r-practice/tpm_by_tissue.png"))
cat("✅ correct!\n")
```

## Task 5 · Save a table 💾

Write the muscle samples (complete rows only) to `r-practice/muscle.csv`, without row names.

```code
...
```

```code
# ✅ Check
m <- read.csv("r-practice/muscle.csv")
stopifnot(names(m)[1] == "sample", nrow(m) == 4)
cat("✅ correct!\n")
```

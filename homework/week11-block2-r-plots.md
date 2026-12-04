Read a CSV, explore it (size, columns, types, categories), deal with missing values, three base R plots, save a figure and a table. This notebook runs **R**.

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

Read the file into `expr`, then look at it with `head()`, `dim()`, `names()`, `str()` and `summary()`.

💡 Can't find the file? Check `getwd()` and `list.files()`.

```code
expr <- ...
...
```

```code
# ✅ Check
stopifnot(nrow(expr) == 14, ncol(expr) == 5)
cat("✅ correct!\n")
```

## Task 2 · Ask the table 🧐

Answer with code, not by counting by eye:

1. `n_rows`, `n_cols`: the size of the table
2. `col_names`: the column names
3. `tpm_type`: the type of the `tpm` column (`class()`)
4. `n_genes`: how many **different** genes?
5. `per_tissue`: how many samples per tissue (`table()`)
6. `top3`: the 3 rows with the highest TPM (`order(..., decreasing = TRUE)` + `head()`)
7. `mean_by_tissue`: the mean TPM per tissue, skipping holes (`tapply(..., na.rm = TRUE)`)

```code
n_rows <- ...
n_cols <- ...
col_names <- ...
tpm_type <- ...
n_genes <- ...
per_tissue <- ...
top3 <- ...
mean_by_tissue <- ...
top3
mean_by_tissue
```

```code
# ✅ Check
stopifnot(n_rows == 14, n_cols == 5)
stopifnot(identical(col_names, c("sample", "tissue", "gene", "tpm", "reads")))
stopifnot(tpm_type == "numeric", n_genes == 5)
stopifnot(per_tissue[["brain"]] == 5, per_tissue[["liver"]] == 4)
stopifnot(identical(top3$sample, c("S01", "S02", "S13")))
stopifnot(round(mean_by_tissue[["liver"]], 1) == 4258.3)
cat("✅ correct!\n")
```

## Task 3 · Missing values 🕳️

👀 Look first: how many `NA` in **each** column? `colSums(is.na(expr))`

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

## Task 4 · Three plots 📊

1. A histogram of `log10(tpm + 1)`
2. A scatter plot: `reads` (x) vs `tpm` (y), with axis labels
3. A boxplot of `log10(tpm + 1)` per `tissue`

```code
...
```

## Task 5 · Save a figure 💾

Save the boxplot to `r-practice/tpm_by_tissue.png` (800 × 600). Don't forget `dev.off()`!

```code
...
```

```code
# ✅ Check
stopifnot(file.exists("r-practice/tpm_by_tissue.png"))
cat("✅ correct!\n")
```

## Task 6 · Save a table 💾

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

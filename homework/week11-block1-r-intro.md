Vectors, indexing from **1**, data frames. This notebook runs **R** (kernel *R*).
No R kernel in Jupyter? Copy the code cells into an R script in RStudio instead.

💡 `stopifnot(...)` in the ✅ Check cells stops with an error if something is not `TRUE`.

## Task 1 · Predict, then run 🔮

```code
x <- c(10, 20, 30, 40)
x[1]          # I think: ...
x[length(x)]  # I think: ...
x[-1]         # I think: ... (careful: NOT the same as Python!)
x * 2 + 1     # I think: ...
x > 15        # I think: ...
```

## Task 2 · A vector of read lengths 📏

```code
reads <- c(150, 148, 90, 151, 35, 150, 120)
```

1. `n_reads`: how many reads
2. `avg`: the mean length
3. `long_reads`: only the reads of at least 100 bp
4. `n_short`: how many reads are shorter than 100 (hint: `sum()` of a TRUE/FALSE vector)

```code
n_reads <- ...
avg <- ...
long_reads <- ...
n_short <- ...
```

```code
# ✅ Check
stopifnot(n_reads == 7, round(avg, 1) == 120.6)
stopifnot(identical(long_reads, c(150, 148, 151, 150, 120)), n_short == 2)
cat("✅ correct!\n")
```

## Task 3 · Indexing from 1 ⚠️

The Python code `codons[0]`, `codons[1:3]` and `codons[-1]` gives the first, the second and third, and the last codon.
Write the R version.

```code
codons <- c("ATG", "GCC", "AAA", "TAA")
first <- ...
second_third <- ...
last <- ...
```

```code
# ✅ Check
stopifnot(first == "ATG", identical(second_third, c("GCC", "AAA")), last == "TAA")
cat("✅ correct!\n")
```

## Task 4 · A data frame 📊

Build `genes` with three columns and five rows:

| name | length | chrom |
|---|---|---|
| TP53 | 19070 | 17 |
| BRCA1 | 81189 | 17 |
| BRCA2 | 85183 | 13 |
| CFTR | 188703 | 7 |
| HBB | 1608 | 11 |

Then:

1. add a column `length_kb`
2. `on_17`: only the genes on chromosome 17
3. `longest`: the **name** of the longest gene (hint: `which.max()`)

```code
genes <- data.frame(
  ...
)
...
on_17 <- ...
longest <- ...
```

```code
# ✅ Check
stopifnot(nrow(genes) == 5, "length_kb" %in% names(genes))
stopifnot(nrow(on_17) == 2, longest == "CFTR")
cat("✅ correct!\n")
```

## Bonus · `summary()` and `str()` 🔍

Run both on `genes`. Which one is like pandas `describe()`, and which like `info()`?

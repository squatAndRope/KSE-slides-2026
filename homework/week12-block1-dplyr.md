`filter`, `select`, `arrange`, `mutate`, `group_by` + `summarise`, `count`, chained with `|>`. This notebook runs **R**.

Need the packages? Run once: `install.packages("dplyr")`

## Setup · the data 🧪

```code
library(dplyr)

expr <- data.frame(
  sample = sprintf("S%02d", 1:14),
  tissue = c(rep("liver", 4), rep("brain", 5), rep("muscle", 5)),
  gene   = c("ALB", "ALB", "TP53", "GAPDH", "ALB", "TP53", "GAPDH", "SNAP25", "SNAP25",
             "ALB", "TP53", "GAPDH", "ACTA1", "ACTA1"),
  tpm    = c(8120.5, 7950.2, 12.4, 950.0, 2.1, 18.9, 1210.7, 640.3, 702.8,
             1.5, 9.7, 2380.1, 5120.0, 4890.6),
  reads  = c(1520300, 1488210, 2310, 178900, 410, 3620, 231000, 121500, 133900,
             280, 1850, 452100, 975600, 930200)
)
head(expr)
```

## Task 1 · Filter & select 🎯

1. `brain_genes`: brain samples, only the columns `sample`, `gene`, `tpm`
2. `high`: samples with `tpm > 1000` and `reads > 500000`

```code
brain_genes <- expr |> ...
high <- expr |> ...
```

```code
# ✅ Check
stopifnot(nrow(brain_genes) == 5, identical(names(brain_genes), c("sample", "gene", "tpm")))
stopifnot(identical(high$sample, c("S01", "S02", "S13", "S14")))
cat("✅ correct!\n")
```

## Task 2 · Arrange & mutate 🔃

`ranked`: add `log_tpm = log10(tpm + 1)` and sort from the highest TPM. Keep it in a new variable.

```code
ranked <- expr |> ...
head(ranked, 3)
```

```code
# ✅ Check
stopifnot("log_tpm" %in% names(ranked), ranked$sample[1] == "S01", ranked$sample[3] == "S13")
cat("✅ correct!\n")
```

## Task 3 · Per group 👥

`per_tissue`: per tissue, the number of samples (`n()`), the mean TPM and the total reads.

```code
per_tissue <- expr |> ...
per_tissue
```

```code
# ✅ Check
stopifnot(nrow(per_tissue) == 3)
stopifnot(per_tissue$n[per_tissue$tissue == "brain"] == 5)
cat("✅ correct!\n")
```

💡 The check expects the count column to be called `n`.

## Task 4 · One pipeline, one question 🔗

Which gene has the **highest mean TPM** across its samples? Answer with **one** pipeline that ends in a
one-row data frame (`group_by` → `summarise` → `slice_max`).

```code
top_gene <- expr |> ...
top_gene
```

```code
# ✅ Check
stopifnot(nrow(top_gene) == 1, top_gene$gene == "ACTA1")
cat("✅ correct!\n")
```

## Bonus · `count()` 🧮

How many samples per gene, most common first? One line.

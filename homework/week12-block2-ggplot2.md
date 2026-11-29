data + `aes()` + `geom_...()`, layered with `+`. This notebook runs **R**.

Need the packages? Run once: `install.packages(c("dplyr", "ggplot2"))`

## Setup · the data 🧪

```code
library(dplyr)
library(ggplot2)

expr <- data.frame(
  sample = sprintf("S%02d", 1:14),
  tissue = c(rep("liver", 4), rep("brain", 5), rep("muscle", 5)),
  gene   = c("ALB", "ALB", "TP53", "GAPDH", "ALB", "TP53", "GAPDH", "SNAP25", "SNAP25",
             "ALB", "TP53", "GAPDH", "ACTA1", "ACTA1"),
  tpm    = c(8120.5, 7950.2, 12.4, 950.0, 2.1, 18.9, 1210.7, 640.3, 702.8,
             1.5, 9.7, 2380.1, 5120.0, 4890.6),
  reads  = c(1520300, 1488210, 2310, 178900, 410, 3620, 231000, 121500, 133900,
             280, 1850, 452100, 975600, 930200)
) |>
  mutate(log_tpm = log10(tpm + 1))
dir.create("ggplot-practice", showWarnings = FALSE)
```

## Task 1 · Distribution 📊

Histogram of `log_tpm` with 8 bins, filled with a colour of your choice, with a title and axis labels.

```code
...
```

## Task 2 · Relationship, coloured by group 🎨

Scatter: `reads` (x) vs `tpm` (y), **coloured by** `tissue`, point size 3, `theme_minimal()`.
Save it with `ggsave("ggplot-practice/reads_vs_tpm.png", width = 7, height = 5)`.

💡 Try `+ scale_x_log10() + scale_y_log10()`: what changes?

```code
...
```

## Task 3 · Compare groups 📦

Boxplot of `log_tpm` per `tissue`, with the points on top (`+ geom_jitter(width = 0.1)`).

```code
...
```

## Task 4 · dplyr → ggplot2 🤝

Bar chart of the **mean TPM per gene** (`geom_col`), sorted from highest to lowest.
Save it as `ggplot-practice/mean_tpm_per_gene.png`.

💡 Sorting bars: `aes(x = reorder(gene, -mean_tpm), y = mean_tpm)`

```code
expr |>
  group_by(gene) |>
  summarise(mean_tpm = mean(tpm)) |>
  ...
```

```code
# ✅ Check
stopifnot(file.exists("ggplot-practice/reads_vs_tpm.png"))
stopifnot(file.exists("ggplot-practice/mean_tpm_per_gene.png"))
cat("✅ correct!\n")
```

## Bonus · Small multiples 🪟

Your scatter from task 2, with `+ facet_wrap(~ tissue)`. When is this better than colours?

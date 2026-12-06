The analysis **behind** the Shiny app's data, step by step: the airway RNA-seq experiment, from counts to gene names, a volcano plot and GO enrichment. This notebook runs **R**.

⏳ The first cell installs the packages: in Colab DESeq2 can take 10–20 minutes, start it first and read the tasks meanwhile.

## Setup 📦

```code
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
for (pkg in c("org.Hs.eg.db", "DESeq2", "airway", "clusterProfiler")) {
  if (!requireNamespace(pkg, quietly = TRUE)) BiocManager::install(pkg, update = FALSE, ask = FALSE)
}
for (pkg in c("dplyr", "ggplot2")) if (!requireNamespace(pkg, quietly = TRUE)) install.packages(pkg)

suppressMessages({
  library(org.Hs.eg.db)
  library(DESeq2)
  library(airway)
  library(clusterProfiler)
  library(dplyr)          # last!
  library(ggplot2)
})
dir.create("results", showWarnings = FALSE)
```

## Task 1 · Gene IDs 🏷️

With `mapIds()` and `org.Hs.eg.db`:

1. `ensembl_ids`: the Ensembl IDs of `c("TP53", "BRCA1", "INS")`
2. `full_names`: their full names (`column = "GENENAME"`)
3. `symbol`: the symbol of `"ENSG00000152583"` (the other way round: `keytype = "ENSEMBL"`)

```code
ensembl_ids <- ...
full_names <- ...
symbol <- ...
full_names
```

```code
# ✅ Check
stopifnot(ensembl_ids[["TP53"]] == "ENSG00000141510", ensembl_ids[["BRCA1"]] == "ENSG00000012048")
stopifnot(full_names[["INS"]] == "insulin", symbol == "SPARCL1")
cat("✅ correct!\n")
```

## Task 2 · A gene table 📋

`info`: one table for `c("TP53", "BRCA1", "INS")` with the columns `ENTREZID` and `GENENAME`,
using `AnnotationDbi::select()` (why not just `select()`? 🤔)

```code
info <- ...
info
```

```code
# ✅ Check
stopifnot(nrow(info) == 3, all(c("SYMBOL", "ENTREZID", "GENENAME") %in% colnames(info)))
stopifnot(info$ENTREZID[info$SYMBOL == "TP53"] == "7157")
cat("✅ correct!\n")
```

## Task 3 · Inside airway 📦

```code
data(airway)
```

1. `n_genes`, `n_samples`: the dimensions (`dim()` or `nrow()` / `ncol()`)
2. `n_trt`: how many samples were treated (`airway$dex == "trt"`)
3. `first_count`: the count of gene `"ENSG00000000003"` in sample `"SRR1039508"` (`assay()`)
4. `n_zero`: how many genes have **zero** reads in all samples (`rowSums()`)

```code
n_genes <- ...
n_samples <- ...
n_trt <- ...
first_count <- ...
n_zero <- ...
c(n_genes, n_samples, n_trt, first_count, n_zero)
```

```code
# ✅ Check
stopifnot(n_genes == 63677, n_samples == 8, n_trt == 4)
stopifnot(first_count == 679, n_zero == 30208)
cat("✅ correct!\n")
```

## Task 4 · DESeq2 🔬

1. Build `dds` with `design = ~ cell + dex`, make `"untrt"` the reference level, run `DESeq()`
2. `de_table`: the `results()` as a data frame, without `NA` in `padj`
3. `n_sig`: genes with `padj < 0.05`; `n_up`: of those, how many with `log2FoldChange > 0`
4. `top10`: the 10 genes with the smallest `padj`, plus a column `symbol` (`mapIds()` on `rownames()`)

```code
dds <- ...
...
de_table <- ...
n_sig <- ...
n_up <- ...
top10 <- ...
top10[, c("symbol", "log2FoldChange", "padj")]
```

```code
# ✅ Check (numbers can move a little between package versions)
stopifnot(n_sig > 3500, n_sig < 4500, n_up > n_sig / 2 - 500, n_up < n_sig)
stopifnot(nrow(top10) == 10, top10$symbol[1] == "SPARCL1")
cat("✅ correct!\n")
```

## Task 5 · Volcano plot 🌋

`volcano`: a volcano plot of `de_table` (x = `log2FoldChange`, y = `-log10(padj)`, colour = `padj < 0.05`),
with a title and axis labels. Save it as `results/volcano.png` with `ggsave()`.

```code
volcano <- ...
ggsave(...)   # results/volcano.png
volcano
```

```code
# ✅ Check
stopifnot(inherits(volcano, "ggplot"), file.exists("results/volcano.png"))
cat("✅ correct!\n")
```

## Task 6 · What do the up genes do? 🧩

1. `up_genes`: Ensembl IDs (the row names of `de_table`) with `padj < 0.05` and `log2FoldChange > 1`
2. `go_up`: `enrichGO()` on `up_genes`, with `universe = rownames(de_table)`, `OrgDb = org.Hs.eg.db`, `keyType = "ENSEMBL"`, `ont = "BP"`
3. `top_terms`: the `Description` of the first 10 rows of `as.data.frame(go_up)`
4. Is there a term with **hormone** in it? Why does that make sense for dexamethasone? 💊

```code
up_genes <- ...
go_up <- ...
top_terms <- ...
top_terms
```

```code
# ✅ Check
stopifnot(length(up_genes) > 400, length(up_genes) < 650, nrow(as.data.frame(go_up)) > 10)
stopifnot(any(grepl("hormone", top_terms)))
cat("✅ correct!\n")
```

## Bonus · One gene up close 🔍

`plotCounts(dds, gene = "ENSG00000152583", intgroup = "dex", returnData = TRUE)` and a ggplot of the counts
per group (log scale). How many times higher is SPARCL1 with dexamethasone? Compare with `2^log2FoldChange`.

# Run ONCE: the RNA-seq analysis from the tutorial, saved for the app
library(DESeq2)
library(airway)
library(org.Hs.eg.db)
library(dplyr)          # last!

data(airway)
dds <- DESeqDataSet(airway, design = ~ cell + dex)
dds$dex <- relevel(dds$dex, ref = "untrt")
dds <- DESeq(dds)

de_table <- as.data.frame(results(dds))
de_table$gene_id <- rownames(de_table)
de_table$symbol  <- mapIds(org.Hs.eg.db, keys = de_table$gene_id,
                           keytype = "ENSEMBL", column = "SYMBOL")
de_table <- de_table |>
  filter(!is.na(padj), !is.na(symbol)) |>
  arrange(padj) |>
  distinct(symbol, .keep_all = TRUE) |>         # one row per gene name
  select(symbol, gene_id, baseMean, log2FoldChange, padj)
rownames(de_table) <- NULL

gene_counts <- counts(dds, normalized = TRUE)[de_table$gene_id, ]
samples <- as.data.frame(colData(dds))[, c("cell", "dex")]

dir.create("data", showWarnings = FALSE)
saveRDS(de_table, "data/de_table.rds")
saveRDS(gene_counts, "data/gene_counts.rds")
saveRDS(samples, "data/samples.rds")

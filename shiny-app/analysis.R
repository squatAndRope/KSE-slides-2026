# analysis.R: the heavy Bioconductor work.
# Run it piece by piece (Ctrl/Cmd + Enter). Every step saves a result into data/ for the app.
# from Bioconductor (BiocManager::install):
library(airway)           # the DATA: 8 RNA-seq samples, ready in R
library(DESeq2)           # the STATISTICS: normalising, PCA, changed genes
library(org.Hs.eg.db)     # a DATABASE of human genes: ID <-> name
library(clusterProfiler)  # what do the genes DO? (next class)
# from CRAN (install.packages):
library(dplyr)            # tables: filter(), arrange()... load it LAST!

dir.create("data", showWarnings = FALSE)   # a folder for the results

# ---- Step 2 · the data ----
data(airway)
airway
samples <- data.frame(sample = colnames(airway),
                      cell   = airway$cell,
                      dex    = airway$dex)
saveRDS(samples, "data/samples.rds")

# ---- Step 3 · quality ----
library_sizes <- data.frame(sample        = colnames(airway),
                            million_reads = colSums(assay(airway)) / 1e6,
                            cell          = airway$cell,
                            dex           = airway$dex)
saveRDS(library_sizes, "data/library_sizes.rds")

# ---- Step 4 · PCA ----
dds <- DESeqDataSet(airway, design = ~ cell + dex)
dds$dex <- relevel(dds$dex, ref = "untrt")
vsd <- vst(dds)
pca <- plotPCA(vsd, intgroup = c("dex", "cell"), returnData = TRUE)
saveRDS(pca, "data/pca.rds")

# ---- Step 5 · which genes changed? (+ counts for step 9) ----
dds <- DESeq(dds)
de_table <- as.data.frame(results(dds))
de_table$gene_id <- rownames(de_table)
de_table$symbol  <- mapIds(org.Hs.eg.db, keys = de_table$gene_id,
                           keytype = "ENSEMBL", column = "SYMBOL")
de_table <- de_table |>
  filter(!is.na(padj), !is.na(symbol)) |>
  arrange(padj) |>
  distinct(symbol, .keep_all = TRUE) |>
  select(symbol, gene_id, baseMean, log2FoldChange, padj)
rownames(de_table) <- NULL
saveRDS(de_table, "data/de_table.rds")

gene_counts <- counts(dds, normalized = TRUE)[de_table$gene_id, ]
saveRDS(gene_counts, "data/gene_counts.rds")

# ---- Step 10 · what do the genes do? ----
up_genes   <- de_table$gene_id[de_table$padj < 0.05 & de_table$log2FoldChange > 1]
down_genes <- de_table$gene_id[de_table$padj < 0.05 & de_table$log2FoldChange < -1]
go_up   <- enrichGO(up_genes,   universe = de_table$gene_id, OrgDb = org.Hs.eg.db,
                    keyType = "ENSEMBL", ont = "BP")
go_down <- enrichGO(down_genes, universe = de_table$gene_id, OrgDb = org.Hs.eg.db,
                    keyType = "ENSEMBL", ont = "BP")
go_terms <- bind_rows(up   = as.data.frame(go_up),
                      down = as.data.frame(go_down), .id = "direction")
saveRDS(go_terms, "data/go_terms.rds")

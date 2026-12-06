# Airway dashboard · Shiny tutorial (Week 13)

An interactive dashboard for a real RNA-seq experiment (`airway`: human airway smooth muscle cells,
untreated vs treated with dexamethasone, Himes et al. 2014), built step by step in Week 13.

- `analysis.R`: the Bioconductor analysis (DESeq2, PCA, gene names, GO enrichment). Run it line by line; every step saves its result into `data/`.
- `app.R`: the finished dashboard. Open the folder as an RStudio project and click **Run App**.
- `steps/`: the full `app.R` after every step (`step01.R` = an empty app that runs … `step10.R` = the finished dashboard). Lost? Copy the step you are on into your `app.R`.
- `data/`: the results the app reads.

Packages:

```r
install.packages(c("shiny", "DT", "ggplot2", "dplyr", "BiocManager"))
BiocManager::install(c("airway", "DESeq2", "org.Hs.eg.db", "clusterProfiler"))   # only for analysis.R
```

## Plan B

If the Bioconductor packages don't install, download the ready results and keep building the app.
In the Console, inside your project:

```r
dir.create("data", showWarnings = FALSE)
url <- "https://github.com/squatAndRope/KSE-slides-2026/raw/main/shiny-app/data/"
for (file in c("samples.rds", "library_sizes.rds", "pca.rds",
               "de_table.rds", "gene_counts.rds", "go_terms.rds")) {
  download.file(paste0(url, file), file.path("data", file), mode = "wb")
}
```

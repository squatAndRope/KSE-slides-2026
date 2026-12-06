# Airway explorer · Shiny tutorial (Week 13, Block 2)

- `app.R`: the finished app from the tutorial. Open the folder as an RStudio project and click **Run App**.
- `data/`: the three files the app reads (`de_table.rds`, `gene_counts.rds`, `samples.rds`).
- `prepare_data.R`: how the data was made (DESeq2 on the `airway` dataset + gene names from `org.Hs.eg.db`). Run it once if you want to rebuild `data/`.

Packages: `install.packages(c("shiny", "DT", "dplyr", "ggplot2"))`. For `prepare_data.R` also
`BiocManager::install(c("DESeq2", "airway", "org.Hs.eg.db"))`.

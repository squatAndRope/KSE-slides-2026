Tutorial 1 again, on your own: get to know **BRCA1** (a breast cancer gene). This notebook runs **R**.

⏳ The first cell installs the packages: in Colab it can take 5–10 minutes, start it first and read the tasks meanwhile.

## Setup 📦

```code
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
for (pkg in c("Biostrings", "org.Hs.eg.db")) {
  if (!requireNamespace(pkg, quietly = TRUE)) BiocManager::install(pkg, update = FALSE, ask = FALSE)
}
for (pkg in c("rentrez", "dplyr")) if (!requireNamespace(pkg, quietly = TRUE)) install.packages(pkg)

suppressMessages({
  library(rentrez)
  library(Biostrings)
  library(org.Hs.eg.db)
  library(dplyr)          # last!
})
dir.create("data", showWarnings = FALSE)
dir.create("results", showWarnings = FALSE)
```

## Task 1 · What is this gene? 🔎

1. `gene_hits`: search `db = "gene"` for `"BRCA1[Gene Name] AND Homo sapiens[Organism]"`
2. `gene_id`: the first ID
3. `gene_info`: its `entrez_summary()`
4. `location`: its map location; read `gene_info$summary` too

```code
gene_hits <- ...
gene_id <- ...
gene_info <- ...
location <- ...
c(gene_id, gene_info$description, location)
```

```code
# ✅ Check
stopifnot(gene_id == "672", gene_info$description == "BRCA1 DNA repair associated")
stopifnot(location == "17q21.31")
cat("✅ correct!\n")
```

## Task 2 · Which record do I need? 🗂️

1. `n_records`: how many RefSeq nucleotide records exist for BRCA1 in humans? (`hits$count`)
2. The reference transcript (MANE Select) of BRCA1 is `NM_007294`: check it on the NCBI Gene page.
   `mrna_summary`: its `entrez_summary()` from `db = "nucleotide"`, then look at `$title` and `$slen`

```code
hits <- ...
n_records <- ...
mrna_summary <- ...
c(n_records, mrna_summary$title, mrna_summary$slen)
```

```code
# ✅ Check
stopifnot(n_records > 100, grepl("BRCA1", mrna_summary$title), grepl("variant 1", mrna_summary$title))
stopifnot(mrna_summary$slen == 7088)
cat("✅ correct!\n")
```

## Task 3 · Download once, look inside 💾

1. Download the FASTA of `NM_007294` into `data/brca1_mrna.fasta`, **only if the file doesn't exist yet**
2. `brca1_seq`: the sequence (read the file, then `[[1]]`)
3. `gc`: its GC fraction as a plain number; `n_cg`: its number of `"CG"` pairs

```code
...
brca1_seq <- ...
gc <- ...
n_cg <- ...
c(length(brca1_seq), round(gc, 3), n_cg)
```

```code
# ✅ Check
stopifnot(file.exists("data/brca1_mrna.fasta"), length(brca1_seq) == 7088)
stopifnot(round(gc, 3) == 0.418, n_cg > 50)
cat("✅ correct!\n")
```

## Task 4 · The coding part ✂️

1. `brca1_cds`: the CDS of `NM_007294` (`rettype = "fasta_cds_na"`), saved to `data/brca1_cds.fasta`, then `[[1]]`
2. `cds_start`: where the CDS starts inside the mRNA (`matchPattern()` + `start()`)
3. How much of the mRNA codes for protein? `coding_share` = CDS length / mRNA length

```code
brca1_cds <- ...
cds_start <- ...
coding_share <- ...
c(length(brca1_cds), cds_start, round(coding_share, 2))
```

```code
# ✅ Check
stopifnot(length(brca1_cds) == 5592, cds_start == 114, round(coding_share, 2) == 0.79)
cat("✅ correct!\n")
```

## Task 5 · The protein, and a check ✅

1. `brca1_protein`: the protein `NP_009225` from `db = "protein"`, saved to `data/brca1_protein.fasta`, then `[[1]]` (AA, not DNA!)
2. `same`: is `translate(brca1_cds)` the same protein? (careful: the translation ends with `*`)

```code
brca1_protein <- ...
same <- ...
c(length(brca1_protein), same)
```

```code
# ✅ Check
stopifnot(length(brca1_protein) == 1863, isTRUE(same))
cat("✅ correct!\n")
```

## Task 6 · Other names and a report 📋

1. `ensembl` and `uniprot`: BRCA1's Ensembl and UniProt IDs (`mapIds()`)
2. `report`: a one-row data frame with `symbol`, `location`, `ensembl`, `uniprot`, `mrna_bp`, `cds_bp`, `protein_aa`, `gc`
3. Save it as `results/brca1_report.csv`

```code
ensembl <- ...
uniprot <- ...
report <- ...
...
report
```

```code
# ✅ Check
stopifnot(ensembl == "ENSG00000012048", uniprot == "P38398")
stopifnot(nrow(report) == 1, report$protein_aa == 1863, file.exists("results/brca1_report.csv"))
cat("✅ correct!\n")
```

## Bonus · One function for any gene 🧩

Write `gene_report(symbol, mrna_id, protein_id)` that does tasks 3–6 and returns the one-row report.
Test it on TP53 (`NM_000546`, `NP_000537`), then `rbind()` both reports into one table.

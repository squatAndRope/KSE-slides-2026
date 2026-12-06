Bioconductor in practice: Biostrings for sequences, rentrez for NCBI. This notebook runs **R**.

⏳ The first cell installs the packages: in Colab it can take 5–10 minutes, start it first and read the tasks meanwhile.

## Setup 📦

```code
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
if (!requireNamespace("Biostrings", quietly = TRUE)) BiocManager::install("Biostrings", update = FALSE, ask = FALSE)
if (!requireNamespace("rentrez", quietly = TRUE)) install.packages("rentrez")

suppressMessages({
  library(Biostrings)
  library(rentrez)
})
```

## Task 1 · One sequence 🧬

```code
dna <- DNAString("ATGGCCATTGTAATGGGCCGCTGAAAGGGTGCCCGATAG")
```

1. `n_bp`: its length
2. `rev_comp`: the reverse complement, as a character string (`as.character()`)
3. `protein`: the translated protein, as a character string
4. `gc`: the GC fraction (`letterFrequency()` with `as.prob = TRUE`), as a plain number (`as.numeric()`)
5. `n_ggg`: how many times `"GGG"` occurs (`countPattern()`)

```code
n_bp <- ...
rev_comp <- ...
protein <- ...
gc <- ...
n_ggg <- ...
c(n_bp, rev_comp, protein, round(gc, 2), n_ggg)
```

```code
# ✅ Check
stopifnot(n_bp == 39, rev_comp == "CTATCGGGCACCCTTTCAGCGGCCCATTACAATGGCCAT")
stopifnot(protein == "MAIVMGR*KGAR*", round(gc, 2) == 0.56, n_ggg == 2)
cat("✅ correct!\n")
```

## Task 2 · A FASTA file 📄

This cell writes a small FASTA file for you:

```code
writeLines(c(">gene1 kinase", "ATGGCGCCGAAAGGCTTTACGGCATTAGCGGATAA",
             ">gene2 transporter", "ATGAAATTTAAACCCTAA",
             ">gene3 hypothetical", "ATGGGGCCCCGGGGCCCGCGCGCGGCCTAG"), "genes.fasta")
```

1. `seqs`: read it with `readDNAStringSet()`
2. `n_seqs`: how many sequences?
3. `genes`: a data frame with columns `name`, `length`, `gc` (hint: `as.vector()` around `letterFrequency()`)
4. `richest`: the `name` of the sequence with the highest GC

```code
seqs <- ...
n_seqs <- ...
genes <- ...
richest <- ...
genes
```

```code
# ✅ Check
stopifnot(n_seqs == 3, identical(genes$length, c(35L, 18L, 30L)))
stopifnot(isTRUE(all.equal(round(genes$gc, 2), c(0.51, 0.22, 0.87))))
stopifnot(richest == "gene3 hypothetical")
cat("✅ correct!\n")
```

## Task 3 · Filter and save 💾

1. `long`: only the sequences longer than 20 bp
2. Save them to `long_genes.fasta` with `writeXStringSet()`
3. `proteins`: `translate()` all of `seqs` (expect a warning ⚠️: why?)

```code
long <- ...
...
proteins <- ...
proteins
```

```code
# ✅ Check
stopifnot(length(long) == 2, file.exists("long_genes.fasta"))
stopifnot(length(readDNAStringSet("long_genes.fasta")) == 2)
stopifnot(as.character(proteins[[2]]) == "MKFKP*")
cat("✅ correct!\n")
```

## Task 4 · Download from NCBI 🌐

1. `hits`: search `db = "nucleotide"` for `"TP53[Gene] AND Homo sapiens[Organism] AND RefSeq[Filter]"`
2. `tp53_fasta`: fetch `NM_000546` as FASTA (`entrez_fetch()`), save it to `tp53.fasta` (`writeLines()`)
3. `tp53`: read the file with `readDNAStringSet()`
4. `tp53_gc`: its GC fraction, as a plain number

```code
hits <- ...
tp53_fasta <- ...
...
tp53 <- ...
tp53_gc <- ...
c(hits$count, names(tp53), width(tp53), round(tp53_gc, 2))
```

```code
# ✅ Check
stopifnot(hits$count > 0, grepl("NM_000546", names(tp53)), grepl("TP53", names(tp53)))
stopifnot(width(tp53) > 2000, tp53_gc > 0.5, tp53_gc < 0.6)
cat("✅ correct!\n")
```

## Task 5 · A protein 🧪

1. Fetch the TP53 protein `NP_000537` as FASTA from `db = "protein"`, save it to `tp53_protein.fasta`
2. `p53`: read it with `readAAStringSet()` (not DNA!)
3. `n_aa`: its length
4. `n_pro`: how many prolines (`"P"`), with `alphabetFrequency()` or `letterFrequency()`
5. `motif_start`: where the motif `"LLPE"` starts (`matchPattern()` + `start()`)

```code
...
p53 <- ...
n_aa <- ...
n_pro <- ...
motif_start <- ...
c(n_aa, n_pro, motif_start)
```

```code
# ✅ Check
stopifnot(n_aa == 393, n_pro > 30, n_pro < 60, motif_start == 25)
cat("✅ correct!\n")
```

## Bonus · CG pairs and codons 🔍

For `tp53`: how many `"CG"` pairs (`dinucleotideFrequency()`), and how many `"ATG"` (`vcountPattern()`)?
Then search `db = "gene"` for TP53 and read its chromosome with `entrez_summary()`.

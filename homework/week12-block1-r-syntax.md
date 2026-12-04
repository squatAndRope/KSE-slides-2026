Types, strings, `if`, loops, functions and lists: the Python basics from weeks 3–6, now in R. This notebook runs **R**.

## Task 1 · Types 🏷️

Guess first, then check with `class()`:

1. `t1`: the class of `42`
2. `t2`: the class of `42L`
3. `t3`: the class of `"42"`
4. `n`: turn `"42"` into a number you can do maths with
5. `bad`: what does `as.numeric("forty-two")` give? (expect a warning ⚠️)

```code
t1 <- ...
t2 <- ...
t3 <- ...
n <- ...
bad <- ...
c(t1, t2, t3)
```

```code
# ✅ Check
stopifnot(t1 == "numeric", t2 == "integer", t3 == "character")
stopifnot(n + 1 == 43, is.na(bad))
cat("✅ correct!\n")
```

## Task 2 · A DNA string 🔤

```code
dna <- "atggccattgtaatgggccgctgaaagggtgcccgatag"
```

1. `dna_up`: the uppercase version
2. `n_bp`: its length in bases (not `length()`!)
3. `first_codon`: the first 3 letters (`substr()`)
4. `rna`: the RNA version, T → U (`gsub()`)
5. `gc`: the GC content as a fraction (hint: `strsplit()` and `%in%`)
6. `report`: one string like `"39 bp, GC 0.56"` (`sprintf()` with `%.2f`)

```code
dna_up <- ...
n_bp <- ...
first_codon <- ...
rna <- ...
gc <- ...
report <- ...
report
```

```code
# ✅ Check
stopifnot(dna_up == "ATGGCCATTGTAATGGGCCGCTGAAAGGGTGCCCGATAG", n_bp == 39)
stopifnot(first_codon == "ATG", !grepl("T", rna), round(gc, 2) == 0.56)
stopifnot(report == "39 bp, GC 0.56")
cat("✅ correct!\n")
```

## Task 3 · `if` / `else` 🔀

Write `classify(gc)`: `"high"` if `gc > 0.6`, `"medium"` if `gc > 0.4`, otherwise `"low"`.

⚠️ `else` on the same line as `}`!

```code
classify <- function(gc) {
  ...
}
classify(0.56)
```

```code
# ✅ Check
stopifnot(classify(0.7) == "high", classify(0.56) == "medium", classify(0.4) == "low")
cat("✅ correct!\n")
```

## Task 4 · Loops 🔁

1. With a **`for`** loop over the letters of `dna_up`, count the `A`s in `n_a` (start from `n_a <- 0`)
2. With a **`while`** loop, find `first_stop`: the position of the first `"TGA"` codon, reading codon by codon from position 1 (1, 4, 7, …)

```code
n_a <- 0
...

pos <- 1
first_stop <- NA
...
c(n_a, first_stop)
```

```code
# ✅ Check
stopifnot(n_a == sum(strsplit(dna_up, "")[[1]] == "A"), n_a == 9)
stopifnot(first_stop == 22, substr(dna_up, first_stop, first_stop + 2) == "TGA")
cat("✅ correct!\n")
```

## Task 5 · Functions + `sapply()` 🧩

1. `gc_content(dna)`: returns the GC fraction of a string
2. Use it on every sequence in `seqs` with `sapply()`, save as `gcs`
3. `labels`: `"high"` / `"medium"` / `"low"` for each, using your `classify()` and `sapply()`

```code
seqs <- c("ATGCGC", "ATATAT", "GGGCCC", "ATGCAT")

gc_content <- function(dna) {
  ...
}

gcs <- ...
labels <- ...
labels
```

```code
# ✅ Check
stopifnot(isTRUE(all.equal(unname(gcs), c(4/6, 0, 1, 2/6))))
stopifnot(identical(unname(labels), c("high", "low", "high", "low")))
cat("✅ correct!\n")
```

## Task 6 · A list as a dictionary 📚

1. `codon_table`: a named list `ATG → "Met"`, `GCC → "Ala"`, `TGA → "Stop"`
2. Add `GGG → "Gly"`
3. Write `translate_codon(codon)`: the amino acid, or `"unknown"` if the codon is not in the table

```code
codon_table <- ...
...

translate_codon <- function(codon) {
  ...
}
translate_codon("GGG")
```

```code
# ✅ Check
stopifnot(length(codon_table) == 4, codon_table[["GGG"]] == "Gly")
stopifnot(translate_codon("ATG") == "Met", translate_codon("AAA") == "unknown")
cat("✅ correct!\n")
```

## Bonus · Translate a sequence 🧬

Split `dna_up` into codons (`substring(dna_up, seq(1, n_bp - 2, 3), seq(3, n_bp, 3))`), translate each with
`sapply()` and your function, and stop at the first `"Stop"`.

Every task shows a piece of **Python** from this course. Write the same thing in **R**.
This notebook runs **R**; use the cheat sheet slides from class.

## Task 1 · Strings 🔤

```python
seq = "ATGCGCTTAG"
print(len(seq))
print(seq[0:3])
print(seq.replace("T", "U"))
print("GC" in seq)
```

```code
seq <- "ATGCGCTTAG"
...
```

## Task 2 · GC content, as a function 🧩

```python
def gc_content(seq):
    if len(seq) == 0:
        return 0.0
    return (seq.count("G") + seq.count("C")) / len(seq)
```

💡 Split into letters with `strsplit(seq, "")[[1]]`, then `%in% c("G", "C")`.

```code
gc_content <- function(seq) {
  ...
}
gc_content("ATGCGC")
```

```code
# ✅ Check
stopifnot(abs(gc_content("ATGCGC") - 4/6) < 1e-9, gc_content("") == 0, gc_content("AAAA") == 0)
cat("✅ correct!\n")
```

## Task 3 · Loop and condition 🔁

```python
reads = ["ATGCGC", "GGNNCA", "ATGAAATTT", "TTA"]
for read in reads:
    if "N" in read:
        print(read, "unknown bases")
    elif len(read) < 5:
        print(read, "too short")
    else:
        print(read, "ok")
```

```code
reads <- c("ATGCGC", "GGNNCA", "ATGAAATTT", "TTA")
...
```

## Task 4 · The R way: no loop ⚡

Do task 3 again **without** a loop: one vector `status` with `ifelse()` (nested) or `dplyr::case_when()`.

```code
status <- ...
status
```

```code
# ✅ Check
stopifnot(identical(status, c("ok", "unknown bases", "ok", "too short")))
cat("✅ correct!\n")
```

## Task 5 · Counting with a dictionary → `table()` 🧮

```python
counts = {}
for base in "GATTACA":
    counts[base] = counts.get(base, 0) + 1
print(counts)        # {'G': 1, 'A': 3, 'T': 2, 'C': 1}
```

```code
counts <- ...
counts
```

```code
# ✅ Check
stopifnot(counts[["A"]] == 3, counts[["T"]] == 2)
cat("✅ correct!\n")
```

## Task 6 · pandas → dplyr 🐼➡️🇷

```python
df = pd.DataFrame({"gene": ["A", "B", "C", "D"],
                   "group": ["x", "y", "x", "y"],
                   "value": [10, 25, 30, 5]})
df[df["value"] > 8].groupby("group")["value"].mean()
```

Base R or dplyr, your choice.

```code
df <- data.frame(gene = c("A", "B", "C", "D"), group = c("x", "y", "x", "y"), value = c(10, 25, 30, 5))
...
```

✍️ Which version was shorter? Which one is easier to read for you?

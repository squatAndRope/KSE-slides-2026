No new syntax: one bigger task that combines strings, lists, `if` and loops.
Plan it in comments first, solve it for one read, then wrap it in a loop 🧗

## The data 🧬

Each item is one read from a sequencer: `(read_id, sequence, quality)`. Quality is an average score from 0 to 40.

```code
reads = [
    ("r01", "ATGCGTACGTTAGC", 34),
    ("r02", "GGCNNATTAGC", 31),
    ("r03", "ATGAAACCCGGGTTTTAA", 38),
    ("r04", "TTAGC", 36),
    ("r05", "ATGGCGCGCGCCTAG", 18),
    ("r06", "CCGTTAGGCATTACG", 29),
    ("r07", "ATGTTTAAACCCGGGTAG", 40),
]
```

## Task 1 · Overview 👀

Print the number of reads and the total number of bases.

```code
n_reads = ...
total_bases = ...
print("Reads:", n_reads)
print("Total bases:", total_bases)
```

```code
# ✅ Check
assert n_reads == 7 and total_bases == 96
print("✅ correct!")
```

## Task 2 · One line per read 🧾

For every read print: id, length, GC fraction (2 decimals) and quality, like this:

```
r01  14  0.50  34
```

```code
...
```

## Task 3 · Quality filter 🔬

A read **passes** if: quality ≥ 30 **and** no `N` **and** length ≥ 10.
Build a list `passed` with the **ids** of the reads that pass.

```code
passed = []
...
print(passed)
```

```code
# ✅ Check
assert passed == ["r01", "r03", "r07"]
print("✅ correct!")
```

## Task 4 · The best read 🥇

Among the passed reads, find the one with the **highest quality** (if tied, the first one).
Print its id and its codons, one per line.

```code
best_id = None
best_quality = -1
...
print(best_id)
```

```code
# ✅ Check
assert best_id == "r07"
print("✅ correct!")
```

## Task 5 · Summary line 📊

Print the final line exactly like this (numbers calculated!):

```
3 of 7 reads passed (42.9%)
```

```code
...
```

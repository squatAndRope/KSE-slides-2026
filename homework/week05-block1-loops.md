`for` loops over lists and strings, collecting results, `range()`.

```code
reads = ["ATGCGCGT", "GGCATTAGCA", "TTANNA", "ATGGGCCCTAGC", "CCGCGGCG", "ATGAAATTT"]
```

Run the cell above first: the tasks use `reads`.

## Task 1 · Predict, then run 🔮

```code
result = ""
for base in "ATG":
    result = base + result
print(result)          # I think: ...

n = 0
for read in ["AT", "GGC", "T"]:
    n = n + len(read)
print(n)               # I think: ...
```

## Task 2 · Lengths 📏

Using a loop, build a list `lengths` with the length of every read, then compute the average.

```code
lengths = []
...
average = ...
print(lengths, average)
```

```code
# ✅ Check
assert lengths == [8, 10, 6, 12, 8, 9]
assert round(average, 2) == 8.83
print("✅ correct!")
```

## Task 3 · Count with a loop 🔢

Without using `.count()`: loop over the letters of `"GATTACAGATTACA"` and count the `A`s and the `T`s.

```code
dna = "GATTACAGATTACA"
count_a = 0
count_t = 0
...
print(count_a, count_t)
```

```code
# ✅ Check
assert (count_a, count_t) == (6, 4)
print("✅ correct!")
```

## Task 4 · Filter 🧹

Build two lists:

- `starts_atg`: reads that start with `ATG`
- `clean_long`: reads with **no** `N` **and** at least 8 bases

```code
starts_atg = []
clean_long = []
...
print(starts_atg)
print(clean_long)
```

```code
# ✅ Check
assert starts_atg == ["ATGCGCGT", "ATGGGCCCTAGC", "ATGAAATTT"]
assert clean_long == ["ATGCGCGT", "GGCATTAGCA", "ATGGGCCCTAGC", "CCGCGGCG", "ATGAAATTT"]
print("✅ correct!")
```

## Task 5 · Codons with `range()` 🧬

Split `orf` into codons using `range(0, len(orf), 3)` and collect them in a list.
Then count how many codons are `"GCC"`.

```code
orf = "ATGGCCGCCAAAGCCTGA"
codons = []
...
n_gcc = ...
print(codons, n_gcc)
```

```code
# ✅ Check
assert codons == ["ATG", "GCC", "GCC", "AAA", "GCC", "TGA"]
assert n_gcc == 3
print("✅ correct!")
```

## Bonus · GC for every read (loop inside a loop) 🔁

For each read, count G and C **with an inner loop** over its letters and print the read with its GC fraction (2 decimals).

```code
for read in reads:
    ...
```

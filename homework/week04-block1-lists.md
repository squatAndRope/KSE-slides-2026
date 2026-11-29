Lists, tuples, `split()`, `sorted()`, `sum()`, `min()`, `max()`.

## Task 1 · Predict, then run 🔮

```code
codons = ["ATG", "GCC", "TAA"]
codons.insert(1, "AAA")
print(codons)          # I think: ...
print(codons[-2])      # I think: ...
print(codons[1][2])    # I think: ...
print(len(codons[0]))  # I think: ...
```

## Task 2 · A list of lengths 📏

```code
lengths = [1520, 980, 2210, 430, 1105, 760]
```

1. Add `1890` at the end
2. Remove `430` (a bad sequence)
3. Calculate the average length, the longest and the shortest
4. Make `top3`: the three longest lengths, longest first (hint: `sorted(..., reverse=True)` and slicing)

```code
...
average = ...
longest = ...
shortest = ...
top3 = ...
print(average, longest, shortest, top3)
```

```code
# ✅ Check
assert 430 not in lengths and lengths[-1] == 1890, "append 1890, remove 430"
assert round(average, 1) == 1410.8
assert (longest, shortest) == (2210, 760)
assert top3 == [2210, 1890, 1520]
print("✅ correct!")
```

## Task 3 · Taking a header apart 🔪

```code
header = ">NM_000546.6 Homo sapiens tumor protein p53 (TP53), mRNA"
```

Using `split()` and indexing, get:

- `accession` → `NM_000546.6` (without `>`)
- `species` → `Homo sapiens` (join two words back with `" ".join(...)`)
- `n_words` → how many words the header has

```code
parts = ...
accession = ...
species = ...
n_words = ...
print(accession, "|", species, "|", n_words)
```

```code
# ✅ Check
assert accession == "NM_000546.6"
assert species == "Homo sapiens"
assert n_words == 8
print("✅ correct!")
```

## Task 4 · Tuples as records 🔒

A gene is described by a tuple `(name, chromosome, start, end, strand)`.

```code
tp53 = ("TP53", "chr17", 7668421, 7687490, "-")
brca2 = ("BRCA2", "chr13", 32315086, 32400268, "+")
```

1. Unpack `tp53` into five variables and print `TP53 on chr17 is 19070 bp long` (end − start + 1, with an f-string)
2. Put both tuples in a list `genes` and print the name of the second one

```code
...
```

```code
# ✅ Check
assert genes[1][0] == "BRCA2"
print("✅ correct!")
```

## Task 5 · String ↔ list 🔁

1. Turn `"A,T,G,C,G,C"` into a list of letters
2. Turn the list `["ATG", "GCC", "TAA"]` into one string `"ATG-GCC-TAA"`
3. Turn `"ATGC"` into a list `['A', 'T', 'G', 'C']` **without** `split`

```code
letters = ...
joined = ...
bases = ...
print(letters, joined, bases)
```

```code
# ✅ Check
assert letters == ["A", "T", "G", "C", "G", "C"]
assert joined == "ATG-GCC-TAA"
assert bases == ["A", "T", "G", "C"]
print("✅ correct!")
```

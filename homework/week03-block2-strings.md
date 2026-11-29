Indexing, slicing, string methods and f-strings.

```code
seq = "ATGAAACGCATTAGCACCACCATTACCACCACCATCACCATTACCACAGGTAACGGTGCGGGCTGA"
```

Run the cell above first: all tasks use `seq`.

## Task 1 · Slicing practice ✂️

```code
first_base = ...     # the first letter
last_base = ...      # the last letter
first_codon = ...    # the first 3 letters
last_codon = ...     # the last 3 letters
middle = ...         # everything except the first and last codon
print(first_base, last_base, first_codon, last_codon)
```

```code
# ✅ Check
assert first_base == "A" and last_base == "A"
assert first_codon == "ATG" and last_codon == "TGA"
assert len(middle) == len(seq) - 6 and middle[:3] == "AAA"
print("✅ correct!")
```

## Task 2 · Every third letter 🔢

`seq[start:stop:step]` can jump. Make a string with the **first base of every codon** (positions 0, 3, 6, …).

```code
first_of_codons = ...
print(first_of_codons)
```

```code
# ✅ Check
assert first_of_codons == seq[0] + seq[3] + seq[6] + first_of_codons[3:], "use a step of 3"
assert len(first_of_codons) == 22
print("✅ correct!")
```

## Task 3 · Searching 🔍

1. At which position is the first `CAC`?
2. Is `GGTAAC` inside `seq`? (`True` / `False`)
3. How many times does `ACC` appear?

```code
pos_cac = ...
has_motif = ...
n_acc = ...
print(pos_cac, has_motif, n_acc)
```

```code
# ✅ Check
assert pos_cac == seq.find("CAC") and seq[pos_cac:pos_cac + 3] == "CAC"
assert has_motif is True
assert n_acc == 7
print("✅ correct!")
```

## Task 4 · Reverse complement 🧬

Write the reverse complement of `seq` (A↔T, G↔C, then reverse).
Use the lowercase trick from the slides.

```code
rev_comp = ...
print(rev_comp)
```

```code
# ✅ Check
assert rev_comp.startswith("TCAGCC") and rev_comp.endswith("CAT"), "complement, THEN reverse"
assert len(rev_comp) == len(seq)
print("✅ correct!")
```

## Task 5 · A tidy report 🧾

Using an **f-string**, print exactly one line like this (numbers calculated, not typed!):

```
Sequence of 66 bp, GC 51.5%, starts with ATG: True
```

```code
...
```

## Bonus · Clean up messy input 🧽

Data often arrives messy. Turn `raw` into a clean uppercase DNA string without spaces or newlines.

```code
raw = "  atg aaa cgc\nATT agc  "
clean = ...
print(clean)
```

```code
# ✅ Check
assert clean == "ATGAAACGCATTAGC", "try .strip(), .replace() and .upper()"
print("✅ correct!")
```

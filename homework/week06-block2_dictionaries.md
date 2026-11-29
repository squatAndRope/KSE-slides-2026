Dictionaries: look things up by key, count things, combine with functions.

## Task 1 · A small lookup table 📖

```code
gene_chrom = {"TP53": "chr17", "BRCA1": "chr17", "BRCA2": "chr13", "CFTR": "chr7"}
```

1. Print the chromosome of `BRCA2`
2. Add `HBB` on `chr11`
3. Is `EGFR` in the dictionary? (`True` / `False`)
4. Get the chromosome of `EGFR` with `.get()` and a default of `"unknown"`

```code
...
egfr_known = ...
egfr_chrom = ...
```

```code
# ✅ Check
assert gene_chrom["HBB"] == "chr11"
assert egfr_known is False and egfr_chrom == "unknown"
print("✅ correct!")
```

## Task 2 · `count_codons` 🧮

Return a dictionary `{codon: how many times}` for a sequence (use `range(0, len(seq), 3)`).

```code
def count_codons(seq):
    ...

print(count_codons("ATGGCCGCCAAATAA"))
```

```code
# ✅ Check
assert count_codons("ATGGCCGCCAAATAA") == {"ATG": 1, "GCC": 2, "AAA": 1, "TAA": 1}
assert count_codons("") == {}
print("✅ correct!")
```

## Task 3 · Translate with a codon table 🧬

`CODON_TABLE` is a (small) genetic code. Write `translate(seq)` that returns the protein as one-letter codes.
Stop at a stop codon (`"*"`), and use `"X"` for a codon that is not in the table.

```code
CODON_TABLE = {
    "ATG": "M", "GCC": "A", "AAA": "K", "TTT": "F", "GGC": "G",
    "TGG": "W", "CAT": "H", "TAA": "*", "TAG": "*", "TGA": "*",
}

def translate(seq):
    ...

print(translate("ATGGCCAAATTTTAA"))
```

```code
# ✅ Check
assert translate("ATGGCCAAATTTTAA") == "MAKF"
assert translate("ATGTGGCATTAGGCC") == "MWH"
assert translate("ATGCCCAAA") == "MXK"
print("✅ correct!")
```

## Task 4 · Lengths of many sequences 📏

Build `lengths = {name: length}` from `seqs`, then find the name of the longest sequence
(hint: loop over `lengths.items()`, or `max(lengths, key=lengths.get)`).

```code
seqs = {"seqA": "ATGCGC", "seqB": "ATGGCCAAATTT", "seqC": "ATG", "seqD": "GGGCCCAAATT"}

lengths = ...
longest = ...
print(lengths, longest)
```

```code
# ✅ Check
assert lengths == {"seqA": 6, "seqB": 12, "seqC": 3, "seqD": 11}
assert longest == "seqB"
print("✅ correct!")
```

## Bonus · Most common base 🏆

Write `most_common_base(seq)` that returns the letter that appears most often (ties: any of them).

Every cell below is broken. Run it, read the error **from the bottom up**, fix it, run again.
Write the error type in the comment at the top of each cell.

## Bug 1 🐛

```code
# Error type: ...
sequences = ["ATGC", "GGCA", "TTAG"]
for seq in sequences
    print(seq, len(seq))
```

## Bug 2 🐛

```code
# Error type: ...
gene_lengths = {"TP53": 19070, "BRCA2": 85183}
print(gene_lenghts["TP53"])
```

## Bug 3 🐛

```code
# Error type: ...
length = 1520
print("The gene is " + length + " bp long")
```

## Bug 4 🐛

```code
# Error type: ...
codons = ["ATG", "GCC", "TAA"]
last = codons[3]
print(last)
```

## Bug 5 🐛

```code
# Error type: ...
counts = {"A": 10, "T": 8, "G": 12}
print("C:", counts["C"])
```

## Bug 6 · A silent bug 🤫

This runs **without an error**, but the answer is wrong. Find out why with `print()` / `repr()`, and fix it.

```code
lines = ["ATGC\n", "GGCC\n", "AATT\n"]
total = 0
for line in lines:
    total = total + len(line)
print("Total bases:", total)    # should be 12
```

```code
# ✅ Check
assert total == 12, "look at repr(line): what invisible character is there?"
print("✅ correct!")
```

## Task 7 · Make it robust 🛡️

`safe_gc(seq)` should **never crash**:

- empty sequence → return `None`
- lowercase letters count too (`"gcat"` is fine)
- `N` letters are not counted in the length: `"GCNN"` → 1.0

```code
def safe_gc(seq):
    ...
```

```code
# ✅ Check
assert safe_gc("") is None
assert safe_gc("gcat") == 0.5
assert safe_gc("GCNN") == 1.0
assert safe_gc("NNNN") is None
print("✅ correct!")
```

## Task 8 · A friendly message for a missing file 📭

Use `try` / `except FileNotFoundError` to print `File not found: data/missing.fasta` instead of a traceback.
The pattern looks like this:

```python
try:
    ...             # the code that may fail
except FileNotFoundError:
    ...             # what to do instead
```

```code
path = "data/missing.fasta"
...
```

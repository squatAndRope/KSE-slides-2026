Write small functions, each with **one job** and a clear name. Use `return`, not `print`, inside them.

## Task 1 · `return` vs `print` 🔮

Predict what is printed, then run.

```code
def length_a(seq):
    print(len(seq))

def length_b(seq):
    return len(seq)

x = length_a("ATGC")
y = length_b("ATGC")
print(x, y)       # I think: ...
```

## Task 2 · `at_content` 🧮

Return the AT content of a sequence as a **fraction** (0–1), rounded to 3 decimals.
An **empty** sequence should return `0.0` instead of crashing.

```code
def at_content(seq):
    ...

print(at_content("AATTGC"))
```

```code
# ✅ Check
assert at_content("AATTGC") == 0.667
assert at_content("GGCC") == 0.0
assert at_content("") == 0.0
print("✅ correct!")
```

## Task 3 · `codons` 🧬

Return a **list** of codons. Leftover bases at the end (fewer than 3) are dropped.

```code
def codons(seq):
    ...

print(codons("ATGGCCTAAGC"))
```

```code
# ✅ Check
assert codons("ATGGCCTAA") == ["ATG", "GCC", "TAA"]
assert codons("ATGGCCTAAGC") == ["ATG", "GCC", "TAA"]
assert codons("AT") == []
print("✅ correct!")
```

## Task 4 · A default parameter ⚙️

`is_good(seq, min_length=20, max_n=0)` returns `True` if the sequence is at least `min_length` long
and has **at most** `max_n` letters `N`.

```code
def is_good(seq, min_length=20, max_n=0):
    ...
```

```code
# ✅ Check
s = "ATGC" * 6                   # 24 bases
assert is_good(s) is True
assert is_good(s, min_length=30) is False
assert is_good("N" + s) is False
assert is_good("N" + s, max_n=1) is True
print("✅ correct!")
```

## Task 5 · Functions that use functions 🧱

`translate_start(seq)` returns `"Met"` if the **first codon** is `ATG`, otherwise `"?"`.
Use your `codons()` function inside it. Careful with sequences shorter than 3 bases!

```code
def translate_start(seq):
    ...
```

```code
# ✅ Check
assert translate_start("ATGGCC") == "Met"
assert translate_start("GTGGCC") == "?"
assert translate_start("AT") == "?"
print("✅ correct!")
```

## Bonus · Your toolkit file 🧰

Copy your functions into `seq_functions.py` in your repo (you'll import them next week) and commit it.

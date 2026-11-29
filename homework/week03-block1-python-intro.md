Variables, types, `len()`, `.count()` and a little maths.

## Task 1 · Predict, then run 🔮

Before running, write in the comment what each line prints. Then run and compare.

```code
x = 7
y = "7"
print(x * 2)      # I think: ...
print(y * 2)      # I think: ...
print(type(x / 7))  # I think: ...
print(int(y) + x) # I think: ...
```

## Task 2 · A sequence in a variable 🧬

```code
sequence = "ATGCGTACGTTAGCCGATCGGCTAGCATGCAAATTTGGG"

length = ...       # the number of letters
count_a = ...      # how many A
count_t = ...
count_g = ...
count_c = ...

print("Length:", length)
print("A:", count_a, "T:", count_t, "G:", count_g, "C:", count_c)
```

```code
# ✅ Check
assert length == 39, "length: use len()"
assert count_a + count_t + count_g + count_c == length, "the four counts should add up to the length"
print("✅ correct!")
```

## Task 3 · GC and AT content 📊

Calculate the **GC content** and the **AT content** of `sequence` as percentages, rounded to 1 decimal
(`round(value, 1)`).

```code
gc_percent = ...
at_percent = ...
print("GC:", gc_percent, "%")
print("AT:", at_percent, "%")
```

```code
# ✅ Check
assert gc_percent == 51.3, "GC = (G + C) / length * 100"
assert round(gc_percent + at_percent) == 100, "GC + AT should be 100%"
print("✅ correct!")
```

## Task 4 · Types and conversion 🔄

A colleague typed sequence lengths into a form, so they arrived as **text**:

```code
length_1 = "1520"
length_2 = "980"

total = ...         # 2500, as a number!
print(total)
print(type(total))
```

```code
# ✅ Check
assert total == 2500 and isinstance(total, int), "convert with int() before adding"
print("✅ correct!")
```

## Task 5 · Four types 🏷️

Create one variable of each type to describe a gene: its **name** (`str`), its **length** (`int`),
its **GC content** (`float`) and whether it **codes a protein** (`bool`). Print all four with their types.

```code
...
```

## Bonus · Make it a script 💾

Copy your code from tasks 2–3 into `scripts/gc_report.py` in your `programming-basics` repo,
run it with `python3 scripts/gc_report.py`, then `add` → `commit` → `push`.

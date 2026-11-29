`if` / `elif` / `else`, comparisons, `and` / `or` / `not`.

## Task 1 · Predict, then run 🔮

```code
seq = "ATGNNCTAG"

if "N" in seq and len(seq) > 10:
    print("A")
elif "N" in seq or len(seq) > 10:
    print("B")
else:
    print("C")

if not seq.endswith("TAG"):
    print("D")
print("E")
# I think it prints: ...
```

## Task 2 · Classify a sample 🌡️

A sample has a quality score from 0 to 40. Set `label` to:

- `"fail"` if the score is below 20
- `"ok"` if it is from 20 up to (not including) 30
- `"good"` if it is 30 or more

Run the cells with `score = 27`, then change it to `15`, `20`, `30` and `35` and run both cells again each time.

```code
score = 27

...
print(score, label)
```

```code
# ✅ Check
expected = {15: "fail", 19: "fail", 20: "ok", 27: "ok", 29: "ok", 30: "good", 35: "good"}
assert score in expected, "try one of: 15, 19, 20, 27, 29, 30, 35"
assert label == expected[score], f"for score {score} the label should not be {label!r}"
print(f"✅ correct for score {score}!")
```

## Task 3 · The trap 🪤

This code is meant to say `"very long"` for sequences over 1000 bp, but it never does. Why? Fix it.

```code
length = 1500

if length > 100:
    print("long")
elif length > 1000:
    print("very long")
else:
    print("short")
```

✍️ Why was it wrong?

## Task 4 · Is it a possible gene? 🧬

Set `verdict` for `seq` following these rules **in this order** (deal with problems first!):

1. contains `N` → `"unknown bases"`
2. length not divisible by 3 → `"frame error"`
3. doesn't start with `ATG` → `"no start codon"`
4. doesn't end with `TAA`, `TAG` or `TGA` → `"no stop codon"`
5. otherwise → `"possible gene"`

Then try the other test sequences from the check cell: change `seq` and run both cells again.

```code
seq = "ATGGCCAAATAG"

...
print(verdict)
```

```code
# ✅ Check
expected = {
    "ATGGCCAAATAG": "possible gene",
    "ATGNNCAAATAG": "unknown bases",
    "ATGGCCAATAG": "frame error",
    "GTGGCCAAATAG": "no start codon",
    "ATGGCCAAAGGG": "no stop codon",
    "ATGTGA": "possible gene",
}
assert seq in expected, "use one of the test sequences listed in this cell"
assert verdict == expected[seq], f"{seq} should not be {verdict!r}"
print(f"✅ correct for {seq}!")
```

## Bonus · Two conditions on numbers 🔢

`gc` is a fraction (0–1), `length` is in bp. Print `"keep"` only if GC is **between** 0.4 and 0.6
(both included) **and** the length is at least 200. Otherwise print `"drop"`.
Python allows `0.4 <= gc <= 0.6`. Try it!

```code
gc = 0.52
length = 180
...
```

numpy arrays: maths on all values at once. matplotlib: three plots, saved to files.

## Setup 🧪

```code
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt

Path("plots-practice").mkdir(exist_ok=True)

# Read lengths (bp) and quality scores of 12 reads
lengths = np.array([150, 148, 151, 90, 150, 149, 35, 150, 147, 151, 150, 120])
quality = np.array([36, 35, 38, 22, 37, 36, 12, 34, 35, 39, 37, 28])
```

## Task 1 · Whole-array maths 🧮

1. `lengths_kb`: lengths in kilobases (one line, no loop)
2. `centered`: every length minus the mean length
3. Mean, median and standard deviation of `lengths`. Which is bigger, mean or median? Why?

```code
lengths_kb = ...
centered = ...
...
```

```code
# ✅ Check
assert round(lengths_kb[0], 3) == 0.15
assert abs(centered.mean()) < 1e-9, "centered values should average to 0"
print("✅ correct!")
```

## Task 2 · Masks 🎭

1. `good`: a True/False array, quality ≥ 30
2. How many good reads? (`.sum()`)
3. The mean length of good reads only
4. The lengths of reads that are **short** (< 100) **or** low quality (< 25) (use `|` and parentheses)

```code
good = ...
n_good = ...
mean_good_length = ...
suspicious = ...
```

```code
# ✅ Check
assert n_good == 9
assert round(mean_good_length, 1) == 149.6
assert list(suspicious) == [90, 35]
print("✅ correct!")
```

## Task 3 · Histogram 📊

Histogram of `quality` with 6 bins, axis labels and a title. Save it as `plots-practice/quality_hist.png`.

```code
fig, ax = plt.subplots()
...
fig.savefig("plots-practice/quality_hist.png", dpi=150, bbox_inches="tight")
plt.show()
```

## Task 4 · Scatter with colours 🔵🔴

Scatter of length (x) vs quality (y): good reads in one colour, the others in another, with a legend.
Save as `plots-practice/length_vs_quality.png`.

```code
fig, ax = plt.subplots()
...
```

## Task 5 · Bar chart 🧺

Bar chart of the **number** of reads in three groups: `"short"` (< 100), `"medium"` (100–149), `"full"` (≥ 150).
Save as `plots-practice/length_groups.png`.

```code
groups = ["short", "medium", "full"]
counts = [...]
fig, ax = plt.subplots()
...
```

```code
# ✅ Check
for name in ["quality_hist", "length_vs_quality", "length_groups"]:
    path = Path(f"plots-practice/{name}.png")
    print("✅" if path.exists() else "❌", path)
```

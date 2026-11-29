Write your own module, import it, and compare it with a library.

💡 `%%writefile name.py` at the top of a cell saves the cell as a file instead of running it.

## Task 1 · Your module 🧱

Complete the functions, then run the cell: it creates `my_seqtools.py` next to this notebook.

```code
%%writefile my_seqtools.py
"""Small tools for DNA sequences."""


def gc_content(seq):
    """GC content as a fraction (0-1). Empty sequence -> 0.0."""
    ...


def count_above(numbers, limit):
    """How many numbers are greater than limit."""
    ...


def median(numbers):
    """The middle value of a list (average of the two middle values if the length is even)."""
    ...
```

## Task 2 · Import it 📥

Import your module in three different ways and use each one once.

```code
import importlib, my_seqtools
importlib.reload(my_seqtools)   # picks up your changes if you edit the file again

# 1. from my_seqtools import ...
...
# 2. import my_seqtools
...
# 3. import my_seqtools as st
...
```

```code
# ✅ Check
import importlib, my_seqtools
importlib.reload(my_seqtools)
assert my_seqtools.gc_content("GGCA") == 0.75 and my_seqtools.gc_content("") == 0.0
assert my_seqtools.count_above([1, 5, 10, 20], 5) == 2
assert my_seqtools.median([3, 1, 2]) == 2
assert my_seqtools.median([4, 1, 3, 2]) == 2.5
print("✅ correct!")
```

## Task 3 · Someone already wrote it 📚

The `statistics` module comes with Python. Compare **your** `median` with `statistics.median`
on the GC values below. Same result?

```code
gc_values = [41.2, 38.5, 52.1, 47.9, 44.0, 39.3]
...
```

## Task 4 · Your way vs pandas 🥊

Save the table, then compute the mean length **twice**: with `open()` + a loop, and with pandas.

```code
%%writefile samples.csv
sample,gc_content,length
s1,41.2,1200
s2,38.5,950
s3,52.1,1430
s4,47.9,1100
s5,44.0,870
s6,39.3,1610
```

```code
# your way
lengths = []
...
mean_mine = ...

# pandas way
import pandas as pd
...
mean_pandas = ...
print(mean_mine, mean_pandas)
```

```code
# ✅ Check
assert round(mean_mine, 2) == round(mean_pandas, 2) == 1193.33
print("✅ correct!")
```

## Bonus · `help()` 🔍

Run `help(my_seqtools)`. Where does the text come from?

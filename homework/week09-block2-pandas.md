A new table, the same questions: look, select, filter, sort, group, save.

## Setup · the data 🧪

Expression of 4 genes measured in 3 tissues (TPM = transcripts per million). Run once.

```code
from pathlib import Path
import pandas as pd

Path("pandas-practice").mkdir(exist_ok=True)
Path("pandas-practice/expression.csv").write_text("""sample,tissue,gene,tpm,reads
S01,liver,ALB,8120.5,1520300
S02,liver,ALB,7950.2,1488210
S03,liver,TP53,12.4,2310
S04,liver,GAPDH,950.0,178900
S05,brain,ALB,2.1,410
S06,brain,TP53,18.9,3620
S07,brain,GAPDH,1210.7,231000
S08,brain,SNAP25,640.3,121500
S09,brain,SNAP25,702.8,133900
S10,muscle,ALB,1.5,280
S11,muscle,TP53,9.7,1850
S12,muscle,GAPDH,2380.1,452100
S13,muscle,ACTA1,5120.0,975600
S14,muscle,ACTA1,4890.6,930200
""")
df = pd.read_csv("pandas-practice/expression.csv")
df.head()
```

## Task 1 · First look 👀

How many rows and columns? What are the column types? Which tissues and genes are there?

```code
n_rows = ...
n_cols = ...
tissues = ...     # a list of the unique tissues
...
```

```code
# ✅ Check
assert (n_rows, n_cols) == (14, 5)
assert sorted(tissues) == ["brain", "liver", "muscle"]
print("✅ correct!")
```

## Task 2 · Filter 🔎

1. `brain`: only the brain samples
2. `high`: samples with TPM above 1000 **and** more than 500 000 reads
3. `alb_or_acta1`: samples of genes ALB **or** ACTA1

```code
brain = ...
high = ...
alb_or_acta1 = ...
```

```code
# ✅ Check
assert len(brain) == 5
assert list(high["sample"]) == ["S01", "S02", "S13", "S14"]
assert len(alb_or_acta1) == 6
print("✅ correct!")
```

## Task 3 · Sort and a new column 🔀

1. Add a column `log_tpm` with `np.log10(tpm + 1)` (numpy works on whole columns!)
2. `top3`: the 3 samples with the highest TPM, highest first

```code
import numpy as np
...
top3 = ...
top3
```

```code
# ✅ Check
assert "log_tpm" in df.columns and round(df.loc[0, "log_tpm"], 2) == 3.91
assert list(top3["sample"]) == ["S01", "S02", "S13"]
print("✅ correct!")
```

## Task 4 · Group 🧺

1. `per_tissue`: the mean TPM per tissue
2. `gapdh`: the TPM of GAPDH per tissue (GAPDH is a "housekeeping" gene, expected everywhere)
3. Which gene has the most samples? (`value_counts()`)

```code
per_tissue = ...
gapdh = ...
...
```

```code
# ✅ Check
assert round(per_tissue["muscle"], 1) == 2480.4
assert gapdh.idxmax() == "muscle"
print("✅ correct!")
```

## Task 5 · Save 💾

Save the liver samples, sorted by TPM (highest first), to `pandas-practice/liver.csv` **without** the index.

```code
...
```

```code
# ✅ Check
check = pd.read_csv("pandas-practice/liver.csv")
assert list(check.columns[:5]) == ["sample", "tissue", "gene", "tpm", "reads"], "use index=False"
assert list(check["sample"]) == ["S01", "S02", "S04", "S03"]
print("✅ correct!")
```

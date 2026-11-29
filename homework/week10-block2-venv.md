One more box 📦, one more API 🌐 and a bonus with conda 🐍.

## Part 1 · A box for a new project 📦

Do this in **your own terminal**, not in the notebook (a venv lives in a terminal session).
Tick each step when it works:

- [ ] `mkdir api-homework && cd api-homework`
- [ ] `python3 -m venv .venv` and activate it (`(.venv)` in the prompt)
- [ ] `pip install requests pandas`
- [ ] `pip freeze > requirements.txt`
- [ ] a `.gitignore` with `.venv/`
- [ ] `deactivate`, delete `.venv/`, rebuild it from `requirements.txt`: does `import requests` still work?

✍️ How many packages are in your `requirements.txt`? Why more than 2?

## Part 2 · Which Python am I using? 🔍

Run this cell in Jupyter / VS Code. Is it the Python from a venv, or the system one?

```code
import sys
print(sys.executable)
print(sys.prefix != sys.base_prefix)   # True = running inside a virtual environment
```

## Task 1 · One gene from Ensembl 🧬

Ask Ensembl for the mouse version of TP53 (species `mus_musculus`, symbol `Trp53`) and print the chromosome, start, end and length.

```code
import requests

url = ...
response = requests.get(url, headers={"Content-Type": "application/json"})
response.raise_for_status()
gene = response.json()
...
```

```code
# ✅ Check
assert gene["display_name"] == "Trp53"
assert gene["seq_region_name"] == "11", "mouse Trp53 is on chromosome 11"
print("✅ correct!")
```

## Task 2 · A function that never crashes 🛡️

Write `fetch_gene(symbol, species="homo_sapiens")` that returns the JSON dictionary,
or `None` (with a printed warning) if the gene does not exist. Test it with a made-up name.

💡 A wrong symbol gives status 400: check `response.status_code` or catch `requests.HTTPError`.

```code
def fetch_gene(symbol, species="homo_sapiens"):
    ...

print(fetch_gene("BRCA1")["seq_region_name"])
print(fetch_gene("NOTAGENE123"))
```

```code
# ✅ Check
assert fetch_gene("BRCA1")["seq_region_name"] == "17"
assert fetch_gene("NOTAGENE123") is None
print("✅ correct!")
```

## Task 3 · Same gene, three species 🐭🐟🐔

For `species = ["homo_sapiens", "mus_musculus", "danio_rerio"]`, fetch the TP53 gene of each
(symbols: `TP53`, `Trp53`, `tp53`) and build a DataFrame with columns `species`, `chromosome`, `length`.
Save it to `tp53_species.csv` (download once, analyse many times 🔁).

```code
import time
import pandas as pd

symbols = {"homo_sapiens": "TP53", "mus_musculus": "Trp53", "danio_rerio": "tp53"}
rows = []
...
df = pd.DataFrame(rows)
df
```

```code
# ✅ Check
saved = pd.read_csv("tp53_species.csv")
assert list(saved.columns) == ["species", "chromosome", "length"]
assert len(saved) == 3
print("✅ correct!")
```

## Bonus · conda 🐍

Install [Miniforge](https://github.com/conda-forge/miniforge), then in your terminal:

```bash
conda create -n hw python=3.12 pandas requests
conda activate hw
conda env export --from-history > environment.yml
```

✍️ Compare `environment.yml` with your `requirements.txt` from Part 1. What is different?

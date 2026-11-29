"""Build the homework notebooks and the schedule table on the front page.

Homework is written in homework/<deck>.md (one file per deck, same name as the slides):
  * normal Markdown text           -> markdown cells (a new cell starts at every "## " heading)
  * a fenced block marked ```code  -> a code cell (starter code, empty answer cell, check cell)

Running this script
  1. writes notebooks/<deck>.ipynb for every homework file
     (R kernel for weeks 11-13, Python kernel otherwise; Bash cells use %%bash);
  2. rewrites the table between the SCHEDULE markers in index.qmd
     (class | open slides | download homework).

Run from the project root:  python3 scripts/make_notebooks.py
Edit homework/*.md, not the .ipynb files: they are overwritten.
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HW_DIR = ROOT / "homework"
NB_DIR = ROOT / "notebooks"
SITE = "https://squatandrope.github.io/KSE-slides-2026"
R_WEEKS = {11, 12, 13}
# Colab opens notebooks straight from the public repo on GitHub (main branch)
COLAB = "https://colab.research.google.com/github/squatAndRope/KSE-slides-2026/blob/main"

KERNELS = {
    "python": ({"name": "python3", "display_name": "Python 3", "language": "python"},
               {"name": "python"}),
    "r": ({"name": "ir", "display_name": "R", "language": "R"},
          {"name": "R"}),
}


def deck_title(path):
    text = path.read_text(encoding="utf-8")
    return re.search(r'^title:\s*"?(.*?)"?\s*$', text, re.M).group(1)


def parse_homework(text):
    """Split a homework .md file into a list of (kind, source) cells."""
    cells, buf, code, in_code, fence = [], [], [], False, ""

    def flush_md():
        body = "\n".join(buf).strip()
        if body:
            cells.append(("markdown", body))
        buf.clear()

    for line in text.splitlines():
        if not in_code and not fence and line.strip() == "```code":
            flush_md()
            in_code, code = True, []
            continue
        if in_code:
            if line.strip() == "```":
                cells.append(("code", "\n".join(code)))
                in_code = False
            else:
                code.append(line)
            continue
        if line.startswith("## ") and not fence:
            flush_md()
        if line.startswith("```"):
            fence = "" if fence else line
        buf.append(line)
    flush_md()
    return cells


def write_notebook(deck, week, title, cells):
    kernel = "r" if week in R_WEEKS else "python"
    intro = (f"# Homework · {title}\n\n"
             f"Practice for this class · [open the slides]({SITE}/{deck}.html)\n\n"
             "Run the cells from top to bottom. Write your code where you see `...`, "
             "then run the **✅ Check** cell under it.")
    nb_cells = [{"cell_type": "markdown", "metadata": {}, "source": intro}]
    for kind, src in cells:
        cell = {"cell_type": kind, "metadata": {}, "source": src}
        if kind == "code":
            cell.update(execution_count=None, outputs=[])
        nb_cells.append(cell)
    for i, cell in enumerate(nb_cells):
        cell["id"] = f"c{i:03d}"
    spec, lang = KERNELS[kernel]
    nb = {"cells": nb_cells, "metadata": {"kernelspec": spec, "language_info": lang},
          "nbformat": 4, "nbformat_minor": 5}
    out = NB_DIR / f"{deck}.ipynb"
    out.write_text(json.dumps(nb, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    return out


def main():
    NB_DIR.mkdir(exist_ok=True)
    for old in NB_DIR.glob("*.ipynb"):
        old.unlink()
    rows = []
    for path in sorted(ROOT.glob("week*.qmd")):
        deck = path.stem
        week = int(re.match(r"week(\d+)", deck).group(1))
        title = deck_title(path)
        hw = HW_DIR / f"{deck}.md"
        slides_btn = f'[open]({deck}.html){{target="_blank" .slide-btn}}'
        hw_btn = colab_btn = ""
        if hw.exists():
            nb = write_notebook(deck, week, title, parse_homework(hw.read_text(encoding="utf-8")))
            hw_btn = f'[.ipynb](notebooks/{nb.name}){{download="" .slide-btn .nb-btn}}'
            colab_btn = (f'[Colab]({COLAB}/notebooks/{nb.name})'
                         '{target="_blank" .slide-btn .colab-btn}')
            print(f"{deck}: {nb.name}")
        rows.append(f"| {title} | {slides_btn} | {hw_btn} | {colab_btn} |")

    table = "\n".join(["::: {.schedule}", "", "| Class | Slides | Homework | Colab |",
                       "|---|:-:|:-:|:-:|", *rows, "", ":::"])
    index = ROOT / "index.qmd"
    text = index.read_text(encoding="utf-8")
    text = re.sub(r"(<!-- SCHEDULE START -->\n).*?(<!-- SCHEDULE END -->)",
                  lambda m: m.group(1) + table + "\n" + m.group(2), text, flags=re.S)
    index.write_text(text, encoding="utf-8")


if __name__ == "__main__":
    main()

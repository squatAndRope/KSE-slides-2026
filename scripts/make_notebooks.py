"""Build one exercise notebook per deck and the schedule table on the front page.

For every weekNN-*.qmd deck this script
  1. copies its warm-up and exercise slides into notebooks/<deck>.ipynb,
     each task followed by an empty cell for the answer;
  2. rewrites the table between the SCHEDULE markers in index.qmd
     (deck title | open slides | download .ipynb).

Run from the project root after editing slides:  python3 scripts/make_notebooks.py
Edit the tasks in the slides, not in the .ipynb files: they are overwritten.
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NB_DIR = ROOT / "notebooks"
SITE = "https://squatandrope.github.io/KSE-slides-2026"

# Slides copied into the notebook (heading starts with one of these)
TASK = re.compile(r"^(warm-up|exercise|mini task|quick quiz|mini analysis)", re.I)
# ...unless they show answers
SKIP = re.compile(r"expected output|solution|answer", re.I)

# Language of the answer cells: the R weeks get an R notebook, Bash/Git weeks get %%bash cells
R_WEEKS = {11, 12, 13}
BASH_WEEKS = {1, 2, 8}

KERNELS = {
    "python": ({"name": "python3", "display_name": "Python 3", "language": "python"},
               {"name": "python"}),
    "r": ({"name": "ir", "display_name": "R", "language": "R"},
          {"name": "R"}),
}


def read_deck(path):
    """Return (title, list of (heading, body)) for one .qmd deck."""
    text = path.read_text(encoding="utf-8")
    title = re.search(r'^title:\s*"?(.*?)"?\s*$', text, re.M).group(1)
    body = text.split("\n---", 1)[1] if text.startswith("---") else text
    slides, heading, lines, in_code = [], None, [], False
    for line in body.splitlines():
        if line.startswith("```"):
            in_code = not in_code
        if not in_code and re.match(r"^#{1,2} ", line):
            if heading:
                slides.append((heading, lines))
            heading, lines = line, []
        elif heading:
            lines.append(line)
    if heading:
        slides.append((heading, lines))
    return title, slides


def clean(lines):
    """Drop speaker notes, incremental pauses and column wrappers from a slide body."""
    out, in_notes, in_code = [], False, False
    for line in lines:
        if line.startswith("```"):
            in_code = not in_code
        if not in_code:
            if line.startswith("::: notes"):
                in_notes = True
                continue
            if in_notes:
                if line.strip() == ":::":
                    in_notes = False
                continue
            if line.strip() == ". . ." or re.match(r"^:{3,}", line.strip()):
                continue
        out.append(line)
    text = "\n".join(out).strip()
    return re.sub(r"\n{3,}", "\n\n", text)


def answer_cell(week, body, kernel):
    if kernel == "r":
        return "# your R code here\n"
    if week in BASH_WEEKS or ("```bash" in body and "```python" not in body):
        return "%%bash\n# your commands here (or run them in your terminal)\n"
    return "# your code here\n"


def md(text):
    return {"cell_type": "markdown", "metadata": {}, "source": text}


def code(text):
    return {"cell_type": "code", "metadata": {}, "execution_count": None,
            "outputs": [], "source": text}


def build_notebook(path, week, title, tasks):
    kernel = "r" if week in R_WEEKS else "python"
    intro = (f"# {title}\n\n"
             f"Exercises from the slides: [open the slides]({SITE}/{path.stem}.html).\n\n"
             "Write your answer in the empty cell under each task.")
    if week in BASH_WEEKS:
        intro += ("\n\n💡 Cells starting with `%%bash` run shell commands. "
                  "Git and terminal work is easier in a real terminal: "
                  "use the notebook as your worksheet.")
    cells = [md(intro)]
    for heading, body in tasks:
        cells.append(md(heading + "\n\n" + body))
        cells.append(code(answer_cell(week, body, kernel)))
    spec, lang = KERNELS[kernel]
    nb = {"cells": cells,
          "metadata": {"kernelspec": spec, "language_info": lang},
          "nbformat": 4, "nbformat_minor": 5}
    for i, cell in enumerate(nb["cells"]):
        cell["id"] = f"{path.stem[:20]}-{i}"
    out = NB_DIR / f"{path.stem}.ipynb"
    out.write_text(json.dumps(nb, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    return out


def main():
    NB_DIR.mkdir(exist_ok=True)
    for old in NB_DIR.glob("week*.ipynb"):
        old.unlink()
    rows = []
    for path in sorted(ROOT.glob("week*.qmd")):
        week = int(re.match(r"week(\d+)", path.stem).group(1))
        title, slides = read_deck(path)
        tasks = []
        for heading, lines in slides:
            name = re.sub(r"\s*\{[^}]*\}\s*$", "", heading.lstrip("# ").strip())
            if TASK.match(name) and not SKIP.search(name):
                tasks.append(("## " + name, clean(lines)))
        slides_btn = f'[open]({path.stem}.html){{target="_blank" .slide-btn}}'
        if tasks:
            nb = build_notebook(path, week, title, tasks)
            nb_btn = f'[.ipynb](notebooks/{nb.name}){{download="" .slide-btn .nb-btn}}'
        else:
            nb_btn = ""
        rows.append(f"| {title} | {slides_btn} | {nb_btn} |")
        print(f"{path.stem}: {len(tasks)} tasks")

    table = "\n".join(["::: {.schedule}", "", "| Class | Slides | Exercises |",
                       "|---|:-:|:-:|", *rows, "", ":::"])
    index = ROOT / "index.qmd"
    text = index.read_text(encoding="utf-8")
    text = re.sub(r"(<!-- SCHEDULE START -->\n).*?(<!-- SCHEDULE END -->)",
                  lambda m: m.group(1) + table + "\n" + m.group(2), text, flags=re.S)
    index.write_text(text, encoding="utf-8")


if __name__ == "__main__":
    main()

Practise moving around and organising files. Everything happens inside a folder `terminal-practice` next to this notebook.

💡 Each `%%bash` cell starts again in the notebook's folder. You can also run the same commands in your own terminal: that's even better practice.

## Task 1 · Where am I? 🗺️

Print where you are, list all files (also hidden ones) and show sizes in a human-readable form.

```code
%%bash
pwd
# list everything, with sizes like 4.0K:
...
```

✍️ Is the path printed by `pwd` **absolute** or **relative**? How do you know?

## Task 2 · A project skeleton 🏗️

In **one command**, create `terminal-practice/project` with three folders inside: `data`, `scripts`, `results`.

```code
%%bash
mkdir -p terminal-practice
cd terminal-practice
...
ls project
```

```code
%%bash
# ✅ Check
cd terminal-practice/project 2>/dev/null || { echo "❌ no project folder"; exit; }
for d in data scripts results; do [ -d "$d" ] && echo "✅ $d" || echo "❌ $d missing"; done
```

## Task 3 · Many files at once 🃏

1. In `project/data`, create `sample1.txt` … `sample8.txt` with **one** command
2. List only samples 1 to 3 (use a wildcard with `[ ]`)
3. Delete samples 5 to 8 with **one** `rm` (check the pattern with `ls` first!)

```code
%%bash
cd terminal-practice/project/data
...
ls
```

```code
%%bash
# ✅ Check
cd terminal-practice/project/data
n=$(ls sample*.txt 2>/dev/null | wc -l)
[ "$n" -eq 4 ] && echo "✅ 4 samples left" || echo "❌ expected 4 samples, found $n"
```

## Task 4 · Copy, move, rename 🧰

1. Write 5 lines into `project/data/notes.txt` (hint: `echo "..." >> file` five times, or `printf "a\nb\nc\nd\ne\n" > file`)
2. Copy it to `project/results/notes_copy.txt`
3. Rename the copy to `project/results/backup.txt`
4. Print the first 2 lines and count the lines of `backup.txt`

```code
%%bash
cd terminal-practice/project
...
```

```code
%%bash
# ✅ Check
cd terminal-practice/project
[ -f data/notes.txt ] && echo "✅ notes.txt" || echo "❌ data/notes.txt missing"
[ -f results/backup.txt ] && echo "✅ backup.txt" || echo "❌ results/backup.txt missing"
[ ! -f results/notes_copy.txt ] && echo "✅ the copy was renamed" || echo "❌ notes_copy.txt still exists"
[ "$(wc -l < results/backup.txt 2>/dev/null)" -eq 5 ] && echo "✅ 5 lines" || echo "❌ backup.txt should have 5 lines"
```

## Task 5 · Paths puzzle 🧭

You are in `terminal-practice/project/results`. Write the **relative** path to `data/notes.txt`,
then use it with `cat` to prove it works.

```code
%%bash
cd terminal-practice/project/results
cat ...
```

## Bonus · Bandit 🏴‍☠️

Continue the [Bandit](https://overthewire.org/wargames/bandit/) game in your own terminal, levels 1 → 5.
Every level uses today's commands. Note which command solved each level (no passwords!):

✍️

- Level 1:
- Level 2:
- Level 3:
- Level 4:

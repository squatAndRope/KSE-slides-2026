You will build a small **practice repository** right here, next to this notebook, and save a few snapshots in it.
Nothing goes to GitHub, so you can't break anything 🙂

💡 Every cell that starts with `%%bash` runs terminal commands. Each cell starts again in the notebook's folder, so the cells begin with `cd git-practice`.

## Task 0 · Who are you? 🪪

Check that Git knows your name and e-mail (you set them in class with `git config --global ...`).

```code
%%bash
git config --global user.name
git config --global user.email
```

Nothing printed? Set them now (use the same e-mail as on GitHub), then run the cell above again.

## Task 1 · A new repository 📁

Create a folder `git-practice`, go inside and turn it into a Git repository with `git init`.
Then run `git status`.

```code
%%bash
mkdir -p git-practice
cd git-practice
# your command here: turn this folder into a repository
...
git status
```

```code
%%bash
# ✅ Check
test -d git-practice/.git && echo "✅ git-practice is a repository" || echo "❌ no .git folder yet"
```

## Task 2 · First snapshot 📸

1. Create a file `lab_notes.md` with one line, e.g. `# My lab notes`
2. Look at `git status`: what colour / word does Git use for the new file?
3. `git add` the file and `git commit` it with a clear message

```code
%%bash
cd git-practice
echo "# My lab notes" > lab_notes.md
git status
# add and commit:
...
```

```code
%%bash
# ✅ Check
cd git-practice
n=$(git log --oneline | wc -l)
[ "$n" -ge 1 ] && echo "✅ $n commit(s)" || echo "❌ no commits yet"
```

## Task 3 · History 🕒

Add **two more** commits:

- add a line `Today I learned what a commit is` to `lab_notes.md` (`>>` adds a line at the end)
- create a second file `organisms.txt` with your three favourite organisms 🦠

Then look at the history with `git log --oneline`.

```code
%%bash
cd git-practice
...
git log --oneline
```

```code
%%bash
# ✅ Check
cd git-practice
n=$(git log --oneline | wc -l)
[ "$n" -ge 3 ] && echo "✅ $n commits" || echo "❌ only $n commit(s), you need 3"
[ -z "$(git status --porcelain)" ] && echo "✅ everything is committed" || echo "❌ some changes are not committed yet"
```

## Task 4 · What changed? 🔍

Change one line in `organisms.txt` but **don't** commit yet. Run `git status` and `git diff`.

Answer in the Markdown cell below:

1. What does `git diff` show with `-` and `+`?
2. What is the difference between `git add` and `git commit`?

```code
%%bash
cd git-practice
...
git diff
```

✍️ *Your answers:*

1.
2.

## Task 5 · On GitHub 🐙

Back in **your** `programming-basics` repository (not `git-practice`): add a file `expectations.md`
(what do you want to be able to do at the end of the course?), then `add` → `commit` → `push`.
Check on GitHub that the file is there ✅

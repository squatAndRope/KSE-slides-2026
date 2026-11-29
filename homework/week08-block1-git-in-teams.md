Practise branches **locally** in a sandbox repository: create a branch, commit on it, switch back, merge.
Nothing goes to GitHub.

💡 Each `%%bash` cell starts in the notebook's folder, so every cell begins with `cd branch-practice`.

## Setup · a fresh repository 📁

```code
%%bash
rm -rf branch-practice
mkdir branch-practice && cd branch-practice
git init -q -b main
echo "def gc_content(seq):" > tools.py
echo "    return (seq.count('G') + seq.count('C')) / len(seq)" >> tools.py
git add tools.py
git commit -q -m "Add gc_content"
git log --oneline
```

## Task 1 · Where am I? 🌿

List the branches. Which one are you on (the `*`)?

```code
%%bash
cd branch-practice
...
```

## Task 2 · A feature branch ✍️

1. Create and switch to a branch `add-at-content`
2. Add a function `at_content(seq)` to the end of `tools.py`
3. Commit it

```code
%%bash
cd branch-practice
...
cat >> tools.py << 'EOF'

def at_content(seq):
    return (seq.count('A') + seq.count('T')) / len(seq)
EOF
...
git log --oneline
```

```code
%%bash
# ✅ Check
cd branch-practice
git rev-parse --verify -q add-at-content > /dev/null && echo "✅ branch exists" || echo "❌ no branch add-at-content"
[ "$(git log --oneline add-at-content | wc -l)" -eq 2 ] && echo "✅ 2 commits on the branch" || echo "❌ commit at_content on the branch"
```

## Task 3 · Branches are separate worlds 🌍

Switch back to `main` and look at `tools.py`. Is `at_content` there? Why (not)?

```code
%%bash
cd branch-practice
...
cat tools.py
```

✍️ *Your explanation:*

## Task 4 · Merge 🤝

While on `main`, merge `add-at-content` into it. Then look at the history as a graph.

```code
%%bash
cd branch-practice
...
git log --oneline --graph --all
```

```code
%%bash
# ✅ Check
cd branch-practice
[ "$(git branch --show-current)" = "main" ] && echo "✅ on main" || echo "❌ switch to main"
grep -q "def at_content" tools.py && echo "✅ at_content is on main" || echo "❌ not merged yet"
```

## Task 5 · Clean up 🧹

A merged branch can be deleted: `git branch -d add-at-content`. Do it and list the branches again.

```code
%%bash
cd branch-practice
...
```

## On GitHub 🐙

In the class repository, check your pull request from today: did someone comment? Reply, and leave
**one useful comment** on a classmate's pull request (a question or a suggestion, not only "nice!").

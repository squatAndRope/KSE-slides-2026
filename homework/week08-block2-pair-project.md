Make a merge conflict **on purpose** and resolve it, alone, in a sandbox. After this, conflicts in your pair project won't scare you 😈

💡 Each `%%bash` cell starts in the notebook's folder, so every cell begins with `cd conflict-practice`.

## Setup · one file, two branches 📁

```code
%%bash
rm -rf conflict-practice
mkdir conflict-practice && cd conflict-practice
git init -q -b main
git config user.name >/dev/null || git config user.name "Student"
git config user.email >/dev/null || git config user.email "student@example.com"
cat > settings.py << 'EOF'
MIN_LENGTH = 30
GC_DECIMALS = 2
EOF
git add settings.py && git commit -q -m "Add settings"
git log --oneline
```

## Task 1 · Two people, same line 👥

Simulate two partners:

1. Create a branch `anna` and change `MIN_LENGTH = 30` to `MIN_LENGTH = 50`, commit
2. Go back to `main`, create a branch `ivan` and change it to `MIN_LENGTH = 100`, commit

💡 `sed -i.bak 's/30/50/' settings.py && rm settings.py.bak` changes the file on macOS and Linux.

```code
%%bash
cd conflict-practice
...
git log --oneline --graph --all
```

```code
%%bash
# ✅ Check
cd conflict-practice
git show anna:settings.py | grep -q "50" && echo "✅ anna has 50" || echo "❌ commit MIN_LENGTH = 50 on anna"
git show ivan:settings.py | grep -q "100" && echo "✅ ivan has 100" || echo "❌ commit MIN_LENGTH = 100 on ivan"
```

## Task 2 · First merge: no problem ✅

Anna's pull request is merged first. On `main`, merge `anna`.

```code
%%bash
cd conflict-practice
...
cat settings.py
```

## Task 3 · The conflict 💥

Now Ivan brings `main` into his branch, like in class: switch to `ivan` and run `git merge main --no-edit`.
Read the message, then look inside the file.

```code
%%bash
cd conflict-practice
...
cat settings.py
git status
```

✍️ Which lines are from `ivan` (HEAD) and which from `main`?

## Task 4 · Resolve it 🧑‍⚖️

The pair decides: `MIN_LENGTH = 75`. Write the final file **without** any markers, then `add` and `commit`.

```code
%%bash
cd conflict-practice
cat > settings.py << 'EOF'
...
EOF
...
git log --oneline --graph --all
```

```code
%%bash
# ✅ Check
cd conflict-practice
grep -q "<<<<<<<\|>>>>>>>\|=======" settings.py && echo "❌ markers are still in the file" || echo "✅ no markers"
grep -q "MIN_LENGTH = 75" settings.py && echo "✅ MIN_LENGTH = 75" || echo "❌ MIN_LENGTH should be 75"
grep -q "GC_DECIMALS = 2" settings.py && echo "✅ GC_DECIMALS kept" || echo "❌ you lost GC_DECIMALS"
[ -z "$(git status --porcelain)" ] && echo "✅ merge committed" || echo "❌ add and commit the result"
```

## Task 5 · Finish like a pull request 🤝

Switch to `main` and merge `ivan`. This time there is no conflict: why?

```code
%%bash
cd conflict-practice
...
cat settings.py
```

✍️ *Why no conflict this time?*

## Pair project ✅

In your `pair-assignment` repository, check: does **every** pull request have a review from your partner,
and did your partner (not you) press **Merge**?

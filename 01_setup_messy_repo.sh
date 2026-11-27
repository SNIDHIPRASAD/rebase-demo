#!/usr/bin/env bash
# Creates a mock repo "demo-repo" with a master branch and a feature branch
# holding 5 commits with messy messages.
set -e
rm -rf demo-repo && mkdir demo-repo && cd demo-repo
git init -q -b master
git config user.name  "${GIT_AUTHOR_NAME:-Student}"
git config user.email "${GIT_AUTHOR_EMAIL:-student@example.com}"

echo "# Mock Production App" > README.md
git add . && git commit -q -m "Initial commit"

git checkout -q -b feature/greeting

# Commit 1
cat > greeting.py <<'PY'
def greet(name):
    return "Hello"
PY
git add . && git commit -q -m "wip"

# Commit 2
cat > greeting.py <<'PY'
def greet(name):
    return f"Hello, {name}!"
PY
git add . && git commit -q -m "fix 1"

# Commit 3
cat > test_greeting.py <<'PY'
from greeting import greet

def test_greet():
    assert greet("Ada") == "Hello, Ada!"
PY
git add . && git commit -q -m "fix 2"

# Commit 4
cat >> README.md <<'MD'

## Greeting module
Use `greet(name)` to get a friendly greeting.
MD
git add . && git commit -q -m "wip again"

# Commit 5
cat >> README.md <<'MD'

Run tests with `pytest`.
MD
git add . && git commit -q -m "fix 3 typo stuff"

echo; echo "=== BEFORE: messy history ==="
git log --oneline --graph --all

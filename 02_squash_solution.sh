#!/usr/bin/env bash
# Automated version of the interactive rebase (for checking your answer).
# Manual version: cd demo-repo && git rebase -i master
set -e
cd demo-repo
git checkout -q feature/greeting
mapfile -t C < <(git rev-list --reverse master..feature/greeting)
cat > /tmp/rebase-todo <<TODO
pick ${C[0]}
fixup ${C[1]}
fixup ${C[2]}
exec git commit --amend -q -m "feat: add greeting module with unit test"
pick ${C[3]}
fixup ${C[4]}
exec git commit --amend -q -m "docs: document greeting module usage"
TODO
GIT_SEQUENCE_EDITOR="cp /tmp/rebase-todo" git rebase -i master >/dev/null
echo; echo "=== AFTER: clean history ==="
git log --oneline --graph --all

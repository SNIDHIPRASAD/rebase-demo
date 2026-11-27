#!/usr/bin/env bash
# Runs the whole demo end-to-end and shows the deliverable.
set -e
cd "$(dirname "$0")"
bash 01_setup_messy_repo.sh
echo; read -rp "Press Enter to squash with rebase..." _ || true
bash 02_squash_solution.sh
echo; echo "=== DELIVERABLE: git log --oneline --graph ==="
(cd demo-repo && git log --oneline --graph && echo && git status -sb)

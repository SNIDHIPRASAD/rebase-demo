# Demo Script (≈3 min)
1. Run `bash 01_setup_messy_repo.sh` – show 5 messy commits ("wip", "fix 1", ...).
2. `cd demo-repo && git rebase -i master` – explain pick/fixup/reword in the editor.
3. Show result: `git log --oneline --graph` → 2 clean commits on top of "Initial commit".
4. Mention: history rewritten, hashes changed; `git reflog` is the safety net.

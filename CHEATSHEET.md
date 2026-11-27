# Interactive Rebase Cheatsheet
| Command in todo | Effect |
|---|---|
| `pick` (p) | keep commit as-is |
| `reword` (r) | keep changes, edit message |
| `squash` (s) | merge into previous, combine messages |
| `fixup` (f) | merge into previous, discard this message |
| `drop` (d) | delete commit |
| `edit` (e) | pause to amend |
| `exec` (x) | run a shell command |

Useful: `git rebase -i HEAD~5` · `git rebase --abort` · `git rebase --continue` · `git reflog` · `git commit --fixup <hash>` + `git rebase -i --autosquash`

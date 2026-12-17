# git-root-sync

Keeps repo git roots fast-forwarded to `origin/master` (or `main`), hourly Mon–Fri 08–18 via launchd.
All work happens in worktrees, so roots stay clean.

- Setup: `./install.sh` (copies `repos.example` to `~/.config/git-root-sync/repos` if missing, installs the launchd agent)
- Aliases (`aliases.zsh`, sourced from `zsh/.zshrc`): `grs-run`, `grs-pause`, `grs-resume`, `grs-log [N]`, `grs-status [RUNS]`, `grs-repos`
- Per repo: must be on master/main, no tracked changes, no merge/rebase in progress, no unpushed commits; then `fetch` + `merge --ff-only`.
- Log: `~/Library/Logs/git-root-sync.log`. Failures/skips notify with sound; first success of the day notifies silently.
- Log colors: green updated, blue unchanged, yellow skipped, red failed. `grs-status` flags repos with no update in the last 22 runs.

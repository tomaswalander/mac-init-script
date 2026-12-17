# git-root-sync: hourly fast-forward of repo roots (Mon-Fri 08-18)
GRS_DIR="${CONFIG_DIR:-$HOME/Projects/mac-config}/git-root-sync"
alias grs-run='launchctl kickstart gui/$(id -u)/com.tomasperaxelw.git-root-sync'
alias grs-pause='launchctl bootout gui/$(id -u)/com.tomasperaxelw.git-root-sync'
alias grs-resume='launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.tomasperaxelw.git-root-sync.plist'
alias grs-log='"$GRS_DIR/git-root-sync" log'
alias grs-status='"$GRS_DIR/git-root-sync" status'
alias grs-repos='${EDITOR:-vim} ~/.config/git-root-sync/repos'

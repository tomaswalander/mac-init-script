start=$(date +%s)
loadstart=
loadend=
loading() {
  local t=$1
  loadstart=$(date +%s)
  printf " Loading $t..."
}
loaded() {
  local t=$1
  loadend=$(date +%s)
  printf "\r\033[32;1m Loaded $t:\033[0m $((($loadend-$loadstart)%60))s\n"
}
##################################
## ZSH SETUP
loading "oh-my-zsh"

# Path to your oh-my-zsh installation.
export ZSH=~/.oh-my-zsh

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
plugins=(git ssh-agent)

zstyle :omz:plugins:ssh-agent agent-forwarding on
zstyle :omz:plugins:ssh-agent lifetime 2h
zstyle :omz:plugins:ssh-agent identities primary_id_rsa

# Load zsh
source $ZSH/oh-my-zsh.sh

loaded "oh-my-zsh"
##################################
## SETUP ENVIRONMENT VARIABLES
loading "env-vars"
export LANG="en_US.UTF-8"

### Set default Editor
export EDITOR=/usr/bin/nano

# Set PYTHONPATH
export PYTHONPATH=usr/bin

# Android
export PATH=/usr/local/android-platform-tools:$PATH

# Mosquitto MQTT Broker
export PATH=/usr/local/opt/mosquitto/bin:$PATH

### Add local bin path
export PATH=/usr/local/bin:$PATH

### Add scripts to PATH
export PATH=$PATH:${CONFIG_DIR}/scripts

### Add sbin path
export PATH=$PATH:/usr/local/sbin

### Add Python to PATH
export PATH=$PATH:~/Library/Python/3.6/bin

### Add RVM to PATH for scripting
export PATH="$PATH:$HOME/.rvm/bin"

### GOlang
export PATH=$PATH:/usr/local/opt/go/libexec/bin
export GOPATH=$HOME/dev/go
export PATH=$PATH:${GOPATH}/bin

### CouchDB
export PKG_CONFIG_PATH=${PKG_CONFIG_PATH}:/usr/local/lib/pkgconfig:/opt/X11/lib/pkgconfig

export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

loaded "env-vars"

#### Load Fuzzy Finder
loading "Fuzzy Finder"
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
loaded "Fuzzy Finder"

################################
## LOAD HELPER CONFIGS

### Load Extensions
loading "Zsh extensions"
source ${CONFIG_DIR}/zsh/.zsh-extensions
loaded "Zsh extensions"

### Load Functions
loading "Zsh functions"
source ${CONFIG_DIR}/zsh/.zsh-functions
loaded "Zsh functions"

# Load Cloud Shortcuts
# source ${CONFIG_DIR}/zsh/.zsh-cloud

# Load zsh git shortcuts
# source ${CONFIG_DIR}/zsh/.zsh-git

# Load Zgen
loading "zgen"
source ${CONFIG_DIR}/zsh/.zsh-zgen
loaded "zgen"


# SDK MAN
export SDKMAN_DIR="${HOME}/.sdkman"
[[ -s "${HOME}/.sdkman/bin/sdkman-init.sh" ]] && source "${HOME}/.sdkman/bin/sdkman-init.sh"

# Load Aliases
loading "alias"
source ${CONFIG_DIR}/zsh/.zsh-alias
loaded "alias"

end=$(date +%s)

printf "\033[34;1m Loaded defaults: \033[0m $((($end-$start) % 60))s\n"

source ${CONFIG_DIR}/git-root-sync/aliases.zsh

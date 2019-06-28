#!/bin/bash
SCRIPT_START=$(date +%s)

PWD=$(pwd)
DIRNAME=$(dirname $0)
CONFIG_DIR=${PWD}
ZSHRC_FILE="${HOME}/.zshrc"

source utils/print.sh
source utils/prompts.sh
source utils/installs.sh
source utils/ssh.sh

casks=($(getAppsFromFile "apps-lists/casks.txt"))
brews=($(getAppsFromFile "apps-lists/brews.txt"))
gits=($(getAppsFromFile "apps-lists/gits.txt"))
mas=($(getAppsFromFile "apps-lists/mas.txt"))
ZGENS=($(getAppsFromFile "apps-lists/zgens.txt"))

title "QUICK SETUP OF A NEW MAC OS X."
error "This script comes with absolutely no warranties."
error "Any further usage is at own risk. ¯\_(ツ)_/¯"
breakline 1
promptContinue

DEF_GITHUB_NAME=$(git config --global --get user.name)
DEF_GITHUB_EMAIL=$(git config --global --get user.email)
DEF_USER_NAME=$(id -un)

step_start "Config"
PRIMARY_EMAIL=$(promptWithDefault "Primary email" "$DEF_GITHUB_EMAIL")

if [ DEF_GITHUB_NAME == "" ]; then
  DEF_GITHUB_NAME=$DEF_USER_NAME
fi
GITHUB_NAME=$(promptWithDefault "Git name" $DEF_GITHUB_NAME)

if [ DEF_GITHUB_EMAIL == "" ]; then
  DEF_GITHUB_EMAIL=$PRIMARY_EMAIL
fi
GITHUB_EMAIL=$(promptWithDefault "Git email" ${DEF_GITHUB_EMAIL})

step_end

step_start "Configure Git"
git config --global user.name "${GITHUB_NAME}"
git config --global user.email ${GITHUB_EMAIL}
git config --global core.ignorecase false
step_end

step_start "SSH"
SSH_GENERATE_FOR_PRIMARY_EMAIL=$(promptYesNo "Generate ssh key for primary email? ")
if [ $SSH_GENERATE_FOR_PRIMARY_EMAIL == "y" ]; then
  generateSSH "primary" $PRIMARY_EMAIL
fi

while true; do
  ssh_additionalEmail="$(promptQuestion "Additional email to generate SSH key for (leave empty for none)")"
  case $ssh_additionalEmail in
    "" ) break;;
  esac
  generateSSH "" $ssh_additionalEmail
done
step_end

step_start "Remove (and back-up) previous zsh-setup if existing"
if [ -L "${ZSHRC_FILE}" ]; then
  rm -rf "${ZSHRC_FILE}"
fi
if [ -f "${HOME}/.zshrc" ]; then
  mv "${HOME}/.zshrc" "${HOME}/.zshrc.bak-${SCRIPT_START}"
fi
step_end

step_start "Installing Oh-My-Zsh"
if [ ! -d "${HOME}/.oh-my-zsh" ]; then
  log "Installing oh-my-zsh"
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  source ~/.zshrc
  if [ -z $(command -v uninstall_oh_my_zsh) ]; then
    error "Installation of oh-my-zsh failed"
    exit 1
  fi
  success "oh-my-zsh was successfully installed"
else
  info "oh-my-zsh already installed"
fi
step_end

step_start "Installing zgen"
if [ ! -d "${HOME}/.zgen" ]; then
  git clone https://github.com/tarjoilija/zgen.git "${HOME}/.zgen"
  success "Installed zgen"
else
  info "Already installed zgen"
fi
step_end

step_start "Intalling zsh related apps"
for program in "${ZGENS[@]}"; do
  brewInstall $program
done
step_end

step_start "Configure oh-my-zsh"
if [ -z $(command -v ascii-dunno) ]; then
  echo "export CONFIG_DIR=${CONFIG_DIR}" >> $ZSHRC_FILE
  echo "source ${CONFIG_DIR}/zsh/.zshrc" >> $ZSHRC_FILE
  success "oh-my-zsh configured = .zshrc"
else
  success "ZSH already configured"
fi
step_end

step_start "Homebrew"
log "Checking for homebrew installation..."
if [ -z $(command -v brew) ]; then
  log "Installing Homebrew..."
  /usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
  success "Installed Homebrew"
else
  info "Homebrew already installed."
fi
step_end

step_start "CORE - Install Mac App Store installation CLI"
brewInstall "mas"
step_end

step_start "Brew - Install casks"
brew update >> /dev/null
for app in "${casks[@]}"; do
  brewCaskInstall "$app"
done
step_end

step_start "Brew - install apps"
info "Updating brew..."
brew update
for app in "${brews[@]}"; do
  brewInstall "$app"
done
step_end

step_start "App store - install apps"
for app in "${mas[@]}"; do
  appName=$(echo $app | cut -d':' -f 1 | xargs)
  appId=$(echo $app | cut -d':' -f 2 | xargs)
  info "${appName} ${appId}"
  if [ "$(mas list | grep ${appId})" == "" ]; then
    info "Installing ${appName}..."
    mas install ${appId}
  else 
    info "${appName} already installed"
  fi
done
step_end



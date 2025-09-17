# Created by newuser for 5.9
# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000
# bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Setting
setopt autocd              # change directory just by typing its name
setopt promptsubst         # enable command substitution in prompt
setopt MENU_COMPLETE       # Automatically highlight first element of completion menu
setopt AUTO_LIST           # Automatically list choices on ambiguous completion.
setopt COMPLETE_IN_WORD    # Complete from both ends of a word.
setopt SHARE_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS

# Turn off all beeps
unsetopt BEEP

# History substring search autocompletion using arrow keys (based on history)
bindkey '\e[A' history-substring-search-up
bindkey '\e[B' history-substring-search-down

# Alias & functions
alias ls='eza -1 -a --icons --git --git-repos --no-filesize --group-directories-first --ignore-glob="NTUSER*|ntuser*"'
alias ll='eza -l -a --icons --group-directories-first --ignore-glob="NTUSER*|ntuser*"'
alias winfetch='powershell winfetch'
alias update='winget upgrade --all && pacman -Syu --noconfirm'
alias btop='~/.local/bin/btop/btop4win.exe'
alias rice='~/.rice-manager/rice.sh'
alias wallpaper='~/.rice-manager/wallpaper.sh'
alias ala='alacritty --working-directory=$(pwd) & disown'
alias cmsp='cd $(chezmoi source-path)/..'
alias coding='cd E:/Coding && explorer .'
alias game='cd E:/Games && explorer .'
alias nvim-kickstart='nvim E:/Coding/nvim-kickstart/kickstart.nvim/init.lua'
cd() {
    builtin cd "$@";
}

# Prompt theme
source ~/.config/zsh/themes/powerlevel10k/powerlevel10k.zsh-theme
source ~/.p10k.zsh

# Plugins
source ~/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.config/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh
source ~/.config/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh

# Exports
export PATH="/e/Coding/GnuWin32/bin:$PATH"
export PATH="/e/Coding/nvim-win64/bin:$PATH"

# Fuzzy find
source <(fzf --zsh)
export FZF_CTRL_T_OPTS="--preview '(highlight -O ansi -l {} 2> /dev/null || cat {} || tree -C {}) 2> /dev/null | head -200'"
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
export FZF_ALT_C_OPTS="
  --walker-skip .git,node_modules,target
  --preview 'tree -C {}'"

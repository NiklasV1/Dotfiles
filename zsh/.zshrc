# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Use Zsh for programs that consult $SHELL, including tmuxinator.
export SHELL=/usr/bin/zsh

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Keep Oh My Zsh's helpers, but define the prompt below.
ZSH_THEME=""

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
)

source $ZSH/oh-my-zsh.sh

# Minimal light prompt: distinguish Git branches, dirty worktrees, and failures.
PROMPT='%c$(git_prompt_info) %(?.>.%B%F{#AB091E}>%f%b) '
ZSH_THEME_GIT_PROMPT_PREFIX=' git:(%F{#35469C}'
ZSH_THEME_GIT_PROMPT_SUFFIX=''
ZSH_THEME_GIT_PROMPT_CLEAN='%f)'
ZSH_THEME_GIT_PROMPT_DIRTY='%F{#B44D12}~%f)'

# Keep completion candidates neutral and highlight the selected match.
# complist takes raw SGR values: #222222 on #E0E8F9.
zstyle ':completion:*' list-colors 'ma=38;2;34;34;34;48;2;224;232;249' \
  'di=0' 'ln=0' 'pi=0' 'so=0' 'bd=0' 'cd=0' 'or=0' 'su=0' 'sg=0' \
  'tw=0' 'ow=0' 'st=0' 'ex=0'
zstyle -d ':completion:*:*:kill:*:processes' list-colors

set -o vi
zle_highlight=(
  'region:fg=#222222,bg=#E0E8F9'
  'isearch:fg=#222222,bg=#FEEFB3'
)

source $HOME/.sdkman/bin/sdkman-init.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.

source <(fzf --zsh)

# SECTION: Environment variables

# Default Editor
export VISUAL=nvim
export EDITOR="$VISUAL"

# App development
export ANDROID_HOME="$HOME/Android/Sdk" # Depending on the Android SDK path.
export ANDROID_SDK_ROOT="$HOME/Android/Sdk"  # Depending on the Android SDK path.
export PATH=${PATH}:${ANDROID_HOME}/tools
export PATH=${PATH}:${ANDROID_HOME}/platform-tools

# Java
export JAVA_HOME="$HOME/.sdkman/candidates/java/current"
export PATH="$PATH:${JAVA_HOME}"

# Go
export GOPATH=$HOME/go

# Kubernetes
source <(kubectl completion zsh)
export KUBECONFIG="$(find -L ~/.kube/config ~/.kube/config.d -type f 2>/dev/null | sort | paste -s -d :)"

# Mise
eval "$(mise activate zsh)"


export PATH=${PATH}:~/bin

# SECTION: Aliases

# General
alias cl="clear"
# Neovim
alias v="nvim"
alias vim="nvim"
# Git
alias lg="lazygit"
# Timewarrior
alias week="timew week"
alias startw="timew start work"
alias stopw="timew stop work"
# Taskwarrior
alias ta="task add"
alias tl="task next"
alias tg="task next | grep"
# File watcher override
alias watcher-limit="sudo sysctl -w fs.inotify.max_user_watches=10000000"
# NPM
alias npmstart="npm install && npm run start"
# Python
alias python="python3"
# Navigation
alias backend="cd $HOME/Programming/snapaddy-backend/packages/server"
# Daily notes
alias daily="tmuxinator start daily-notes"
alias dailyDown="tmuxinator stop daily-notes"
alias yesterday="nvim ~/Notes/Daily-Notes/$(date --date="yesterday" +%d-%m-%Y).md"
# Start day
alias krokodil=~/Scripts/start-day.sh

alias vibe="opencode"

# Tmuxinator
tmux_environments=(~/.config/tmuxinator/*.yml(:t:r))
# Tmux environment selectors
up() {
  local env
  env=$(print -l $tmux_environments | fzf --color light)
  if [[ -n "$env" ]]; then
    tmuxinator start $env
  fi
}
down() {
  local env
  env=$(print -l $tmux_environments | fzf --color light)
  if [[ -n "$env" ]]; then
    tmuxinator stop $env
  fi
}

# Load Angular CLI autocompletion.
# source <(ng completion script)

# opencode
export PATH=/home/niklas/.opencode/bin:$PATH

# opencode
export PATH=/home/niklasv/.opencode/bin:$PATH

export NPM_GITHUB_TOKEN=""
export NPM_FONTAWESOME_TOKEN="" 
export NPM_MOBISCROLL_TOKEN="" 
export NPM_TASKFORCE_TOKEN="" 
export NPM_CAPAWESOME_TOKEN="" 


# Wrap npm/pnpm registry auth via 1Password (op run)
[ -f "$HOME/.config/zsh/npm-op.zsh" ] && source "$HOME/.config/zsh/npm-op.zsh"

export NX_TUI=false
export CHROME_BIN=chromium

# pnpm
export PNPM_HOME="/home/niklasv/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

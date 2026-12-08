# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

export PATH="$HOME/.local/bin:$PATH"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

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
plugins=(git zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
alias gs="git status"
alias gaa="git add ."
alias gcm="git commit -m"
alias vim="nvim"
command -v eza >/dev/null && alias ls="eza --long --all --header --modified --git --color=always"
if [[ "$OSTYPE" == darwin* ]]; then
  alias javac="/opt/homebrew/opt/openjdk/bin/javac"
  alias java="/opt/homebrew/opt/openjdk/bin/java"
fi
alias us="~/projects/air-castles/update-script.sh"
# YouTube download (youtube-dl) with cookies sitting in my downloads folder.
# Nice for downloading a whole bunch of private videos.
alias ytc="youtube-dl --cookies ../../../Downloads/youtube.com_cookies.txt"
alias sesh="~/.local/bin/sesh"
alias oxy="ssh -i ~/.ssh/id_rsa bansie@143.110.239.211"
alias oxy-root="ssh -i ~/.ssh/id_rsa root@143.110.239.211"
# Start postgres server
alias spg="su rohan -c 'pg_ctl start -D /usr/local/pgsql/data -l serverlog'"
# Shutdown (kill) postgres server via SIGINT
alias kpg='kill -INT `head -1 /usr/local/pgsql/data/postmaster.pid`'
alias ca="cursor-agent"
alias ccd="claude --dangerously-skip-permissions"
alias tat="tmux attach -t"

# tmux sends Shift+Enter as ESC[13;2u (see .tmux.conf); treat it as Enter
bindkey '^[[13;2u' accept-line

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh



export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"


export PATH="$HOME/.poetry/bin:$PATH"

# PostgreSQL `pgsql` utility
export PATH="/usr/local/pgsql/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/rohan/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end


# bun completions
[ -s "/Users/rohan/.bun/_bun" ] && source "/Users/rohan/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Added by Windsurf
export PATH="/Users/rohan/.codeium/windsurf/bin:$PATH"

# fid: fast filename finder in ~/Documents using ripgrep
fid() {
  if [[ $# -lt 1 ]]; then
    echo "usage: fid <pattern> [dir]" >&2
    return 1
  fi
  local pattern="$1"
  local dir="${2:-$HOME/Documents}"

  # list all files, then filter by your pattern (case-insensitive, literal match)
  rg --hidden --follow --glob '!.git' --files "$dir" 2>/dev/null \
    | rg -i --fixed-strings -- "$pattern"
}


# Added by Antigravity
export PATH="/Users/rohan/.antigravity/antigravity/bin:$PATH"

# tmux dev session automation
dev() {
  if [[ $# -lt 1 ]]; then
    echo "usage: dev <session-name>" >&2
    return 1
  fi

  local name="$1"

  # Create new session with first window named "free"
  tmux new-session -d -s "$name" -n "free"

  # Create remaining windows (indices 1-4)
  tmux new-window -t "$name:1" -n "docker"
  tmux new-window -t "$name:2" -n "backend"
  tmux new-window -t "$name:3" -n "fe"
  tmux new-window -t "$name:4" -n "db-connec"

  # Tab 1 (free, index 0): split vertically
  tmux split-window -h -t "$name:0"
  # Pre-fill left pane with agy command (no Enter)
  tmux send-keys -t "$name:0.0" "agy ."

  # Tab 2 (docker, index 1): complex split layout
  # Start with vertical split
  tmux split-window -h -t "$name:1"
  # Split the left pane (pane 0) horizontally
  tmux split-window -v -t "$name:1.0"
  # Split the bottom-left pane vertically
  tmux split-window -h -t "$name:1.1"

  # Tab 2 (docker): cd into backend/ in all panes if it exists, and pre-fill commands
  if [[ -d "backend" ]]; then
    tmux send-keys -t "$name:1.0" "cd backend" Enter
    tmux send-keys -t "$name:1.1" "cd backend" Enter
    tmux send-keys -t "$name:1.2" "cd backend" Enter
    tmux send-keys -t "$name:1.3" "cd backend" Enter
    # Pre-fill commands (no Enter)
    tmux send-keys -t "$name:1.0" "docker compose up"
    tmux send-keys -t "$name:1.3" "uv run uvicorn main:app --reload --port 8080"
  fi

  # Tab 3 (backend, index 2): cd into backend/ if it exists
  if [[ -d "backend" ]]; then
    tmux send-keys -t "$name:2" "cd backend" Enter
  fi

  # Tab 4 (fe, index 3): split vertically, both panes cd into client/ if it exists
  tmux split-window -h -t "$name:3"
  if [[ -d "client" ]]; then
    tmux send-keys -t "$name:3.0" "cd client" Enter
    tmux send-keys -t "$name:3.1" "cd client" Enter
    # Pre-fill left pane with build command (no Enter)
    tmux send-keys -t "$name:3.0" "pnpm build && pnpm i && pnpm dev"
  fi

  # Tab 5 (db-connec, index 4): no changes

  # Select first window and attach
  tmux select-window -t "$name:0"
  tmux attach-session -t "$name"
}

# opencode
export PATH=/Users/rohan/.opencode/bin:$PATH

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/rohan/Downloads/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/rohan/Downloads/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/rohan/Downloads/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/rohan/Downloads/google-cloud-sdk/completion.zsh.inc'; fi

# Added by tnr installer
export PATH="$HOME/.tnr/bin:$PATH"

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<

# Load per-machine file if one exists
[ -f ~/.zshrc.local ] && source ~/.zshrc.local


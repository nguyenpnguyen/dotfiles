# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -t 1 ]; then
	bind -x '"\C-f": tmux-sessionizer'
    fi
fi

# if running zsh 
if [ -n "$ZSH_VERSION" ]; then
    bindkey -s ^F "tmux-sessionizer\n"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

# Neovim
PATH="$PATH:/opt/nvim-linux64/bin"

# Nodejs
# export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
# [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
# [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

# pnpm
export PNPM_HOME="/home/nguyen/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) PATH="$PNPM_HOME:$PATH" ;;
esac

# bun
export BUN_INSTALL="$HOME/.bun"
PATH=$BUN_INSTALL/bin:$PATH

# Go
export GOPATH=$HOME/go
PATH=$PATH:/usr/local/go/bin
PATH=$PATH:$GOPATH/bin

# Rust
. "$HOME/.cargo/env"
PATH=$PATH:$HOME/.cargo/bin

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Opencode 
PATH=$PATH:$HOME/.opencode/bin/

# environment variables:
export XDG_CONFIG_DIR=$HOME/.config
export MOZ_ENABLE_WAYLAND=1

export TERM='xterm-256color'
export EDITOR='nvim'
export VISUAL='nvim'

export KEYTIMEOUT=1
export OPENCODE_ENABLE_EXA=1

# export REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
# export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
export GPG_TTY=$(tty)

# Aliases
#
alias ff="fastfetch"
alias myip='curl ipinfo.io/ip'
alias vim="nvim"


. "$HOME/.local/bin/env"
# . "/home/nguyennp/.deno/env"

export PATH=$PATH

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/nguyennp/.lmstudio/bin"
# End of LM Studio CLI section


export PATH="$HOME/.elan/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/nguyennp/.local/bin:$PATH"

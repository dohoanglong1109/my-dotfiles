# ==============================================================================
# 1. CẤU HÌNH ZSH CƠ BẢN & HISTORY (Tối ưu I/O & RAM)
# ==============================================================================
setopt AUTO_CD              # Tự động cd vào thư mục nếu gõ tên thư mục
setopt EXTENDED_GLOB        # Globbing nâng cao (#qN...)
setopt INC_APPEND_HISTORY   # Ghi ngay lệnh vào file khi thực thi
setopt HIST_IGNORE_ALL_DUPS # Xóa lệnh trùng lặp cũ trong bộ nhớ
setopt HIST_IGNORE_SPACE    # Không lưu lệnh có dấu cách ở đầu (bảo mật credentials)
setopt HIST_FCNTL_LOCK      # Dùng POSIX fcntl lock tầng kernel thay vì lockfile tạm

HISTSIZE=10000
SAVEHIST=10000
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
[[ -d "${HISTFILE:h}" ]] || mkdir -p "${HISTFILE:h}"

# ==============================================================================
# 2. KHỞI ĐỘNG COMPINIT VỚI BYTECODE MMAP (.zwc)
# ==============================================================================
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select

autoload -Uz compinit

zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${ZSH_VERSION}"
[[ -d "${zcompdump:h}" ]] || mkdir -p "${zcompdump:h}"

if [[ ! -s "$zcompdump" || -n "$zcompdump"(#qN.mh+24) ]]; then
    compinit -d "$zcompdump"
    { zcompile -R -- "$zcompdump".zwc "$zcompdump" } &!
else
    compinit -C -d "$zcompdump"
    [[ ! -s "$zcompdump.zwc" ]] && { zcompile -R -- "$zcompdump".zwc "$zcompdump" } &!
fi

compdef '_values "config targets" sw swm wb ws fz mk ft y v z ss fc gt' cf 2>/dev/null

# ==============================================================================
# 3. QUẢN LÝ MÔI TRƯỜNG PIXI (NATIVE MUTATION)
# ==============================================================================
on() {
    local env_base="${XDG_CONFIG_HOME:-$HOME/.config}/pixi/shared_envs"
    local env_name="${1:-ds_lab}"

    if [ "$env_name" = "list" ] || [ "$env_name" = "ls" ]; then
        echo -e "\e[1;34m--- CÁC MÔI TRƯỜNG PIXI DÙNG CHUNG ---\e[0m"
        [ -d "$env_base" ] && ls -1 "$env_base"
        return 0
    fi

    local env_path="$env_base/$env_name/.pixi/envs/default"

    if [ -d "$env_path" ]; then
        [ -n "$PIXI_ENVIRONMENT_NAME" ] && pixioff

        echo "[Pixi] Đang nạp môi trường: $env_name"
        export PIXI_OLD_PATH="$PATH"
        export PATH="$env_path/bin:$PATH"
        export PIXI_ENVIRONMENT_NAME="$env_name"
        export CONDA_PREFIX="$env_path"
    else
        echo "Không tìm thấy môi trường '$env_name' tại hệ thống!"
    fi
}

pixioff() {
    if [ -n "$PIXI_OLD_PATH" ]; then
        export PATH="$PIXI_OLD_PATH"
        unset PIXI_OLD_PATH PIXI_ENVIRONMENT_NAME CONDA_PREFIX
        echo "Đã hủy nạp môi trường Pixi, hệ thống sạch!"
    else
        echo "Không có môi trường Pixi nào đang nạp trực tiếp."
    fi
}

# ==============================================================================
# 4. HỆ THỐNG ALIAS (TINH GIẢN & ĐỒNG BỘ)
# ==============================================================================
#alias_start
# Core Utilities
alias y='yazi'
alias py='python3'
alias lv='nvim .'
alias open='xdg-open'
alias usage='du -sh * | sort -h'
alias ls='ls -AF --color=auto'
alias ll='ls -alFh --color=auto'
alias pmount="gio mount -l -i | grep 'activation_root=' | cut -d'=' -f2 | xargs -r gio mount"

# Git
alias gst='git status'
alias ga='git add'
alias gcm='git commit -m'
alias gp='git push'
alias lg='lazygit'

# Cấu hình & Clipboard
alias ccb='cliphist wipe'
alias ez='$EDITOR "${ZDOTDIR:-$HOME}/.zshrc"'
alias src='source "${ZDOTDIR:-$HOME}/.zshrc" && echo ".zshrc reloaded!"'

# Điều hướng tắt (Đã chuẩn hóa snake_case / dev)
alias cdsj='cd ~/dev/projects/DS_Spiral_Journey/'
alias cpj='cd ~/dev/projects/'
alias cml='cd ~/dev/learning/ml/ && on'
alias cdsa='cd ~/dev/learning/programming/dsa/python/'

# App chuyên biệt
alias mc='cd ~/Games/minecraft-engine/Minecraft && _JAVA_AWT_WM_NONREPARENTING=1 ./jdk-21.0.11+10/bin/java -jar SKlauncher-3.2.18.jar'
alias wdon='waydroid session start'
alias wdoff='waydroid session stop && sudo waydroid container stop'
alias wd='waydroid-toggle'

alias zzz="systemctl suspend"
alias rb="systemctl reboot"
alias poff="systemctl poweroff"

# PostgreSQL & Infra
alias cpg='cd ~/dev/infrastructure/postgres/'
alias pg='psql'
alias pgc='pgcli'
#alias_end

# ==============================================================================
# 5. HÀM TIỆN ÍCH DÒNG LỆNH
# ==============================================================================
h() {
    if [[ -z "$1" ]]; then
        echo -e "\e[1;34m--- MY TERMINAL ALIASES ---\e[0m"
        sed -n '/#alias_[s]tart/,/#alias_[e]nd/p' "${ZDOTDIR:-$HOME}/.zshrc" | grep -v "#alias_"
    else
        man "$1"
    fi
}

set-bat() { 
    echo "$1" | sudo tee /sys/class/power_supply/BAT0/charge_control_end_threshold
}

# ==============================================================================
# 6. INTEGRATIONS & PROMPT (LUÔN NẠP CUỐI CÙNG)
# ==============================================================================
export STARSHIP_LOG="error"
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

# Cấu hình FZF siêu tốc với fd
if command -v fdfind &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fdfind --type f --strip-cwd-prefix --hidden --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fdfind --type d --strip-cwd-prefix --hidden --exclude .git'
fi
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --prompt='❯ '"

# Nạp phím tắt Debian của FZF
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh
[ -f /usr/share/doc/fzf/examples/completion.zsh ] && source /usr/share/doc/fzf/examples/completion.zsh

# Zsh Plugins
[[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'
[[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

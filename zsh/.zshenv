# Khai báo chuẩn XDG Base Directory
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

# Chuyển hướng thư mục cấu hình Zsh
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
# ==============================================================================
# 1. NGÔN NGỮ & BỘ GÕ
# ==============================================================================
export LANG=en_US.UTF-8

# ==============================================================================
# 2. ỨNG DỤNG MẶC ĐỊNH SYSTEM-WIDE
# ==============================================================================
export EDITOR='nvim'
export VISUAL='nvim'
export PAGER='less'
export READER='zathura'

# ==============================================================================
# 3. TỐI ƯU ĐỒ HỌA INTEL i3 & WAYLAND (CỰC KỲ QUAN TRỌNG CHO SWAY)
# ==============================================================================
export VDPAU_DRIVER=va_gl
export LIBVA_DRIVER_NAME=iHD
# export MOZ_ENABLE_WAYLAND=1
export ELECTRON_OZONE_PLATFORM_HINT=auto

# ==============================================================================
# 4. QUẢN LÝ BIẾN PATH TOÀN CỤC
# ==============================================================================
typeset -U path
path=(
  "$HOME/.local/bin"
  "$HOME/.pixi/bin"
  "/opt/nvim-linux-x86_64/bin"
  "/usr/local/sbin"
  "/usr/sbin"
  "/usr/libexec/docker"
  $path
)
export PATH

# ==============================================================================
# 5. DỊCH VỤ KHÁC
# ==============================================================================
export SSH_AUTH_SOCK="$HOME/.bitwarden-ssh-agent.sock"

# Ép IPython và Jupyter tuân thủ chuẩn XDG
export IPYTHONDIR="$HOME/.config/ipython"
export JUPYTER_CONFIG_DIR="$HOME/.config/jupyter"

# Chuyển lịch sử Python tương tác vào thư mục .cache (Python 3.13+)
export PYTHON_HISTORY="$HOME/.cache/python_history"

# Ép PostgreSQL CLI (psql / libpq) tuân thủ chuẩn XDG
export PSQLRC="$XDG_CONFIG_HOME/pg/psqlrc"
export PSQL_HISTORY="$XDG_STATE_HOME/pg/psql_history"
export PGPASSFILE="$XDG_CONFIG_HOME/pg/pgpass"
export PGSERVICEFILE="$XDG_CONFIG_HOME/pg/pg_service.conf"

# Thông số kết nối mặc định tới container pg_senior_ds
export PGHOST="127.0.0.1"
export PGPORT="5432"
export PGUSER="dhlong"
# export PGPASSWORD="postgres"
export PGDATABASE="sandbox"

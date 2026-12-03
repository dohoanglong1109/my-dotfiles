if [[ -z $DISPLAY && -z $WAYLAND_DISPLAY && $(tty) == /dev/tty1 ]]; then
    echo "1) SWAY"
    echo "2) XFCE"

    # Tự động chọn Sway nếu không bấm gì sau 5 giây (để khởi động máy nhanh)
    read -t 5 -k 1 choice
    echo "" # Xuống dòng cho đẹp giao diện

    case $choice in
        2)
            # --- CẤU HÌNH CHO XFCE (X11) ---
            export XDG_CURRENT_DESKTOP=XFCE
            export XDG_SESSION_TYPE=x11
            
            echo "Starting XFCE"
            exec startxfce4
            ;;
        *)
            # --- CẤU HÌNH CHO SWAY (WAYLAND) ---
            export XDG_CURRENT_DESKTOP=sway
            export XDG_SESSION_TYPE=wayland
            export MOZ_ENABLE_WAYLAND=1
            
            echo "Starting Sway"
            exec sway
            ;;
    esac
fi

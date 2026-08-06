-- Autostart necessary processes (like notifications daemons, status bars, etc.)


hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme \"prefer-dark\"")
    hl.exec_cmd("wal -R")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("swayidle -C ~/.config/hypr/swayidle.conf")
    hl.exec_cmd("hyprlock -c ~/.config/hypr/hyprlock/theme.conf")
    hl.exec_cmd("sunshine")
end)

-- Startup commands migrated from conf/autostart.conf.
local home = os.getenv("HOME")

hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
hl.exec_cmd("numlockx on")
hl.exec_cmd("swaync")
hl.exec_cmd("cliphist store")
hl.exec_cmd("swww-daemon")
hl.exec_cmd(home .. "/.config/hypr/scripts/swww.sh")
hl.exec_cmd("nm-applet")
hl.exec_cmd("waybar")
hl.exec_cmd("dbus-update-activation-environment --systemd HYPRLAND_INSTANCE_SIGNATURE")
hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
hl.exec_cmd("hyprshade auto")

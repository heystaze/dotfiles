-- Keybindings migrated from conf/keybindings.conf.
local main = "SUPER"
local terminal = "kitty"
local file_manager = "thunar"
local menu = "rofi -show drun"

-- Window management
hl.bind("CTRL + SHIFT + Q", hl.dsp.window.kill())
hl.bind(main .. " + F", hl.dsp.window.fullscreen())
hl.bind(main .. " + M", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(main .. " + V", hl.dsp.window.float())
hl.bind(main .. " + P", hl.dsp.window.pseudo())
hl.bind(main .. " + J", hl.dsp.layout("togglesplit"))
hl.bind("CTRL + ALT + DELETE", hl.dsp.exit())

-- Applications
hl.bind(main .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(main .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(main .. " + RETURN", hl.dsp.exec_cmd(terminal, {
    float = true, move = { "monitor_w * 0.25", "monitor_h * 0.25" },
    size = { "monitor_w * 0.5", "monitor_h * 0.6" },
}))
hl.bind(main .. " + E", hl.dsp.exec_cmd(file_manager))
hl.bind(main .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(main .. " + CTRL + W", hl.dsp.exec_cmd("bash -c 'sleep 0.3 && waypaper'"))
hl.bind("SUPER + P", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/wallust/toggle-wallust-palette.sh"))
hl.bind(main .. " + ALT + V", hl.dsp.exec_cmd("bash -c 'cliphist list | rofi -dmenu | cliphist decode | wl-copy'"))
hl.bind("ALT + W", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/waybar/scripts/launch.sh"))

-- Screenshots
hl.bind(main .. " + PRINT", hl.dsp.exec_cmd([[bash -c 'grim -g "$(slurp)" /tmp/screenshot.png && wl-copy < /tmp/screenshot.png && cp /tmp/screenshot.png ~/Pictures/screenshot-$(date +%s).png && notify-send "Screenshot Taken"']]))
hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd([[bash -c 'grim /tmp/screenshot.png && wl-copy < /tmp/screenshot.png && cp /tmp/screenshot.png ~/Pictures/screenshot-$(date +%s).png && notify-send "Screenshot taken"']]))

-- Focus directions
hl.bind(main .. " + LEFT", hl.dsp.window.focus({ direction = "l" }))
hl.bind(main .. " + RIGHT", hl.dsp.window.focus({ direction = "r" }))
hl.bind(main .. " + UP", hl.dsp.window.focus({ direction = "u" }))
hl.bind(main .. " + DOWN", hl.dsp.window.focus({ direction = "d" }))

-- Workspaces 1-10 and moving windows to them
for i = 1, 9 do
    hl.bind(main .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(main .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(main .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(main .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Special workspace
hl.bind(main .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(main .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces
hl.bind(main .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(main .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Mouse move/resize
hl.bind(main .. " + mouse:272", hl.dsp.window.drag())
hl.bind(main .. " + mouse:273", hl.dsp.window.resize())

-- Volume and brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeat = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeat = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeat = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeat = true })

-- Media keys
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

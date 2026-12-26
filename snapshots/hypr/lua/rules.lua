-- Window rules migrated from conf/windowrule.conf.
-- The new API uses match + effects. Title-based static matching uses the
-- initial title, as documented by Hyprland.

local function rule(match, effects)
    local entry = { match = match }
    for k, v in pairs(effects) do entry[k] = v end
    hl.window_rule(entry)
end

-- Browser tiling rules
rule({ title = "^(Microsoft-edge)$" }, { tile = true })
rule({ title = "^(Brave-browser)$" }, { tile = true })
rule({ title = "^(Chromium)$" }, { tile = true })

-- Floating utility windows
for _, class in ipairs({
    "pavucontrol", "blueman-manager", "nm-connection-editor",
    "qalculate-gtk", "org.pulseaudio.pavucontrol",
    "blueman-manager", "nwg-look", "nwg-displays",
    "org.gnome.Calculator", "it.mijorus.smile",
    "io.missioncenter.MissionCenter", "missioncenter",
    "hyprland-share-picker", "dotfiles-floating",
    "ml4w.dotfiles.floating",
}) do
    rule({ class = class }, { float = true })
end

rule({ class = "firefox", modal = true }, { float = true })

-- Picture-in-picture
rule({ title = "^Picture-in-Picture$" }, {
    float = true, pin = true, move = { "monitor_w * 0.695", "monitor_h * 0.04" },
})

-- Idle inhibit: preserve the original fullscreen behavior.
rule({ class = ".*" }, { idle_inhibit = "fullscreen" })

-- Pavucontrol
rule({ class = ".*org.pulseaudio.pavucontrol.*" }, {
    float = true, size = { 700, 600 }, center = true, pin = true,
})

-- ChatGPT windows
rule({ title = "ChatGPT.*" }, { float = true })
rule({ title = ".*chat.openai.com.*" }, {
    float = true, size = { 500, "monitor_h * 0.5" }, move = { 20, 70 },
})

-- Waypaper
rule({ class = ".*waypaper.*" }, {
    float = true, size = { 900, 700 }, center = true, pin = true,
})

-- ML4W calendar, sidebar and welcome/settings windows
rule({ class = "com.ml4w.calendar" }, {
    float = true, move = { "monitor_w - window_w - 16", 66 },
    pin = true, size = { 400, 400 },
})
rule({ class = "com.ml4w.sidebar" }, {
    float = true, move = { "monitor_w - window_w - 16", 66 },
    pin = true, size = { 400, 740 },
})
rule({ class = "com.ml4w.welcome" }, {
    float = true, size = { 700, 600 }, center = true, pin = true,
})
rule({ class = "com.ml4w.settings" }, {
    float = true, size = { 800, 600 }, move = { "monitor_w * 0.1", "monitor_h * 0.2" },
})

-- Blueman Manager
rule({ class = "blueman-manager" }, {
    float = true, size = { 800, 600 }, center = true,
})

-- nwg-look and nwg-displays
rule({ class = "nwg-look" }, {
    float = true, size = { 700, 600 }, move = { "monitor_w * 0.1", "monitor_h * 0.2" }, pin = true,
})
rule({ class = "nwg-displays" }, {
    float = true, size = { 900, 600 }, move = { "monitor_w * 0.1", "monitor_h * 0.2" }, pin = true,
})

-- Mission Center
rule({ class = "io.missioncenter.MissionCenter" }, {
    float = true, pin = true, center = true, size = { 900, 600 },
})
rule({ class = "missioncenter", title = "^(Preferences)$" }, {
    float = true, pin = true, center = true,
})

-- GNOME Calculator
rule({ class = "org.gnome.Calculator" }, {
    float = true, size = { 700, 600 }, center = true,
})

-- Smile emoji picker
rule({ class = "it.mijorus.smile" }, {
    float = true, pin = true, move = { "monitor_w - window_w - 40", 90 },
})

-- Hyprland share picker
rule({ class = "hyprland-share-picker" }, {
    float = true, pin = true, center = true, size = { 600, 400 },
})

-- Generic floating window and Ghostty
rule({ class = "dotfiles-floating" }, {
    float = true, size = { 1000, 700 }, center = true,
})
rule({ class = "ml4w.dotfiles.floating" }, {
    float = true, size = { 1000, 700 }, center = true, pin = true,
})

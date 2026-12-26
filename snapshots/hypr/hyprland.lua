-- Migrated from the 2025-08-23 Hyprland dotfiles snapshot.
-- Hyprland 0.55+ Lua configuration.
-- Keep this file as the entry point; modules are loaded in order.

hl.monitor({
    output = "",
    mode = "1920x1080@60",
    position = "0x0",
    scale = 1,
})

require("lua.environment")
require("lua.settings")
require("lua.keybinds")
require("lua.rules")
require("lua.autostart")

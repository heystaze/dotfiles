# Hyprland Lua migration

This is a first-pass migration of `.config/hypr` from snapshot `2025-08-23_07-02-18`.
It targets the Lua configuration API introduced in Hyprland 0.55 and documented
in the current Hyprland wiki.

## Install safely

1. Back up your current config:
   `cp -a ~/.config/hypr ~/.config/hypr.backup-before-lua`
2. Extract this archive somewhere temporary and inspect it.
3. Copy the generated `.config/hypr` contents into `~/.config/hypr/`.
   Do not overwrite your original scripts unless you have compared them.
4. Ensure `~/.config/hypr/hyprland.lua` exists before starting a new Hyprland
   session. Hyprland chooses Lua vs legacy config at compositor startup; a
   reload alone does not switch config languages.
5. Log out and start a fresh Hyprland session. Check `hyprctl configerrors`.

## Important review items

- The source snapshot's selected presets disabled animations and decoration
  blur/shadows, so those choices are retained.
- Its environment file is NVIDIA-oriented. Your HP Victus has a GTX 1650, but
  also AMD integrated graphics. Review `lua/environment.lua`; the NVIDIA
  variables are preserved, not assumed to be optimal for every PRIME setup.
- The source had `layerrule` entries for SwayNC. Those are not translated here
  because the current Lua layer-rule API needs separate verification.
- Legacy `windowrulev2`/title matching behavior changed. Rules are translated
  using the current `hl.window_rule` API; inspect them after login.
- `idle_inhibit` was migrated to the current dynamic rule name.
- The old `source` files are not needed by this Lua entry point. Original
  scripts and `hyprshade.toml` should remain in place.
- Validate keybind dispatcher names and behavior on the exact installed
  Hyprland release. Hyprland's Lua API evolves; this is not a blind text rename.

## Files

- `hyprland.lua`: entry point and monitor
- `lua/environment.lua`: environment variables
- `lua/settings.lua`: general/input/layout/decoration/animation settings
- `lua/keybinds.lua`: keybindings
- `lua/rules.lua`: window rules
- `lua/autostart.lua`: startup commands

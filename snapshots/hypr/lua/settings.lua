-- Core settings migrated from input.conf, laptop.conf, misc.conf,
-- decoration.conf, animation.conf and windows/border-1.conf.

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 6,
        border_size = 1,
        col = {
            -- Original colors.conf mapped color8 to on_primary_fixed and
            -- color11 to on_surface.
            active_border = "rgba(e1e2e8ff)",
            inactive_border = "rgba(001d36ff)",
        },
        layout = "dwindle",
        resize_on_border = true,
    },

    input = {
        kb_layout = "us",
        numlock_by_default = true,
        follow_mouse = 1,
        sensitivity = 0.3,
        touchpad = {
            natural_scroll = false,
        },
    },

    gestures = {
        workspace_swipe = true,
        workspace_swipe_fingers = 3,
        workspace_swipe_distance = 500,
        workspace_swipe_invert = true,
        workspace_swipe_min_speed_to_force = 30,
        workspace_swipe_cancel_ratio = 0.5,
        workspace_swipe_create_new = true,
        workspace_swipe_forever = true,
    },

    dwindle = {
        pseudotile = true,
        preserve_split = true,
    },

    binds = {
        workspace_back_and_forth = true,
        allow_workspace_cycles = true,
        pass_mouse_when_bound = false,
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        initial_workspace_tracking = 1,
        vfr = true,
    },

    -- The selected snapshot presets explicitly disabled both effects.
    animations = {
        enabled = false,
    },

    -- The selected decoration preset was "disabled.conf" (low-power mode).
    decoration = {
        rounding = 0,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,
        blur = { enabled = false },
        shadow = { enabled = false },
    },

    cursor = {
        no_hardware_cursors = true,
    },
})

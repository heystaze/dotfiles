-- Environment variables migrated from conf/nvidia.conf and windowrule.conf.
-- NOTE: The original snapshot was configured for NVIDIA. This laptop uses AMD
-- integrated graphics + NVIDIA GTX 1650; review/remove NVIDIA-only variables
-- if running the AMD-only session. These are retained here for compatibility.
local env = {
    GBM_BACKEND = "nvidia-drm",
    LIBVA_DRIVER_NAME = "nvidia",
    SDL_VIDEODRIVER = "wayland",
    __GLX_VENDOR_LIBRARY_NAME = "nvidia",
    __NV_PRIME_RENDER_OFFLOAD = "1",
    __VK_LAYER_NV_optimus = "NVIDIA_only",
    WLR_NO_HARDWARE_CURSORS = "1",
    WLR_RENDERER_ALLOW_SOFTWARE = "1",
    MOZ_DISABLE_RDD_SANDBOX = "1",
    EGL_PLATFORM = "wayland",

    XDG_CURRENT_DESKTOP = "Hyprland",
    XDG_SESSION_TYPE = "wayland",
    XDG_SESSION_DESKTOP = "Hyprland",
    QT_QPA_PLATFORM = "wayland;xcb",
    QT_QPA_PLATFORMTHEME = "qt6ct",
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1",
    QT_AUTO_SCREEN_SCALE_FACTOR = "1",
    GDK_SCALE = "1",
    GDK_BACKEND = "wayland,x11,*",
    CLUTTER_BACKEND = "wayland",
    MOZ_ENABLE_WAYLAND = "1",
    XCURSOR_SIZE = "24",
    OZONE_PLATFORM = "wayland",
    ELECTRON_OZONE_PLATFORM_HINT = "wayland",
}
for key, value in pairs(env) do
    hl.env(key, value)
end

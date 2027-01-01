hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        background_color = "rgba(000000ff)",
    },
    xwayland = {
        force_zero_scaling = true,
    },
    render = {
        direct_scanout = 1,
    },
})

require("functions")
require("gestures")
require("input")
require("configs.ENVariables")
require("configs.Cursor")
require("configs.monitors")
require("configs.workspaces")
require("configs.decorations")
require("configs.WindowRules")
require("configs.animations")
require("configs.AutoStart")
require("configs.keybinds")

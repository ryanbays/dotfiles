hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

require("hyprland.windowrules")
require("hyprland.keybinds")
require("hyprland.input")
require("hyprland.autostart")

local monitor = "DP-2"
local desktop_hz = "2560x1440@144"
local gaming_hz = "2560x1440@280"

hl.workspace_rule({
    workspace = "1",
    monitor = monitor,
})

local function set_refresh(rate)
    hl.monitor({
        output = monitor,
        mode = rate,
        position = "0x0",
        scale = "auto",
    })
end

set_refresh(desktop_hz)
hl.on("window.fullscreen", function(win)
    if win.fullscreen == 2 then
        set_refresh(gaming_hz)
    else
        set_refresh(desktop_hz)
    end
end)

hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
    master = {
        new_status = "master",
    },
    misc = {
        force_default_wallpaper = 0,   -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})

local home = os.getenv("HOME")
local colors_path = home .. "/.cache/wal/colors.lua"

local ok, colors = pcall(dofile, colors_path)
if not ok then
    print("Warning: could not load colors config: " .. tostring(colors))
end

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "default",
})
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5.39,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4.79,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4.1,
    bezier = "easeOutQuint",
    style = "popin 87%",
})
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.49,
    bezier = "linear",
    style = "popin 87%",
})
hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 1.73,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 1.46,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3.03,
    bezier = "quick",
})
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 3.81,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
    style = "fade",
})
hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.5,
    bezier = "linear",
    style = "fade",
})
hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 1.79,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 1.39,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})
hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 1.21,
    bezier = "almostLinear",
    style = "fade",
})
hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})

hl.window_rule({
    match = {
        class = "^(wofi)$",
    },
    opacity = "0.95 0.95",
})

hl.window_rule({
    match = {
        class = "^(firefox)$",
    },
    opacity = "1.0 1.0",
})

hl.window_rule({
    match = {
        class = "^(Google-chrome)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(Brave-browser)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(code-oss)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^([Cc]ode)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(code-url-handler)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(code-insiders-url-handler)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(kitty)$",
    },
    opacity = "0.95 0.95",
})

hl.window_rule({
    match = {
        class = "^(org.kde.dolphin)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(org.kde.ark)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(nwg-look)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(qt5ct)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(qt6ct)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(kvantummanager)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(org.pulseaudio.pavucontrol)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(blueman-manager)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(nm-applet)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(nm-connection-editor)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(org.kde.polkit-kde-authentication-agent-1)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(polkit-gnome-authentication-agent-1)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(org.freedesktop.impl.portal.desktop.gtk)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(org.freedesktop.impl.portal.desktop.hyprland)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^([Ss]team)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(steamwebhelper)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^([Ss]potify)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(com.github.rafostar.Clapper)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(com.github.tchx84.Flatseal)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(hu.kramo.Cartridges)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(com.obsproject.Studio)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(gnome-boxes)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(vesktop)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(discord)$",
    },
    opacity = "0.95 0.95",
})

hl.window_rule({
    match = {
        class = "^(WebCord)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(ArmCord)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(app.drey.Warp)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(net.davidotek.pupgui2)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(yad)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(Signal)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(io.github.alainm23.planify)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(io.gitlab.theevilskeleton.Upscaler)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(com.github.unrud.VideoDownloader)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(io.gitlab.adhami3310.Impression)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(io.missioncenter.MissionCenter)$",
    },
    opacity = "0.90 0.90",
})

hl.window_rule({
    match = {
        class = "^(io.github.flattool.Warehouse)$",
    },
    opacity = "0.90 0.8",
})

hl.window_rule({
    match = {
        title = "^(Progress Dialog — Dolphin)$",
        class = "^(org.kde.dolphin)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(org.kde.dolphin)$",
        title = "^(Copying — Dolphin)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(About Mozilla Firefox)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(firefox)$",
        title = "^(Picture-in-Picture)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(firefox)$",
        title = "^(Library)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(kitty)$",
        title = "^(top)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(kitty)$",
        title = "^(btop)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(kitty)$",
        title = "^(htop)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(vlc)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(kvantummanager)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(qt5ct)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(qt6ct)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(nwg-look)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(org.kde.ark)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(org.pulseaudio.pavucontrol)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(blueman-manager)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(nm-applet)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(nm-connection-editor)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(org.kde.polkit-kde-authentication-agent-1)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(Signal)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(com.github.rafostar.Clapper)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(app.drey.Warp)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(net.davidotek.pupgui2)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(yad)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(eog)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(io.github.alainm23.planify)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(io.gitlab.theevilskeleton.Upscaler)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(com.github.unrud.VideoDownloader)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(io.gitlab.adhami3310.Impression)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(io.missioncenter.MissionCenter)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Open)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Choose Files)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Save As)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(Confirm to replace files)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(File Operation Progress)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(xdg-desktop-portal-gtk)$",
    },
    float = true,
})

hl.layer_rule({
    match = { namespace = "match:namespace wofi" },
    ignore_alpha = 0,
})

hl.layer_rule({
    match = { namespace = "match:namespace notifications" },
    ignore_alpha = 0.1,
})

hl.layer_rule({
    match = { namespace = "match:namespace swaync-notification-window" },
    ignore_alpha = 0.1,
})

hl.layer_rule({
    match = { namespace = "match:namespace swaync-control-center" },
    ignore_alpha = 0.1,
})

hl.layer_rule({
    match = { namespace = "match:namespace logout_dialog" },
})

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,
        border_size = 2,
        -- https://wiki.hyprland.org/Configuring/Variables/#variable-types for info about colors
        col = {
            active_border = colors.foreground,
            inactive_border = colors.color1,
        },
        -- Set to true enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,
        -- Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
        allow_tearing = false,
        layout = "dwindle",
    },
    -- https://wiki.hyprland.org/Configuring/Variables/#decoration
    decoration = {
        rounding = 10,
        rounding_power = 2,
        -- Change transparency of focused and unfocused windows
        active_opacity = 0.9,
        inactive_opacity = 0.85,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        -- https://wiki.hyprland.org/Configuring/Variables/#blur
        blur = {
            enabled = true,
            size = 10,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
            noise = 0,
            brightness = 0.90,
        },
    },
    -- https://wiki.hyprland.org/Configuring/Variables/#animations
    animations = {
        enabled = true,
        -- Default animations, see https://wiki.hyprland.org/Configuring/Animations/ for more
    },
    -- common modals
})

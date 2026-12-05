
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
-- HYPRLAND LUA CONFIG (v0.56+)                       --
-- Gruvbox Material rice -- blue borders, spring curves --
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --

-- Reference: https://wiki.hypr.land/Configuring/Start/


---------------------
---- PALETTE ----------
---------------------

-- Centralized colors so the whole config shares one theme.
local colors = {
    bg       = "rgba(1b1e24ee)",
    bg_alt   = "rgba(2e343dee)",
    fg       = "rgba(c9d1d9ee)",
    blue     = "rgba(c9d1d9ee)",
    aqua     = "rgba(9db4ccee)",
    green    = "rgba(e6edf3ee)",
    yellow   = "rgba(d6dde6ee)",
    orange   = "rgba(b8c4d4ee)",
    red      = "rgba(ffffffee)",
    purple   = "rgba(adc0d4ee)",
    gray     = "rgba(8b949eee)",
}


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "nemo"
local menu        = "rofi -show drun"


---------------------
---- MONITORS ----
---------------------

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "1",
})


---------------------
---- AUTOSTART ----
---------------------

hl.on("hyprland.start", function ()
  hl.exec_cmd("waybar")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("swaync")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("hyprctl setcursor macOS 24")
  hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
  hl.exec_cmd("$HOME/scripts/now-playing-notify.sh")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("blueman-applet")
end)


--------------------------------
---- ENVIRONMENT VARIABLES ----
--------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "macOS")
hl.env("HYPRCURSOR_THEME", "macOS")


--------------------------------
---- LOOK AND FEEL ----
--------------------------------

hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,

        border_size = 2,

        col = {
            active_border   = { colors = {colors.blue}, angle = 45 },
            inactive_border = colors.bg_alt,
        },

        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 0,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false,
            range        = 14,
            render_power = 3,
            color        = 0xee000000,
        },

        blur = {
            enabled     = true,
            size        = 7,
            passes      = 3,
            vibrancy    = 0.7,
            noise       = 0.1,
            contrast    = 0.9,
            brightness  = 0.8,
            popups      = true,
            xray        = true,
            ignore_opacity = true,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Curves and springs
hl.curve("easeInOutQuart", { type = "bezier", points = { {0.76, 0},    {0.24, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 75, dampening = 15 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 3.39, bezier = "quick" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 5.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, spring = "easy",         style = "fade" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    spring = "easy",         style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  spring = "easy",         style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Layouts
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})


----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            tap_to_click = true,
            middle_button_emulation = true,
            scroll_factor = 1.0,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Basics
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + R",     hl.dsp.exec_cmd("/home/redowan/.local/bin/hypr-resize"))
hl.bind(mainMod .. " + P",     hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J",     hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Rice extras: screenshots, lock, fullscreen
hl.bind(mainMod .. " + T",     hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy && notify-send 'Screenshot copied'"),   { locked = true })
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("grim - | wl-copy && notify-send 'Screenshot copied'"),                 { locked = true })
hl.bind(mainMod .. " + L",     hl.dsp.exec_cmd("hyprlock"),                                                                  { locked = true })
hl.bind(mainMod .. " + F",     hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + TAB",   hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + X",     hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + N",     hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -p 'Clipboard' | cliphist decode | wl-copy"))

-- Lua function binds --------------------------------------------------------
-- (note: inside a function you must hl.dispatch(hl.dsp.*), see the wiki)

-- Dropdown terminal: spawns a floating kitty on special:dropdown, toggles it
hl.bind(mainMod .. " + grave", function()
    hl.exec_cmd("$HOME/scripts/dropdown.sh")
end, { description = "Toggle dropdown terminal" })

-- Cycle wallpapers
hl.bind(mainMod .. " + W", function()
    hl.exec_cmd("$HOME/scripts/wallpaper-cycle.sh")
end, { description = "Cycle wallpaper" })

-- Game mode: strip all the pretty stuff for max fps
hl.bind(mainMod .. " + F1", function()
    local game_mode = (hl.get_config("animations.enabled") == false)

    if game_mode then
        hl.exec_cmd("hyprctl reload")
        return
    end

    hl.config({
        general = {
            gaps_in     = 0,
            gaps_out    = 0,
            border_size = 0,
        },
        animations = {
            enabled = false,
        },
        decoration = {
            shadow   = { enabled = false },
            blur     = { enabled = false },
            rounding = 0,
        },
    })
end, { description = "Toggle game mode" })

-- Toggle gaps_in between 5 and 0
hl.bind(mainMod .. " + SHIFT + G", function()
    local gaps = hl.get_config("general.gaps_in")
    if gaps.top == 5 then
        hl.config({ general = { gaps_in = 0 } })
    else
        hl.config({ general = { gaps_in = 5 } })
    end
end, { description = "Toggle gaps" })

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


--------------------------------
---- EVENTS (Lua magic) ----
--------------------------------

-- Let us know when the config gets reloaded
hl.on("config.reloaded", function()
    hl.notification.create({ text = "Hyprland config reloaded", timeout = 1500 })
end)


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    -- Ignore maximize requests from all apps
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

-- Dropdown terminal rules (see SUPER + grave)
hl.window_rule({
    name      = "dropdown-terminal",
    match     = { class = "dropdown" },
    float     = true,
    workspace = "special:dropdown",
    size      = { "(monitor_w * 0.8)", "(monitor_h * 0.6)" },
    center    = true,
})

-- Launcher
hl.window_rule({
    name   = "float-rofi",
    match  = { class = "rofi" },
    float  = true,
    center = true,
})

-- Common dialogs get floated + centered
hl.window_rule({
    name   = "float-dialogs",
    match  = { class = "pavucontrol|nm-connection-editor|blueman-manager|org.gnome.NautilusPreferences" },
    float  = true,
    center = true,
    size   = { "(monitor_w * 0.6)", "(monitor_h * 0.6)" },
})

-- SwayNC control center slides in from the top, no dimming around it
hl.layer_rule({
    name      = "swaync-control-center-anim",
    match     = { namespace = "swaync-control-center" },
    animation = "slide top",
    dim_around = false,
    blur      = true,
    ignore_alpha = 0.2,
})

-- Blur behind floating notification popups (swaync background is translucent)
hl.layer_rule({
    name  = "swaync-notification-blur",
    match = { namespace = "swaync-notification-window" },
    blur  = true,
    ignore_alpha = 0.2,
})

-- Blur the wallpaper behind the rofi launcher (theme is semi-transparent)
hl.layer_rule({
    name = "rofi-blur",
    match = { namespace = "rofi" },
    blur = true,
})

-- Persistent workspaces 1-5 bound to the main monitor (eDP-1)
-- so the bar always shows exactly five workspace pills
for i = 1, 5 do
    hl.workspace_rule({
        workspace  = tostring(i),
        monitor    = "eDP-1",
        default    = (i == 1),
        persistent = true,
    })
end

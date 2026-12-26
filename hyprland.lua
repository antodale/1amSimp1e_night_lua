-- =====================================================================
--  "Late Night" rice by 1amSimp1e, ported to Hyprland's Lua config
--  Source: github.com/1amSimp1e/dots (branch late-night-🌃)
--  Original files: hypr/hyprland.conf + hypr/keybindings.conf
--  Adapted for an HP EliteBook 820 with an Italian keyboard.
--  Save as: ~/.config/hypr/hyprland.lua
-- =====================================================================


------------------
---- MONITORS ----
------------------

-- The original was set for a 3440x1440 ultrawide on HDMI-A-1.
-- "preferred" picks the laptop screen's native resolution, and any
-- external monitor you plug in is placed automatically.
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "pcmanfm"   -- the rice uses pcmanfm; change to "thunar" if you prefer
local browser     = "firefox"
local menu        = os.getenv("HOME") .. "/.config/hypr/scripts/appLaunch/launcher.sh"
local scripts     = os.getenv("HOME") .. "/.config/hypr/scripts"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
    -- Status bar
    hl.exec_cmd("waybar")
    -- Notifications
    hl.exec_cmd("dunst")
    -- Wallpaper
    hl.exec_cmd("swaybg -o '*' -i " .. os.getenv("HOME") .. "/.config/hypr/wallpapers/night.jpg -m fill")
    -- For screen sharing / portals
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    -- Password popups for apps that need admin rights
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    -- Clipboard history
    hl.exec_cmd("wl-paste --watch cliphist store")

    -- Left out from the original, uncomment if you install them:
    -- hl.exec_cmd("blueman-applet")   -- Bluetooth tray icon (package: blueman)
    -- hl.exec_cmd("fcitx5 -D")        -- input method, only needed for CJK typing
    -- Dropped: scripts/screensharing.sh. It restarted the portals by hand,
    -- which current xdg-desktop-portal-hyprland no longer needs.
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        layout = "dwindle",

        gaps_in     = 5,
        gaps_out    = 20,
        border_size = 2,

        col = {
            active_border   = "rgba(5e81acff)",
            inactive_border = "rgba(33333366)",
        },
    },

    decoration = {
        rounding = 18,

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 2,
            new_optimizations = true,
        },

        shadow = {
            enabled        = true,
            range          = 15,
            color          = 0xffa7caff,
            color_inactive = 0x50000000,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Animations (same curve and timings as the original)
hl.curve("overshot", { type = "bezier", points = { {0.13, 0.99}, {0.29, 1.1} } })

hl.animation({ leaf = "windows",    enabled = true, speed = 4,  bezier = "overshot", style = "popin" })
hl.animation({ leaf = "fade",       enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6,  bezier = "overshot", style = "slide" })
hl.animation({ leaf = "border",     enabled = true, speed = 10, bezier = "default" })

-- Blur behind the bar (was: blurls=waybar / blurls=lockscreen)
hl.layer_rule({
    name  = "blur-waybar",
    match = { namespace = "^waybar$" },
    blur  = true,
})
hl.layer_rule({
    name  = "blur-lockscreen",
    match = { namespace = "^lockscreen$" },
    blur  = true,
})


-----------------
---- LAYOUTS ----
-----------------

hl.config({
    dwindle = {
        force_split = 0,   -- pseudotiling is always available now (no setting needed)
    },
    master = {
        new_on_top = true,
    },
})

-- "No gaps when only one window" (the old no_gaps_when_only = true)
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
hl.window_rule({
    name  = "no-gaps-wtv1",
    match = { float = false, workspace = "w[tv1]" },
    border_size = 0,
    rounding    = 0,
})
hl.window_rule({
    name  = "no-gaps-f1",
    match = { float = false, workspace = "f[1]" },
    border_size = 0,
    rounding    = 0,
})


--------------
---- MISC ----
--------------

hl.config({
    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms  = true,
        -- The original also set vfr = false. That option is now a debug
        -- setting that should stay on, so it's left out.
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout    = "it",
        follow_mouse = 1,

        -- The original had sensitivity = 1.0 with force_no_accel, tuned for
        -- the author's mouse. On a touchpad that's very fast, so it starts
        -- at 0 here. Try values between -1.0 and 1.0.
        sensitivity = 0,

        touchpad = {
            natural_scroll = false,   -- true = content follows your fingers
        },
    },
})

-- Three-finger horizontal swipe switches workspace (was: workspace_swipe = true)
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})


---------------------
---- KEYBINDINGS ----
---------------------
-- Everything from keybindings.conf, translated.
-- Two keys were bound twice in the original; see the notes marked CHANGED.

local mainMod = "SUPER"

-- Close / exit
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind(mainMod .. " + C",         hl.dsp.window.close())
hl.bind(mainMod .. " + M",         hl.dsp.exit())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())

-- Lock screen
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("swaylock-fancy"))

-- Apps
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V",      hl.dsp.exec_cmd("vesktop"))
hl.bind(mainMod .. " + D",      hl.dsp.exec_cmd("rofi -show drun"))
-- ADDED: the rice's styled launcher on SUPER + R
hl.bind(mainMod .. " + R",      hl.dsp.exec_cmd(menu))
-- CHANGED: the original put both Firefox AND fullscreen on SUPER + F,
-- so one key press did both. Firefox moved to SUPER + W.
hl.bind(mainMod .. " + W",      hl.dsp.exec_cmd(browser))

-- Fullscreen / floating
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = "maximized" }))   -- keeps bar and gaps
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))  -- real fullscreen
hl.bind(mainMod .. " + T",         hl.dsp.window.float({ action = "toggle" }))

-- Tools
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("bash " .. scripts .. "/hyprPicker.sh"))   -- colour picker
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd([[grim -g "$(slurp)"]]))                    -- screenshot of an area
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("wlogout"))                                -- logout menu
-- CHANGED: the original also put the emoji picker on SUPER + SHIFT + E.
-- It moved to SUPER + period (the . key).
hl.bind(mainMod .. " + period",    hl.dsp.exec_cmd("rofi -modi emoji -show emoji"))

-- Move focus (vim keys)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Move windows (vim keys)
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

-- Resize the active window with the arrow keys (hold to repeat)
hl.bind(mainMod .. " + left",  hl.dsp.window.resize({ x = -40, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + right", hl.dsp.window.resize({ x = 40,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + up",    hl.dsp.window.resize({ x = 0,   y = -40, relative = true }), { repeating = true })
hl.bind(mainMod .. " + down",  hl.dsp.window.resize({ x = 0,   y = 40,  relative = true }), { repeating = true })

-- Workspaces: SUPER + 1..0 to switch,
-- SUPER + SHIFT + 1..0 to send the window there without following it
for i = 1, 10 do
    local key = i % 10   -- workspace 10 is the 0 key
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Move / resize windows with SUPER + left / right mouse button
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media keys (the rice's scripts show a dunst popup with the level)
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(scripts .. "/volume mute"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(scripts .. "/volume down"), { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(scripts .. "/volume up"),   { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true })

-- Brightness. The rice's script also calls brillo and light, two
-- AUR-only tools, so brightnessctl is called directly instead.
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- Float these windows
hl.window_rule({ name = "float-rofi",        match = { class = "^(Rofi|rofi)$" },                          float = true })
hl.window_rule({ name = "float-pavucontrol", match = { class = "^(org.pulseaudio.)?pavucontrol$" },        float = true })
hl.window_rule({ name = "float-pip",         match = { class = "^$", title = "^(Picture in picture)$" },  float = true })
hl.window_rule({ name = "float-brave-save",  match = { class = "^(brave)$", title = "^(Save File)$" },      float = true })
hl.window_rule({ name = "float-brave-open",  match = { class = "^(brave)$", title = "^(Open File)$" },      float = true })
hl.window_rule({ name = "float-librewolf-pip", match = { class = "^(LibreWolf)$", title = "^(Picture-in-Picture)$" }, float = true })
hl.window_rule({ name = "float-firefox-pip", match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" }, float = true })  -- ADDED for Firefox
hl.window_rule({ name = "float-blueman",     match = { class = "^(blueman-manager)$" },                    float = true })
hl.window_rule({ name = "float-iwgtk",       match = { class = "^(org.twosheds.iwgtk)$" },                 float = true })
hl.window_rule({ name = "float-blueberry",   match = { class = "^(blueberry.py)$" },                       float = true })
hl.window_rule({ name = "float-portal-gtk",  match = { class = "^(xdg-desktop-portal-gtk)$" },             float = true })
hl.window_rule({ name = "float-geeqie",      match = { class = "^(geeqie)$" },                             float = true })

-- Hide the helper window used for Discord screen sharing
hl.window_rule({
    name  = "xwaylandvideobridge",
    match = { class = "^(xwaylandvideobridge)$" },
    opacity          = "0.0 override",
    no_anim          = true,
    no_initial_focus = true,
    max_size         = "1 1",
    no_blur          = true,
})

-- Slight transparency for some apps
hl.window_rule({ name = "opacity-thunar",   match = { class = "^(thunar|Thunar)$" }, opacity = "0.92" })
hl.window_rule({ name = "opacity-pcmanfm",  match = { class = "^(pcmanfm)$" },       opacity = "0.92" })  -- ADDED, the rice's file manager
hl.window_rule({ name = "opacity-discord",  match = { class = "^(discord|vesktop)$" }, opacity = "0.96" })
hl.window_rule({ name = "opacity-vscodium", match = { class = "^(VSCodium)$" },      opacity = "0.9" })
hl.window_rule({ name = "opacity-obsidian", match = { class = "^(obsidian)$" },      opacity = "0.88" })
hl.window_rule({ name = "opacity-vscode",   match = { class = "^(Code|code)$" },     opacity = "0.95" })
hl.window_rule({ name = "opacity-neovim",   match = { class = "^(neovim)$" },        opacity = "1" })

-- Always tile these
hl.window_rule({ name = "tile-librewolf", match = { class = "^(librewolf|LibreWolf)$" }, tile = true })
hl.window_rule({ name = "tile-spotify",   match = { class = "^(spotify|Spotify)$" },    tile = true })

-- From Hyprland's default config: ignore apps asking to maximize themselves,
-- and fix some XWayland drag-and-drop issues
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})
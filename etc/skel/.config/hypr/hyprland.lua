-- Migrated from hyprland.conf to Lua syntax for Hyprland 0.55+
-- Date: 2026-05-15

------------------
---- MONITORS ----
------------------

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "station"
local fileManager = "index"
local menu = "vicinae toggle"
local lockScreen = "desklock"
local webBrowser = "fiery"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("nwsm finalize")
    hl.exec_cmd("brightnessctl -s set 48000")
    hl.exec_cmd("xdg-user-dirs-update")
    hl.exec_cmd("hcvl -v")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- hl.env("AQ_DRM_DEVICES", "/dev/dri/card0")

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("GTK_USE_PORTAL", "1")

hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "nitrux_snow_cursors")

hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "kde")
hl.env("QT_IM_MODULE", "fcitx")

-- GTK Wayland uses text-input-v3; XWayland clients use XIM.
hl.env("XMODIFIERS", "@im=fcitx")

hl.env("SDL_VIDEODRIVER", "wayland")

hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "nitrux_snow_cursors")

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 1,
        col = {
            active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = true,
        allow_tearing = true,
        layout = "dwindle",
    },

    decoration = {
        rounding = 16,
        active_opacity = 1.00,
        inactive_opacity = 0.80,
        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
            vibrancy = 0.1696,
        },
    },

    render = {
        expand_undersized_textures = false,
    },

    animations = {
        enabled = true,
    },
})

hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("leanBack", { type = "bezier", points = { { 0, 0 }, { 0, 1 } } })

hl.animation({ leaf = "monitorAdded", enabled = true, speed = 3, bezier = "leanBack" })
hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "myBezier", style = "slide bottom" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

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
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        vrr = 3,
        enable_anr_dialog = false,
        disable_splash_rendering = true,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0.00,
        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.config({
    gestures = {
        workspace_swipe_distance = 300,
        workspace_swipe_invert = true,
    },
})

-- Three-finger horizontal swipes navigate between workspaces.
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- -- Two-finger zoom on the workspace.
-- hl.gesture({
--     fingers = 2,
--     direction = "pinch",
--     action = "cursorZoom",
--     zoom_level = "1",
--     mode = "live",
-- })

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"
local laptopLid = "Lid Switch"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(webBrowser))

hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("nwsm stop"))

hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("nudge-osd --volume-down"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("nudge-osd --volume-up"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("nudge-osd --volume-mute"))

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("nudge-osd --brightness-up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("nudge-osd --brightness-down"))

hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(lockScreen))
hl.bind("switch:" .. laptopLid, hl.dsp.exec_cmd(lockScreen), { locked = true })

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("qmlogout"))

hl.bind("Print", hl.dsp.exec_cmd("toma screenshot -f"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("toma screenshot -s"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("toma screenshot -w"))

hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("rc-service -U marina restart"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("rc-service -U valenz restart"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("rc-service -U nudge-osd restart"))

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

hl.bind("SUPER + F12",
    hl.dsp.global("org.nitrux.marina:launcher-hold"),
    {
        ignore_mods = true,
        transparent = true,
        repeating = false
    })

for index = 1, 10 do
    local key = index % 10
    hl.bind("SUPER + CTRL + " .. key,
        hl.dsp.global("org.nitrux.marina:launcher-" .. index))
end


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- Keep the NX portal chooser as a centered floating surface instead of tiling it.
-- The transparent parts of the surface use decoration.blur below; Hyprland's
-- window-rule API only has no_blur, not a per-window blur=true setting.
hl.window_rule({
    name = "xdg-desktop-portal-nx-dialog",
    match = { class = "^xdg-desktop-portal-nx$" },
    float = true,
    size = "760 560",
    center = true,
})

hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fiery (XWayland) dropdown/pop-up mitigation:
-- keep tiny popup windows interactive and visible enough to click.
-- Note: this is a compositor-side workaround, not a real fix for the
-- upstream Qt/Wayland popup geometry issue.
hl.window_rule({
    name = "fiery-popup-focus",
    match = {
        class = "^fiery$",
        title = "^Fiery$",
        xwayland = true,
        float = true,
    },
    stay_focused = true,
    min_size = { 1, 1 },
    focus_on_activate = true,
})

-- Apply placement only to modal Fiery popups to avoid affecting the main
-- browser window (which can share the same initial title/class).
hl.window_rule({
    name = "fiery-modal-popup-center",
    match = {
        class = "^fiery$",
        xwayland = true,
        float = true,
        modal = true,
    },
    center = true,
})

hl.layer_rule({
    match = { namespace = "^window$" },
    blur = true,
    ignore_alpha = 0.4,
})

hl.layer_rule({
    name = "valenz-blur",
    match = { namespace = "^org.nitrux.valenz$" },
    blur = true,
    blur_popups = true,
    ignore_alpha = 0.4,
})

hl.layer_rule({
    name = "marina-blur",
    match = { namespace = "^org.nitrux.marina$" },
    blur = true,
    blur_popups = true,
    ignore_alpha = 0.05,
})

hl.layer_rule({
    name = "nudge-osd-blur",
    match = { namespace = "^nudge-osd$" },
    blur = true,
    ignore_alpha = 0.4,
})

hl.layer_rule({
    name = "vicinae-blur",
    match = { namespace = "vicinae" },
    blur = true,
    ignore_alpha = 0.4,
})

hl.layer_rule({
    name = "qmlogout-blur",
    match = { namespace = "^org.nitrux.qmlogout$" },
    blur = true,
    blur_popups = true,
    ignore_alpha = 0.4,
})


----------------
---- NO NEWS ---
----------------

hl.config({
    ecosystem = {
        no_update_news = true,
    },
})

hl.window_rule({
    name = "maui-settings-disable-tiling",
    enabled = false,
    match = { class = ".*" },
    float = true,
})

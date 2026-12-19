-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "foot"
local fileManager = "luciole"
local menu        = "noctalia msg panel-toggle launcher"


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function ()
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

-- Legacy apps render at native pixel resolution instead of being stretched by XWayland.
if not os.getenv("PATH") then hl.env("PATH", "/usr/local/bin:/usr/bin") end
hl.config({ xwayland = { enabled = true, force_zero_scaling = true } })

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Set to true to disable compositor motion while keeping Rose Glass decoration.
local reduced_motion = false

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 12,

        border_size = 2,

        col = {
            active_border   = { colors = {"rgba(ffb8dcee)", "rgba(e563a9ee)"}, angle = 45 },
            inactive_border = "rgba(80547399)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        snap = { enabled = true, monitor_gap = 0 },

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 13,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        dim_inactive = true,
        dim_strength = 0.07,

        shadow = {
            enabled      = true,
            range        = 16,
            render_power = 3,
            color          = 0xcc110916,
            color_inactive = 0x88110916,
        },

        glow = {
            enabled        = true,
            range          = 8,
            color          = 0x35ffb8dc,
            color_inactive = 0x00805473,
        },

        motion_blur = {
            enabled = not reduced_motion,
            samples = 4,
        },

        wobble = {
            enabled   = not reduced_motion,
            damping   = 24.21279333,
            stiffness = 238.1191,
            intensity = 0.06,
        },

        blur = {
            popups    = true,
            special   = true,
            enabled   = true,
            size      = 7,
            passes    = 2,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = not reduced_motion,
    },
})

-- Rose Glass compositor animations
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.curve("quick",        { type = "bezier", points = { {0.15, 0}, {0.1, 1} } })
hl.curve("easy",         { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",              enabled = true, speed = 2.4,  bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",          enabled = true, speed = 4.1,  spring = "easy",         style = "popin 92%" })
hl.animation({ leaf = "windowsOut",         enabled = true, speed = 1.5,  bezier = "easeOutQuint", style = "popin 92%" })
hl.animation({ leaf = "windowsMove",        enabled = true, speed = 4.79, spring = "easy" })

hl.animation({ leaf = "fade",               enabled = true, speed = 1.7,  bezier = "quick" })
hl.animation({ leaf = "fadeShadow",         enabled = true, speed = 2.0,  bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeGlow",           enabled = true, speed = 2.0,  bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeDpms",            enabled = true, speed = 2.4,  bezier = "easeOutQuint" })
hl.animation({ leaf = "border",              enabled = true, speed = 2.0,  bezier = "easeOutQuint" })
hl.animation({ leaf = "borderangle",         enabled = true, speed = 2.4,  bezier = "easeOutQuint", style = "once" })

hl.animation({ leaf = "layersIn",           enabled = true, speed = 2.0,  bezier = "easeOutQuint", style = "popin 96%" })
hl.animation({ leaf = "layersOut",          enabled = true, speed = 1.5,  bezier = "easeOutQuint", style = "popin 96%" })
hl.animation({ leaf = "workspaces",          enabled = true, speed = 2.2,  bezier = "easeOutQuint", style = "slidefade 12%" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 2.4,  bezier = "easeOutQuint", style = "slidefadevert 15%" })
hl.animation({ leaf = "zoomFactor",          enabled = true, speed = 2.0,  bezier = "quick" })
hl.animation({ leaf = "monitorAdded",        enabled = true, speed = 2.4,  bezier = "easeOutQuint" })

-- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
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
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})


----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "br",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 0,
        natural_scroll = false,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
for _, key in ipairs({"Super_L", "Super_R"}) do
    hl.bind(key, hl.dsp.exec_cmd(menu), { release = true })
end
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Keep directional focus separate from Windows-style window shortcuts.
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.focus({ direction = "down" }))
hl.bind("ALT + F4", hl.dsp.window.close())
-- Raising a window changes stacking order, so keep the keyboard cycle separate.
local switch_order, switch_serial = {}, 0
local function register_switch_window(window)
    switch_serial = switch_serial + 1
    switch_order[window.address] = switch_serial
end
for _, window in ipairs(hl.get_windows()) do register_switch_window(window) end
hl.on("window.open", register_switch_window)
hl.on("window.close", function(window) switch_order[window.address] = nil end)

local function switch_window(reverse)
    local current = hl.get_active_window()
    local workspace = current and current.workspace or hl.get_active_workspace()
    if not workspace then return end

    local local_windows, other_windows = {}, {}
    for _, window in ipairs(hl.get_windows()) do
        if window.mapped and not window.hidden and window.workspace and not window.workspace.special then
            local same_workspace = window.workspace.id == workspace.id
            local behind_fullscreen = same_workspace and current and (current.fullscreen or 0) ~= 0
            if switch_order[window.address] and (window.accepts_input or behind_fullscreen) then
                local candidates = same_workspace and local_windows or other_windows
                candidates[#candidates + 1] = window
            end
        end
    end

    local candidates = #local_windows > 1 and local_windows or other_windows
    if #candidates == 0 then candidates = local_windows end
    if #candidates == 0 then return end
    table.sort(candidates, function(a, b) return switch_order[a.address] < switch_order[b.address] end)
    local index = reverse and 1 or #candidates
    for i, window in ipairs(candidates) do
        if current and window.address == current.address then
            index = i
            break
        end
    end
    local target = candidates[(index - 1 + (reverse and -1 or 1)) % #candidates + 1]
    hl.dispatch(hl.dsp.focus({ window = target }))
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = target }))
end
hl.bind("ALT + Tab", function() switch_window(false) end)
hl.bind("ALT + SHIFT + Tab", function() switch_window(true) end)
-- Hyprland allows one native maximized window per workspace. Keep the old
-- window's frame full size when another window takes that native state.
local maximized_windows, pending_unmaximize, preserved_maximized = {}, {}, {}
for _, window in ipairs(hl.get_windows()) do
    if window.fullscreen == 1 then maximized_windows[window.address] = true end
end

local function preserve_maximized(window)
    local monitor, size, at = window.monitor, window.size, window.at
    if not monitor then return end
    local width, height = monitor.width, monitor.height
    if monitor.transform % 2 ~= 0 then width, height = height, width end
    local reserved = monitor.reserved
    local w = math.floor(width / monitor.scale - reserved.left - reserved.right - 4)
    local h = math.floor(height / monitor.scale - reserved.top - reserved.bottom - 28)
    if w < 1 or h < 1 then return end
    local x, y = monitor.x + reserved.left + 2, monitor.y + reserved.top + 26
    preserved_maximized[window.address] = { restore_size = size, restore_at = at, w = w, h = h, x = x, y = y }
    hl.dispatch(hl.dsp.window.resize({ window = window, relative = false, x = w, y = h }))
    hl.dispatch(hl.dsp.window.move({ window = window, relative = false, x = x, y = y }))
end

hl.on("window.fullscreen", function(window)
    local addr = window.address
    if window.fullscreen == 1 then
        maximized_windows[addr] = true
        pending_unmaximize[addr] = nil
        for other_addr, other in pairs(pending_unmaximize) do
            if other.mapped and other.floating and other.fullscreen == 0
                and other.workspace and window.workspace and other.workspace.id == window.workspace.id then
                pending_unmaximize[other_addr] = nil
                preserve_maximized(other)
            end
        end
    elseif maximized_windows[addr] then
        maximized_windows[addr] = nil
        if window.fullscreen == 0 then pending_unmaximize[addr] = window end
    end
end)

hl.on("window.close", function(window)
    maximized_windows[window.address] = nil
    pending_unmaximize[window.address] = nil
end)

local function get_preserved_maximization(window)
    local previous = preserved_maximized[window.address]
    if previous then
        local size, at = window.size, window.at
        if size.x ~= previous.w or size.y ~= previous.h or at.x ~= previous.x or at.y ~= previous.y then
            preserved_maximized[window.address] = nil
            return nil
        end
    end
    return previous
end

function change_window_maximization(action)
    local window = hl.get_active_window()
    if not window then return end
    local previous = get_preserved_maximization(window)
    if previous then
        if action == "set" then return end
        preserved_maximized[window.address] = nil
        hl.dispatch(hl.dsp.window.resize({ window = window, relative = false, x = previous.restore_size.x, y = previous.restore_size.y }))
        hl.dispatch(hl.dsp.window.move({ window = window, relative = false, x = previous.restore_at.x, y = previous.restore_at.y }))
        return
    end
    -- A deliberate restore must not be mistaken for a fullscreen transfer.
    if action == "unset" or (action == "toggle" and window.fullscreen == 1) then
        maximized_windows[window.address] = nil
    end
    hl.dispatch(hl.dsp.window.fullscreen({ window = window, mode = "maximized", action = action }))
end

hl.bind(mainMod .. " + up", function() change_window_maximization("set") end)
hl.bind(mainMod .. " + down", function() change_window_maximization("unset") end)


function minimize_window()
    local window = hl.get_active_window()
    if not window or window.workspace.name == "special:minimized" then return end
    maximized_windows[window.address] = nil
    pending_unmaximize[window.address] = nil
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "unset" }))
    hl.dispatch(hl.dsp.window.move({ window = window, workspace = "special:minimized", follow = false }))
end

function restore_window()
    for _, window in ipairs(hl.get_windows()) do
        if window.workspace.name == "special:minimized" then
            hl.dispatch(hl.dsp.window.move({ window = window, workspace = hl.get_active_workspace() }))
            return
        end
    end
end

-- Recover even when a shell opens the parking workspace after a delayed focus.
local function hide_minimized_workspace()
    for _, monitor in ipairs(hl.get_monitors()) do
        local shown = monitor.active_special_workspace
        if shown and shown.name == "special:minimized" then
            local window = hl.get_active_window()
            if window and window.monitor and window.monitor.id == monitor.id
                and window.workspace and window.workspace.name == shown.name then
                hl.dispatch(hl.dsp.window.move({ window = window, workspace = monitor.active_workspace, follow = false }))
            end
            shown = monitor.active_special_workspace
            if shown and shown.name == "special:minimized" then monitor:set_special_workspace(nil) end
        end
    end
end

hl.bind(mainMod .. " + minus", minimize_window)
hl.bind(mainMod .. " + SHIFT + minus", restore_window)

if hl.plugin and hl.plugin.hyprbars then
    hl.config({ plugin = { hyprbars = {
        bar_height = 24,
        bar_color = "rgb(302037)",
        bar_title_enabled = false,
        bar_text_align = "left",
        bar_padding = 9,
        bar_button_padding = 6,
        bar_part_of_window = true,
        bar_precedence_over_border = true,
        icon_on_hover = false,
        inactive_button_color = "rgb(795b83)",
        on_double_click = [[hyprctl eval 'change_window_maximization("toggle")']],
    } } })

    hl.plugin.hyprbars.add_button({
        bg_color = "rgb(ffa5c3)", fg_color = "rgb(302037)", size = 12, icon = "",
        action = [[hyprctl dispatch 'hl.dsp.window.close()']],
    })
    hl.plugin.hyprbars.add_button({
        bg_color = "rgb(dbb5fa)", fg_color = "rgb(302037)", size = 12, icon = "",
        action = [[hyprctl eval 'change_window_maximization("toggle")']],
    })
    hl.plugin.hyprbars.add_button({
        bg_color = "rgb(b492cf)", fg_color = "rgb(302037)", size = 12, icon = "",
        action = [[hyprctl eval 'minimize_window()']],
    })
end

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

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
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(false)

-- shortcut: floating windows approximate Windows; Snap Layouts needs a separate implementation.
hl.window_rule({ name = "windows-floating", match = { class = ".*" }, float = true })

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

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Rose Glass desktop
hl.layer_rule({ match = { namespace = "^waybar$" }, blur = true, ignore_alpha = 0.15, animation = "slide bottom" })
hl.layer_rule({ match = { namespace = "^noctalia-panel$" }, blur = true, ignore_alpha = 0.15 })
hl.layer_rule({ match = { namespace = "^fuzzel$" }, blur = true, ignore_alpha = 0.15, animation = "popin 96%" })
hl.layer_rule({ match = { namespace = "^rofi$" }, blur = true, ignore_alpha = 0.15, animation = "slide bottom" })
hl.layer_rule({ match = { namespace = "^mako$" }, blur = true, ignore_alpha = 0.15, animation = "slide right" })
hl.window_rule({ match = { class = "^foot$" }, opacity = "0.96 0.91 1.0" })

hl.on("hyprland.start", function()
    hl.exec_cmd("swaybg -i ~/.config/hypr/rose-glass/wallpaper.png -m fill")
    hl.exec_cmd([[test ! -x "$HOME/.local/bin/winsnap" || exec "$HOME/.local/bin/winsnap" daemon]])
    hl.exec_cmd("noctalia --daemon")
    hl.exec_cmd("command -v hyprpm >/dev/null && hyprpm reload && hyprctl reload")
end)

hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-region"))


hl.window_rule({ match = { class = "^org[.]kde[.]dolphin$" }, opacity = "0.96 0.93 1.0" })

-- Idioma dos aplicativos iniciados pelo desktop.
hl.env("LANG", "pt_BR.UTF-8")
hl.env("LANGUAGE", "pt_BR:pt")
hl.env("LC_MESSAGES", "pt_BR.UTF-8")
hl.env("LC_TIME", "pt_BR.UTF-8")

-- For Noctalia Color templates
require("noctalia").apply_theme()

-- Maximized windows meet the workarea without an outer rim or rounded gaps.
hl.window_rule({
    name = "maximized-borderless",
    match = { fullscreen = 1 },
    border_size = 0,
    rounding = 0,
    no_shadow = true,
})

-- Keep normal windows between the reserved bars when opening or changing displays.
local function fit_window_vertically(window)
    if window.mapped and window.floating and (window.fullscreen or 0) == 0 and window.monitor then
        local monitor, at, size = window.monitor, window.at, window.size
        local reserved = monitor.reserved
        local pixels = monitor.transform % 2 == 0 and monitor.height or monitor.width
        local top = monitor.y + reserved.top + 26
        local bottom = monitor.y + math.floor(pixels / monitor.scale) - reserved.bottom - 2
        if bottom > top then
            local height = math.min(size.y, bottom - top)
            local y = math.max(top, math.min(at.y, bottom - height))
            if height ~= size.y then
                hl.dispatch(hl.dsp.window.resize({window=window, x=size.x, y=height, relative=false}))
            end
            if y ~= at.y then
                hl.dispatch(hl.dsp.window.move({window=window, x=at.x, y=y, relative=false}))
            end
        end
    end
end
hl.on("monitor.layout_changed", function()
    for _, window in ipairs(hl.get_windows()) do fit_window_vertically(window) end
end)

-- Reveal Noctalia anywhere on the bottom edge; keep it open while using its region.
local edge_dock_visible = false
local edge_dock_monitor = nil
local edge_dock_menu_open = false

-- The dock menu extends beyond the normal hide zone.
hl.bind("mouse:273", function()
    if not edge_dock_visible then return end
    local cursor = hl.get_cursor_pos()
    if not cursor then return end
    for _, layer in ipairs(hl.get_layers()) do
        if layer.mapped and layer.namespace == "noctalia-dock"
            and cursor.x >= layer.x and cursor.x < layer.x + layer.w
            and cursor.y >= layer.y and cursor.y < layer.y + layer.h then
            edge_dock_menu_open = true
            return
        end
    end
end, {non_consuming=true, ignore_mods=true, transparent=true})

for _, key in ipairs({"mouse:272", "Escape", "Return"}) do
    hl.bind(key, function()
        edge_dock_menu_open = false
    end, {non_consuming=true, ignore_mods=true, transparent=true, release=true})
end
edge_dock_timer = hl.timer(function()
    pending_unmaximize = {}
    hide_minimized_workspace()
    local cursor = hl.get_cursor_pos()
    if not cursor then return end
    local x, y = cursor.x or cursor[1], cursor.y or cursor[2]
    local monitor = hl.get_monitor_at(x, y)
    if not monitor then return end
    local height = monitor.transform % 2 == 0 and monitor.height or monitor.width
    local bottom = monitor.y + height / monitor.scale
    if y >= bottom - 3 then
        if not edge_dock_visible then
            edge_dock_visible = true
            edge_dock_monitor = monitor.name
            hl.exec_cmd([[sh ~/.config/hypr/rose-glass/dock-edge.sh show]])
        end
    elseif edge_dock_visible and not edge_dock_menu_open and (monitor.name ~= edge_dock_monitor or y < bottom - 110) then
        edge_dock_visible = false
        hl.exec_cmd([[sh ~/.config/hypr/rose-glass/dock-edge.sh hide]])
    end
end, {timeout=60, type="repeat"})

-- A floating window opened over fullscreen stays above it until explicitly lowered.
hl.on("window.active", function(window)
    if not window or (window.fullscreen or 0) == 0 or not window.workspace then return end
    local workspace_id = window.workspace.id
    for _, other in ipairs(hl.get_windows()) do
        if other.mapped and other.floating and not other.pinned
            and (other.fullscreen or 0) == 0 and other.allowed_over_fullscreen
            and other.workspace and other.workspace.id == workspace_id then
            hl.dispatch(hl.dsp.window.alter_zorder({ mode = "bottom", window = other }))
        end
    end
end)

-- Store floating sizes and maximization by app ID, independent of the workspace.
local size_state_dir = (os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")) .. "/hypr-rose"
local size_state_file = size_state_dir .. "/window-sizes.tsv"
local window_sizes = {}
do
    local file = io.open(size_state_file, "r")
    if file then
        for line in file:lines() do
            local app, width, height, maximized = line:match("^([^%c]+)\t(%d+)\t(%d+)\t?([01]?)$")
            if app then window_sizes[app] = { tonumber(width), tonumber(height), maximized == "1" } end
        end
        file:close()
    end
end

local function size_app_id(window)
    local app = window.initial_class
    if not app or app == "" then app = window.class end
    if app and app ~= "" and not app:find("%c") then return app end
end

hl.on("window.close", function(window)
    local mode = window.fullscreen or 0
    local preserved = get_preserved_maximization(window)
    preserved_maximized[window.address] = nil
    if not window.floating or (mode ~= 0 and mode ~= 1) then return end
    local app, size = size_app_id(window), window.size
    if not app or not size or size.x < 1 or size.y < 1 then return end
    local previous = window_sizes[app]
    local maximized = mode == 1 or preserved ~= nil
    local width, height
    if preserved then
        width, height = preserved.restore_size.x, preserved.restore_size.y
    elseif maximized then
        width, height = previous and previous[1] or 0, previous and previous[2] or 0
    else
        width, height = math.floor(size.x), math.floor(size.y)
    end
    if previous and previous[1] == width and previous[2] == height and previous[3] == maximized then return end
    window_sizes[app] = { width, height, maximized }
    local file = io.open(size_state_file .. ".tmp", "w")
    if not file then return end
    for id, dimensions in pairs(window_sizes) do
        file:write(id, "\t", dimensions[1], "\t", dimensions[2], "\t", dimensions[3] and "1" or "0", "\n")
    end
    if file:close() then os.rename(size_state_file .. ".tmp", size_state_file) end
end)

hl.on("window.open", function(window)
    if not window.floating or (window.fullscreen or 0) ~= 0 then return end
    local size, monitor = window_sizes[size_app_id(window)], window.monitor
    if not size or not monitor then
        fit_window_vertically(window)
        return
    end
    if size[1] > 0 and size[2] > 0 then
        local width, height = monitor.width, monitor.height
        if monitor.transform % 2 ~= 0 then width, height = height, width end
        local reserved = monitor.reserved
        local max_width = math.floor(width / monitor.scale - reserved.left - reserved.right - 4)
        local max_height = math.floor(height / monitor.scale - reserved.top - reserved.bottom - 28)
        if max_width < 1 or max_height < 1 then return end
        local w, h = math.min(size[1], max_width), math.min(size[2], max_height)
        local left, top = monitor.x + reserved.left + 2, monitor.y + reserved.top + 26
        local at = window.at
        local current = window.size
        local x = math.floor(at.x + (current.x - w) / 2)
        local y = math.floor(at.y + (current.y - h) / 2)
        if x < left or x > left + max_width - w or y < top or y > top + max_height - h then
            x = left + math.floor((max_width - w) / 2)
            y = top + math.floor((max_height - h) / 2)
        end
        hl.dispatch(hl.dsp.window.resize({ window = window, relative = false, x = w, y = h }))
        if x ~= at.x or y ~= at.y then
            hl.dispatch(hl.dsp.window.move({ window = window, relative = false, x = x, y = y }))
        end
    end
    if size[3] then
        hl.dispatch(hl.dsp.window.fullscreen({ window = window, mode = "maximized", action = "set" }))
    end
end)

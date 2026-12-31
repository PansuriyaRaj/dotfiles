---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "pcmanfm"
local menu        = "noctalia msg panel-toggle launcher"


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
-- Tap Super alone: the launcher, with the bar on the same screen. Both hide together
local hideBar = "noctalia msg bar-auto-hide-set smart"
local launcherOpen = false
local launcherKeys = {}

local function setLauncherOpen(open)
    launcherOpen = open
    for _, key in ipairs(launcherKeys) do key:set_enabled(open) end
end

hl.bind(mainMod .. " + SUPER_L", function ()
    if launcherOpen then
        hl.exec_cmd(hideBar .. " & " .. menu)
    else
        local screen = hl.get_active_monitor()
        hl.exec_cmd("noctalia msg bar-auto-hide-set off default " .. (screen and screen.name or "") .. " & " .. menu)
    end
    setLauncherOpen(not launcherOpen)
end, { release = true })

-- Only while the launcher is open: Esc and Enter still reach it, and hide the bar at the same moment
for _, key in ipairs({ "Escape", "Return" }) do
    local bind = hl.bind(key, hl.dsp.exec_cmd(hideBar), { non_consuming = true })
    bind:set_enabled(false)
    table.insert(launcherKeys, bind)
end

-- Closed in another way, such as with the mouse
hl.on("layer.closed", function (layer)
    if not (launcherOpen and layer and layer.namespace == "noctalia-panel") then return end
    -- Wait a moment: the launcher may only be taking the place of another panel
    hl.timer(function ()
        if launcherOpen and #hl.get_layers({ namespace = "noctalia-panel" }) == 0 then
            hl.exec_cmd(hideBar)
            setLauncherOpen(false)
        end
    end, { timeout = 50, type = "oneshot" })
end)
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("noctalia msg panel-toggle noctalia/wallhaven:browser"))    -- find new wallpapers online
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))    -- choose from your own
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))    -- log out, restart, shut down

-- Switch this workspace between split windows (dwindle) and one full-size window (monocle).
-- The mode belongs to the workspace, so it stays when windows are moved in or out
hl.bind(mainMod .. " + Tab", function ()
    local ws = hl.get_active_workspace()
    if not ws then return end
    hl.workspace_rule({ workspace = tostring(ws.id), layout = ws.tiled_layout == "monocle" and "dwindle" or "monocle" })
end)

-- Move focus with mainMod + arrow keys, on this screen only. With one full-size window: the previous or next one
hl.config({ binds = { window_direction_monitor_fallback = false } })
for key, step in pairs({ left = "cycleprev", right = "cyclenext", up = "cycleprev", down = "cyclenext" }) do
    hl.bind(mainMod .. " + " .. key, function ()
        local ws = hl.get_active_workspace()
        local full = ws and ws.tiled_layout == "monocle"
        hl.dispatch(full and hl.dsp.layout(step) or hl.dsp.focus({ direction = key }))
    end)
end

-- Swap this window with the one next to it
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.swap({ direction = "down" }))

-- Resize with Super+Alt+arrows. In dwindle this moves the line between two windows
hl.bind(mainMod .. " + ALT + left",  hl.dsp.window.resize({ x = -50, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.resize({ x = 50,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + up",    hl.dsp.window.resize({ x = 0,   y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + down",  hl.dsp.window.resize({ x = 0,   y = 50,  relative = true }), { repeating = true })

-- Alt+Tab: switch between the windows of this workspace
hl.bind("ALT + Tab",         hl.dsp.exec_cmd("noctalia msg window-switcher hold current"))

-- Previous or next workspace on this screen. Going right past the last one opens a new one
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "r+1" }))
-- The same, and take the window along
hl.bind(mainMod .. " + CTRL + SHIFT + left",  hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + right", hl.dsp.window.move({ workspace = "r+1" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Send the window to the other screen, to the workspace open there, and go with it
hl.bind(mainMod .. " + S", hl.dsp.window.move({ monitor = "+1" }))

-- Scratchpad: a hidden workspace, on the ` key above Tab. Show or hide it, or send a window there without opening it
hl.bind(mainMod .. " + grave",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + grave", hl.dsp.window.move({ workspace = "special:magic", follow = false }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
-- Brightness: even 5% steps, and -n1200 stops at 1% so the screen never goes black
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -n1200 set 5%+"),                 { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -n1200 set 5%-"),                 { locked = true, repeating = true })

-- Play, pause, next and previous, through Noctalia
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("noctalia msg media next"),     { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("noctalia msg media toggle"),   { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("noctalia msg media toggle"),   { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("noctalia msg media previous"), { locked = true })

-- Screenshots, through Noctalia: an area, this screen, this window
hl.bind("Print",               hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))
hl.bind("SHIFT + Print",       hl.dsp.exec_cmd("noctalia msg screenshot-window"))

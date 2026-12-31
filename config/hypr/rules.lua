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
-- suppressMaximizeRule:set_enabled(false)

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

-- Small temporary windows float in the middle instead of being tiled.
-- "hyprctl clients" shows the class (program name) and initialTitle of the open windows.
-- Pop-ups that belong to another window, such as "Are you sure?"
hl.window_rule({
    name  = "float-popups",
    match = { modal = true },

    float  = true,
    center = true,
})

-- System windows: open and save files, passwords, screen sharing
hl.window_rule({
    name  = "float-system-windows",
    match = { class = "^(xdg-desktop-portal-gtk|gcr-prompter|.*pinentry.*|hyprland-share-picker)$" },

    float  = true,
    center = true,
})

-- Open and save windows remember their last size, which can be the whole screen, so give them one
hl.window_rule({
    name  = "size-system-file-windows",
    match = { class = "^xdg-desktop-portal-gtk$" },

    size = { "monitor_w*0.6", "monitor_h*0.7" },
})

-- Open and save windows that apps draw themselves
hl.window_rule({
    name  = "float-file-windows",
    match = { initial_title = "^(Open|Save|Save As|(Open|Save|Choose|Select)( a)? (Files?|Folders?)|File Upload|Authentication Required)$" },

    float  = true,
    center = true,
})

-- PCManFM: frosted like Kitty. This fades the whole window, so keep it for apps without photos or video
hl.window_rule({
    name  = "frosted-files",
    match = { class = "^pcmanfm$" },

    opacity = "0.85 0.85",
})

-- Noctalia's bar, panels and pop-ups: blur behind them, and let only Noctalia animate them
hl.layer_rule({
    name  = "noctalia",
    match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" },

    blur         = true,
    blur_popups  = true,
    ignore_alpha = 0.5,
    no_anim      = true,
})

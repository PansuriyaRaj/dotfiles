-- Loads each part of the config. Wiki: https://wiki.hypr.land/configuring/
require("monitors")   -- screen size, position, scale
require("env")        -- cursor size, permissions
require("autostart")  -- what starts at login
require("input")      -- keyboard, mouse, touchpad, gestures
require("looks")      -- gaps, borders, blur, animations, layouts
require("keybinds")   -- apps and shortcuts
require("rules")      -- how certain windows behave

-- Border colours from Noctalia. It writes noctalia.lua itself, so on a new laptop the file may not exist yet
local found, theme = pcall(function () return require("noctalia") end)
if found then theme.apply_theme() end

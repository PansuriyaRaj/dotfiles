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

-- Noctalia: bar, launcher and notifications
hl.on("hyprland.start", function () hl.exec_cmd("noctalia") end)

-- Icons for GTK apps. Noctalia draws them in the wallpaper colours
hl.on("hyprland.start", function () hl.exec_cmd("gsettings set org.gnome.desktop.interface icon-theme dux-icons") end)

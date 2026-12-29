-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

local hostname = require("helper").hostname

hl.on("hyprland.start", function()
  -- Compositor-independent
  hl.exec_cmd("udiskie")

  -- Window manager specific
  hl.exec_cmd("hypridle")
  hl.exec_cmd("waybar")

  -- https://github.com/swaywm/sway/wiki/GTK-3-settings-on-Wayland
  hl.exec_cmd('gsettings set org.gnome.desktop.interface font-name "Noto Sans Mono 12"')
  hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme Adwaita")
  hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme prefer-dark")

  -- device-specific
  if hostname == "fdesktop" then
    hl.exec_cmd("sleep 1 && qbittorrent") -- without wait starts maximized
    -- HDR needs a higher temperature for the same tint
    hl.exec_cmd("wlsunset -S 06:00 -s 21:00 -t 2700 -o DP-2 -o HDMI-A-1")
    hl.exec_cmd("wlsunset -S 06:00 -s 21:00 -t 4100 -o DP-1")
  else
    hl.exec_cmd("wlsunset -S 06:00 -s 21:00 -t 2700")
    hl.exec_cmd("blueman-applet")
  end

  -- terminal emulator
  hl.exec_cmd("kitty")
  hl.exec_cmd("sleep 0.01 && hyprctl eval 'hl.dispatch(hl.dsp.focus({ workspace = 1 }))'")
end)

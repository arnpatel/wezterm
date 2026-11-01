local wezterm = require("wezterm")

local config = wezterm.config_builder()

local is_windows = os.getenv("OS") and os.getenv("OS"):lower():find("windows")
local is_macos = wezterm.target_triple:lower():find("darwin") ~= nil

-- ui
config.color_scheme = "rose-pine-moon"
config.max_fps = 120
config.font = wezterm.font("Hack Nerd Font", { weight = "Regular" })

-- background
config.window_background_image = "/Users/arth/Downloads/neon-rain-cityscape-best-hd-4k-liquid-glass-wallpapers-for-macos-26-tahoe-and-windows-pc-reddit-and-tumblr-25-08-2025-1756153200-hd-wallpaper.png"

config.window_background_image_hsb = {
  brightness = 0.12,
  hue = 1.0,
  saturation = 0.8,
}

config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE"

config.window_frame = {
  font = wezterm.font("Hack Nerd Font", { weight = "Bold" }),
}

config.inactive_pane_hsb = {
  saturation = 0.0,
  brightness = 0.5,
}

if is_windows then
  config.win32_system_backdrop = "Acrylic"
  config.window_background_opacity = 0.7
  config.window_frame.font_size = 10.0
end

if is_macos then
  config.window_background_opacity = 0.90
  config.macos_window_background_blur = 20
  config.font_size = 15.0
  config.window_frame.font_size = 13.0
end

-- shell
if is_windows then
  config.default_domain = "WSL:Ubuntu-24.04"
end

-- keys
local maximize_window = wezterm.action_callback(function(window, _pane)
  window:maximize()
end)

return config

# WezTerm Configuration

My personal WezTerm terminal configuration for macOS and Windows.

## Features

- **Color Scheme:** Rose Pine Moon
- **Font:** Hack Nerd Font
- **Refresh Rate:** 120 FPS
- **Custom Background:** Custom wallpaper image
- **Transparency:** Adjustable background opacity
- **Background Blur:** macOS blur support
- **Tab Bar:** Automatically hidden when only one tab is open
- **Window Decorations:** Minimal window decorations
- **Windows Support:** WSL Ubuntu 24.04 integration

## Project Structure

```text
wezterm/
├── wezterm.lua
└── README.md
```

## Installation

1. Install [WezTerm](https://wezterm.org/).
2. Clone or copy this configuration into:

   `~/.config/wezterm/`

3. Install Hack Nerd Font.
4. Place your wallpaper in the Downloads directory.
5. Update the wallpaper path in `wezterm.lua`.

## Customization

### Background Wallpaper

```lua
config.window_background_image = "/path/to/wallpaper.png"
```

### Transparency

Adjust the following setting under the macOS configuration:

```lua
config.window_background_opacity = 0.82
```

Higher values make the terminal more opaque, while lower values make it more transparent.

### Background Blur

```lua
config.macos_window_background_blur = 0
```

### Color Scheme

```lua
config.color_scheme = "rose-pine-moon"
```

## Reload Configuration

After making changes, reload WezTerm using:

`CMD + SHIFT + R`

## Configuration Location

macOS:

`~/.config/wezterm/wezterm.lua`

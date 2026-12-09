# Hyprland rice

My Hyprland 0.57 setup: Lua config, niri-style scrolling layout, the niri
client-side animations ported to [HyprWindowShade](https://github.com/ManofJELLO/HyprWindowShade),
the niri-style overview from [ScrollOverview](https://github.com/yayuuu/hyprland-scroll-overview),
plus the matching Waybar, mako, Alacritty and foto configs.

There are no `.conf` files: `hyprland.lua` loads everything under `hypr/config/`,
one file per concern, and the README map in [`hypr/README.md`](hypr/README.md)
says which file holds what.

## Install

Paste this in a terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/SONGOKU00mjk/hyprland-config/main/install.sh | bash
```

It backs up the current `hypr`, `waybar`, `mako`, `alacritty` and `foto` dirs to
`~/.local/state/hyprland-config/`, copies the configs into `~/.config`, builds
both plugins into `~/.local/lib/hyprland/`, and reloads Hyprland.

From a clone, the same script takes flags:

```bash
git clone https://github.com/SONGOKU00mjk/hyprland-config.git
cd hyprland-config
./install.sh                 # configs + plugins
./install.sh --no-plugins    # configs only
./install.sh --plugins-only  # rebuild plugins after a Hyprland upgrade
./install.sh --dry-run       # show what would change
```

## What it needs

Required for the desktop itself: Hyprland (0.57), Waybar, mako, a Nerd Font,
and [foto](https://github.com/SONGOKU00mjk/Foto), [wally](https://github.com/SONGOKU00mjk/WALLY)
and Alacritty for the launchers/pickers/wallpaper.

Used by individual binds and widgets: `grim`, `slurp`, `wl-clipboard`,
`cliphist`, `jq`, `nmcli`, `pavucontrol`, `polkit-gnome`, `hyprpicker`,
`brightnessctl`, `playerctl`.

Plugins need a C++ compiler and Hyprland headers (`pkg-config --exists
hyprland`). If the headers are missing, install them and re-run
`./install.sh --plugins-only`. Both plugins are pinned to the Hyprland commit
they were built against, so they must be rebuilt after every upgrade — the
installer warns when the header commit and the running compositor differ.

Paths that are machine-specific: the monitor in `hypr/config/monitor.lua`, the
keyboard layout in `hypr/config/input.lua`, the ethernet `interface` in
`waybar/modules/right.jsonc`, and the wallpaper path in
`hypr/startup-wallpaper` (the installer rewrites it if it does not exist).

## Layout

```
hypr/                     Hyprland config (Lua) + scripts + animation presets
  hyprland.lua            entry point: plugin loads + require order
  config/                 one file per concern
  config/binds/           one file per keybind group
  animations/             HyDE animation presets
  niri_shaders/           niri open/close shader presets
  shaders/niri/           generated GLSL used by the presets
  scripts/                helpers called by binds
waybar/                   bar config, modules, styles, scripts
mako/                     notification daemon config
alacritty/                terminal config + theme
foto/                     launcher/picker config
vendor/                   plugin sources (BSD-3 / MIT, upstream licenses kept)
  hyprland-scroll-overview/
  HyprWindowShade/
install.sh                installer
```

Wallpapers are not included: `~/Pictures/wallpapers` is 300+ MB. The startup
wallpaper is whatever `hypr/startup-wallpaper` points at; `SUPER + SHIFT + W`
opens the picker.

## Shortcuts

`SUPER + SHIFT + SLASH` shows the live keybind overlay. The scrolling/niri
equivalents (column widths, consume/expel, column ends, wheel navigation) are
documented in [`hypr/README.md`](hypr/README.md#parity-with-the-niri-config).

## Credits

- `vendor/hyprland-scroll-overview`: [yayuuu/hyprland-scroll-overview](https://github.com/yayuuu/hyprland-scroll-overview), BSD-3-Clause.
- `vendor/HyprWindowShade`: [ManofJELLO/HyprWindowShade](https://github.com/ManofJELLO/HyprWindowShade), MIT.
- `hypr/animations`: HyDE animation presets.
- `hypr/niri_shaders`: shaders ported from the niri animation collection.

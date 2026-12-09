# Hyprland config

Lua config, entry point `hyprland.lua`. Everything is `hl.*` calls, no `.conf`
files. Reload with `hyprctl reload`.

## Map

| File | Holds |
|---|---|
| `hyprland.lua` | plugin loads + the require order. Nothing else. |
| `config/environment.lua` | env vars (toolkits, cursor, XDG) |
| `config/monitor.lua` | outputs, mode, VRR |
| `config/input.lua` | keyboard layout, mouse, focus behaviour |
| `config/decoration.lua` | gaps, borders, colours, rounding, blur |
| `config/scrolling.lua` | scrolling layout geometry |
| `config/misc.lua` | cursor behaviour, render passthrough |
| `config/animations.lua` | animation presets, scrolling spring |
| `config/effects.lua` | window open/close shaders (niri ports) |
| `config/overview.lua` | ScrollOverview (niri-style overview) settings |
| `config/rules.lua` | window rules (games, PiP, tearing) and layer rules |
| `config/autostart.lua` | daemons started at login, stopped at logout |
| `config/binds.lua` | loads `config/binds/*.lua` |
| `config/binds/apps.lua` | launchers, clipboard, alt-tab |
| `config/binds/windows.lua` | close, float, fullscreen, group |
| `config/binds/workspaces.lua` | focus, workspaces, monitors, overview toggle |
| `config/binds/layout.lua` | layout toggle, preset column width |
| `config/binds/scrolling.lua` | scrolling-only: width, fit/centre, column ends, consume/expel, wheel, resize submap |
| `config/binds/dwindle.lua` | dwindle-only: splits, preselect, pseudo-tile |
| `config/binds/move.lua` | move/swap windows, both layouts |
| `config/binds/mouse.lua` | click-drag to move/resize |
| `config/binds/media.lua` | volume, brightness, playback |
| `config/binds/screenshots.lua` | grim + slurp |
| `config/binds/system.lua` | pickers, toggles, exit |
| `config/lib/layout.lua` | `layout_bind` helper (one key, both layouts) |
| `config/lib/columns.lua` | `move_to` helper (column to first/last) |

## Subsystems that are switched, not edited

Two groups work like presets: one file per option, and a `current.lua` that
names the active one. Change them with the picker, not by editing `current.lua`
by hand.

| Dir | What | Switch with | Shaders |
|---|---|---|---|
| `animations/` | HyDE animation presets (`scripts/animations.sh`) | `SUPER + SHIFT + A` | — |
| `niri_shaders/` | niri window open/close shaders on HyprWindowShade (`scripts/niri-effects.sh`) | `SUPER + SHIFT + X` | `shaders/niri/` |

`niri_shaders/README.md` covers the shader port in detail, including how to
regenerate it and how to rebuild the plugin after a Hyprland upgrade.

## Other

- `scripts/` — helpers the keybinds call (`animations.sh`, `niri-effects.sh`,
  `screenshot.sh`, `gaming-mode.sh`, `window-switcher.sh`,
  `keybinds-overlay.sh`, `niri-to-hyprland-shaders.py`).
- `startup-wallpaper` — single line, the wallpaper path, shared by autostart
  and `gaming-mode.sh` so they cannot disagree.
- Plugin `.so` files live in `~/.local/lib/hyprland/`, sources in
  `~/.local/src/`. Rebuild after every Hyprland upgrade.
- Old config snapshots live outside the config dir, in
  `~/.local/state/hypr-backups/`.

## Parity with the niri config

`~/.config/niri/niri/config.kdl` is the reference for both the layout settings
and the bind set.

`config/scrolling.lua` mirrors niri's `layout` block: `column_width 0.5`, the
same three preset widths (`0.33333 / 0.5 / 0.66667`), `gaps 4` inner and outer,
a lone window staying at column width (not stretched), focus fitting rather
than centering (`center-focused-column "never"`), and no wrap at the tape ends
(the tape moves with focus, as it does in niri).

Three niri binds have no Hyprland equivalent and are documented here instead of
being faked:

| niri bind | why not |
|---|---|
| `Mod+Shift+Minus/Equal`, `Mod+Ctrl+R` (window height) | scrolling layout has `colresize` only, no `rowresize` |
| `Mod+Shift+U/I` (move the whole workspace) | Hyprland workspaces are not an ordered list |
| `Mod+Escape` (keyboard shortcut inhibit) | no such dispatcher (`inhibit_scroll` only stops the tape moving) |

The rest is ported, including the column model that was previously listed as
missing:

| niri | Hyprland |
|---|---|
| `Mod+Comma` / `Mod+Period` | `SUPER + COMMA` / `SUPER + PERIOD` (`consume` / `expel`) |
| `Mod+BracketLeft/Right` | `SUPER + BRACKETLEFT/RIGHT` (`consume_or_expel prev/next`) |
| `Mod+Ctrl+Home/End` | `SUPER + CTRL + HOME/END` (`config/lib/columns.lua` counts columns and steps) |
| `Mod+Ctrl+F` | `SUPER + CTRL + F` (`colresize 1.0`, full available width) |
| `Mod+Home/End` | `SUPER + HOME/END` (focus first/last column) |
| `Mod+Shift+Ctrl+HJKL` | `SUPER + SHIFT + CTRL + HJKL` (move window to monitor) |
| `Mod+WheelScrollLeft/Right` | `SUPER + wheel left/right` (focus column) |
| `Mod+Ctrl+WheelScrollLeft/Right` | `SUPER + CTRL + wheel left/right` (move column) |
| `Mod+Shift+WheelScrollUp/Down` | `SUPER + SHIFT + wheel up/down` (focus column) |
| `Mod+Ctrl+Shift+WheelScrollUp/Down` | `SUPER + CTRL + SHIFT + wheel up/down` (move column) |
| `Mod+Shift+Slash` | `SUPER + SHIFT + SLASH` (`scripts/keybinds-overlay.sh`) |

Two things are only approximated: `Mod+F` (maximize-column) is Hyprland's
`fullscreen maximized`; and niri's `max-scroll-amount="0%"` (hover focuses
without scrolling) has no separate Hyprland knob — with hover focus on
(`follow_mouse = 1`), moving the pointer over a column can scroll the tape to
it. Set `follow_mouse = 0` in `config/input.lua` for click-to-focus instead.
Shadow, blur and border colours are left as the
Hyprland theme has them — see `config/decoration.lua` if you want to copy
niri's.

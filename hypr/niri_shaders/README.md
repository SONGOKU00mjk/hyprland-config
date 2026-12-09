# niri animation ports

The window effects from [jgarza9788/niri-animation-collection](https://github.com/jgarza9788/niri-animation-collection)
run here through the [HyprWindowShade](https://github.com/ManofJELLO/HyprWindowShade) plugin.

| Piece | Where |
|---|---|
| Converted shaders | `~/.config/hypr/shaders/niri/<effect>_{open,close,resize}.glsl` |
| Presets (one `.lua` per effect) | `~/.config/hypr/niri_shaders/` |
| Active preset | `~/.config/hypr/niri_shaders/current.lua` |
| Converter | `~/.config/hypr/scripts/niri-to-hyprland-shaders.py` |
| Switcher | `~/.config/hypr/scripts/niri-effects.sh` (`SUPER + SHIFT + X`) |
| Plugin | `~/.local/lib/hyprland/HyprWindowShade.so` |

## How the port works

niri hands a shader `open_color`/`close_color`/`resize_color(coords_geo, size_geo)` plus its own
uniforms. The converter keeps each effect body verbatim and prepends a shim that maps those onto
HyprWindowShade's:

| niri | here |
|---|---|
| `niri_clamped_progress` | `progress` (with niri's `curve` applied, since the plugin hands us linear) |
| `niri_tex` / `niri_tex_next` | `tex` |
| `niri_geo_to_tex` | y-flip matrix (niri `coords_geo` is y-down, Hyprland's texcoords are y-up) |
| `niri_random_seed` | `seed` |
| `size_geo` | `surface_size` |

Two ports are deliberate compromises, both noted in the generated files:

- `resize` shaders lost `niri_tex_next` (the post-resize frame); they sample the current texture.
- Five close shaders never touch alpha, so they get `// @overlay` and lean on Hyprland's own
  fadeOut to remove the snapshot.

## Regenerating

```sh
cd /tmp/opencode && git clone --depth 1 https://github.com/jgarza9788/niri-animation-collection nac
~/.config/hypr/scripts/niri-to-hyprland-shaders.py nac/animations
hyprctl dispatch 'hl.plugin.HyprWindowShade.reloadshaders()'
```

Every generated shader compiles clean under `glslangValidator -S frag`.

## Adding or editing an effect

- To keep an effect, copy its `niri_shaders/<name>.lua` shape and pick the shaders you want.
- Want it only on some apps? Replace `class = ".*"` with your classes. Keep the `_default`
  suffix so a per-app rule can still override the catch-all.
- Resize shaders exist for 9 effects but are commented out — they fire on every animated resize.

## After a Hyprland upgrade

Plugins are ABI-locked. Rebuild:

```sh
cd ~/.local/src/HyprWindowShade && make && cp HyprWindowShade.so ~/.local/lib/hyprland/
```

If the `.so` does not match, Hyprland dies during load (it is loaded at config-parse time in
`hyprland.lua`, same as `scrolloverview`), so comment the `shadePlugin` line out to get a session
back, then rebuild.

## Note on `windowsIn` / `windowsOut`

`config/animations.lua` turns those two leaves off: the shaders draw their own open/close
transform and Hyprland's box animation would double up on it. `fadeIn`/`fadeOut` stay on — the
close shader rides Hyprland's fadeout snapshot. Re-enable them if you go back to a non-shader
preset.

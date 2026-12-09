#!/usr/bin/env python3
"""Convert niri custom-shader animations (.kdl) into HyprWindowShade shaders (.glsl).

niri feeds an animation shader `open_color`/`close_color`/`resize_color(coords_geo, size_geo)`
and a handful of `niri_*` uniforms. HyprWindowShade wants a `void main()` HyprShade-style
fragment shader with `progress`, `tex` and `surface_size`.

So: keep the niri shader body byte-for-byte, prepend a compatibility shim that defines the
`niri_*` names in terms of the plugin's uniforms, and append a `main()` that calls the entry
point. Nothing in the effect itself is rewritten, which keeps the ports honest and makes the
converter safe to re-run when the upstream collection adds animations.

Usage:
  niri-to-hyprland-shaders.py SRC_DIR [OUT_DIR]
"""

import os
import re
import sys

OUT_DEFAULT = os.path.expanduser("~/.config/hypr/shaders/niri")

KINDS = ("open", "close", "resize")
BLOCK_KIND = {"window-open": "open", "window-close": "close", "window-resize": "resize"}


# ---------------------------------------------------------------- kdl parsing
def strip_comments(text):
    """Drop // and /* */ comments, but not inside raw strings."""
    out = []
    i, n = 0, len(text)
    while i < n:
        if text.startswith('r"', i) or re.match(r'r#+"', text[i:]):
            m = re.match(r'r(#+)"', text[i:])
            hashes = m.group(1) if m else ""
            end_tok = '"' + hashes
            start = i + (len(m.group(0)) if m else 2)
            end = text.find(end_tok, start)
            end = n if end < 0 else end + len(end_tok)
            out.append(text[i:end])
            i = end
        elif text.startswith("//", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
        elif text.startswith("/*", i):
            j = text.find("*/", i + 2)
            i = n if j < 0 else j + 2
        elif text[i] == '"':
            j = text.find('"', i + 1)
            j = n if j < 0 else j + 1
            out.append(text[i:j])
            i = j
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def scan_balanced(text, open_idx):
    """Return index just past the brace matching text[open_idx] == '{'."""
    depth = 0
    i = open_idx
    n = len(text)
    while i < n:
        if text.startswith('r"', i) or re.match(r'r#+"', text[i:]):
            m = re.match(r'r(#+)"', text[i:])
            hashes = m.group(1) if m else ""
            end_tok = '"' + hashes
            start = i + (len(m.group(0)) if m else 2)
            end = text.find(end_tok, start)
            if end < 0:
                return n
            i = end + len(end_tok)
            continue
        if text[i] == '"':
            end = text.find('"', i + 1)
            i = n if end < 0 else end + 1
            continue
        if text[i] == "{":
            depth += 1
        elif text[i] == "}":
            depth -= 1
            if depth == 0:
                return i + 1
        i += 1
    return n


def split_blocks(text):
    """Yield (kind, block_body) for every window-open/close/resize block."""
    for m in re.finditer(r'\b(window-(?:open|close|resize))\s*\{', text):
        start = m.end() - 1
        end = scan_balanced(text, start)
        yield BLOCK_KIND[m.group(1)], text[start:end]


def raw_string_after(block, key):
    m = re.search(key + r'\s+r?(#*)"', block)
    if not m:
        return None
    hashes = m.group(1)
    end_tok = '"' + hashes
    start = m.end()
    end = block.find(end_tok, start)
    return None if end < 0 else block[start:end]


# ------------------------------------------------------------------- easing
EASE = {
    "linear": "t",
    "ease-out-quad": "1.0 - (1.0 - t) * (1.0 - t)",
    "ease-out-cubic": "1.0 - pow(1.0 - t, 3.0)",
    "ease-out-quart": "1.0 - pow(1.0 - t, 4.0)",
    "ease-out-quint": "1.0 - pow(1.0 - t, 5.0)",
    "ease-out-sine": "sin(t * 1.5707963267948966)",
    "ease-out-expo": "t >= 1.0 ? 1.0 : 1.0 - pow(2.0, -10.0 * t)",
    "ease-in-quad": "t * t",
    "ease-in-cubic": "t * t * t",
    "ease-in-sine": "1.0 - cos(t * 1.5707963267948966)",
    "ease-in-expo": "t <= 0.0 ? 0.0 : pow(2.0, 10.0 * (t - 1.0))",
    "ease-in-out-quad": "t < 0.5 ? 2.0 * t * t : 1.0 - pow(-2.0 * t + 2.0, 2.0) / 2.0",
    "ease-in-out-cubic": "t < 0.5 ? 4.0 * t * t * t : 1.0 - pow(-2.0 * t + 2.0, 3.0) / 2.0",
    "ease-in-out-sine": "-0.5 * (cos(3.141592653589793 * t) - 1.0)",
}

BEZIER_FN = """
/* Cubic-bezier timing, matching niri's curve "cubic-bezier" x1 y1 x2 y2. */
float niri_bezier(float t, float x1, float y1, float x2, float y2) {
    float s = t;
    for (int i = 0; i < 8; ++i) {
        float u = 1.0 - s;
        float xs = 3.0 * u * u * s * x1 + 3.0 * u * s * s * x2 + s * s * s;
        float dx = 3.0 * u * u * x1 + 6.0 * u * s * (x2 - x1) + 3.0 * s * s * (1.0 - x2);
        if (abs(dx) < 1e-4) dx = dx < 0.0 ? -1e-4 : 1e-4;
        s = clamp(s - (xs - t) / dx, 0.0, 1.0);
    }
    float u = 1.0 - s;
    return 3.0 * u * u * s * y1 + 3.0 * u * s * s * y2 + s * s * s;
}
"""


def curve_expr(curve_name, args):
    if curve_name == "cubic-bezier" and len(args) >= 4:
        return "niri_bezier(t, %s, %s, %s, %s)" % tuple(
            str(float(a)) for a in args[:4]
        )
    if curve_name in EASE:
        return EASE[curve_name]
    return None


# -------------------------------------------------------------------- shim
HEADER = """#version 320 es
/* {effect} :: {kind} — ported from niri-animation-collection/{effect}.kdl
 * Generated by ~/.config/hypr/scripts/niri-to-hyprland-shaders.py — edit the
 * converter or the upstream .kdl, not this file.
 *
 * niri fed this shader its own progress curve and window textures; the shim
 * below maps those onto HyprWindowShade's uniforms and leaves the effect code
 * itself untouched.
 */
precision highp float;

// @duration {seconds:.3f}{overlay}

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;        // the window as drawn so far
uniform vec2 surface_size;    // window box in logical px
uniform float progress;       // 0 -> 1 across the animation
uniform float seed;           // stable per-window random value
"""

SHIM = """
// ---------------------------------------------------------------- niri shim
// niri's progress curve is applied here, since the plugin hands us linear 0->1.
float niri_curve(float t) {{
    return {curve};
}}

float niri_compat_progress() {{ return niri_curve(progress); }}

#define niri_clamped_progress niri_compat_progress()
#define niri_random_seed      seed
#define niri_tex              tex
// niri only hands a close/resize shader the "next" frame; the plugin draws one
// view at a time, so the current texture is the closest equivalent.
#define niri_tex_next         tex
// coords_geo is y-down (0 = top) and the window texture is y-up, exactly like
// niri. This matrix is that flip, so `niri_geo_to_tex * coords_geo` is the right
// texel for any point the effect computes.
#define niri_geo_to_tex        mat3(1.0, 0.0, 0.0,  0.0, -1.0, 0.0,  0.0, 1.0, 1.0)
#define niri_geo_to_tex_next   mat3(1.0, 0.0, 0.0,  0.0, -1.0, 0.0,  0.0, 1.0, 1.0)
#define texture2D             texture

// ------------------------------------------------------------- niri effect
"""

FOOTER = """
// ------------------------------------------------------------------- entry
void main() {{
    vec3 coords_geo = vec3(v_texcoord.x, 1.0 - v_texcoord.y, 1.0);
    vec3 size_geo = vec3(surface_size, 1.0);
    fragColor = {entry}(coords_geo, size_geo);
}}
"""


def convert(effect, kind, block, out_dir):
    body = raw_string_after(block, "custom-shader")
    if body is None:
        return None, "no custom-shader"

    entry = None
    for cand in (kind + "_color", "open_color", "close_color", "resize_color"):
        if re.search(r"vec4\s+" + cand + r"\s*\(", body):
            entry = cand
            break
    if entry is None:
        return None, "no entry point"

    duration_ms = re.search(r"duration-ms\s+(\d+)", block)
    seconds = (int(duration_ms.group(1)) / 1000.0) if duration_ms else 0.3

    curve_m = re.search(r'^\s*curve\s+"([^"]+)"([^\n]*)', block, re.M)
    curve_name = curve_m.group(1) if curve_m else "linear"
    args = curve_m.group(2).split() if curve_m else []
    expr = curve_expr(curve_name, args)

    extra = ""
    if curve_name == "cubic-bezier":
        extra = BEZIER_FN
    if expr is None:
        expr = "t"

    # A close shader must reach alpha 0 at progress 1, because the plugin pins the
    # snapshot opaque for the whole duration and the shader owns the fade.
    warn = ""
    overlay = ""
    if kind == "close" and not re.search(r"\.a\b|alpha|vec4\(\s*0\.0", body):
        # niri removed the window itself; this effect only distorts. Let Hyprland's
        # own fadeOut carry the removal, or the snapshot would stay fully opaque
        # for the whole duration and then vanish in one frame.
        warn = "close shader never touches alpha -> @overlay"
        overlay = "\n// @overlay"

    text = (
        HEADER.format(
            effect=effect,
            kind=kind,
            seconds=seconds,
            overlay=overlay,
        )
        + extra
        + SHIM.format(curve=expr)
        + body
        + FOOTER.format(entry=entry)
    )

    name = "%s_%s.glsl" % (effect, kind)
    with open(os.path.join(out_dir, name), "w") as f:
        f.write(text)
    return name, warn


def main():
    src = sys.argv[1] if len(sys.argv) > 1 else "."
    out_dir = sys.argv[2] if len(sys.argv) > 2 else OUT_DEFAULT
    os.makedirs(out_dir, exist_ok=True)

    written = []
    for fn in sorted(os.listdir(src)):
        if not fn.endswith(".kdl"):
            continue
        effect = fn[:-4]
        with open(os.path.join(src, fn), encoding="utf-8") as f:
            text = strip_comments(f.read())
        for kind, block in split_blocks(text):
            name, note = convert(effect, kind, block, out_dir)
            if name:
                written.append(name)
                print("%-28s %s" % (name, note))
            else:
                print("%-28s SKIPPED (%s)" % ("%s_%s" % (effect, kind), note))

    print("\n%d shaders -> %s" % (len(written), out_dir))


if __name__ == "__main__":
    main()

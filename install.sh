#!/usr/bin/env bash
# Installer for the Hyprland rice in this repository.
#
#   ./install.sh                 install configs + build/install plugins
#   ./install.sh --no-plugins    only copy the configs
#   ./install.sh --plugins-only  only rebuild the plugins
#   ./install.sh --dry-run       print what would happen, change nothing
#
# Running it through `curl ... | bash` works too: it clones the repo to a temp
# directory first. Existing configs are backed up before anything is replaced.
set -euo pipefail

REPO_URL="${HYPRLAND_CONFIG_REPO:-https://github.com/SONGOKU00mjk/hyprland-config.git}"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
PLUGIN_DIR="${HYPRPLUGIN_DIR:-$HOME/.local/lib/hyprland}"
SRC_DIR="${HYPRLAND_SRC_DIR:-$HOME/.local/src}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/hyprland-config"

CONFIGS=(hypr waybar mako alacritty foto)
PLUGINS=(hyprland-scroll-overview HyprWindowShade)

DO_CONFIGS=1
DO_PLUGINS=1
DRY_RUN=0

for arg in "$@"; do
	case "$arg" in
	--no-plugins) DO_PLUGINS=0 ;;
	--plugins-only) DO_CONFIGS=0 ;;
	--dry-run) DRY_RUN=1 ;;
	-h | --help)
		sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
		exit 0
		;;
	*)
		echo "unknown option: $arg (try --help)" >&2
		exit 2
		;;
	esac
done

say() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*" >&2; }
die() {
	printf '\033[1;31m[x]\033[0m %s\n' "$*" >&2
	exit 1
}
run() {
	if [[ $DRY_RUN -eq 1 ]]; then
		printf '    would run: %s\n' "$*"
	else
		"$@"
	fi
}

# ── Locate the repo (clone when running from a pipe) ─────────────────────
SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || true)"
if [[ -z "${SELF_DIR:-}" || ! -f "$SELF_DIR/hypr/hyprland.lua" ]]; then
	command -v git >/dev/null || die "git is required for the curl | bash install"
	say "Fetching $REPO_URL"
	tmp="$(mktemp -d)"
	trap 'rm -rf "$tmp"' EXIT
	git clone --depth 1 "$REPO_URL" "$tmp/repo"
	exec bash "$tmp/repo/install.sh" "$@"
fi

# ── Dependency report (informational) ────────────────────────────────────
if [[ $DO_CONFIGS -eq 1 ]]; then
	say "Checking dependencies"
	missing=()
	for cmd in Hyprland hyprctl waybar mako wally foto alacritty grim slurp \
		wl-copy cliphist jq notify-send nmcli; do
		command -v "$cmd" >/dev/null || missing+=("$cmd")
	done
	if ((${#missing[@]})); then
		warn "not found: ${missing[*]}"
		warn "The config still installs; those features stay inactive until the packages exist."
	else
		echo "    all found"
	fi
fi

# ── Configs ──────────────────────────────────────────────────────────────
if [[ $DO_CONFIGS -eq 1 ]]; then
	mkdir -p "$CONFIG"
	backup="$STATE_DIR/backup-$(date +%Y%m%d-%H%M%S)"

	for name in "${CONFIGS[@]}"; do
		if [[ -e "$CONFIG/$name" ]]; then
			[[ $DRY_RUN -eq 1 ]] || mkdir -p "$backup"
			run cp -a "$CONFIG/$name" "$backup/$name"
		fi
		run rm -rf "$CONFIG/$name"
		run cp -a "$SELF_DIR/$name" "$CONFIG/$name"
	done
	if [[ -d "$backup" ]]; then
		say "Old configs backed up to $backup"
	fi
	[[ $DRY_RUN -eq 1 ]] || say "Configs installed in $CONFIG"

	# The wallpaper path is machine-specific. Keep the current file if it
	# resolves; otherwise fall back to the same name / any image in Pictures.
	wpfile="$CONFIG/hypr/startup-wallpaper"
	if [[ -f "$wpfile" && $DRY_RUN -eq 0 ]]; then
		wp="$(head -n1 "$wpfile")"
		if [[ ! -f "$wp" ]]; then
			cand="$HOME/Pictures/wallpapers/$(basename "$wp")"
			if [[ -f "$cand" ]]; then
				wp="$cand"
			else
				wp="$(find "$HOME/Pictures/wallpapers" -maxdepth 1 -type f \
					\( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) \
					2>/dev/null | sort | head -n1)"
			fi
			if [[ -n "$wp" ]]; then
				printf '%s\n' "$wp" >"$wpfile"
			else
				warn "no wallpaper found; edit $wpfile after adding one"
			fi
		fi
	fi

	# Make sure the helper scripts stayed executable.
	chmod +x "$CONFIG"/hypr/scripts/*.sh "$CONFIG"/waybar/scripts/*.sh 2>/dev/null || true
fi

# ── Plugins ──────────────────────────────────────────────────────────────
build_plugin() {
	local name="$1" out="$2" src="$SRC_DIR/$1"

	if [[ ! -d "$src" ]]; then
		say "Copying $name source to $src"
		run mkdir -p "$SRC_DIR"
		run cp -a "$SELF_DIR/vendor/$name" "$src"
	fi
	if ! pkg-config --exists hyprland 2>/dev/null; then
		warn "hyprland headers not found (pkg-config --exists hyprland failed)"
		warn "Install hyprland-devel / hyprland-git headers, then re-run: $0 --plugins-only"
		return 1
	fi
	say "Building $name"
	run make -C "$src" -j"$(nproc)" all
	run mkdir -p "$PLUGIN_DIR"
	run install -Dm755 "$src/$out" "$PLUGIN_DIR/$out"
}

if [[ $DO_PLUGINS -eq 1 ]]; then
	if [[ $DRY_RUN -eq 0 ]] && ! command -v g++ >/dev/null; then
		warn "g++ not found; skipping plugins (configs still work, without overview/shaders)"
	elif [[ $DO_CONFIGS -eq 1 && $DRY_RUN -eq 0 ]]; then
		# Warn when the header commit differs from the running compositor: the
		# plugin ABI is pinned to a commit, not a release number.
		if [[ -f /usr/include/hyprland/src/version.h ]] && command -v hyprctl >/dev/null; then
			hdr="$(grep -oP '(?<=GIT_COMMIT_HASH    ")[0-9a-f]+' /usr/include/hyprland/src/version.h || true)"
			run_commit="$(hyprctl version -j 2>/dev/null | grep -oP '(?<="commit": ")[0-9a-f]+' || true)"
			if [[ -n "$hdr" && -n "$run_commit" && "$hdr" != "$run_commit" ]]; then
				warn "hyprland headers ($hdr) do not match the running Hyprland ($run_commit)"
				warn "Plugins built now will be rejected until the headers are updated."
			fi
		fi
	fi

	if [[ $DRY_RUN -eq 1 || -x "$(command -v g++ 2>/dev/null)" ]]; then
		build_plugin hyprland-scroll-overview scrolloverview.so || true
		build_plugin HyprWindowShade HyprWindowShade.so || true
	fi
	[[ $DRY_RUN -eq 1 ]] || say "Plugins installed in $PLUGIN_DIR"
	[[ -f "$PLUGIN_DIR/scrolloverview.so" ]] || warn "scrolloverview.so missing — the overview will not be available"
	[[ -f "$PLUGIN_DIR/HyprWindowShade.so" ]] || warn "HyprWindowShade.so missing — open/close shaders will not play"
fi

# ── Reload ───────────────────────────────────────────────────────────────
if [[ $DRY_RUN -eq 0 ]] && command -v hyprctl >/dev/null && hyprctl version >/dev/null 2>&1; then
	say "Reloading Hyprland"
	hyprctl reload >/dev/null || warn "reload failed; run 'hyprctl reload' by hand for the error"
fi

say "Done."
echo "    Logs:    \$XDG_RUNTIME_DIR/hypr/\$HYPRLAND_INSTANCE_SIGNATURE/hyprland.log"
echo "    Backups: $STATE_DIR"
echo "    Plugins must be rebuilt after every Hyprland upgrade: $0 --plugins-only"

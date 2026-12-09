#!/usr/bin/env bash
# Alt+Tab window picker. Lists all mapped windows and focuses the choice.
set -euo pipefail

SEL=$(hyprctl clients -j | jq -r '
    .[] | select(.mapped and (.hidden | not)) |
    [.class, .title, .address] | @tsv
' | foto --dmenu --with-nth 2 --accept-nth 3) || exit 0

[[ -z "$SEL" ]] && exit 0

hyprctl dispatch "hl.dsp.focus({ window = \"address:$SEL\" })"

#!/usr/bin/env bash
STAMP_FILE="/tmp/hypr_super_tap"
NOW=$(date +%s%3N)

if [ -f "$STAMP_FILE" ]; then
    LAST=$(cat "$STAMP_FILE")
    DIFF=$((NOW - LAST))
    if [ "$DIFF" -lt 350 ]; then
        rm -f "$STAMP_FILE"
        if pgrep -x rofi >/dev/null; then
            pkill -x rofi
        else
            rofi -show drun -theme ~/.config/rofi/win11.rasi &
        fi
        exit 0
    fi
fi

echo "$NOW" > "$STAMP_FILE"

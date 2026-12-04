#!/usr/bin/env bash
# Battery percentage + a Material Design glyph for the charge level / charging state.

source "$CONFIG_DIR/colors.sh"

PERCENTAGE="$(pmset -g batt | grep -Eo '[0-9]+%' | cut -d% -f1)"
CHARGING="$(pmset -g batt | grep 'AC Power')"

if [ -z "$PERCENTAGE" ]; then
  exit 0
fi

case "$PERCENTAGE" in
  100|9[0-9]) ICON="󰁹" COLOR=$GREEN ;;  # full
  [6-8][0-9]) ICON="󰂀" COLOR=$GREEN ;;
  [3-5][0-9]) ICON="󰁾" COLOR=$YELLOW ;;
  [1-2][0-9]) ICON="󰁻" COLOR=$YELLOW ;;
  *)          ICON="󰁺" COLOR=$RED ;;
esac

if [ -n "$CHARGING" ]; then
  ICON="󰂄"
  COLOR=$GREEN
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR" label="${PERCENTAGE}%"

#!/usr/bin/env bash
# $INFO is the new volume (0-100) from the volume_change event.

if [ "$SENDER" = "volume_change" ]; then
  VOLUME="$INFO"

  case "$VOLUME" in
    [6-9][0-9]|100) ICON="󰕾" ;;  # high
    [3-5][0-9])     ICON="󰖀" ;;  # medium
    [1-9]|[1-2][0-9]) ICON="󰕿" ;;  # low
    *)              ICON="󰝟" ;;  # muted
  esac

  sketchybar --set "$NAME" icon="$ICON" label="${VOLUME}%"
fi

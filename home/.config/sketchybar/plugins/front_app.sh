#!/usr/bin/env bash
# Name of the frontmost app. Fired by the front_app_switched event,
# which SketchyBar gets from the accessibility API - no window manager needed.

if [ "$SENDER" = "front_app_switched" ]; then
  sketchybar --set "$NAME" label="$INFO"
fi

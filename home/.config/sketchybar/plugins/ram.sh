#!/usr/bin/env bash
# Used RAM as a percentage: 100 - (system-wide free %).

FREE="$(memory_pressure | grep -Eo '[0-9]+%' | head -1 | tr -d '%')"

if [ -z "$FREE" ]; then
  exit 0
fi

USED=$((100 - FREE))
sketchybar --set "$NAME" label="${USED}%"

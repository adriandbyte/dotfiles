#!/usr/bin/env bash
# Rough total CPU usage: sum of per-process %cpu divided by thread count.

CORE_COUNT="$(sysctl -n machdep.cpu.thread_count)"
CPU_SUM="$(ps -A -o %cpu | tail -n +2 | paste -sd+ - | bc)"
CPU_PERCENT="$(echo "$CPU_SUM $CORE_COUNT" | awk '{printf "%.0f", $1 / $2}')"

sketchybar --set "$NAME" label="${CPU_PERCENT}%"

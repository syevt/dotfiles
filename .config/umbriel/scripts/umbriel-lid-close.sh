#!/usr/bin/env bash

for status in /sys/class/drm/card*-DP-2/status; do
    [[ -r "$status" ]] || continue

    if [[ "$(<"$status")" == "connected" ]]; then
        exec umbriel msg output-disable eDP-1
    fi
done

exec noctalia msg session lock

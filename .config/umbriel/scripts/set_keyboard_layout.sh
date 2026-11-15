#!/usr/bin/env bash

case "$1" in
    dvorak)
        target="English (Dvorak)"
        ;;
    ukrainian)
        target="Ukrainian"
        ;;
    toggle)
        umbriel msg keyboard-layout-next
        exit 0
        ;;
    *)
        echo "Usage: $0 {dvorak|ukrainian|toggle}" >&2
        exit 1
        ;;
esac

current=$(umbriel keyboard-layouts | sed -n 's/^\* //p')

if [[ "$current" != "$target" ]]; then
    umbriel msg keyboard-layout-next
fi

#!/bin/bash
set -e

# Bei RPM-Upgrade (Argument 1 = Anzahl verbleibender Pakete >= 1) nicht entfernen
if [ "${1:-}" = "1" ]; then
    exit 0
fi

XKB_RULES="${XKB_RULES_DIR:-/usr/share/X11/xkb/rules}"
XKB_CACHE="${XKB_CACHE_DIR:-/var/lib/xkb}"

unregister_evdev_xml() {
    local XML="$XKB_RULES/evdev.xml"
    [ -f "$XML" ] || return 0
    grep -q "IASTast-BEGIN" "$XML" || return 0

    local TMP
    TMP="$(mktemp)"
    awk '
    /<!-- IASTast-BEGIN -->/ { skip = 1; next }
    /<!-- IASTast-END -->/   { skip = 0; next }
    !skip { print }
    ' "$XML" > "$TMP" && cat "$TMP" > "$XML"
    rm -f "$TMP"
}

unregister_evdev_lst() {
    local LST="$XKB_RULES/evdev.lst"
    [ -f "$LST" ] || return 0
    grep -qE "^  iast_(de|ch)(_mac)? " "$LST" || return 0

    local TMP
    TMP="$(mktemp)"
    awk '!/^  iast_(de|ch)(_mac)? / { print }' "$LST" > "$TMP" && cat "$TMP" > "$LST"
    rm -f "$TMP"
}

unregister_evdev_xml
unregister_evdev_lst
rm -f "$XKB_CACHE"/*.xkm 2>/dev/null || true

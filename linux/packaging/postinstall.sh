#!/bin/bash
set -e

XKB_RULES="${XKB_RULES_DIR:-/usr/share/X11/xkb/rules}"
XKB_CACHE="${XKB_CACHE_DIR:-/var/lib/xkb}"

register_evdev_xml() {
    local XML="$XKB_RULES/evdev.xml"
    [ -f "$XML" ] || return 0
    grep -q "IASTast-BEGIN" "$XML" && return 0

    if command -v python3 >/dev/null 2>&1; then
        python3 - "$XML" <<'PYEOF'
import sys

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as f:
    content = f.read()

if "iast_de" in content or "IASTast-BEGIN" in content:
    sys.exit(0)

block = """  <!-- IASTast-BEGIN -->
  <layout>
    <configItem>
      <name>iast_de</name>
      <shortDescription>IAST</shortDescription>
      <description>German (IAST)</description>
      <languageList><iso639Id>deu</iso639Id></languageList>
    </configItem>
    <variantList/>
  </layout>
  <layout>
    <configItem>
      <name>iast_ch</name>
      <shortDescription>IAST</shortDescription>
      <description>Swiss German (IAST)</description>
      <languageList><iso639Id>deu</iso639Id></languageList>
    </configItem>
    <variantList/>
  </layout>
  <layout>
    <configItem>
      <name>iast_de_mac</name>
      <shortDescription>IAST</shortDescription>
      <description>German (IAST, Mac keyboard)</description>
      <languageList><iso639Id>deu</iso639Id></languageList>
    </configItem>
    <variantList/>
  </layout>
  <layout>
    <configItem>
      <name>iast_ch_mac</name>
      <shortDescription>IAST</shortDescription>
      <description>Swiss German (IAST, Mac keyboard)</description>
      <languageList><iso639Id>deu</iso639Id></languageList>
    </configItem>
    <variantList/>
  </layout>
  <!-- IASTast-END -->
"""

if "</layoutList>" in content:
    content = content.replace("</layoutList>", block + "</layoutList>", 1)
    with open(path, "w", encoding="utf-8") as f:
        f.write(content)
PYEOF
    fi
}

register_evdev_lst() {
    local LST="$XKB_RULES/evdev.lst"
    [ -f "$LST" ] || return 0
    grep -qE "^  iast_(de|ch)(_mac)? " "$LST" && return 0

    local TMP
    TMP="$(mktemp)"
    awk '
    BEGIN { inserted = 0; in_layout = 0 }
    /^! layout/ { in_layout = 1; print; next }
    in_layout && /^  de / && !inserted {
        print
        print "  iast_de         German (IAST)"
        print "  iast_ch         Swiss German (IAST)"
        print "  iast_de_mac     German (IAST, Mac keyboard)"
        print "  iast_ch_mac     Swiss German (IAST, Mac keyboard)"
        inserted = 1
        next
    }
    in_layout && /^$/ && !inserted {
        print "  iast_de         German (IAST)"
        print "  iast_ch         Swiss German (IAST)"
        print "  iast_de_mac     German (IAST, Mac keyboard)"
        print "  iast_ch_mac     Swiss German (IAST, Mac keyboard)"
        inserted = 1
    }
    { print }
    ' "$LST" > "$TMP" && cat "$TMP" > "$LST"
    rm -f "$TMP"
}

register_evdev_xml
register_evdev_lst
rm -f "$XKB_CACHE"/*.xkm 2>/dev/null || true

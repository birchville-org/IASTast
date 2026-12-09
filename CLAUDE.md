# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Projektübersicht

IAST-konforme Tastaturlayouts (International Alphabet of Sanskrit Transliteration) für macOS, Windows und Linux. IAST-Zeichen sind via Option/AltGr-Taste erreichbar und ergänzen bestehende DE- und CH-Layouts ohne deren wichtige Sonderbelegungen (@ , €) zu zerstören.

**Unterstützte Layouts:**
- `IAST CH` — Swiss German Basis (`de(ch)`)
- `IAST DE` — Deutsches Basis (`de(basic)`) — Unterschied: ḷ liegt auf ⌥f statt ⌥l, weil ⌥l = @ auf DE

## Projektstruktur

```
.github/
  workflows/
    release.yml           ← CI/CD-Build & Release (Linux .deb/.rpm, Windows .exe)

mac/
  IAST_CH.dmg             ← Auslieferung (IAST_CH.keylayout + Anleitung.txt + README.md)
  IAST_DE.dmg             ← Auslieferung (IAST_DE.keylayout + Anleitung.txt + README.md)
  IAST_CH.keylayout       ← Quelle, Swiss German IAST
  IAST_DE.keylayout       ← Quelle, German IAST

linux/
  IAST_Linux.zip          ← Auslieferung (install.sh + symbols/ + README.md)
  install.sh              ← Installer-Skript (benötigt sudo)
  packaging/
    nfpm.yaml             ← nfpm-Paketdefinition (.deb / .rpm)
    postinstall.sh        ← Paket-Postinstall (evdev.xml / evdev.lst)
    preremove.sh          ← Paket-Preremove (saubere Deinstallation)
  symbols/
    iast_ch               ← XKB-Symboldatei, Basis: ch(de)
    iast_de               ← XKB-Symboldatei, Basis: de(basic)
    iast_ch_mac           ← Wie iast_ch + level3(ralt_switch) für Apple-Keyboards
    iast_de_mac           ← Wie iast_de + level3(ralt_switch) für Apple-Keyboards

win/
  IAST_Windows.zip        ← Auslieferung (.klc + AHK + win/README.txt + README.md)
  IAST_CH.klc             ← MSKLC-Quelldatei, Swiss German IAST
  IAST_DE.klc             ← MSKLC-Quelldatei, German IAST
  IAST_AHK.ahk            ← AutoHotkey v2 Skript (sofort nutzbar, ohne Compilation)
  README.txt
  installer/
    IAST_Setup.iss        ← Inno-Setup-Skript für IAST_Windows_Setup.exe (via kbdutool.exe)
```

## macOS – Build & Verteilung

DMGs neu verpacken (nach Änderungen an `.keylayout`, `Anleitung.txt` oder `README.md`):

```bash
hdiutil create -volname "IAST CH" -srcfolder /tmp/iast_ch_dmg -ov -format UDZO mac/IAST_CH.dmg
hdiutil create -volname "IAST DE" -srcfolder /tmp/iast_de_dmg -ov -format UDZO mac/IAST_DE.dmg
```

- Jedes DMG enthält `IAST_CH.keylayout` (bzw. `IAST_DE.keylayout`), `Anleitung.txt` und `README.md`.
- `.keylayout` ist reines XML (kein Executable) — Gatekeeper blockiert es nicht.
- Funktioniert über jeden Übertragungsweg (Browser, E-Mail, AirDrop etc.).

## macOS – Kritische keylayout-Eigenschaft

Die `<layouts>`-Sektion **muss** Hardware-Typen 0–17 (und JIS) abdecken, sonst erscheint das Layout nicht in den Systemeinstellungen:

```xml
<layouts>
    <layout first="0" last="17" modifiers="..." mapSet="..." />
    <layout first="18" last="18" modifiers="..." mapSet="..." />
    <layout first="21" last="23" modifiers="..." mapSet="..." />
    <layout first="30" last="30" modifiers="..." mapSet="..." />
</layouts>
```

`first="0" last="0"` (was kluchrtoxml standardmässig erzeugt) deckt nur ANSI-Keyboards ab — ISO/deutsche Keyboards (Typ 1–4) werden nicht erkannt.

## Linux – Installation

```bash
sudo bash linux/install.sh

# Permanent (X11 und Wayland):
sudo localectl set-x11-keymap iast_ch      # Swiss German, PC
sudo localectl set-x11-keymap iast_ch_mac  # Swiss German, Apple-Tastatur

# Temporär (nur X11):
setxkbmap iast_ch

# Fedora: Cache-Reload nach Installation
sudo dnf reinstall -y xkeyboard-config
```

`setxkbmap` funktioniert **nur unter X11**, nicht unter Wayland. `localectl` ist die universelle Lösung für beide.

## Windows – Installation

**Option A (sofort):** `IAST_AHK.ahk` per AutoHotkey v2 starten.  
**Option B (permanent):** `IAST_DE.klc` oder `IAST_CH.klc` mit MSKLC kompilieren und Setup ausführen.

## IAST-Belegung (Option/AltGr + Taste)

| Taste | Klein | Gross | Taste | Klein | Gross |
|-------|-------|-------|-------|-------|-------|
| a | ā | Ā | s | ṣ | Ṣ |
| i | ī | Ī | d | ḍ | Ḍ |
| u | ū | Ū | n | ṇ | Ṇ |
| r | ṛ | Ṛ | h | ḥ | Ḥ |
| l/f¹ | ḷ | Ḷ | m | ṃ | Ṃ |
| t | ṭ | Ṭ | g/q² | ṅ | Ṅ |
| x | ś | Ś | j | ñ | Ñ |
| b | ◌̃ | ~ | k | ◌͟ | ◌͟ |
| z | ġ | Ġ | | | |

¹ CH: ⌥l → ḷ — DE: ⌥f → ḷ (⌥l = @; ⌥v = √ wiederhergestellt)  
² CH: ⌥q → ṅ — DE (Linux/Win): ⌥g → ṅ

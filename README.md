# IASTast

IAST-konforme Tastaturlayouts (International Alphabet of Sanskrit Transliteration) für macOS, Windows und Linux. IAST-Zeichen sind via **Option/AltGr-Taste** erreichbar und ergänzen bestehende Deutsche und Schweizer Layouts ohne deren wichtige Sonderbelegungen (@ , €) zu beeinträchtigen.

## Teststatus

| Plattform | Getestet auf |
|-----------|-------------|
| macOS | macOS 15 Sequoia |
| Linux | Debian 13, Fedora 44 (X11 und Wayland) |
| Windows | AutoHotkey-Variante (`.klc` ungetestet) |

## IAST-Belegung

Die geopferten Zeichen unterscheiden sich leicht zwischen CH- und DE-Layout.

| Taste | ⌥ / AltGr | ⇧⌥ | Ersetzt (CH) | Ersetzt (DE) |
|-------|-----------|-----|-------------|-------------|
| a | ā | Ā | å | å |
| i | ī | Ī | ¡ | ⁄ (U+2044) |
| u | ū | Ū | ° | ¨ (dead) |
| r | ṛ | Ṛ | ® | ® |
| l / f¹ | ḷ | Ḷ | ¬ | ƒ |
| t | ṭ | Ṭ | † | † |
| d | ḍ | Ḍ | ∂ | ∂ |
| n | ṇ | Ṇ | ~ (dead) | ~ (dead) |
| s | ṣ | Ṣ | ß | ‚ |
| x | ś | Ś | ≈ | ≈ |
| m | ṃ | Ṃ | µ | µ |
| h | ḥ | Ḥ | ª | ª |
| q / g² | ṅ | Ṅ | œ | © |
| j | ñ | Ñ | º | º |
| b³ | ◌̃ (U+0303) | ~ | ∫ | ∫ |
| k⁴ | ◌͟ (U+035F) | ◌͟ | ∆ | ∆ |
| z | ġ | Ġ | Ω | Ω |

¹ CH: ⌥l → ḷ — DE: ⌥f → ḷ (⌥l = @ auf DE, bleibt erhalten; ⌥v = √ wiederhergestellt)  
² CH: ⌥q → ṅ — DE: ⌥g → ṅ  
³ **Hindi-Nasalierung:** Zuerst Vokal tippen, dann `⌥b` / `AltGr+b` (Combining Tilde `U+0303`): z. B. `⌥a` + `⌥b` → `ā̃`, `⌥i` + `⌥b` → `ī̃`, `⌥u` + `⌥b` → `ū̃` (ebenso für Großbuchstaben und kurze Vokale). `⇧⌥b` / `Shift+AltGr+b` liefert ASCII `~`.  
⁴ **Hindi `k͟h`:** `k` + `⌥k` + `h` → `k͟h` (bzw. `K` + `⇧⌥k` + `h` → `K͟h`, ISO 15919 Combining Double Macron Below `U+035F`).  
Erhalten auf allen Layouts: **@ , € , [ ] { } | \** und alle Umlaute

## Layouts

| Layout | Basis | Plattform |
|--------|-------|-----------|
| IAST CH | Swiss German | macOS, Linux, Windows |
| IAST DE | German | macOS, Linux, Windows |

## Installation

### macOS

Aus [Releases](https://github.com/birchville-org/IASTast/releases) das passende DMG herunterladen (`IAST_CH.dmg` oder `IAST_DE.dmg` — enthält `.keylayout`, `Anleitung.txt` und `README.md`):

1. `IAST_CH.dmg` oder `IAST_DE.dmg` herunterladen und öffnen
2. `IAST_CH.keylayout` (oder `IAST_DE.keylayout`) nach `~/Library/Keyboard Layouts/` kopieren  
   *(Finder: ⌘⇧G → `~/Library/Keyboard Layouts`)*
3. Ab- und wieder anmelden
4. Systemeinstellungen → Tastatur → Eingabequellen → **+** → „IAST" suchen

### Linux

**Option A – Paket-Installer (`.deb` / `.rpm` aus [Releases](https://github.com/birchville-org/IASTast/releases)):**
```bash
# Debian / Ubuntu:
sudo apt install ./iastast_*_all.deb

# Fedora / openSUSE / RHEL:
sudo dnf install ./iastast-*-1.noarch.rpm
```

**Option B – manuelles Installationsskript:**
```bash
sudo bash linux/install.sh
```

**Aktivierung – permanent (X11 und Wayland):**
```bash
sudo localectl set-x11-keymap iast_ch      # Swiss German, PC-Tastatur
sudo localectl set-x11-keymap iast_ch_mac  # Swiss German, Apple-Tastatur (rechte ⌥ = AltGr)
sudo localectl set-x11-keymap iast_de      # German, PC-Tastatur
sudo localectl set-x11-keymap iast_de_mac  # German, Apple-Tastatur
```

**Aktivierung – temporär (nur X11):**
```bash
setxkbmap iast_ch
```

Oder: GNOME Einstellungen → Tastatur → Eingabequellen → **+** → „IAST"

> `localectl` funktioniert auf X11 und Wayland. `setxkbmap` funktioniert nur unter X11.  
> Mac-Tastaturen (`_mac`-Varianten): nur die **rechte ⌥-Taste** löst IAST-Zeichen aus. Die linke ⌥-Taste bleibt normales Alt (für App-Shortcuts).

### Windows

**Option A – nativer Treiber-Installer (aus [Releases](https://github.com/birchville-org/IASTast/releases)):**  
`IAST_Windows_Setup.exe` ausführen (installiert die kompilierten Treiber für `IAST CH` und/oder `IAST DE`).  
> **Hinweis:** Der Installer ist unsigniert — bei Windows SmartScreen „Weitere Informationen → Trotzdem ausführen“ wählen. Danach in den Windows-Einstellungen unter *Zeit & Sprache → Sprache & Region → Sprachoptionen → Tastatur hinzufügen* „Swiss German IAST“ bzw. „German IAST“ auswählen.

**Option B – AutoHotkey (ohne Admin-Rechte, ohne Compilation):**  
[AutoHotkey v2](https://www.autohotkey.com) installieren, dann `win/IAST_AHK.ahk` starten.

**Option C – manuelle MSKLC-Compilation:**  
`win/IAST_DE.klc` oder `win/IAST_CH.klc` mit [Microsoft Keyboard Layout Creator](https://www.microsoft.com/en-us/download/details.aspx?id=102134) kompilieren und Setup ausführen.

## Projektstruktur

```
.github/
  workflows/
    release.yml           CI/CD-Build für Linux (.deb/.rpm) & Windows (.exe)

mac/
  IAST_CH.keylayout       Swiss German IAST
  IAST_DE.keylayout       German IAST

linux/
  install.sh              Installer-Skript (benötigt sudo)
  packaging/
    nfpm.yaml             Paketdefinition (.deb / .rpm)
    postinstall.sh        XKB-Registrierung (evdev.xml / evdev.lst)
    preremove.sh          Saubere Deinstallation
  symbols/
    iast_ch               XKB-Symboldatei, Basis: ch(de)
    iast_de               XKB-Symboldatei, Basis: de(basic)
    iast_ch_mac           Wie iast_ch + rechte ⌥-Taste = AltGr (linke ⌥ = Alt, unverändert)
    iast_de_mac           Wie iast_de + rechte ⌥-Taste = AltGr (linke ⌥ = Alt, unverändert)

win/
  IAST_CH.klc             MSKLC-Quelldatei Swiss German
  IAST_DE.klc             MSKLC-Quelldatei German
  IAST_AHK.ahk            AutoHotkey v2 Skript
  README.txt              Installationsanleitung Windows
  installer/
    IAST_Setup.iss        Inno-Setup-Skript für IAST_Windows_Setup.exe
```

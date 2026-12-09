# Changelog

## v1.3.0 (2026-12-09)

### Neue Funktionen (Native Installer & CI/CD)
- **Linux `.deb`- & `.rpm`-Pakete (`nfpm`):** Neue Paketdefinition ([nfpm.yaml](linux/packaging/nfpm.yaml)) samt idempotentem [postinstall.sh](linux/packaging/postinstall.sh), sauberer Deinstallation ([preremove.sh](linux/packaging/preremove.sh)) und Debian-Trigger auf `/usr/share/X11/xkb/rules`.
- **`linux/install.sh` bereinigt:** Mapping-Tabelle um `b`, `k`, `z` erweitert, alle 4 Layouts (`iast_de`, `iast_ch`, `iast_de_mac`, `iast_ch_mac`) in `evdev.lst` registriert und destruktives `dnf reinstall -y xkeyboard-config` durch Cache-Bereinigung ersetzt.
- **Windows-Setup (`IAST_Windows_Setup.exe`):** Neues Inno-Setup-Skript ([IAST_Setup.iss](win/installer/IAST_Setup.iss)) zur Installation der aus `IAST_CH.klc` und `IAST_DE.klc` kompilierten 64-/32-Bit-Tastatur-DLLs.
- **GitHub-Actions-Pipeline:** [release.yml](.github/workflows/release.yml) baut bei Tags (`v*`) oder manuellem Dispatch die Linux-Pakete (inkl. `dpkg`-Integrationstest) sowie den Windows-Installer automatisiert.
- **Dokumentation:** [README.md](README.md), [CLAUDE.md](CLAUDE.md) und [win/README.txt](win/README.txt) aktualisiert.

---

## v1.2.1 (2026-12-06)

### Bereinigung & Auslieferung
- **macOS `.app`-Installer entfernt:** Obsolete Quellen (`mac/src/`, `mac/build_apps.sh`) und `.app`/`.zip`-Installer-Artefakte entfernt.
- **Dokumentation bereinigt:** [README.md](README.md) und [CLAUDE.md](CLAUDE.md) auf die tatsächlichen Release-Artefakte (`IAST_CH.dmg`, `IAST_DE.dmg`, `IAST_Linux.zip`, `IAST_Windows.zip`) sowie die Release-URL `https://github.com/birchville-org/IASTast/releases` aktualisiert.
- **`README.md` in Auslieferungsbündeln:** Aktuelles `README.md` in `IAST_CH.dmg`, `IAST_DE.dmg`, `IAST_Linux.zip` und `IAST_Windows.zip` eingebettet.

---

## v1.2.0 (2026-12-06)

### Neue Funktionen (Hindi-IAST-Erweiterung)
- **Combining Tilde (`⌥b` / `AltGr+b` → `◌̃`, `U+0303`):** Ermöglicht nasalierte lange und kurze Vokale wie `ā̃` (`⌥a` + `⌥b`), `ī̃`, `ū̃`, `ã`, `ẽ`, `ĩ`, `õ`, `ũ` über macOS, Linux (XKB) und Windows (`.klc` + AutoHotkey) für CH & DE.
- **ASCII-Tilde (`⇧⌥b` / `Shift+AltGr+b` → `~`, `U+007E`):** Direkte Eingabe der ASCII-Tilde einheitlich auf CH & DE.
- **Combining Double Macron Below (`⌥k` / `AltGr+k` → `◌͟`, `U+035F`):** Durchgehend unterstrichenes `k͟h` / `K͟h` (ISO 15919, Devanagari ख़) über `k` + `⌥k` + `h`.
- **`ġ` / `Ġ` (`⌥z` / `⇧⌥z` bzw. `AltGr+z` / `Shift+AltGr+z`, `U+0121` / `U+0120`):** Unterstützung für Devanagari ग़ über alle Plattformen (CH & DE).

### Plattform & Dokumentation
- **macOS-Installer-UI:** [config_ch.swift](mac/src/config_ch.swift), [config_de.swift](mac/src/config_de.swift) und [InstallerBase.swift](mac/src/InstallerBase.swift) aktualisiert (`IAST_CH_Installer.app` und `IAST_DE_Installer.app` neu kompiliert).
- **Dokumentation:** [README.md](README.md), [CLAUDE.md](CLAUDE.md) und [win/README.txt](win/README.txt) um die neuen Belegungen und Eingabehinweise ergänzt.

### Sicherheit & Repository
- **MIT-Lizenz:** [LICENSE](LICENSE) hinzugefügt.
- **Secret- & Credential-Schutz:** `.gitignore` um die Birchville-Security-Ausschlussregeln erweitert.

---

## V1.1.7 (2026-06-03)
- **macOS & Doku:** `README.md` präzisiert (`⁄` U+2044 vs. `/` in DE-Tabelle sowie Beschreibung von macOS Option A `.app`-Installer); `*.app` in `.gitignore` ergänzt.

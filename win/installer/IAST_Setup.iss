[Setup]
AppId={{8D6B4F7A-9C3E-4E6D-B2F5-4D1E9A7C3B21}
AppName=IASTast
AppVersion={#MyAppVersion}
AppPublisher=Birchville
AppPublisherURL=https://github.com/birchville-org/IASTast
AppSupportURL=https://github.com/birchville-org/IASTast/issues
DefaultDirName={autopf}\IASTast
DefaultGroupName=IASTast
DisableProgramGroupPage=yes
LicenseFile=..\..\LICENSE
OutputDir=.
OutputBaseFilename=IAST_Windows_Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin

[Languages]
Name: "german"; MessagesFile: "compiler:Languages\German.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Components]
Name: "ch"; Description: "IAST CH (Swiss German)"; Types: full custom
Name: "de"; Description: "IAST DE (German)"; Types: full custom

[Files]
; 64-Bit-Treiber (System32)
Source: "build\amd64\IAST_CH.dll"; DestDir: "{sys}"; Flags: ignoreversion restartreplace uninsrestartdelete; Check: Is64BitInstallMode; Components: ch
Source: "build\amd64\IAST_DE.dll"; DestDir: "{sys}"; Flags: ignoreversion restartreplace uninsrestartdelete; Check: Is64BitInstallMode; Components: de

; 32-Bit-Treiber (SysWOW64 auf 64-Bit-Windows bzw. System32 auf 32-Bit-Windows)
Source: "build\i386\IAST_CH.dll"; DestDir: "{syswow64}"; Flags: ignoreversion restartreplace uninsrestartdelete; Check: Is64BitInstallMode; Components: ch
Source: "build\i386\IAST_DE.dll"; DestDir: "{syswow64}"; Flags: ignoreversion restartreplace uninsrestartdelete; Check: Is64BitInstallMode; Components: de
Source: "build\i386\IAST_CH.dll"; DestDir: "{sys}"; Flags: ignoreversion restartreplace uninsrestartdelete; Check: not Is64BitInstallMode; Components: ch
Source: "build\i386\IAST_DE.dll"; DestDir: "{sys}"; Flags: ignoreversion restartreplace uninsrestartdelete; Check: not Is64BitInstallMode; Components: de

; Dokumentation
Source: "..\..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.txt"; DestDir: "{app}"; DestName: "README_Windows.txt"; Flags: ignoreversion

[Registry]
; Swiss German IAST (KLID a0000807)
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Keyboard Layouts\a0000807"; ValueType: string; ValueName: "Layout File"; ValueData: "IAST_CH.dll"; Flags: uninsdeletekey; Components: ch
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Keyboard Layouts\a0000807"; ValueType: string; ValueName: "Layout Text"; ValueData: "Swiss German IAST"; Flags: uninsdeletekey; Components: ch
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Keyboard Layouts\a0000807"; ValueType: string; ValueName: "Layout Id"; ValueData: "00c0"; Flags: uninsdeletekey; Components: ch

; German IAST (KLID a0000407)
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Keyboard Layouts\a0000407"; ValueType: string; ValueName: "Layout File"; ValueData: "IAST_DE.dll"; Flags: uninsdeletekey; Components: de
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Keyboard Layouts\a0000407"; ValueType: string; ValueName: "Layout Text"; ValueData: "German IAST"; Flags: uninsdeletekey; Components: de
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Keyboard Layouts\a0000407"; ValueType: string; ValueName: "Layout Id"; ValueData: "00c1"; Flags: uninsdeletekey; Components: de

[Messages]
german.FinishedHeadingLabel=IASTast wurde installiert.
german.FinishedLabel=Die Tastaturlayouts wurden installiert. Bitte unter Windows Einstellungen -> Zeit & Sprache -> Sprache & Region -> Sprachoptionen -> Tastatur hinzufügen ("Swiss German IAST" / "German IAST") auswählen und ggf. ab- und wieder anmelden.
english.FinishedHeadingLabel=IASTast has been installed.
english.FinishedLabel=The keyboard layouts have been installed. Please add "Swiss German IAST" / "German IAST" in Windows Settings -> Time & language -> Language & region -> Language options -> Add a keyboard (sign out and back in if needed).

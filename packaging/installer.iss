; Inno Setup script — shows the ECIT EULA as an accept screen before installing.
#define AppName "Admin Console for M365"
#define AppVersion "0.1.3"

[Setup]
AppId={{7585A021-C631-44BC-8996-70CA062E1878}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=ECIT IT Services
AppPublisherURL=https://ecit.co.il
AppSupportURL=mailto:info@ecit.co.il
DefaultDirName={autopf}\Admin Console for M365
DefaultGroupName=ECIT
LicenseFile=..\resources\EULA.txt
OutputDir=..\dist
OutputBaseFilename=Admin-Console-for-M365-{#AppVersion}-setup
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=lowest
WizardStyle=modern

[Files]
Source: "..\dist\Admin Console for M365\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[InstallDelete]
; Clean up shortcuts and the program file from versions released as "ECIT Admin Console" (0.1.1 and earlier).
Type: files; Name: "{app}\ECIT Admin Console.exe"
Type: files; Name: "{group}\ECIT Admin Console.lnk"
Type: files; Name: "{autodesktop}\ECIT Admin Console.lnk"

[Icons]
Name: "{group}\Admin Console for M365"; Filename: "{app}\Admin Console for M365.exe"
Name: "{autodesktop}\Admin Console for M365"; Filename: "{app}\Admin Console for M365.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"

[Run]
Filename: "{app}\Admin Console for M365.exe"; Description: "Launch Admin Console for M365"; Flags: postinstall nowait skipifsilent

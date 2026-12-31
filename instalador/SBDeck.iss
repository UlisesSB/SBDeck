; =====================================================================
;  SBDeck - instalador para Windows (Inno Setup 6)
;  Copyright (c) 2026 Ulises Agustin Rodriguez - Licencia MIT
;
;  No se compila a mano: lo llama instalador\armar.py, que primero
;  genera el programa en dist\SBDeck\ y le pasa el número de versión.
; =====================================================================

#ifndef AppVersion
  #error Usa instalador\armar.py
#endif
#define AppName      "SBDeck"
#define AppPublisher "Ulises Agustin Rodriguez"
#define AppURL       "https://github.com/UlisesSB/SBDeck"
#define AppExe       "SBDeck.exe"
#define RunKey       "Software\Microsoft\Windows\CurrentVersion\Run"

[Setup]
AppId={{8E0B6C1D-3A57-4F0E-9B52-6D2F7C41A9E3}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}/issues
AppUpdatesURL={#AppURL}/releases
AppCopyright=Copyright (c) 2026 {#AppPublisher}

; Instalación por usuario: no pide permisos de administrador.
PrivilegesRequired=lowest
DefaultDirName={autopf}\{#AppName}
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

LicenseFile=..\LICENSE
OutputDir=..\dist
OutputBaseFilename=SBDeck_Setup_{#AppVersion}
SetupIconFile=..\assets\sbdeck.ico
UninstallDisplayIcon={app}\{#AppExe}
WizardStyle=modern
WizardImageFile=wizard-side.bmp,wizard-side@2x.bmp
WizardSmallImageFile=wizard-small.bmp,wizard-small@2x.bmp
Compression=lzma2
SolidCompression=yes
; SBDeck vive en la bandeja, sin ventana: lo cierra PrepareToInstall, más abajo.
CloseApplications=no

VersionInfoVersion={#AppVersion}.0
VersionInfoCompany={#AppPublisher}
VersionInfoDescription={#AppName} - Stream Deck casero para tu PC
VersionInfoCopyright=Copyright (c) 2026 {#AppPublisher}

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
spanish.AutoStart=Iniciar SBDeck con Windows (en la bandeja)
english.AutoStart=Start SBDeck with Windows (in the tray)
spanish.Options=Opciones:
english.Options=Options:

[Tasks]
Name: "autostart";   Description: "{cm:AutoStart}";         GroupDescription: "{cm:Options}"
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[InstallDelete]
; Las librerías de la versión anterior no se mezclan con las nuevas. Tus datos están en %APPDATA%\SBDeck y no se tocan.
Type: filesandordirs; Name: "{app}\_internal"

[Files]
Source: "..\dist\SBDeck\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\{#AppName}";  Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Registry]
; La misma opción que "Iniciar con Windows" del menú de la bandeja. Al actualizar solo no se toca lo que hayas elegido.
Root: HKCU; Subkey: "{#RunKey}"; ValueType: string; ValueName: "{#AppName}"; ValueData: """{app}\{#AppExe}"""; Tasks: autostart; Check: not WizardSilent
Root: HKCU; Subkey: "{#RunKey}"; ValueType: none; ValueName: "{#AppName}"; Flags: deletevalue; Tasks: not autostart; Check: not WizardSilent

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
; Actualización automática: vuelve a abrirlo
Filename: "{app}\{#AppExe}"; Flags: nowait; Check: WizardSilent

[Code]
procedure CloseApp;
var
  Code: Integer;
begin
  Exec(ExpandConstant('{sys}\taskkill.exe'), '/F /IM {#AppExe}', '', SW_HIDE, ewWaitUntilTerminated, Code);
  Sleep(500);
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  CloseApp;
  Result := '';
end;

procedure CurUninstallStepChanged(Step: TUninstallStep);
begin
  if Step = usUninstall then
  begin
    CloseApp;
    RegDeleteValue(HKCU, '{#RunKey}', '{#AppName}');
  end;
end;

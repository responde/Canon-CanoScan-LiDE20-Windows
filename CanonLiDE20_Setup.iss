
#define MyAppName "Canon CanoScan LiDE 20 by Responde"
#define MyAppVersion "1.1.0"

[Setup]
AppId={{A8D4C210-91B3-4C5F-9D30-20CA05CA2026}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=Canon CanoScan LiDE 20 by Responde
DefaultDirName={autopf}\Canon CanoScan LiDE 20
DisableProgramGroupPage=yes
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=Output
OutputBaseFilename=CanonLiDE20_Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
Uninstallable=yes
ChangesEnvironment=yes

[Dirs]
Name: "{win}\twain_64"

[Files]
; Entorno SANE completo
Source: "sane-win64\*"; DestDir: "{app}\SANE"; \
    Flags: ignoreversion recursesubdirs createallsubdirs

; Controlador TWAIN funcional probado con NAPS2
Source: "TWAIN_Test\CanoScanLiDE20_funcional.ds"; \
    DestDir: "{win}\twain_64"; DestName: "CanoScanLiDE20.ds"; \
    Flags: ignoreversion

; DLL necesarias para TWAIN
Source: "TWAIN_Test\FreeImage.dll"; \
    DestDir: "{win}\twain_64"; Flags: onlyifdoesntexist

Source: "TWAIN_Test\libgcc_s_seh-1.dll"; \
    DestDir: "{win}\twain_64"; Flags: onlyifdoesntexist

Source: "TWAIN_Test\libstdc++-6.dll"; \
    DestDir: "{win}\twain_64"; Flags: onlyifdoesntexist

Source: "TWAIN_Test\libwinpthread-1.dll"; \
    DestDir: "{win}\twain_64"; Flags: onlyifdoesntexist

[Code]

const
  EnvironmentKey = 'SYSTEM\CurrentControlSet\Control\Session Manager\Environment';

procedure AddSaneToPath();
var
  CurrentPath, Entry: string;
begin
  Entry := ExpandConstant('{app}\SANE\bin');

  if not RegQueryStringValue(HKLM64, EnvironmentKey, 'Path', CurrentPath) then
    CurrentPath := '';

  if Pos(';' + Lowercase(Entry) + ';',
         ';' + Lowercase(CurrentPath) + ';') = 0 then
  begin
    if CurrentPath <> '' then
      CurrentPath := CurrentPath + ';';

    CurrentPath := CurrentPath + Entry;

    if not RegWriteExpandStringValue(HKLM64, EnvironmentKey, 'Path', CurrentPath) then
      RaiseException('No se pudo añadir SANE al PATH de Windows.');
  end;
end;

procedure SetScanimageVariable();
var
  ScanimagePath: string;
begin
  ScanimagePath := ExpandConstant('{app}\SANE\bin\scanimage.exe');

  if not RegWriteStringValue(
    HKLM64,
    EnvironmentKey,
    'SCANNERCANOSCAN_SCANIMAGE',
    ScanimagePath) then
    RaiseException('No se pudo configurar SCANNERCANOSCAN_SCANIMAGE.');
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    AddSaneToPath();
    SetScanimageVariable();
  end;
end;


#define AppName "Bkey"
#define AppExe "Bkey.exe"
; Folder and registry key of the user data.
#define DataName "gotiengviet"

[Setup]
AppId={{5E0C1B7A-93D4-4C62-8A1F-7B2D9E64C3F5}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher=n3d06
AppPublisherURL=https://github.com/n3d06/Bkey
AppSupportURL=https://github.com/n3d06/Bkey/issues
DefaultDirName={autopf}\{#AppName}
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\build
OutputBaseFilename={#AppName}-{#AppVersion}-setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern dynamic
SetupIconFile=..\assets\bkey.ico
WizardSmallImageFile=logo.png
WizardSmallImageFileDynamicDark=logo.png
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName}
CloseApplications=no

[Languages]
Name: "vi"; MessagesFile: "Vietnamese.isl"

[Tasks]
Name: "autostart"; Description: "Khởi động cùng Windows"; Check: IsNewInstall

[Files]
Source: "..\build\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\vcruntime140.dll"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"

[Registry]
; Bkey compares this value with its own quoted path.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "{#AppName}"; ValueData: """{app}\{#AppExe}"""; Tasks: autostart
; Both starting with Windows would leave the winner to chance.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "{#DataName}"; Flags: deletevalue; Tasks: autostart
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "{#AppName}"; Flags: uninsdeletevalue

[Run]
Filename: "{app}\{#AppExe}"; Flags: nowait; Check: WasRunning
Filename: "{app}\{#AppExe}"; Description: "Chạy {#AppName}"; Flags: nowait postinstall skipifsilent; Check: not WasRunning

[Code]
var
  Running: Boolean;

function FindWindow(ClassName, Title: String): HWND;
  external 'FindWindowW@user32.dll stdcall';

function GetWindowThreadProcessId(Wnd: HWND; var ProcessId: Cardinal): Cardinal;
  external 'GetWindowThreadProcessId@user32.dll stdcall';

function IsNewInstall(): Boolean;
begin
  Result := WizardForm.PrevAppDir = '';
end;

function WasRunning(): Boolean;
begin
  Result := Running;
end;

{ By the process of the hidden window: a file name would also match another user's copy. }
function StopApp(Wnd: HWND): Boolean;
var
  pid: Cardinal;
  rc: Integer;
begin
  Result := Wnd <> 0;
  if not Result then Exit;
  pid := 0;
  GetWindowThreadProcessId(Wnd, pid);
  Exec(ExpandConstant('{sys}\taskkill.exe'), '/PID ' + IntToStr(pid) + ' /F', '', SW_HIDE, ewWaitUntilTerminated, rc);
  Sleep(300);
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  Running := StopApp(FindWindow('Static', '{#AppName}'));
  { Two input methods cannot run together. }
  StopApp(FindWindowByClassName('GotiengvietTray'));
  Result := '';
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  data: String;
begin
  if CurUninstallStep = usUninstall then StopApp(FindWindow('Static', '{#AppName}'));
  data := ExpandConstant('{userappdata}\{#DataName}');
  { A silent uninstall keeps the lists: the user typed them in. }
  if (CurUninstallStep = usPostUninstall) and DirExists(data) and
    (SuppressibleMsgBox('Xóa cả cài đặt, danh sách gõ tắt và app loại trừ?', mbConfirmation, MB_YESNO or MB_DEFBUTTON2, IDNO) = IDYES) then
  begin
    DelTree(data, True, True, True);
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\{#DataName}');
  end;
end;

; HPE Windows Installer Script (Inno Setup 6)
;
; 핵심 포인트:
;  1) [Dirs]  → C:\ProgramData\HPE\ 생성 + 일반 사용자 쓰기 권한 부여
;  2) [UninstallDelete] type: filesandordirs → 앱 파일 삭제
;  3) [Code]  → Uninstall 시 C:\ProgramData\HPE\ 는 건드리지 않음
;               (체험 기간 정보 보존)
;  4) [Run]   → 설치 후 icacls 로 ProgramData\HPE 에 Users:(OI)(CI)W 권한 부여

#define MyAppName      "H.P.E."
#define MyAppVersion   "1.0.1"
#define MyAppPublisher "HPE Inc."
#define MyAppURL       "https://hpe-app.up.railway.app"
#define MyAppExeName   "hpe.exe"

[Setup]
AppId={{A1B2C3D4-E5F6-7890-ABCD-EF1234567890}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
DefaultDirName={autopf}\HPE
DefaultGroupName={#MyAppName}
AllowNoIcons=yes
; PrivilegesRequired=lowest 이면 관리자 권한 없이 설치 가능하지만
; ProgramData 쓰기 권한 설정(icacls)에는 관리자가 필요.
; 따라서 admin 으로 고정. (UAC 프롬프트 1회만)
PrivilegesRequired=admin
OutputDir=dist
OutputBaseFilename=HPE_Setup_{#MyAppVersion}
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english";  MessagesFile: "compiler:Default.isl"
Name: "korean";   MessagesFile: "compiler:Languages\Korean.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; 빌드 결과물 전체 복사
Source: "..\..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppName}";    Filename: "{app}\{#MyAppExeName}"
Name: "{group}\Uninstall HPE";   Filename: "{uninstallexe}"
Name: "{commondesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Dirs]
; ProgramData\HPE 폴더 생성
; → 앱 삭제 시에도 이 폴더는 제거되지 않음 (아래 [Code] 참조)
Name: "{commonappdata}\HPE"; Permissions: users-modify

[Run]
; 설치 후 icacls 로 모든 사용자가 읽기/쓰기 가능하게 설정
; (일반 사용자가 .device_id 파일을 쓸 수 있어야 함)
Filename: "icacls.exe"; \
  Parameters: """{commonappdata}\HPE"" /grant ""Users:(OI)(CI)M"" /T /Q"; \
  Flags: runhidden waituntilterminated; \
  Description: "Setting data folder permissions"

; 앱 실행 (설치 완료 후)
Filename: "{app}\{#MyAppExeName}"; \
  Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; \
  Flags: nowait postinstall skipifsilent

[Code]
// ─────────────────────────────────────────────────────────
// Uninstall 시 C:\ProgramData\HPE 폴더를 삭제하지 않도록 보호
// (7일 체험 기간 정보 파일 보존)
// ─────────────────────────────────────────────────────────

// 앱 언인스톨 전 확인 다이얼로그
function InitializeUninstall(): Boolean;
begin
  Result := True;
end;

// CurUninstallStepChanged: uninstall 각 단계를 가로챌 수 있음.
// usPostUninstall 단계에서 ProgramData\HPE 를 복구하거나 보존.
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  dataDir: String;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    dataDir := ExpandConstant('{commonappdata}\HPE');
    // 혹시 uninstaller 가 dir 을 지웠다면 다시 만들어 둠
    // (Inno 의 [Dirs] 는 기본 uninstall 시 삭제 시도를 할 수 있음)
    // 하지만 폴더가 비어있지 않으면(파일 있으면) 실제로 삭제하지 않음.
    // .device_id 파일이 있는 한 폴더도 살아남음.
    // 아래는 만약 폴더가 없으면 다시 만드는 안전장치.
    if not DirExists(dataDir) then
      CreateDir(dataDir);
    // 권한 재설정
    Exec('icacls.exe',
         '"' + dataDir + '" /grant "Users:(OI)(CI)M" /T /Q',
         '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  end;
end;

var ResultCode: Integer;

; 彼岸桌面壁纸浏览器 - Inno Setup 安装脚本
; 编译：ISCC.exe installer\NetBianWallpaper.iss
; 产物：dist\NetBianWallpaper-Setup-<版本>.exe

#define MyAppName "彼岸桌面壁纸浏览器"
#define MyAppVersion "1.0.4"
#define MyAppExeName "NetBianWallpaper.exe"
#define MyAppPublisher "你的大大大魔头"
#define MyAppURL "https://github.com/jman-test/NetBianWallpaper"
#define MyAppId "{{B7A0C0B2-6F0E-4A55-9F1B-1D5B7C2D8E41}"

[Setup]
AppId={#MyAppId}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}/releases
VersionInfoVersion={#MyAppVersion}
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersion}
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} 安装程序
; 默认按当前用户安装到 LocalAppData，不需要管理员权限；
; 用户可在安装向导里改到任意目录（改到受保护目录时向导会自动申请管理员权限）
DefaultDirName={localappdata}\Programs\NetBianWallpaper
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\dist
OutputBaseFilename=NetBianWallpaper-Setup-{#MyAppVersion}
SetupIconFile=..\app.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
CloseApplicationsFilter=*.exe
RestartApplications=no
; 与程序单实例互斥量一致：安装/覆盖安装时提示先关闭正在运行的程序
AppMutex=Local\NetBianWallpaper_SingleInstance_Mutex
ShowLanguageDialog=no
DirExistsWarning=no
UsePreviousAppDir=yes
AllowNoIcons=yes

[Languages]
; 简体中文界面（Inno Setup 6.5+ 消息文件）
Name: "chinesesimplified"; MessagesFile: "ChineseSimplified.isl"

[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式"; GroupDescription: "附加任务："

[Files]
Source: "..\dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
; 图标放进安装目录，供窗口 / 任务栏 / 托盘加载
Source: "..\app.ico"; DestDir: "{app}"; Flags: ignoreversion
; 默认配置文件：仅当不存在时写入，不覆盖老用户设置
Source: "default_settings.json"; DestDir: "{app}\config"; DestName: "settings.json"; Flags: onlyifdoesntexist

[Dirs]
; 安装完成即在安装目录下生成缓存目录与配置目录
Name: "{app}\cache"
Name: "{app}\config"

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"
Name: "{group}\卸载 {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "立即运行 {#MyAppName}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
; 卸载时清掉程序生成的缓存与配置
Type: filesandordirs; Name: "{app}\cache"
Type: filesandordirs; Name: "{app}\config"
Type: files; Name: "{app}\settings.json"

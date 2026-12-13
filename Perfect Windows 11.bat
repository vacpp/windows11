@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "Code=1"
set "BatchFile=%~f0"
set "PrivateWindow="
if /i "%~1"=="/Console" (
    set "PrivateWindow=1"
    shift
)
set "Warning=!"
set "Arrow=>"
set "Reset="
set "Bin=%SystemRoot%\System32"
if defined PROCESSOR_ARCHITEW6432 set "Bin=%SystemRoot%\Sysnative"
set "Path=%Bin%;%SystemRoot%\System32;%SystemRoot%"
set "ComSpec=%SystemRoot%\System32\cmd.exe"
pushd "%Bin%" >nul 2>&1 || exit /b 1
set "Plain="
set "Motion=1"
if /i "%~1"=="/Plain" set "Plain=1"
if /i "%~1"=="/Still" set "Motion=0"
if defined NO_COLOR set "Plain=1"
if /i "%TERM%"=="dumb" set "Plain=1"
if not defined WT_SESSION if not defined Plain for /f "tokens=3" %%V in ('reg.exe query "HKCU\Console" /v ForceV2 2^>nul') do if "%%V"=="0x0" set "Plain=1"
setlocal EnableDelayedExpansion
set "ErrorLevel="
set "Keyboard=!Bin!\WindowsPowerShell\v1.0\powershell.exe"
set "Origin=!CmdCmdLine!"
set "Origin=!Origin:"=!"
if not defined PrivateWindow if not defined WT_SESSION if not defined TERM_PROGRAM if exist "!Keyboard!" if not "!Origin:/c =!"=="!Origin!" (
    set "DisplayMode="
    if !Motion! equ 0 set "DisplayMode=/Still"
    if defined Plain set "DisplayMode=/Plain"
    "!Keyboard!" -NoLogo -NoProfile -Command "$ErrorActionPreference='Stop'; $Shell=New-Object -ComObject WScript.Shell; foreach ($Folder in 'Programs','CommonPrograms') { $Directory=Join-Path ([Environment]::GetFolderPath($Folder)) 'System Tools'; if ([IO.Directory]::Exists($Directory)) { foreach ($Path in [IO.Directory]::EnumerateFiles($Directory,'*.lnk')) { $Link=$Shell.CreateShortcut($Path); if ($Link.TargetPath -eq $env:ComSpec -and -not $Link.Arguments) { $Quote=[char]34; $Arguments='/d /v:off /c '+$Quote+$Quote+$env:BatchFile+$Quote+' /Console '+$env:DisplayMode+$Quote; Start-Process -FilePath $Path -ArgumentList $Arguments -WorkingDirectory $env:SystemRoot -WindowStyle Normal; exit 42 } } } }; exit 1" 2>nul
    if !ErrorLevel! equ 42 (
        popd
        exit /b 0
    )
)
set "Escape="
if not defined Plain for /f "delims=" %%E in ('echo prompt $E^| cmd.exe /d') do set "Escape=%%E"
set "Reset="
set "Ink="
set "Gray="
set "Line="
set "Mint="
set "Blue="
set "Gold="
set "Chip="
set "Top="
set "Clear="
set "End="
set "Bar=----------------------------------------------------------------------"
set "Pad=                                                                      "
if defined Escape (
    set "Reset=!Escape![0m"
    set "Ink=!Escape![38;2;239;246;255m"
    set "Gray=!Escape![38;2;157;172;195m"
    set "Line=!Escape![38;2;76;94;121m"
    set "Mint=!Escape![38;2;93;239;202m"
    set "Blue=!Escape![38;2;128;174;255m"
    set "Gold=!Escape![38;2;255;204;77m"
    set "Chip=!Escape![48;2;27;55;66m!Mint!"
    set "Top=!Escape![H"
    set "Clear=!Escape![2K"
    set "End=!Escape![J"
) else (
    set "Motion=0"
)
set "Pointer="
set "Focus=1"
set "PageFocus="
for %%G in (Home Quick Speed Style Games Privacy Energy Apps Health) do for /l %%T in (1,1,7) do set "Spot.%%G.%%T="
set "Panel=Prompt"
set "ListSize=0"
if defined Escape if exist "!Keyboard!" set "Pointer=1"
set "Alternate="
if defined Escape if not defined PrivateWindow set "Alternate=1"
set "Shade=!Escape![48;2;47;50;56m"
set "Reader=$ErrorActionPreference='Stop'; $Keys=$env:Actions; $Size=[int]$env:ListSize; $Index=1; $Step=1; $Offset=$Size+3;"
set "Reader=!Reader! if ($env:Panel -eq 'Menu') { $Step=2; $Offset=2*$Size+4; $Index=[Math]::Min([int]$env:Focus,$Size) } elseif ($env:Panel -eq 'Tabs') { $Step=2; $Offset=2*$Size+3; $Index=[int]$env:Tab };"
set "Reader=!Reader! $Index=[Math]::Max(1,$Index); $Last=0; $Esc=[char]27; while ($true) { if ($Size -gt 0 -and $Last -ne $Index) { $Draw=''; foreach ($Line in @($Last,$Index)) { if ($Line -eq 0) { continue }; $Up=$Offset-($Line-1)*$Step; $Text=[Environment]::GetEnvironmentVariable('Row.'+$Line);"
set "Reader=!Reader! if ($Line -eq $Index) { $Text=$env:Shade+$env:Mint+' > '+$Line+'   '+$Text } else { $Text='  '+$env:Chip+' '+$Line+' '+$env:Reset+'  '+$Text }; $Draw+=[string]$Esc+'['+$Up+'A'+$Esc+'[2G'+$Text+$env:Reset+$Esc+'[1G'+$Esc+'['+$Up+'B' }; [Console]::Write($Draw); $Last=$Index };"
set "Reader=!Reader! $InputKey=[Console]::ReadKey($true); $Char=[char]::ToUpperInvariant($InputKey.KeyChar); $Code=[int]$InputKey.Key; if ($Size -gt 0 -and $Code -in 38,40) { if ($Code -eq 38) { $Index-- } else { $Index++ }; if ($Index -lt 1) { $Index=$Size }; if ($Index -gt $Size) { $Index=1 }; continue };"
set "Reader=!Reader! if ($Code -in 8,27,37) { $Char=$Keys[0]; if ($Keys.Contains('0')) { $Char='0' }; if ($Code -eq 37 -and $env:Panel -eq 'Menu' -and [int]$env:Pages -gt 1) { $Char='A' } } elseif ($Code -in 13,39) { if ($Code -eq 39 -and $env:Panel -eq 'Menu' -and [int]$env:Pages -gt 1) { $Char='D' } elseif ($Code -eq 39 -and $env:Panel -eq 'Menu' -and $env:Mode -eq 'Plan') { continue } elseif ($Size -gt 0) { $Char=[string]$Index } elseif ($Keys -in 'NC','0R','01P') { $Char=$Keys[1] } elseif ($Keys -eq '0') { $Char='0' } else { continue } };"
set "Reader=!Reader! $Result=$Keys.IndexOf([string]$Char,[StringComparison]::Ordinal); if ($Result -ge 0) { if ($env:Panel -eq 'Menu') { exit (101+$Result+20*($Index-1)) }; exit (101+$Result) } }"
set "Brand=!Ink!Perfect Windows 11"
set "VersionKey=HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion"
set "Build="
set "CurrentBuildNumber="
set "InstallationType="
set "DisplayVersion="
set "EditionID="
set "Admin=0"
set "Role=User"
set "Progress=0"
set "Word=Perfect Windows 11"
if defined Alternate echo(!Escape![?1049h
cls
for %%V in (InstallationType CurrentBuildNumber EditionID DisplayVersion) do (
    if "!Motion!"=="1" for %%P in (!Progress!) do (
        echo(!Top!
        set /a Lit=Progress/3+4
        for %%L in (!Lit!) do echo(    !Ink!!Word:~0,%%L!!Line!!Word:~%%L!     !Gray!Checking Windows...!Reset!
        echo(
        echo(    !Mint!!Bar:~0,%%P!!Line!!Bar:~%%P!!Reset!
    )
    for /f "tokens=1,2,3" %%A in ('reg.exe query "!VersionKey!" /v %%V 2^>nul') do if /i "%%A"=="%%V" if "%%B"=="REG_SZ" set "%%V=%%C"
    set /a Progress+=14
)
if /i not "!InstallationType!"=="Client" goto Unsupported
if not defined CurrentBuildNumber goto Unsupported
if not "!CurrentBuildNumber:~5!"=="" goto Unsupported
for /f "eol=0 delims=0123456789" %%N in ("!CurrentBuildNumber!") do goto Unsupported
set "Build=!CurrentBuildNumber!"
if !Build! lss 17763 goto Unsupported
set "Windows=10"
if !Build! geq 22000 set "Windows=11"
if not defined DisplayVersion if !Windows! equ 10 for /f "tokens=1,2,3" %%A in ('reg.exe query "!VersionKey!" /v ReleaseId 2^>nul') do if /i "%%A"=="ReleaseId" if "%%B"=="REG_SZ" set "DisplayVersion=%%C"
if !Motion! equ 1 echo(!Mint!!Top!!Escape![3B    !Bar:~0,56!!Line!!Bar:~56!!Reset!
fltmc.exe >nul 2>&1
if not errorlevel 1 (
    set "Admin=1"
    set "Role=Admin"
)
if !Motion! equ 1 echo(!Mint!!Top!!Escape![3B    !Bar!!Reset!
set "Status=!Gray!Win !Windows!  !DisplayVersion!  !Line!/  !Gray!!Build!  !Line!/  !Blue!!Role!"
set "User=HKCU\Software\Microsoft\Windows\CurrentVersion"
set "Explorer=!User!\Explorer"
set "Advanced=!Explorer!\Advanced"
set "Content=!User!\ContentDeliveryManager"
set "Icons=!Explorer!\HideDesktopIcons\NewStartPanel"
set "Policy=HKLM\SOFTWARE\Policies\Microsoft\Windows"
set "Edge=HKLM\SOFTWARE\Policies\Microsoft\Edge"
set "Paint=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint"
set "Control=HKLM\SYSTEM\CurrentControlSet\Control"
set "Drivers=!Control!\Class\{4d36e968-e325-11ce-bfc1-08002be10318}"
set "GameBar=HKCU\Software\Microsoft\GameBar"
set "UserPolicy=HKCU\Software\Policies\Microsoft\Windows"
set "Themes=!User!\Themes\Personalize"
set "Business="
set "ProOnly=ClipSync Location Microphone Camera Contacts Calendar AccountInfo NotificationsAccess GamePolicy IndexBackoff IndexUsb History Feedback Recall ClickToDo DiskSense Temporary Cadence CacheAge CacheShare DownloadCap Diagnostics ExplorerHistory StoreLookup Peers Throttling NotepadAi ImageCreator Fill Cocreator Verbose Activities SearchCloud SearchLocation SearchHighlights Recommended BackgroundRule SmartDns"
for %%E in (Enterprise EnterpriseN EnterpriseS EnterpriseSN Education EducationN IoTEnterprise IoTEnterpriseS) do if /i "!EditionID!"=="%%E" set "Business=1"
set "Sections=Speed Style Games Privacy Energy Apps Health"
set "Page.Home=What's the move?|!Sections!"
set "Item.Quick=Group|0|Quick picks|Hit the basics first. Nothing gets picked for you.|Quick"
set "Page.Quick=Quick picks|Protection GameBarSet FocusSet DesktopSet AdsSet Extensions GameMode"

set "Item.Speed=Group|0|Speed and input|Check startup load, dial in your mouse, and cut menu lag.|Startup Input Effects Background"
set "Item.FocusSet=Bundle|1|Gaming focus|Game Mode on. Background recording and extra animations off.|GameMode.1 Recording.1 TaskAnimations.1 WindowAnimations.1|Apply preset"
set "Item.DesktopSet=Bundle|0|Less motion|Turn off window effects, taskbar motion, Peek, and transparency.|WindowAnimations.1 TaskAnimations.1 AeroPeek.1 Transparency.1|Apply preset"
set "Item.AdsSet=Bundle|1|Fewer suggestions|Cut offers, tips, welcome screens, and app suggestions.|Tailored.1 Tips.1 Welcome.1 Suggestions.1 SetupTips.1|Apply preset"
set "Item.GameBarSet=Bundle|1|Game Bar controls|Xbox button and DVR. Off stops replays. Win + G still works.|Controller.1 Capture.1 Dvr.1 Recording.1|Off|Controller.2 Capture.2 Dvr.2|On"
set "Item.StartupFolders=Read|0|Startup folders|See the shortcuts loaded for you and for all accounts."
set "Item.Processes=Read|0|Memory usage|See every process, sorted by memory use."
set "Item.StartupRestart=Value|1|Restart apps after sign-in|Off keeps supported apps from reopening when you sign back in.|HKCU\Software\Microsoft\Windows NT\CurrentVersion\Winlogon|RestartApps|REG_DWORD|0x0 Off|0x1 On"
set "Item.IndexBackoff=Value|1|Search indexing backoff|On slows indexing when the PC is busy. Off can raise disk activity.|!Policy!\Windows Search|DisableBackoff|REG_DWORD|0x0 On|0x1 Off"
set "Item.IndexUsb=Value|1|Removable drive libraries|Block new library locations on removable drives.|!Policy!\Windows Search|DisableRemovableDriveIndexing|REG_DWORD|0x1 Block|0x0 Allow"
set "Item.SleepTabs=Value|1|Edge sleeping tabs|Idle tabs can give RAM back. Managed Edge profiles only.|!Edge!|SleepingTabsEnabled|REG_DWORD|0x1 On|0x0 Off"
set "Item.TabDelay=Value|1|Edge tab sleep timer|Pick how long managed Edge waits before putting a tab to sleep.|!Edge!|SleepingTabsTimeout|REG_DWORD|0x12c 5 min|0x384 15 min|0xe10 1 hour"
set "Item.PointerSpeed=Value|0|Pointer speed|Set desktop mouse speed. Raw input games handle it separately.|HKCU\Control Panel\Mouse|MouseSensitivity|REG_SZ|6 Slow|10 Normal|14 Fast"
set "Item.Wheel=Value|0|Wheel scrolling|Pick how many lines move with each notch of the wheel.|HKCU\Control Panel\Desktop|WheelScrollLines|REG_SZ|1 One line|3 Three lines|6 Six lines"
set "Item.ScrollFocus=Value|0|Scroll inactive windows|Scroll the window under your mouse without clicking it first.|HKCU\Control Panel\Desktop|MouseWheelRouting|REG_DWORD|0x2 On|0x0 Off"
set "Item.DragWindows=Value|0|Show windows while dragging|Off draws an outline while you move a window.|HKCU\Control Panel\Desktop|DragFullWindows|REG_SZ|0 Off|1 On"
set "Item.SnapWindows=Value|0|Window snapping|Snap windows into place when you drag them to the screen edge.|HKCU\Control Panel\Desktop|WindowArrangementActive|REG_SZ|1 On|0 Off"
set "Page.Startup=Startup and workload|RunList StartupFolders Processes StartupRestart"
set "Item.RunList=Read|0|Check the startup list|See what else starts up through Run and RunOnce."
if !Build! lss 19041 set "Page.Startup=Startup and workload|RunList StartupFolders Processes"
set "Page.Background=Background activity|BackgroundRule IndexBackoff IndexUsb SleepTabs TabDelay"
set "Item.BackgroundRule=Value|2|Background app limit|Blocking Store apps can stop mail, chat alerts, and sync.|!Policy!\AppPrivacy|LetAppsRunInBackground|REG_DWORD|0x2 Block|0x0 Per app"

set "Page.Input=Keyboard and mouse|RepeatDelay RepeatRate MouseAccel PointerSpeed Wheel ScrollFocus NumLock"
set "Item.RepeatDelay=Value|0|Key repeat delay|Pick how long you hold a key before it starts repeating.|HKCU\Control Panel\Keyboard|KeyboardDelay|REG_SZ|0 Short|1 Medium|3 Long"
set "Item.RepeatRate=Value|0|Key repeat speed|Set how fast letters roll in when you hold a key down.|HKCU\Control Panel\Keyboard|KeyboardSpeed|REG_SZ|31 Fast|20 Medium|10 Slow"
set "Item.MouseAccel=Value|1|Mouse acceleration|Turn it off for a steadier feel. Raw input skips this setting.|HKCU\Control Panel\Mouse|MouseSpeed|REG_SZ|0 Off|1 On"
set "Item.NumLock=Value|1|Num Lock for your account|Set your number pad's default. Windows may change it later.|HKCU\Control Panel\Keyboard|InitialKeyboardIndicators|REG_SZ|2 On|0 Off"

set "Page.Effects=Menus and motion|MenuDelay WindowAnimations TaskAnimations AeroPeek DragWindows SnapWindows"
set "Item.MenuDelay=Value|0|Menu pop-up delay|Pick how fast classic menus pop up when you hover.|HKCU\Control Panel\Desktop|MenuShowDelay|REG_SZ|150 150 ms|250 250 ms|400 400 ms"
set "Item.WindowAnimations=Value|0|Window animations|Skip the motion when windows shrink or pop back up.|HKCU\Control Panel\Desktop\WindowMetrics|MinAnimate|REG_SZ|0 Off|1 On"
set "Item.TaskAnimations=Value|0|Taskbar animations|Keep app transitions smooth or cut the extra motion.|!Advanced!|TaskbarAnimations|REG_DWORD|0x0 Off|0x1 On"
set "Item.AeroPeek=Value|0|Desktop peek|Get a quick look at your desktop through open windows.|HKCU\Software\Microsoft\Windows\DWM|EnableAeroPeek|REG_DWORD|0x0 Off|0x1 On"

set "Item.Style=Group|0|Desktop and Explorer|Make the taskbar, Start menu, and folders feel like yours.|Colors Taskbar Buttons Folders Desktop Windows"
set "Item.AccentBars=Value|0|Accent on title bars|Use your accent color on title bars and window borders.|HKCU\Software\Microsoft\Windows\DWM|ColorPrevalence|REG_DWORD|0x1 On|0x0 Off"
set "Item.AccentStart=Value|0|Accent on Start|Use your accent on Start and the taskbar in dark mode.|!Themes!|ColorPrevalence|REG_DWORD|0x1 On|0x0 Off"
set "Item.LockScreen=Value|0|Lock screen tips|Show or hide tips on supported picture lock screens.|!Content!|RotatingLockScreenOverlayEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.TaskbarBadges=Value|0|Taskbar badges|Keep unread counts visible on pinned apps.|!Advanced!|TaskbarBadges|REG_DWORD|0x1 On|0x0 Off"
set "Item.StartRecent=Value|1|Recent items|Off can clear recent items in Start and jump lists.|!Advanced!|Start_TrackDocs|REG_DWORD|0x0 Off|0x1 On"
set "Item.StatusBar=Value|0|Explorer status bar|Show the item count and selection size at the bottom.|!Advanced!|ShowStatusBar|REG_DWORD|0x1 On|0x0 Off"
set "Item.NotifySound=Value|1|Notification sounds|Mute toast sounds or bring them back.|!User!\Notifications\Settings|NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND|REG_DWORD|0x0 Off|0x1 On"
set "Page.Colors=Look and feel|AppTheme ShellTheme Transparency AccentBars AccentStart LockScreen"
set "Item.AppTheme=Value|0|App theme|Go dark or keep it light in apps that follow Windows.|!Themes!|AppsUseLightTheme|REG_DWORD|0x0 Dark|0x1 Light"
set "Item.ShellTheme=Value|0|Windows theme|Pick a look for Start, your taskbar, and the Windows shell.|!Themes!|SystemUsesLightTheme|REG_DWORD|0x0 Dark|0x1 Light"
set "Item.Transparency=Value|0|Transparency|Tone down the glass effect so text is easier to read.|!Themes!|EnableTransparency|REG_DWORD|0x0 Off|0x1 On"

set "Page.Taskbar=Taskbar|TaskView SearchButton Feeds People MeetNow TaskbarBadges"
if !Build! lss 19041 set "Page.Taskbar=Taskbar|TaskView SearchButton People TaskbarBadges"
if !Windows! equ 11 set "Page.Taskbar=Taskbar|TaskView SearchButton Widgets Alignment TaskbarBadges StartRecent"
set "Item.TaskView=Value|0|Task View button|Hide the button. Win + Tab still has you covered.|!Advanced!|ShowTaskViewButton|REG_DWORD|0x0 Off|0x1 On"
set "Item.SearchButton=Value|0|Taskbar search|Lose the search box. Win + S still works.|!User!\Search|SearchboxTaskbarMode|REG_DWORD|0x0 Off|0x1 Icon|0x2 Search box"
if !Windows! equ 11 if !Build! lss 22621 set "Item.SearchButton=Value|0|Taskbar search|Lose the search box. Win + S still works.|!User!\Search|SearchboxTaskbarMode|REG_DWORD|0x0 Off|0x1 Icon"
set "Item.Feeds=Value|0|News and weather|Pick how the Windows 10 feed shows up on your bar.|!User!\Feeds|ShellFeedsTaskbarViewMode|REG_DWORD|0x2 Off|0x1 Icon|0x0 Icon and text"
set "Item.People=Value|0|People button|Show or hide the old Windows 10 contacts shortcut.|!Advanced!\People|PeopleBand|REG_DWORD|0x0 Off|0x1 On"
set "Item.MeetNow=Value|0|Meet Now|Tuck away the old Skype button if it's still around.|!User!\Policies\Explorer|HideSCAMeetNow|REG_DWORD|0x1 Hide|0x0 Show"
set "Item.Widgets=Value|0|Widgets button|Hide the button. Win + W still brings up your widgets.|!Advanced!|TaskbarDa|REG_DWORD|0x0 Off|0x1 On"
set "Item.Alignment=Value|0|Taskbar alignment|Slide Start and your pinned apps to the left or center.|!Advanced!|TaskbarAl|REG_DWORD|0x0 Left|0x1 Center"

set "ButtonList=LastClick"
if !Windows! equ 10 set "ButtonList=!ButtonList! Combine Seconds StartRecent"
if !Build! geq 22621 if !Build! lss 26100 set "ButtonList=LastClick Seconds MorePins StartTips"
if !Build! geq 26100 set "ButtonList=LastClick Seconds StartTips"
if !Build! geq 22631 set "ButtonList=!ButtonList! Combine EndTask"
if !Build! geq 26100 set "ButtonList=!ButtonList! BatteryPercent"
set "Page.Buttons=Start and shortcuts|!ButtonList!"
set "Item.LastClick=Value|0|Last active window|Click a grouped app to cycle through its open windows.|!Advanced!|LastActiveClick|REG_DWORD|0x1 On|0x0 Off"
set "Item.Combine=Value|0|Group taskbar buttons|Pick when windows from the same app share one button.|!Advanced!|TaskbarGlomLevel|REG_DWORD|0x0 Always|0x1 When full|0x2 Never"
set "Item.Seconds=Value|0|Show seconds|A clock that ticks every second can use a bit more battery.|!Advanced!|ShowSecondsInSystemClock|REG_DWORD|0x1 On|0x0 Off"
set "Item.EndTask=Value|1|End Task shortcut|Force-quitting from the taskbar can wipe unsaved work.|!Advanced!\TaskbarDeveloperSettings|TaskbarEndTask|REG_DWORD|0x1 Show|0x0 Hide"
set "Item.BatteryPercent=Value|0|Battery percentage|Needs a battery and a recent Windows 11 update.|!Advanced!|IsBatteryPercentageEnabled|REG_DWORD|0x1 Show|0x0 Hide"
set "Item.MorePins=Value|0|Start menu layout|Make room for more pins on the older Windows 11 layout.|!Advanced!|Start_Layout|REG_DWORD|0x1 More pins|0x0 Default|0x2 Suggestions"
set "Item.StartTips=Value|0|Start menu tips|Cut down on app suggestions, shortcuts, and tips.|!Advanced!|Start_IrisRecommendations|REG_DWORD|0x0 Off|0x1 On"

set "FolderList=Extensions Hidden OpenFolder Checkboxes SyncHints CopyDetails StatusBar"
if !Windows! equ 11 set "FolderList=Extensions Hidden OpenFolder Compact Checkboxes SyncHints StatusBar"
set "Page.Folders=File Explorer|!FolderList!"
set "Item.Extensions=Value|1|File extensions|Hiding extensions can make a program look like a photo.|!Advanced!|HideFileExt|REG_DWORD|0x0 Show|0x1 Hide"
set "Item.Hidden=Value|1|Hidden files|Reveal hidden folders. Protected system files stay protected.|!Advanced!|Hidden|REG_DWORD|0x1 Show|0x2 Hide"
set "Item.OpenFolder=Value|0|Explorer home|Pick the first folder you see when you hit Win + E.|!Advanced!|LaunchTo|REG_DWORD|0x1 This PC|0x2 Quick access"
set "Item.Compact=Value|0|Compact view|Fit more files on screen without extra scrolling.|!Advanced!|UseCompactMode|REG_DWORD|0x1 On|0x0 Off"
set "Item.Checkboxes=Value|0|Selection checkboxes|Make picking multiple files easier with a mouse or touch.|!Advanced!|AutoCheckSelect|REG_DWORD|0x1 On|0x0 Off"
set "Item.SyncHints=Value|1|Cloud notifications|Fewer pop-ups can also mean missing sync alerts.|!Advanced!|ShowSyncProviderNotifications|REG_DWORD|0x0 Off|0x1 On"
set "Item.CopyDetails=Value|0|File transfer details|Show the speed graph when you're moving files around.|!Explorer!\OperationStatusManager|EnthusiastMode|REG_DWORD|0x1 On|0x0 Off"

set "Page.Desktop=Desktop icons|DesktopIcons ThisPc RecycleBin UserFiles NetworkIcon PanelIcon"
set "Item.DesktopIcons=Value|0|All desktop icons|Hide the clutter. Your files stay right where they are.|!Advanced!|HideIcons|REG_DWORD|0x0 Show|0x1 Hide"
set "Item.ThisPc=Value|0|This PC|Jump straight to your drives from the desktop.|!Icons!|{20D04FE0-3AEA-1069-A2D8-08002B30309D}|REG_DWORD|0x0 Show|0x1 Hide"
set "Item.RecycleBin=Value|0|Recycle Bin|Hide the icon without touching anything inside.|!Icons!|{645FF040-5081-101B-9F08-00AA002F954E}|REG_DWORD|0x0 Show|0x1 Hide"
set "Item.UserFiles=Value|0|Your files|Get a desktop shortcut to your personal folder.|!Icons!|{59031A47-3F72-44A7-89C5-5595FE6B30EE}|REG_DWORD|0x0 Show|0x1 Hide"
set "Item.NetworkIcon=Value|0|Network|Show the shortcut without changing any network shares.|!Icons!|{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}|REG_DWORD|0x0 Show|0x1 Hide"
set "Item.PanelIcon=Value|0|Control Panel|Keep the classic Windows controls a click away.|!Icons!|{5399E694-6CE5-4D6C-8FCE-1D8870FDCBA0}|REG_DWORD|0x0 Show|0x1 Hide"

set "Page.Windows=Windows and alerts|WindowShake ClipHistory Toasts LockToasts NotifySound"
if !Windows! equ 11 set "Page.Windows=Windows and alerts|Snap WindowShake ClipHistory Toasts LockToasts CopyDetails NotifySound"
set "Item.Snap=Value|0|Snap layouts|Preview layouts when you hover over the maximize button.|!Advanced!|EnableSnapAssistFlyout|REG_DWORD|0x1 On|0x0 Off"
set "Item.WindowShake=Value|0|Title bar shake|Stop a quick shake from minimizing your other windows.|!Advanced!|DisallowShaking|REG_DWORD|0x1 Block|0x0 Allow"
set "Item.ClipHistory=Value|1|Clipboard history|Hit Win + V to see your clips. Turning this off can wipe them.|HKCU\Software\Microsoft\Clipboard|EnableClipboardHistory|REG_DWORD|0x0 Off|0x1 On"
set "Item.Toasts=Value|1|Notification banners|Turning banners off can make you miss important alerts.|!User!\PushNotifications|ToastEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.LockToasts=Value|1|Lock screen notifications|Keep private messages off your locked screen.|!User!\PushNotifications|LockScreenToastEnabled|REG_DWORD|0x0 Off|0x1 On"

set "Item.Games=Group|0|Gaming and graphics|Dial in your rig for games, clips, and smoother motion.|Gaming Video Gpu"
set "Page.Gaming=Games and clips|GameMode Controller Recording Capture GameBarSet Dvr GamePolicy"
set "Item.GameMode=Value|0|Game Mode|Give games priority. Check your frame times to see if it helps.|!GameBar!|AutoGameModeEnabled|REG_DWORD|0x1 On|0x0 Off"
set "Item.Controller=Value|0|Game Bar controller button|Choose if the Xbox button opens Game Bar. Win + G still works.|!GameBar!|UseNexusForGameBarEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.Recording=Value|1|Background recording|Turn it off to save resources. You'll lose instant replays.|!User!\GameDVR|HistoricalCaptureEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.Capture=Value|1|Game captures|Turning this off stops Windows from saving game clips.|!User!\GameDVR|AppCaptureEnabled|REG_DWORD|0x0 Off|0x1 On"

set "Item.Dvr=Value|1|Game DVR|Enable or disable the user capture engine. This keeps Game Bar.|HKCU\System\GameConfigStore|GameDVR_Enabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.GamePolicy=Value|1|Game recording policy|Allow or block game capture for all users on Windows 10.|!Policy!\GameDVR|AllowGameDVR|REG_DWORD|0x0 Off|0x1 On - allow"
set "Item.ClipAudio=Value|1|Capture game audio|Add game sound to recordings. Audio capture uses extra space.|!User!\GameDVR|AudioCaptureEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.ClipMic=Value|1|Microphone in clips|On can record your voice. Microphone permission still applies.|!User!\GameDVR|MicrophoneCaptureEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.ClipCursor=Value|0|Mouse cursor in clips|Show or hide your pointer in Game Bar recordings.|!User!\GameDVR|CursorCaptureEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.Displays=Read|0|Display mode|Check the current Windows resolution and reported refresh rate."
set "Item.Devices=Read|0|Device issues|Check Windows device status codes without opening Device Manager."
set "Item.Reliability=Read|0|Recent app crashes|See the most recent application error events on this PC."
set "Page.Video=Recording options|ClipAudio ClipMic ClipCursor"
if !Windows! equ 11 set "Page.Gaming=Games and clips|GameMode Controller Recording Capture GameBarSet Dvr"

set "Page.Gpu=Graphics and drivers|Adapters Displays Devices Reliability"
if !Build! geq 19041 set "Page.Gpu=Graphics and drivers|Scheduling Adapters Displays Devices Reliability"
set "Item.Scheduling=Value|2|Hardware GPU scheduling|Needs driver support and a restart. Can hurt frame pacing.|!Control!\GraphicsDrivers|HwSchMode|REG_DWORD|0x1 Off|0x2 On"
set "Item.Adapters=Read|0|Graphics cards and drivers|Check local AMD, Intel, NVIDIA, and other driver entries."

set "PrivacyTabs=Suggestions Activity Rights Browser Search"
if defined Business set "PrivacyTabs=!PrivacyTabs! Cloud"
if !Windows! equ 11 set "PrivacyTabs=!PrivacyTabs! Intelligence"
set "Item.Privacy=Group|0|Privacy and AI|Cut back on ads and see what Windows and Edge can access.|!PrivacyTabs!"
set "Page.Suggestions=Cut the ad noise|AdId Tailored Tips Welcome Suggestions SetupTips SilentApps"
set "Item.AdId=Value|1|Advertising ID|Turning this off resets your current advertising ID.|!User!\AdvertisingInfo|Enabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.Tailored=Value|1|Personalized offers|On lets Windows use diagnostic data for personalized offers.|!User!\Privacy|TailoredExperiencesWithDiagnosticDataEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.Tips=Value|0|Windows tips|Ditch the pop-up tips while you're getting stuff done.|!Content!|SubscribedContent-338389Enabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.Welcome=Value|0|Welcome screen after updates|Skip the tour after a big Windows update.|!Content!|SubscribedContent-310093Enabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.Suggestions=Value|0|Suggested apps|Get fewer app promos in the classic Start menu.|!Content!|SystemPaneSuggestionsEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.SetupTips=Value|0|Finish setting up your PC|Skip the reminders to sign up for more Microsoft services.|!User!\UserProfileEngagement|ScoobeSystemSettingEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.SilentApps=Value|1|Automatic app suggestions|Limit promoted app installs. Store updates stay on.|!Content!|SilentInstalledAppsEnabled|REG_DWORD|0x0 Off|0x1 On - allow"

set "Page.Activity=History and diagnostics|Diagnostics Feedback Activities History AppTracking TextInput InkInput"
set "Item.Diagnostics=Value|1|Windows diagnostic data|Required is the Pro minimum. Optional shares more usage data.|!Policy!\DataCollection|AllowTelemetry|REG_DWORD|0x1 Required|0x3 Optional"
if defined Business set "Item.Diagnostics=Value|2|Windows diagnostic data|Off stops Windows diagnostic data. Other services still connect.|!Policy!\DataCollection|AllowTelemetry|REG_DWORD|0x1 Required|0x3 Optional|0x0 Off"
if defined Business if !Build! lss 19041 set "Item.Diagnostics=Value|2|Windows diagnostic data|Security is the lowest diagnostic level on this build.|!Policy!\DataCollection|AllowTelemetry|REG_DWORD|0x1 Required|0x3 Optional|0x0 Security"
set "Item.Activities=Value|1|Activity sharing|Blocking this can stop apps from picking up where you left off.|!Policy!\System|PublishUserActivities|REG_DWORD|0x0 Off|0x1 On - allow"

set "SearchList=ExplorerHistory SearchCloud SearchLocation ClipSync"
if !Build! geq 19044 set "SearchList=!SearchList! SearchHighlights"
if !Build! geq 22621 set "SearchList=!SearchList! Recommended"
set "Item.ClipSync=Value|1|Clipboard sync|Allow lets you opt into sync. Off keeps copies on this device.|!Policy!\System|AllowCrossDeviceClipboard|REG_DWORD|0x0 Off|0x1 On - allow"
set "Page.Search=Windows Search|!SearchList!"
set "Item.SearchCloud=Value|1|Cloud search|Turning this off can hide OneDrive and SharePoint results.|!Policy!\Windows Search|AllowCloudSearch|REG_DWORD|0x0 Off|0x1 On - allow"
set "Item.SearchLocation=Value|1|Location in search|Local search results may be less relevant without your location.|!Policy!\Windows Search|AllowSearchToUseLocation|REG_DWORD|0x0 Off|0x1 On - allow"
set "Item.SearchHighlights=Value|1|Search highlights|Clear trending content out of the search box.|!Policy!\Windows Search|EnableDynamicContentInWSB|REG_DWORD|0x0 Off|0x1 On"
set "Item.Recommended=Value|1|Recommended files in Start|Hide recommendations. Results depend on your Start layout.|!UserPolicy!\Explorer|HideRecommendedSection|REG_DWORD|0x1 Hide|0x0 Show"
set "Item.ExplorerHistory=Value|1|Explorer search history|Block past searches from showing up. Web results may change too.|!UserPolicy!\Explorer|DisableSearchBoxSuggestions|REG_DWORD|0x1 Off|0x0 On"
set "Item.AppTracking=Value|1|Frequently used apps|Stop Windows from ranking apps by how often you open them.|!Advanced!|Start_TrackProgs|REG_DWORD|0x0 Off|0x1 On"
set "Item.TextInput=Value|1|Typing personalization|Limit what Windows learns. Text predictions may be less useful.|HKCU\Software\Microsoft\InputPersonalization|RestrictImplicitTextCollection|REG_DWORD|0x1 Off|0x0 On - allow"
set "Item.InkInput=Value|1|Handwriting personalization|Limit what Windows learns from your pen strokes.|HKCU\Software\Microsoft\InputPersonalization|RestrictImplicitInkCollection|REG_DWORD|0x1 Off|0x0 On - allow"

set "Item.Feedback=Value|1|Feedback prompts|Choose whether Windows can ask you for feedback.|!Policy!\DataCollection|DoNotShowFeedbackNotifications|REG_DWORD|0x1 Off|0x0 On"
set "Item.History=Value|1|Activity feed|Controls the activity feed on supported Windows versions.|!Policy!\System|EnableActivityFeed|REG_DWORD|0x0 Off|0x1 On"
set "Item.EdgeMetrics=Value|1|Edge personalization|Allow browsing data to be used for personalized experiences.|!Edge!|PersonalizationReportingEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.EdgeAiAccess=Value|1|Copilot for work|Allow page context in Edge with enterprise data protection.|!Edge!|EdgeEntraCopilotPageContext|REG_DWORD|0x0 Off|0x1 On - allow"
set "Item.Recall=Value|2|Recall snapshots|Off can delete snapshots. Allow still needs personal consent.|!Policy!\WindowsAI|DisableAIDataAnalysis|REG_DWORD|0x1 Off|0x0 On - allow"
set "Item.ClickToDo=Value|1|Click to Do|Preview policy. Other builds may ignore this on Copilot+ PCs.|!UserPolicy!\WindowsAI|DisableClickToDo|REG_DWORD|0x1 Off|0x0 On - allow"
set "Item.Location=Value|1|Location|Blocking this can affect Maps and weather apps.|!Policy!\AppPrivacy|LetAppsAccessLocation|REG_DWORD|0x2 Off|0x0 On - per app"
set "Item.Microphone=Value|1|Microphone|Blocking this can mute calls in Windows apps.|!Policy!\AppPrivacy|LetAppsAccessMicrophone|REG_DWORD|0x2 Off|0x0 On - per app"
set "Item.Camera=Value|1|Camera|Blocking this can break video calls in Windows apps.|!Policy!\AppPrivacy|LetAppsAccessCamera|REG_DWORD|0x2 Off|0x0 On - per app"
set "Item.Contacts=Value|1|Contacts|Blocking this can hide contacts from mail and chat apps.|!Policy!\AppPrivacy|LetAppsAccessContacts|REG_DWORD|0x2 Off|0x0 On - per app"
set "Item.Calendar=Value|1|Calendar|Blocking calendar access can break event sync.|!Policy!\AppPrivacy|LetAppsAccessCalendar|REG_DWORD|0x2 Off|0x0 On - per app"
set "Item.AccountInfo=Value|1|Account info|Control Windows app access to your account details.|!Policy!\AppPrivacy|LetAppsAccessAccountInfo|REG_DWORD|0x2 Off|0x0 On - per app"
set "Item.NotificationsAccess=Value|1|Notifications access|Control which Windows apps can read your notifications.|!Policy!\AppPrivacy|LetAppsAccessNotifications|REG_DWORD|0x2 Off|0x0 On - per app"
set "Page.Rights=Windows app permissions|Location Microphone Camera Contacts Calendar AccountInfo NotificationsAccess"

set "Page.Browser=Microsoft Edge|EdgeStartup EdgeBackground EdgeContext EdgeSidebar EdgeModel EdgeMetrics"
set "Item.EdgeStartup=Value|1|Startup boost|Let Edge sit out startup. The first launch might take longer.|!Edge!|StartupBoostEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.EdgeBackground=Value|1|Edge in the background|Extensions may miss alerts after you close Edge.|!Edge!|BackgroundModeEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.EdgeContext=Value|1|Copilot page access|Entra profiles only. Enterprise data protection has its own rule.|!Edge!|CopilotPageContext|REG_DWORD|0x0 Off|0x1 On - allow"
set "Item.EdgeSidebar=Value|1|Edge sidebar|Hiding the sidebar takes its other tools with it.|!Edge!|HubsSidebarEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.EdgeModel=Value|2|Local AI model|Block it and Edge deletes the model. You'll need to redownload it.|!Edge!|GenAILocalFoundationalModelSettings|REG_DWORD|0x1 Off|0x0 On - allow"

set "CloudList=WebResults ConsumerFeatures SpotlightSettings"
if !Windows! equ 11 set "CloudList=!CloudList! ConsumerAds"
set "Page.Cloud=Enterprise and Education|!CloudList!"
set "Item.WebResults=Value|1|Web results in search|Keep web results out of Windows Search.|!Policy!\Windows Search|ConnectedSearchUseWeb|REG_DWORD|0x0 Off|0x1 On - allow"
set "Item.ConsumerFeatures=Value|1|Promoted apps|Cut back on automatic app suggestions and recommendations.|!Policy!\CloudContent|DisableWindowsConsumerFeatures|REG_DWORD|0x1 Off|0x0 On - allow"
set "Item.SpotlightSettings=Value|1|Spotlight in Settings|Hide Windows Spotlight suggestions in Settings.|!UserPolicy!\CloudContent|DisableWindowsSpotlightOnSettings|REG_DWORD|0x1 Off|0x0 On"
set "Item.ConsumerAds=Value|1|Account-based content|Swap personalized cloud content for the standard version.|!Policy!\CloudContent|DisableConsumerAccountStateContent|REG_DWORD|0x1 Off|0x0 On"

set "AiList=EdgeAiAccess"
if !Build! geq 22621 set "AiList=!AiList! NotepadAi ImageCreator Fill"
if !Build! geq 26100 set "AiList=!AiList! Cocreator Recall ClickToDo"
set "Page.Intelligence=Windows AI|!AiList!"
set "Item.NotepadAi=Value|1|AI in Notepad|Allow or block AI in Notepad 11.2503.16 or later.|HKLM\SOFTWARE\Policies\WindowsNotepad|DisableAIFeatures|REG_DWORD|0x1 Off|0x0 On - allow"
set "Item.ImageCreator=Value|1|Paint Image Creator|Allow or block online image generation in recent Paint versions.|!Paint!|DisableImageCreator|REG_DWORD|0x1 Off|0x0 On - allow"
set "Item.Fill=Value|1|Generative fill|Allow or block AI fill in supported versions of Paint.|!Paint!|DisableGenerativeFill|REG_DWORD|0x1 Off|0x0 On - allow"
set "Item.Cocreator=Value|1|Paint Cocreator|Allow or block the drawing assistant on supported Copilot+ PCs.|!Paint!|DisableCocreator|REG_DWORD|0x1 Off|0x0 On - allow"

set "Item.Energy=Group|0|Power and network|Balance speed and battery life. Keep tabs on update traffic.|Profiles Sleep Timers Traffic Updates"
set "Item.ScreenAc=Timer|1|Screen off on AC|Set the active plan's display timeout when plugged in.|monitor-timeout-ac|10 10 min|20 20 min|60 1 hour"
set "Item.ScreenDc=Timer|1|Screen off on battery|Pick a shorter timeout to save battery.|monitor-timeout-dc|2 2 min|5 5 min|10 10 min"
set "Item.SleepAc=Timer|1|Sleep on AC|Set idle sleep when plugged in. Sleep can interrupt downloads.|standby-timeout-ac|15 15 min|30 30 min|60 1 hour"
set "Item.SleepDc=Timer|1|Sleep on battery|Set idle sleep on battery. Sleep can interrupt downloads.|standby-timeout-dc|5 5 min|15 15 min|30 30 min"
set "Item.Delivery=Read|0|Update traffic|Check active Delivery Optimization downloads in this window."
set "Item.NetworkStatus=Read|0|Connection status|See interface names, link types, and connection status."
set "Item.Connections=Read|0|Network adapter speeds|Check the current speed and state of your network adapters."
set "Item.Wifi=Read|0|Wi-Fi signal|Check signal strength and link speed on connected Wi-Fi."
set "Item.UpdateHistory=Read|0|Installed Windows fixes|See recent hotfix IDs and install dates."
set "Item.CacheAge=Value|1|Update cache lifetime|Shorter retention can mean more downloads on your network.|!Policy!\DeliveryOptimization|DOMaxCacheAge|REG_DWORD|0x15180 1 day|0x3f480 3 days|0x93a80 7 days"
set "Item.CacheShare=Value|1|Update cache size|Limit the update cache to a share of available disk space.|!Policy!\DeliveryOptimization|DOMaxCacheSize|REG_DWORD|0x5 5 percent|0xa 10 percent|0x14 20 percent"
set "Item.DownloadCap=Value|1|Background download limit|Lower limits can slow updates while leaving room for other apps.|!Policy!\DeliveryOptimization|DOPercentageMaxBackgroundBandwidth|REG_DWORD|0x0 Dynamic|0xa 10 percent|0x19 25 percent"
set "Page.Profiles=Power plans|Plans Balanced HighPerformance Saver Throttling"
set "Item.Plans=Read|0|Power plans|See what's available. The star marks your current plan."
set "Item.Balanced=Run|1|Switch to Balanced|Use the stock balanced plan and keep your custom plans.|powercfg.exe /setactive 381b4222-f694-41f0-9685-ff5bb260df2e"
set "Item.HighPerformance=Run|1|Switch to High performance|Expect more heat, fan noise, and power use if available.|powercfg.exe /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c"
set "Item.Saver=Run|1|Switch to Power saver|Trade a little speed for battery life if this plan's available.|powercfg.exe /setactive a1841308-3541-4fab-bc81-f71556f20b4a"
set "Item.Throttling=Value|2|Power throttling|Without limits, background apps can drain your battery fast.|!Control!\Power\PowerThrottling|PowerThrottlingOff|REG_DWORD|0x1 Off|0x0 On"

set "Page.Sleep=Sleep and fast startup|SleepStates FastStart HibernateOff HibernateOn LastWake Requests"
set "Item.SleepStates=Read|0|Available sleep modes|See which sleep states your hardware supports."
set "Item.FastStart=Value|1|Fast startup|Switching this off can make a cold start take longer.|!Control!\Session Manager\Power|HiberbootEnabled|REG_DWORD|0x0 Off|0x1 On"
set "Item.HibernateOff=Admin|2|Turn off hibernation|No fast startup or hybrid sleep. Power loss can wipe unsaved work.|powercfg.exe /hibernate off"
set "Item.HibernateOn=Admin|1|Turn on hibernation|Windows needs disk space for the hibernation file again.|powercfg.exe /hibernate on"
set "Item.LastWake=Read|0|What woke your PC?|See what pulled your PC out of sleep last time."
set "Item.Requests=Inspect|0|What's keeping your PC awake?|See which apps, services, or drivers are blocking sleep."

set "Page.Timers=Screen and sleep timers|ScreenAc ScreenDc SleepAc SleepDc"
set "Page.Traffic=Connections and downloads|Peers Delivery NetworkStatus Connections DnsCache Wifi SmartDns"
set "Item.Peers=Value|1|Share updates with other PCs|Blocking peer downloads can use more of your internet data.|!Policy!\DeliveryOptimization|DODownloadMode|REG_DWORD|0x0 HTTP only|0x1 Local network"
set "Item.DnsCache=Admin|1|Flush the DNS cache|Clear stale addresses. Your next lookup might take longer.|ipconfig.exe /flushdns"

set "Page.Updates=Update delivery|UpdateHistory CacheAge CacheShare DownloadCap"
set "Item.SmartDns=Value|2|Parallel name resolution|Changing lookup order can mess with VPNs and name resolution.|HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient|DisableSmartNameResolution|REG_DWORD|0x1 Limit|0x0 Allow"

set "Item.Apps=Group|0|Apps and storage|Drop apps you don't use and see what's eating your space.|Software Packages Services Storage Drives"
set "Item.Installed=Read|0|Installed Store apps|List packages for your account and check their versions."
set "Item.Programs=Read|0|Desktop programs|Check names and versions of registered desktop programs."
set "Item.IndexSize=Inspect|0|Search index size|Check the main Windows Search database size in MB."
set "Item.StoragePanel=Read|0|Storage breakdown|See free and total space on mounted drives in GB."
set "Item.DiskSense=Value|2|Storage Sense|Automatic cleanup can remove files under existing cleanup rules.|!Policy!\StorageSense|AllowStorageSenseGlobal|REG_DWORD|0x0 Off|0x1 On"
set "Item.Temporary=Value|2|Temporary file cleanup|Let Storage Sense remove temporary files that apps aren't using.|!Policy!\StorageSense|AllowStorageSenseTemporaryFilesCleanup|REG_DWORD|0x0 Off|0x1 On"
set "Item.Cadence=Value|1|Storage Sense schedule|Choose when automatic cleanup runs if Storage Sense is on.|!Policy!\StorageSense|ConfigStorageSenseGlobalCadence|REG_DWORD|0x0 Low space|0x7 Weekly|0x1e Monthly"
set "Item.DriveHealth=Read|0|Drive health|Check device health and media type as reported by Windows."
set "Page.Software=Installed software|Installed Programs StoreLookup"
set "Item.StoreLookup=Value|1|Store in Open with|Hide the Store lookup for file types Windows doesn't recognize.|!UserPolicy!\Explorer|NoUseStoreOpenWith|REG_DWORD|0x1 Hide|0x0 Show"

set "Item.Weather=Remove|2|Remove Weather|Uninstall for your account. Saved locations may be lost.|Microsoft.BingWeather_8wekyb3d8bbwe"
set "Item.News=Remove|2|Remove News|Uninstall for your account. Local data may be lost.|Microsoft.BingNews_8wekyb3d8bbwe"
set "Item.Solitaire=Remove|2|Remove Solitaire Collection|Back up local saves before a reset or uninstall.|Microsoft.MicrosoftSolitaireCollection_8wekyb3d8bbwe"
set "Item.Clipchamp=Remove|2|Remove Clipchamp|Back up projects and media first. Local files can be lost.|Clipchamp.Clipchamp_yxz26nhyzhsrt"
set "Item.Teams=Remove|2|Remove Microsoft Teams|Removing Teams can disrupt meetings and notifications.|MSTeams_8wekyb3d8bbwe"
set "Item.Xbox=Remove|2|Remove Xbox app|Removing the app can mess with Game Pass and game management.|Microsoft.GamingApp_8wekyb3d8bbwe"
set "Item.Phone=Remove|2|Remove Phone Link|Uninstalling cuts off features that connect your phone.|Microsoft.YourPhone_8wekyb3d8bbwe"
set "Page.Packages=Remove Store apps|Weather News Solitaire Clipchamp Teams Xbox Phone"

set "Page.Services=Services and tasks|ServiceStatus Tasks IndexSize"
set "Item.ServiceStatus=Read|0|Check optional services|Review startup modes and status for all Windows services."
set "Item.Tasks=Read|0|Scheduled tasks|Check tasks and their next runs. Hit Q to close the list."

set "Page.Storage=Free up space|StoragePanel DiskSense Temporary Cadence ComponentSize ComponentClean"
if !Build! lss 18362 set "Page.Storage=Free up space|StoragePanel ComponentSize ComponentClean"
set "Item.ComponentSize=Inspect|0|Analyze the component store|See if Windows recommends a cleanup before you run one."
set "Item.ComponentClean=Admin|2|Clean old Windows components|DISM removes replaced components without the 30-day grace period.|Dism.exe /Online /Cleanup-Image /StartComponentCleanup /English"

set "Page.Drives=Drive maintenance|FreeSpace Analyze Optimize DriveHealth"
set "Item.FreeSpace=Inspect|0|Free space|Check the space left on your Windows drive in bytes."
set "Item.Analyze=Inspect|0|Analyze the Windows drive|Check if your Windows drive needs any work."
set "Item.Optimize=Admin|1|Optimize the Windows drive|Windows picks the right method. Expect extra disk activity.|defrag.exe !SystemDrive! /O /U"

set "Item.Health=Group|0|System and repair|Check your specs, track down bugs, and fix busted files.|Overview Check Advanced Recovery"
set "Item.SystemSecurity=Read|0|Protection status|Check antivirus status and definition dates without changes."
set "Item.Uptime=Read|0|Uptime|See how long Windows has been running since the last boot."
set "Item.Clock=Read|0|Time sync status|Check which source Windows uses to keep your clock in sync."
set "Item.Languages=Read|0|Language settings|Check display language, regional formats, and input languages."
set "Item.Protection=Admin|1|Create a restore point|Runs first. Requires System Protection. Windows limits frequency.|Checkpoint"
set "Item.RestoreList=Inspect|0|Restore points|Check the latest restore points saved by Windows."
set "Page.Overview=Under the hood|Dashboard SystemInfo SystemSecurity Uptime"
set "Item.Dashboard=Read|0|Your rig at a glance|Check Windows, CPU, graphics, RAM, and free space."
set "Item.SystemInfo=Read|0|System report|Get the full local rundown. Hit Q to close the list."
set "Page.Check=Scan and repair|CheckImage ScanImage CheckFiles RepairImage RepairFiles"
set "Item.CheckImage=Inspect|0|Quick image check|See if Windows has already flagged damage to the system image."
set "Item.ScanImage=Inspect|0|Deep image scan|Scan the component store without repairs. This can take a while."
set "Item.CheckFiles=Inspect|0|Check system files|Verify protected files without changing them."
set "Item.RepairImage=Admin|2|Repair the Windows image|DISM replaces components and may download files from Windows Update.|Dism.exe /Online /Cleanup-Image /RestoreHealth /English"
set "Item.RepairFiles=Admin|2|Repair system files|SFC replaces damaged files. Check the Windows image first.|sfc.exe /scannow"

set "Page.Advanced=Advanced settings|LongPaths Verbose Clock Languages LoginNumLock"
set "Item.LongPaths=Value|1|Long file paths|Works in compatible apps. Older ones can still hit the limit.|!Control!\FileSystem|LongPathsEnabled|REG_DWORD|0x1 On|0x0 Off"
set "Item.Verbose=Value|1|Detailed startup messages|See more of what's going on during sign-in and shutdown.|HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System|VerboseStatus|REG_DWORD|0x1 On|0x0 Off"
set "Item.LoginNumLock=Value|1|Num Lock at sign-in|Sets the number pad before login. Firmware can override it.|HKU\.DEFAULT\Control Panel\Keyboard|InitialKeyboardIndicators|REG_SZ|2 On|0 Off"

set "Page.Recovery=Backup and recovery|Protection RestoreList SessionLog"
set "Item.SessionLog=Read|0|Session history|Review every change and command result from this session."

set "Jobs=Balanced HighPerformance Saver HibernateOn HibernateOff ScreenAc ScreenDc SleepAc SleepDc DnsCache RepairImage RepairFiles ComponentClean Optimize Weather News Solitaire Clipchamp Teams Xbox Phone"
for %%I in (Protection !Jobs!) do (
    set "Pending.%%I="
    set "Saved.%%I="
    set "Hive.%%I="
    set "Unavailable.%%I="
)
set "Values="
for %%S in (!Sections!) do for /f "tokens=5 delims=|" %%T in ("!Item.%%S!") do (
    for %%U in (%%T) do for /f "tokens=2 delims=|" %%V in ("!Page.%%U!") do (
        for %%W in (%%V) do for /f "tokens=1,5 delims=|" %%X in ("!Item.%%W!") do if "%%X"=="Value" (
            set "Values=!Values! %%W"
            set "Pending.%%W="
            set "Unavailable.%%W="
            set "Location=%%Y"
            set "Hive.%%W=!Location:~0,4!"
            if "%%W"=="LoginNumLock" set "Hive.%%W=HKLM"
        )
    )
)
set "Changes=Protection!Values! !Jobs!"
if /i "!EditionID:~0,4!"=="Core" for %%I in (!ProOnly!) do set "Unavailable.%%I=1"
set "Code=0"
set "LogSize=0"
set "Notice="
set "Group=Home"
set "Tab=1"
set "Slice=1"
set "Mode=Browse"
if not defined WT_SESSION if not defined TERM_PROGRAM if exist "!Keyboard!" "!Keyboard!" -NoLogo -NoProfile -Command "$ErrorActionPreference='Stop'; if ([Console]::IsOutputRedirected) { exit }; $Width=[Math]::Min(80,[Console]::LargestWindowWidth); $Height=[Math]::Min(24,[Console]::LargestWindowHeight); if ($Width -gt 0 -and $Height -gt 0) { [Console]::SetWindowSize($Width,$Height); if ($env:PrivateWindow) { $Row=[Math]::Min(([Console]::CursorTop - [Console]::WindowTop),($Height - 1)); [Console]::SetWindowPosition(0,0); [Console]::SetCursorPosition(0,[Math]::Max(0,$Row)); [Console]::SetBufferSize($Width,$Height) } elseif ([Console]::WindowLeft -gt 0) { [Console]::SetWindowPosition(0,[Console]::WindowTop) } }" 2>nul

:Refresh
set "LastPage="
for %%I in (!Values!) do set "Saved.%%I="
for %%H in (HKCU HKLM) do (
    for /f "tokens=1,3" %%U in ('reg.exe query "%%H\Software\PerfectWindows11\Undo" 2^>nul ^| findstr.exe /x /r /i /c:" *[a-z][a-z]* *REG_SZ *[a-z0-9][a-z0-9]*_[a-z0-9][a-z0-9]*"') do (
        if "!Hive.%%U!"=="%%H" set "Saved.%%U=%%V"
    )
)

:Menu
set "BackKey=0"
if defined Pointer set "BackKey=Esc"
set "Plan="
set "Backups="
set "Warnings=0"
set "PlanSize=0"
set "SavedSize=0"
set "JobCount=0"
for %%I in (!Changes!) do (
    if defined Pending.%%I (
        if not defined Hive.%%I set /a JobCount+=1
        set "Plan=!Plan! %%I"
        set /a PlanSize+=1
        for /f "tokens=2 delims=|" %%R in ("!Item.%%I!") do if %%R gtr 0 set /a Warnings+=1
    )
    if defined Saved.%%I (
        set "Backups=!Backups! %%I"
        set /a SavedSize+=1
    )
)
set "Tabs=Home"
set "Parent="
if not "!Group!"=="Home" for %%G in (!Group!) do for /f "tokens=3,5 delims=|" %%A in ("!Item.%%G!") do (
    set "Parent=%%A   !Line!/  !Ink!"
    set "Tabs=%%B"
)
set "Pages=0"
set "Skip=0"
set "Dots="
if "!Mode!"=="Browse" (
    set "Position=!Tab!"
    for %%T in (!Tabs!) do (
        set /a Pages+=1
        if !Pages! equ !Tab! for /f "tokens=1,2 delims=|" %%A in ("!Page.%%T!") do (
            set "Heading=!Parent!%%A"
            set "Rows=%%B"
        )
    )
) else (
    if "!Mode!"=="Plan" (
        set "Rows=!Plan!"
        set "Heading=Your plan   !Line!/  !Gold!!Warnings! flagged"
        set /a "Pages=(PlanSize+6)/7"
    ) else (
        set "Rows=!Backups!"
        set "Heading=Restore   !Line!/  !Gray!Original values"
        set /a "Pages=(SavedSize+6)/7"
    )
    if !Pages! lss 1 set "Pages=1"
    if !Slice! gtr !Pages! set "Slice=!Pages!"
    set "Position=!Slice!"
    set /a "Skip=(Slice-1)*7"
)
if !Pages! gtr 1 for /l %%I in (1,1,!Pages!) do (
    if %%I equ !Position! (set "Dots=!Dots!!Mint!-") else set "Dots=!Dots!!Line!-"
)
set "Frame=    !Brand!  !Status!  !Line!/  !Mint!Plan !PlanSize!!Reset!"
set "Rule=    !Line!!Bar!!Reset!"
set "Reload="
if not "!LastPage!"=="!Mode!.!Group!.!Tab!" (
    set "LastPage=!Mode!.!Group!.!Tab!"
    set "Reload=1"
)
if not defined Escape cls
if !Motion! equ 1 if defined Reload echo(!Top!!Escape![3B!End!
echo(!Top!!Clear!
echo(!Clear!!Frame!
echo(!Clear!!Rule!
echo(!Clear!    !Ink!!Heading!    !Dots!!Reset!
echo(!Clear!
if not "!PageFocus!"=="!Mode!.!Group!.!Position!" (
    set "Focus=1"
    if "!Mode!"=="Browse" for %%G in (!Group!.!Tab!) do if defined Spot.%%G set "Focus=!Spot.%%G!"
    set "PageFocus=!Mode!.!Group!.!Position!"
)
set "Count=0"
set "Index=0"
set /a Limit=Skip+7
for %%Z in (!Rows!) do (
    set /a Index+=1
    if !Index! gtr !Skip! if !Index! leq !Limit! for /f "tokens=1-10 delims=|" %%A in ("!Item.%%Z!") do (
        set /a Count+=1
        set "Pick.!Count!=%%Z"
        set "Label=%%C!Pad!"
        set "Info=%%D"
        set "Tag=            "
        if %%B equ 1 set "Tag=!Gold!!Warning! Heads up  "
        if %%B equ 2 set "Tag=!Gold!!Warning! HIGH RISK "
        set "Badge=!Blue!Open  !Arrow!"
        if "%%A"=="Group" set "Badge=!Blue!Explore  !Arrow!"
        if "%%A"=="Value" (
            if defined Reload if "!Mode!"=="Browse" (
                set "Live.%%Z="
                set "Raw="
                for /f "tokens=1,2,3" %%U in ('reg.exe query "%%E" /v "%%F" 2^>nul') do if /i "%%U"=="%%F" if "%%V"=="%%G" set "Raw=%%W"
                if /i "%%F"=="InitialKeyboardIndicators" (
                    if "!Raw!"=="2147483648" set "Raw=0"
                    if "!Raw!"=="2147483650" set "Raw=2"
                )
                if defined Raw (
                    for /f "tokens=1,*" %%L in ("%%H") do if /i "!Raw!"=="%%L" set "Live.%%Z=%%M"
                    for /f "tokens=1,*" %%L in ("%%I") do if /i "!Raw!"=="%%L" set "Live.%%Z=%%M"
                    for /f "tokens=1,*" %%L in ("%%J") do if /i "!Raw!"=="%%L" set "Live.%%Z=%%M"
                )
            )
            set "Badge=!Gray!Edit"
            if defined Live.%%Z set "Badge=!Gray!= !Live.%%Z!"
            if "!Hive.%%Z!"=="HKLM" if !Admin! equ 0 set "Badge=!Blue!Admin"
            if defined Unavailable.%%Z set "Badge=!Gray!Pro or higher"
            if defined Saved.%%Z if not defined Live.%%Z set "Badge=!Blue!Backed up"

        )
        if "%%A"=="Read" set "Badge=!Gray!View"
        if "%%A"=="Inspect" set "Badge=!Blue!Admin"
        if "%%A"=="Run" set "Badge=!Blue!Queue"
        if "%%A"=="Admin" set "Badge=!Blue!Queue"
        if "%%A"=="Admin" if !Admin! equ 0 set "Badge=!Gold!Admin"
        if "%%A"=="Bundle" set "Badge=!Mint!Preset"
        if "%%A"=="Timer" set "Badge=!Blue!Set timer"
        if "%%A"=="Remove" set "Badge=!Gold!Uninstall"
        if defined Pending.%%Z set "Badge=!Mint!* !Goal.%%Z!"
        if "!Mode!"=="Plan" (
            set "Change=!Preview.%%Z! !Arrow! !Goal.%%Z!"
            set "Badge=!Gray!!Preview.%%Z! !Mint!!Arrow! !Goal.%%Z!"
            if not "!Change:~23!"=="" set "Badge=!Mint!!Arrow! !Goal.%%Z!"
        )
        if "!Mode!"=="Undo" for /f "tokens=1,2 delims=_" %%X in ("!Saved.%%Z!") do (
            set "Badge=!Gray!%%Y !Blue!!Arrow! %%X"
        )
        set "Row.!Count!=!Ink!!Label:~0,35!"
        set "Lead=   !Chip! !Count! !Reset!  "
        if defined Pointer if !Count! equ !Focus! set "Lead= !Shade!!Mint! > !Count!   "
        echo(!Clear!!Lead!!Ink!!Label:~0,35!!Reset!!Tag!!Badge!!Reset!
        echo(!Clear!        !Gray!!Info:~0,68!!Reset!
    )
)
if !Count! equ 0 (
    if "!Mode!"=="Plan" (
        echo(!Clear!    !Ink!Nothing queued up yet.!Reset!
        echo(!Clear!    !Gray!Pick a setting, choose a value, then swing back here.!Reset!
    ) else (
        echo(!Clear!    !Ink!No backups here yet.!Reset!
        echo(!Clear!    !Gray!Once you apply a plan, your original settings show up here.!Reset!
    )
    set "Count=1"
    set "Pick.1="
)
echo(!Clear!
echo(!Clear!!Rule!
set "Nav=!Blue!0 !Gray!Back"
if !Pages! gtr 1 set "Nav=!Blue!A D !Gray!Page !Position!/!Pages!   !Nav!"
if defined Pointer (
    set "Nav=!Blue!Esc !Gray!Back"
    if !Pages! gtr 1 set "Nav=!Blue!L/R !Gray!Page !Position!/!Pages!   !Nav!"
)
if "!Mode!"=="Browse" (
    if !Pages! gtr 1 set "Nav=!Blue!T !Gray!Tabs   !Nav!"
    if "!Group!"=="Home" (
        set "Fx=off"
        if !Motion! equ 1 set "Fx=on"
        set "Nav=!Mint!S !Gray!Quick picks   !Blue!M !Gray!Motion !Fx!"
    )
    if defined Plan (
        echo(!Clear!    !Nav!   !Mint!E !Gray!Apply   !Blue!P !Gray!Plan   !Blue!R !Gray!Restore   !Blue!Q !Gray!Quit!Reset!
    ) else echo(!Clear!    !Nav!   !Mint!P !Gray!Plan !PlanSize!   !Blue!R !Gray!Restore !SavedSize!   !Blue!Q !Gray!Quit!Reset!
)
if not "!Mode!"=="Browse" (
    if not defined Rows (
        echo(!Clear!    !Nav!   !Blue!Q !Gray!Quit!Reset!
        set "Notice=!Gray!Hit 0 to get back to your settings."
    ) else if "!Mode!"=="Plan" (
        echo(!Clear!    !Nav!   !Mint!E !Gray!Apply   !Blue!L !Gray!Clear   !Blue!Q !Gray!Quit!Reset!
    ) else (
        set "Range=1"
        if !Count! gtr 1 set "Range=1-!Count!"
        echo(!Clear!    !Nav!   !Blue!!Range! !Gray!Pick one   !Gold!E !Gray!Review all!Reset!
    )
)
if defined Pointer if "!Mode!"=="Browse" if not defined Notice (
    set "Notice=!Blue!Up/Dn !Gray!Move    !Mint!Enter !Gray!Open    !Blue!F !Gray!Refresh    !Gold!!Warning! !Gray!Risk"
    if "!Group!"=="Home" set "Notice=!Blue!Up/Dn !Gray!Move    !Mint!Enter !Gray!Open    !Blue!1-7 !Gray!Jump straight in"
)
if "!Mode!"=="Browse" if not "!Group!"=="Home" if not defined Notice set "Notice=!Gray!= Current    !Mint!* !Gray!Queued    !Blue!F !Gray!Refresh    !Gold!!Warning! !Gray!Risk"
if not defined Notice set "Notice=!Gray!Pick a number. !Gold!!Warning! !Gray!Check the risks before you lock it in."
if "!Mode!"=="Plan" if defined Plan set "Notice=!Gray!Tap a number to drop a pick. Hit E to review the whole plan."
if defined Pointer (
    if not defined Rows set "Notice=!Gray!Hit Esc to go back."
    if defined Rows if "!Mode!"=="Plan" set "Notice=!Blue!Up/Dn !Gray!Move    !Mint!Enter !Gray!Remove    !Blue!E !Gray!Review plan"
    if defined Rows if "!Mode!"=="Undo" set "Notice=!Blue!Up/Dn !Gray!Move    !Mint!Enter !Gray!View backup    !Gold!E !Gray!Review all"
)
echo(!Clear!    !Notice!!Reset!!End!
set "Notice="
set "Actions=1234567AD0PRMQLEFTS"
if defined Pointer (
    set "Panel=Menu"
    set "ListSize=!Count!"
    if not defined Rows set "ListSize=0"
    "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
    set /a Reply=!ErrorLevel!-101
    set "Panel=Prompt"
    set "ListSize=0"
    if !Reply! lss 0 set "Pointer="
    if !Reply! gtr 138 set "Pointer="
    if not defined Pointer goto Menu
    set /a "Focus=Reply/20+1,Key=Reply-(Focus-1)*20+1"
    if "!Mode!"=="Browse" set "Spot.!Group!.!Tab!=!Focus!"
) else (
    choice.exe /n /c !Actions! >nul
    set "Key=!ErrorLevel!"
)
if !Key! gtr 19 goto Exit
if !Key! equ 19 (
    set "Group=Quick"
    set "Tab=1"
    set "Mode=Browse"
    goto Menu
)
if !Key! equ 18 (
    if not "!Mode!"=="Browse" goto Menu
    if !Pages! leq 1 goto Menu
    if not defined Escape cls
    echo(!Top!!End!
    echo(!Frame!
    echo(!Rule!
    echo(    !Ink!!Parent!Tabs!Reset!
    echo(
    set "Number=0"
    set "Keys=0"
    for %%T in (!Tabs!) do for /f "tokens=1,2 delims=|" %%A in ("!Page.%%T!") do (
        set /a Number+=1
        set "Keys=!Keys!!Number!"
        set "Mark="
        if !Number! equ !Tab! set "Mark=   !Mint!*"
        set "Row.!Number!=!Ink!%%A!Mark!"
        set "Lead=   !Chip! !Number! !Reset!  "
        if !Number! equ !Tab! if defined Pointer set "Lead= !Shade!!Mint! > !Number!   "
        echo(!Lead!!Ink!%%A!Mark!!Reset!
        for /f "tokens=1,2" %%C in ("%%B") do (
            for /f "tokens=3 delims=|" %%E in ("!Item.%%C!") do set "Example=%%E"
            if not "%%D"=="" for /f "tokens=3 delims=|" %%F in ("!Item.%%D!") do set "Example=!Example!  -  %%F"
            echo(        !Gray!!Example:~0,68!!Reset!
        )
    )
    echo(
    echo(!Rule!
    if defined Pointer (
        echo(    !Blue!Up/Dn !Gray!Move    !Mint!Enter !Gray!Open tab    !Blue!Esc !Gray!Back!Reset!
        set "Panel=Tabs"
        set "ListSize=!Number!"
        set "Actions=!Keys!"
        "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
        set /a Answer=!ErrorLevel!-101
        set "Panel=Prompt"
        set "ListSize=0"
        if !Answer! lss 0 set "Pointer="
    ) else (
        echo(    !Blue!0 !Gray!Back    !Mint!1-!Number! !Gray!Jump to a tab!Reset!
        choice.exe /n /c !Keys! >nul
        set /a Answer=!ErrorLevel!-1
    )
    if !Answer! geq 1 if !Answer! leq !Pages! set "Tab=!Answer!"
    goto Menu
)
if !Key! equ 17 goto Refresh
if !Key! lss 1 goto Exit
if !Key! leq 7 (
    if !Key! gtr !Count! goto Menu
    if "!Mode!"=="Browse" set "Spot.!Group!.!Tab!=!Key!"
    set "Focus=!Key!"
    for %%K in (!Key!) do set "Id=!Pick.%%K!"
    if not defined Id goto Menu
    if "!Mode!"=="Plan" (
        set "Pending.!Id!="
        goto Menu
    )
    set "Stage=Detail"
    goto Select
)
if !Key! leq 9 (
    if !Key! equ 8 (set /a Position-=1) else set /a Position+=1
    if !Position! gtr !Pages! set "Position=1"
    if !Position! lss 1 set "Position=!Pages!"
    if "!Mode!"=="Browse" (set "Tab=!Position!") else set "Slice=!Position!"
    goto Menu
)
if !Key! equ 10 (
    if "!Mode!"=="Browse" (
        set "Group=Home"
        set "Tab=1"
    )
    set "Mode=Browse"
    goto Menu
)
if !Key! equ 11 (
    set "Mode=Plan"
    set "Slice=1"
    goto Menu
)
if !Key! equ 12 (
    set "Mode=Undo"
    set "Slice=1"
    goto Refresh
)
if !Key! equ 13 (
    if defined Escape set /a Motion=1-Motion
    goto Menu
)
if !Key! equ 14 (
    if not defined Plan goto Exit
    set "PromptLine="
    if defined Escape set "PromptLine=!Escape![1A!Clear!"
    echo(!PromptLine!    !Gold!Drop your plan and quit?    N  No    Y  Yes!Reset!
    if defined Pointer (
        set "Actions=NY"
        "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
        set /a Reply=!ErrorLevel!-100
        if !Reply! lss 1 set "Pointer="
    ) else (
        choice.exe /n /c NY >nul
        set "Reply=!ErrorLevel!"
    )
    if !Reply! equ 2 goto Exit
    goto Menu
)
if !Key! equ 15 (
    if "!Mode!"=="Plan" for %%I in (!Changes!) do set "Pending.%%I="
    goto Menu
)
if not "!Mode!"=="Undo" (
    if not defined Plan goto Menu
    set "Queue=!Plan!"
    set "Stage=Apply"
    set "Total=!PlanSize!"
    set "Caution=!Warnings!"
) else (
    if not defined Backups goto Menu
    set "Queue=!Backups!"
    set "Stage=Restore"
    set "Total=!SavedSize!"
    set "Caution=!Total!"
)
goto Confirm

:Select
for %%Z in (!Id!) do for /f "tokens=1-10 delims=|" %%A in ("!Item.%%Z!") do (
    set "Kind=%%A"
    set "Risk=%%B"
    set "Label=%%C"
    set "Description=%%D"
    set "Target=%%E"
    set "Name=%%F"
    set "Format=%%G"
    set "Option.1=%%H"
    set "Option.2=%%I"
    set "Option.3=%%J"
    set "Hive=!Hive.%%Z!"
    set "Wanted=!Pending.%%Z!"
    set "Before=!Original.%%Z!"
    set "Saved=!Saved.%%Z!"
)
if "!Kind!"=="Group" (
    set "Group=!Id!"
    set "Tab=1"
    goto Menu
)
set "Scope=Just you"
set "Blocked="
if "!Hive!"=="HKLM" (
    set "Scope=Everyone on this PC"
    if !Admin! equ 0 set "Blocked=Run Perfect Windows 11 as administrator for this one."
)
if "!Kind!"=="Admin" if !Admin! equ 0 set "Blocked=Run Perfect Windows 11 as administrator for this one."
if "!Kind!"=="Inspect" if !Admin! equ 0 set "Blocked=Run Perfect Windows 11 as administrator for this one."
if "!Stage!"=="Detail" (
    if not defined Escape cls
    echo(!Top!!End!
    echo(!Frame!
    echo(!Rule!
    echo(
    echo(    !Ink!!Label!!Reset!
    echo(    !Gray!!Description!!Reset!
    echo(
    if !Risk! equ 1 echo(    !Gold!!Warning! Heads up    Check the trade-off before you go ahead.!Reset!
    if !Risk! equ 2 echo(    !Gold!!Warning! HIGH RISK    Back up your files before you go any further.!Reset!
)
if defined Unavailable.!Id! if not "!Mode!"=="Undo" set "Blocked=Windows Home doesn't support this policy."
if defined Blocked goto Failed
if "!Kind!"=="Read" goto Read
if "!Kind!"=="Inspect" goto Read
if "!Kind!"=="Bundle" goto Preset
if not "!Kind!"=="Value" goto Action
set "Store=!Hive!\Software\PerfectWindows11\Undo"
set "Pattern=0x[0-9a-f][0-9a-f]*"
if "!Format!"=="REG_SZ" set "Pattern=[0-9][0-9]*"
set "Record="
for /f "tokens=3" %%U in ('reg.exe query "!Store!" /v "!Id!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Id! *REG_SZ *!Pattern!_!Pattern!" /c:" *!Id! *REG_SZ *Missing_!Pattern!"') do set "Record=%%U"
if not defined Record (
    reg.exe query "!Store!" /v "!Id!" >nul 2>&1
    if not errorlevel 1 (
        set "Blocked=Can't read the backup. Nothing got overwritten."
        goto Failed
    )
)
if /i not "!Record!"=="!Saved!" goto Conflict
if defined Record if not "!Record:~21!"=="" goto Conflict
set "Verify=0"

:Probe
set "Now="
for /f "tokens=3" %%U in ('reg.exe query "!Target!" /v "!Name!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Name! *!Format! *!Pattern!"') do set "Now=%%U"
if not defined Now (
    reg.exe query "!Target!" /v "!Name!" >nul 2>&1
    if not errorlevel 1 (
        set "Blocked=Unexpected value or data type. Stopped here."
        goto Failed
    )
    set "Now=Missing"
)
if not "!Now:~10!"=="" (
    set "Blocked=That value is longer than expected. Stopped here."
    goto Failed
)
if !Verify! equ 1 goto Verified
if defined Record for /f "tokens=1,2 delims=_" %%U in ("!Record!") do (
    set "Previous=%%U"
    set "Applied=%%V"
    if not "!Previous:~10!"=="" goto Conflict
    if not "!Applied:~10!"=="" goto Conflict
)
if "!Name!"=="InitialKeyboardIndicators" if not "!Stage!"=="Restore" (
    if "!Now!"=="2147483648" set "Option.1=2147483650 On"
    if "!Now!"=="2147483650" set "Option.1=2147483650 On"
    if "!Option.1!"=="2147483650 On" (
        set "Option.2=2147483648 Off"
    ) else if not "!Now!"=="Missing" if not "!Now!"=="0" if not "!Now!"=="2" (
        set "Blocked=Other keyboard flags are set. Leaving Num Lock alone."
        goto Failed
    )
)
if "!Stage!"=="Apply" goto Apply
if "!Stage!"=="Restore" goto Restore
if "!Stage!"=="Preset" (
    if defined Record if /i not "!Now!"=="!Applied!" goto Conflict
    for %%K in (!PresetPick!) do for /f "tokens=1,*" %%L in ("!Option.%%K!") do (
        set "Proposed.!Id!=%%L"
        set "Caption.!Id!=%%M"
        set "Prior.!Id!=!Now!"
        set "PriorLabel.!Id!=!Now!"
        for %%Q in (1 2 3) do if defined Option.%%Q for /f "tokens=1,*" %%R in ("!Option.%%Q!") do if /i "%%R"=="!Now!" set "PriorLabel.!Id!=%%S"
    )
    goto PresetNext
)
echo(
set "DisplayValue=!Now!"
if "!Now!"=="Missing" set "DisplayValue=Default"
for %%K in (1 2 3) do if defined Option.%%K for /f "tokens=1,*" %%L in ("!Option.%%K!") do if /i "%%L"=="!Now!" set "DisplayValue=%%M"
echo(    !Gray!Scope      !Ink!!Scope!!Reset!
echo(    !Gray!Current    !Mint!!DisplayValue!!Reset!
echo(    !Gray!Setting    !Ink!!Name!!Reset!
echo(
if defined Record (
    echo(    !Gray!Backup     !Blue!!Previous!    !Gray!Last applied  !Ink!!Applied!!Reset!
    echo(
    if /i not "!Now!"=="!Applied!" if /i not "!Now!"=="!Previous!" (
        echo(    !Gold!!Warning! Something else changed this. Your setting stays put.!Reset!
        echo(    !Blue!!BackKey! !Gray!Back    !Gold!D !Gray!Drop the old backup only!Reset!
        if defined Pointer (
            set "Actions=0D"
            "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
            set /a Reply=!ErrorLevel!-100
            if !Reply! lss 1 set "Pointer="
        ) else (
            choice.exe /n /c 0D >nul
            set "Reply=!ErrorLevel!"
        )
        if not !Reply! equ 2 goto Menu
        echo(    !Gold!!Warning! Delete this backup for good?    N  No    X  Delete!Reset!
        if defined Pointer (
            set "Actions=NX"
            "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
            set /a Reply=!ErrorLevel!-100
            if !Reply! lss 1 set "Pointer="
        ) else (
            choice.exe /n /c NX >nul
            set "Reply=!ErrorLevel!"
        )
        if not !Reply! equ 2 goto Menu
        set "Checked="
        for /f "tokens=3" %%U in ('reg.exe query "!Store!" /v "!Id!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Id! *REG_SZ *!Record!"') do set "Checked=%%U"
        if /i not "!Checked!"=="!Record!" goto Conflict
        reg.exe delete "!Store!" /v "!Id!" /f >nul 2>&1 || goto Conflict
        set "Notice=!Gray!Old backup deleted. Your current setting is untouched."
        goto Refresh
    )
    if not "!Mode!"=="Undo" if /i "!Now!"=="!Applied!" goto Options
    echo(!Rule!
    echo(    !Blue!!BackKey! !Gray!Back    !Mint!R !Gray!Restore the original value!Reset!
    if defined Pointer (
        set "Actions=0R"
        "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
        set /a Reply=!ErrorLevel!-100
        if !Reply! lss 1 set "Pointer="
    ) else (
        choice.exe /n /c 0R >nul
        set "Reply=!ErrorLevel!"
    )
    if not !Reply! equ 2 goto Menu
    set "Queue=!Id!"
    set "Total=1"
    set "Stage=Restore"
    set "Caution=1"
    goto Confirm
)
:Options
set "Keys=0"
set "Range=1"
for %%K in (1 2 3) do if defined Option.%%K (
    set "ListSize=%%K"
    set "Keys=!Keys!%%K"
    if %%K gtr 1 set "Range=1-%%K"
    for /f "tokens=1,*" %%L in ("!Option.%%K!") do (
        set "Value.%%K=%%L"
        set "Text.%%K=%%M"
        set "Flag="
        if /i "%%L"=="!Now!" set "Flag=!Mint!   * current"
        if /i "%%L"=="!Wanted!" set "Flag=!Blue!   * queued"
        set "Row.%%K=!Ink!%%M!Flag!"
        set "Lead=   !Chip! %%K !Reset!  "
        if %%K equ 1 if defined Pointer set "Lead= !Shade!!Mint! > %%K   "
        echo(!Lead!!Ink!%%M!Flag!!Reset!
    )
)
echo(
echo(!Rule!
if defined Pointer (
    echo(    !Blue!Up/Dn !Gray!Move    !Mint!Enter !Gray!Add or drop    !Blue!Esc !Gray!Back    !Blue!P !Gray!Plan!Reset!
    set "Panel=Options"
    set "Actions=!Keys!P"
    "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
    set /a Answer=!ErrorLevel!-101
    set "Panel=Prompt"
    set "ListSize=0"
    if !Answer! lss 0 set "Pointer="
) else (
    echo(    !Blue!0 !Gray!Back   !Mint!!Range! !Gray!Add or drop a pick   !Blue!P !Gray!View plan!Reset!
    choice.exe /n /c !Keys!P >nul
    set /a Answer=!ErrorLevel!-1
)
if !Answer! lss 1 goto Menu
if !Answer! gtr 3 goto ShowPlan
if !Answer! equ 2 if not defined Option.2 goto ShowPlan
if !Answer! equ 3 if not defined Option.3 goto ShowPlan
for %%K in (!Answer!) do (
    set "Selected=!Value.%%K!"
    set "SelectedText=!Text.%%K!"
)
if "!Kind!"=="Bundle" goto BuildPreset
if /i "!Selected!"=="!Wanted!" set "Selected="
if /i "!Selected!"=="!Now!" set "Selected="
if "!Id!"=="FastStart" if "!Selected!"=="0x1" if defined Pending.HibernateOff (
    set "Notice=!Gold!!Warning! Drop the hibernation change before enabling fast startup."
    goto Menu
)
set "Goal.!Id!=!SelectedText!"
set "Pending.!Id!=!Selected!"
set "Original.!Id!=!Now!"
set "Preview.!Id!=!DisplayValue!"
if "!Kind!"=="Timer" set "Original.!Id!=Plan"
if "!Kind!"=="Timer" set "Preview.!Id!=Plan"
if defined Selected (
    set "Notice=!Mint!Queued   !Ink!!Label!   !Gray!E to apply"
) else set "Notice=!Gray!Left as is   !Ink!!Label!"
goto Menu

:ShowPlan
set "Mode=Plan"
set "Slice=1"
goto Menu

:Confirm
set "Offset=0"
:Review
if not defined Escape cls
echo(!Top!!End!
echo(!Frame!
echo(!Rule!
echo(
if "!Stage!"=="Apply" (
    set /a SettingsCount=Total-JobCount
    echo(    !Mint!APPLY    !Ink!!SettingsCount! settings    !Blue!!JobCount! actions    !Gold!!Warnings! flagged!Reset!
    echo(    !Gray!Original settings are backed up. Files and app data aren't.!Reset!
    if !JobCount! gtr 0 (
        echo(    !Gold!!Warning! Actions have no Undo. Check each one before applying.!Reset!
    ) else echo(    !Gray!Press N to edit your picks or add a restore point with S, 1.!Reset!
    if defined Pending.Protection echo(    !Blue!Restore point first. If it fails, nothing else runs.!Reset!
) else (
    echo(    !Ink!Bring back your settings    !Mint!Total picks  !Total!!Reset!
    echo(    !Gray!Restore removes values that weren't there before.!Reset!
    echo(    !Gray!If something else changed a setting, we'll leave it alone.!Reset!
)
echo(
set "Shown=0"
set /a ReviewEnd=Offset+7
for %%I in (!Queue!) do for /f "tokens=2,3 delims=|" %%A in ("!Item.%%I!") do (
    set /a Shown+=1
    if !Shown! gtr !Offset! if !Shown! leq !ReviewEnd! (
        set "Mark=!Mint!="
        if %%A gtr 0 set "Mark=!Gold!!Warning!"
        set "Summary=%%B!Pad!"
        if "!Stage!"=="Apply" (
            echo(    !Mark!  !Ink!!Summary:~0,36!!Gray!!Preview.%%I!  !Arrow!  !Mint!!Goal.%%I!!Reset!
        ) else for /f "tokens=1,2 delims=_" %%X in ("!Saved.%%I!") do echo(    !Mark!  !Ink!!Summary:~0,36!!Gray!%%Y  !Arrow!  !Mint!%%X!Reset!
    )
)
set /a Extra=Total-ReviewEnd
if !Extra! gtr 0 (
    echo(
    echo(!Rule!
    echo(    !Blue!N !Gray!Cancel    !Mint!C !Gray!Keep going    !Gold!Left to review  !Extra!!Reset!
    if defined Pointer (
        set "Actions=NC"
        "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
        set /a Reply=!ErrorLevel!-100
        if !Reply! lss 1 set "Pointer="
    ) else (
        choice.exe /n /c NC >nul
        set "Reply=!ErrorLevel!"
    )
    if not !Reply! equ 2 goto Menu
    set /a Offset+=7
    goto Review
)
echo(
if !Caution! gtr 0 echo(    !Gold!!Warning! One extra confirmation for this list.!Reset!
echo(!Rule!
if "!Stage!"=="Apply" (
    echo(    !Blue!N !Gray!Cancel    !Mint!Y !Ink!Apply all !Total!!Reset!
) else echo(    !Blue!N !Gray!Cancel    !Mint!Y !Ink!Restore all !Total!!Reset!
if defined Pointer (
    set "Actions=NY"
    "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
    set /a Reply=!ErrorLevel!-100
    if !Reply! lss 1 set "Pointer="
) else (
    choice.exe /n /c NY >nul
    set "Reply=!ErrorLevel!"
)
if not !Reply! equ 2 goto Menu
if !Caution! gtr 0 (
    echo(    !Gold!!Warning! Last check    N  Cancel    X  Confirm!Reset!
    if defined Pointer (
        set "Actions=NX"
        "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
        set /a Reply=!ErrorLevel!-100
        if !Reply! lss 1 set "Pointer="
    ) else (
        choice.exe /n /c NX >nul
        set "Reply=!ErrorLevel!"
    )
    if not !Reply! equ 2 goto Menu
)
set "PlanFailed="
set "Restart="
set "Completed=0"
set "Failures=0"
set "Unchanged=0"
set "Processed=0"
set "LastFill=0"
if not defined Escape cls
echo(!Top!!End!
echo(!Frame!
echo(!Rule!
echo(

:Next
if !Motion! equ 1 (
    set /a "Fill=Processed*70/Total"
    for /l %%N in (!LastFill!,2,!Fill!) do echo(!Top!!Escape![3B    !Mint!!Bar:~0,%%N!!Line!!Bar:~%%N!!Reset!
    set "LastFill=!Fill!"
)
if not defined Queue goto Results
for /f "tokens=1,*" %%A in ("!Queue!") do (
    set "Id=%%A"
    set "Queue=%%B"
    for /f "tokens=3 delims=|" %%C in ("!Item.%%A!") do set "Title=%%C"
)
if !Motion! equ 0 (
    if not defined Escape cls
    echo(!Top!!End!
    echo(!Frame!
    echo(!Rule!
    echo(
    set /a CurrentStep=Processed+1
    echo(    !Mint!!Stage!  !CurrentStep!/!Total!    !Ink!!Title!!Reset!
    echo(    !Gray!Keep this window open. Repairs can take a while.!Reset!
)
if !Motion! equ 1 (
    set /a "Percent=Processed*100/Total,CurrentStep=Processed+1"
    for %%N in (!Fill!) do echo(!Top!!Escape![3B    !Mint!!Bar:~0,%%N!!Blue!!Arrow!!Line!!Bar:~%%N,-1!!Reset!
    echo(!Clear!    !Mint!!Percent!%%    !Gray!!Stage!  !CurrentStep!/!Total!    !Ink!!Title!!Reset!
    echo(!Clear!
    echo(!Clear!    !Gray!Done  !Mint!!Completed!    !Gray!Skipped  !Blue!!Unchanged!    !Gray!Failed  !Gold!!Failures!!Reset!
    echo(!Clear!
    echo(!Clear!    !Gray!Keep this window open. Repairs can take a while.!Reset!
)
goto Select

:Apply
if defined Record if /i not "!Now!"=="!Applied!" goto Conflict
if not defined Wanted goto Conflict
if /i not "!Now!"=="!Before!" goto Conflict
if /i "!Now!"=="!Wanted!" goto Unchanged
if defined Record (
    set "Checked="
    for /f "tokens=3" %%U in ('reg.exe query "!Store!" /v "!Id!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Id! *REG_SZ *!Record!"') do set "Checked=%%U"
    if /i not "!Checked!"=="!Record!" goto Conflict
    set "Blocked=Write failed. Your original backup stays put."
    goto Write
)
set "Blocked=Backup failed. Your setting is untouched."
reg.exe add "!Store!" /f >nul 2>&1 || goto Failed
reg.exe query "!Store!" >nul 2>&1 || goto Failed
reg.exe query "!Store!" /v "!Id!" >nul 2>&1 && goto Conflict
reg.exe add "!Store!" /v "!Id!" /t REG_SZ /d "!Now!_!Wanted!" /f >nul 2>&1 || goto Failed
set "Checked="
for /f "tokens=3" %%U in ('reg.exe query "!Store!" /v "!Id!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Id! *REG_SZ *!Now!_!Wanted!"') do set "Checked=%%U"
if /i not "!Checked!"=="!Now!_!Wanted!" goto Failed
set "Pending.!Id!="
set "Blocked=Couldn't save the change. Press R to check your backup."
if "!Now!"=="Missing" (
    reg.exe add "!Target!" /f >nul 2>&1 || goto Failed
    reg.exe query "!Target!" >nul 2>&1 || goto Failed
    reg.exe query "!Target!" /v "!Name!" >nul 2>&1 && goto Conflict
)
goto Write

:Restore
if not defined Record goto Conflict
set "Wanted=!Previous!"
if /i "!Now!"=="!Wanted!" (
    if "!Now!"=="Missing" (
        set "Blocked=Can't verify access. Your backup stays put."
        reg.exe query "!Target!" >nul 2>&1 || goto Failed
    )
    goto Release
)
if /i not "!Now!"=="!Applied!" goto Conflict
set "Blocked=Restore failed. Your backup stays put."

:Write
if not "!Now!"=="Missing" (
    set "Checked="
    for /f "tokens=3" %%U in ('reg.exe query "!Target!" /v "!Name!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Name! *!Format! *!Now!"') do set "Checked=%%U"
    if /i not "!Checked!"=="!Now!" goto Conflict
)
if "!Wanted!"=="Missing" (
    reg.exe delete "!Target!" /v "!Name!" /f >nul 2>&1 || goto Failed
    reg.exe query "!Target!" >nul 2>&1 || goto Failed
) else (
    reg.exe add "!Target!" /v "!Name!" /t !Format! /d "!Wanted!" /f >nul 2>&1 || goto Failed
)
set "Verify=1"
goto Probe

:Verified
if /i not "!Now!"=="!Wanted!" (
    set "Blocked=Couldn't verify the change. Press R to check your backup."
    goto Failed
)
if "!Stage!"=="Apply" (
    set "Pending.!Id!="
    if not defined Record goto Success
    if /i "!Previous!"=="!Wanted!" goto Release
    set "Blocked=Value changed. Could not update your backup."
    set "Checked="
    for /f "tokens=3" %%U in ('reg.exe query "!Store!" /v "!Id!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Id! *REG_SZ *!Record!"') do set "Checked=%%U"
    if /i not "!Checked!"=="!Record!" goto Conflict
    reg.exe add "!Store!" /v "!Id!" /t REG_SZ /d "!Previous!_!Wanted!" /f >nul 2>&1 || goto Failed
    set "Checked="
    for /f "tokens=3" %%U in ('reg.exe query "!Store!" /v "!Id!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Id! *REG_SZ *!Previous!_!Wanted!"') do set "Checked=%%U"
    if /i not "!Checked!"=="!Previous!_!Wanted!" goto Failed
    goto Success
)

:Release
set "Blocked=Original value is back. Couldn't delete the backup."
set "Checked="
for /f "tokens=3" %%U in ('reg.exe query "!Store!" /v "!Id!" 2^>nul ^| findstr.exe /x /i /r /c:" *!Id! *REG_SZ *!Record!"') do set "Checked=%%U"
if /i not "!Checked!"=="!Record!" goto Conflict
reg.exe delete "!Store!" /v "!Id!" /f >nul 2>&1 || goto Failed
reg.exe query "!Store!" /v "!Id!" >nul 2>&1 && goto Failed
set "Pending.!Id!="
if !Verify! equ 0 goto Unchanged

:Success
if "!Id!"=="Scheduling" set "Restart=1"
set /a Completed+=1
set "Result=Applied"
if "!Stage!"=="Restore" set "Result=Restored"
goto RecordResult

:Unchanged
set /a Unchanged+=1
set "Pending.!Id!="
set "Result=Unchanged"
goto RecordResult

:Conflict
set "Blocked=The value or backup changed. Refresh and check it again."

:Failed
if "!Stage!"=="Preset" (
    set "Notice=!Gold!!Warning! Preset skipped. Check !Label! and its backup."
    goto Refresh
)
if "!Stage!"=="Detail" (
    echo(
    echo(    !Gold!!Warning! !Blocked!!Reset!
    echo(
    echo(    !Blue!!BackKey! !Gray!Back!Reset!
    if defined Pointer (
        set "Actions=0"
        "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
        set /a Reply=!ErrorLevel!-100
        if !Reply! lss 1 set "Pointer="
    ) else (
        choice.exe /n /c 0 >nul
        set "Reply=!ErrorLevel!"
    )
    goto Refresh
)
set /a Failures+=1
set "Result=Failed"
set "Problem.!Failures!=!Label!|!Blocked!"

:RecordResult
set /a Processed+=1,LogSize+=1
set "Log.!LogSize!=!Time:~0,8!   !Label!   -   !Result!"
goto Next

:Results
if !Motion! equ 0 (
    if not defined Escape cls
    echo(!Top!!End!
    echo(!Frame!
    echo(!Rule!
    echo(    !Ink!!Stage! results!Reset!
)
if !Motion! equ 1 (
    if !Processed! equ !Total! echo(!Top!!Escape![3B    !Mint!!Bar!!Reset!
    if !Processed! lss !Total! echo(!Top!!Escape![3B    !Gold!Stopped    !Processed! / !Total!!Reset!!End!
    echo(!Clear!    !Mint!!Processed! / !Total!    !Ink!!Stage! results!Reset!!End!
)
echo(
if !Processed! lss !Total! echo(    !Gold!Stopped early. The remaining items are still in your plan.!Reset!
if defined Restart echo(    !Gold!Restart Windows to finish the requested changes.!Reset!
echo(    !Mint!!Completed! completed    !Gray!!Unchanged! unchanged    !Gold!!Failures! failed!Reset!
set "ProblemRows=0"
if !Failures! gtr 0 for /l %%I in (1,1,!Failures!) do (
    if !ProblemRows! equ 4 (
        echo(    !Blue!C !Gray!More results!Reset!
        choice.exe /n /c C >nul
        if not defined Escape cls
        echo(!Top!!End!
        echo(!Frame!
        echo(!Rule!
        set "ProblemRows=0"
    )
    set /a ProblemRows+=1
    for /f "tokens=1,2 delims=|" %%A in ("!Problem.%%I!") do (
        echo(    !Gold!!Warning! %%A!Reset!
        echo(      !Gray!%%B!Reset!
    )
    set "Problem.%%I="
)
if !Completed! gtr 0 (
    echo(
    echo(    !Gray!Some changes kick in after you sign back in!Reset!
    echo(    !Gray!or restart. Apps and Windows policies can override them.!Reset!
)
echo(
echo(!Rule!
echo(    !Blue!!BackKey! !Gray!Back to the main menu!Reset!
if defined Pointer (
    set "Actions=0"
    "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
    set /a Reply=!ErrorLevel!-100
    if !Reply! lss 1 set "Pointer="
) else (
    choice.exe /n /c 0 >nul
    set "Reply=!ErrorLevel!"
)
set "Mode=Browse"
set "Group=Home"
set "Tab=1"
goto Refresh

:Preset
set "FirstSet=!Target!"
set "SecondSet=!Format!"
set "Option.1=1 !Name!"
set "Option.2="
set "Now="
set "Wanted="
if defined SecondSet set "Option.2=2 On"
echo(    !Gray!Pick a preset, then tweak individual settings in your plan.!Reset!
if defined SecondSet echo(    !Gray!On leaves background recording alone. Off stops replays.!Reset!
echo(
goto Options

:BuildPreset
set "PresetList=!FirstSet!"
if "!Selected!"=="2" set "PresetList=!SecondSet!"
set "PresetQueue=!PresetList!"
set "PresetTitle=!Label!"
set "Stage=Preset"

:PresetNext
if not defined PresetQueue goto PresetReady
for /f "tokens=1,*" %%L in ("!PresetQueue!") do (
    set "PresetQueue=%%M"
    for /f "tokens=1,2 delims=." %%N in ("%%L") do (
        set "Id=%%N"
        set "PresetPick=%%O"
    )
)
set "Proposed.!Id!="
goto Select

:PresetReady
for %%Z in (!PresetList!) do for /f "tokens=1 delims=." %%I in ("%%Z") do if not defined Proposed.%%I goto Conflict
for %%Z in (!PresetList!) do for /f "tokens=1 delims=." %%I in ("%%Z") do (
    set "Original.%%I=!Prior.%%I!"
    set "Preview.%%I=!PriorLabel.%%I!"
    if "!Prior.%%I!"=="Missing" set "Preview.%%I=Default"
    set "Goal.%%I=!Caption.%%I!"
    set "Pending.%%I=!Proposed.%%I!"
    if /i "!Proposed.%%I!"=="!Prior.%%I!" set "Pending.%%I="
)
set "Notice=!Mint!!PresetTitle!   !Gray!Ready to review. Hit E to apply."
goto Menu

:Action
if "!Stage!"=="Apply" goto Execute
if not "!Stage!"=="Detail" goto Conflict
echo(
if "!Kind!"=="Timer" (
    echo(    !Gray!Changes the active plan after any power plan switch.!Reset!
    echo(    !Gold!Restore does not cover power timers.!Reset!
    echo(
    set "Option.3=!Option.1!"
    set "Option.2=!Format!"
    set "Option.1=!Name!"
    set "Now="
    goto Options
)
if "!Kind!"=="Remove" (
    echo(    !Gray!For this account only. Local app data may be lost.!Reset!
    echo(    !Gray!Package    !Ink!!Target!!Reset!
) else if "!Id!"=="Protection" (
    echo(    !Gray!If Windows can't create the point, the rest of the plan stops.!Reset!
) else (
    echo(    !Gray!Command   !Ink!!Target!!Reset!
    if "!Kind!"=="Run" powercfg.exe /getactivescheme
)
echo(
echo(    !Gold!Restore does not cover this action.!Reset!
echo(!Rule!
set "ActionText=Add to plan"
if defined Wanted set "ActionText=Drop from plan"
echo(    !Blue!!BackKey! !Gray!Back    !Mint!1 !Gray!!ActionText!    !Blue!P !Gray!Plan!Reset!
if defined Pointer (
    set "Actions=01P"
    "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
    set /a Answer=!ErrorLevel!-101
) else (
    choice.exe /n /c 01P >nul
    set /a Answer=!ErrorLevel!-1
)
if !Answer! equ 2 goto ShowPlan
if not !Answer! equ 1 goto Menu
if defined Wanted (
    set "Pending.!Id!="
    set "Notice=!Gray!Dropped   !Ink!!Label!"
    goto Menu
)
if "!Kind!"=="Run" for %%I in (Balanced HighPerformance Saver) do set "Pending.%%I="
if "!Id!"=="HibernateOn" set "Pending.HibernateOff="
if "!Id!"=="HibernateOff" (
    set "Pending.HibernateOn="
    if "!Pending.FastStart!"=="0x1" set "Pending.FastStart="
)
set "Pending.!Id!=1"
set "Original.!Id!=Action"
set "Preview.!Id!=Action"
set "Goal.!Id!=Run"
if "!Kind!"=="Remove" set "Goal.!Id!=Uninstall"
if "!Id!"=="Protection" set "Goal.!Id!=Create first"
set "Notice=!Mint!Queued   !Ink!!Label!   !Gray!E to apply"
goto Menu

:Execute
if not defined Wanted goto Conflict
set "Blocked=Command failed. Check permissions and device support."
set "StatusCode=1"
if "!Kind!"=="Timer" (
    if defined PlanFailed (
        set "Blocked=Skipped. The requested power plan wasn't available."
        goto Failed
    )
    powercfg.exe /change !Target! !Wanted! >nul 2>&1
    set "StatusCode=!ErrorLevel!"
) else if "!Kind!"=="Remove" (
    "!Keyboard!" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $Apps=@(Get-AppxPackage | Where-Object { $_.PackageFamilyName -eq $env:Target }); if ($Apps.Count -eq 0) { exit 3 }; foreach ($App in $Apps) { if ($App.NonRemovable -or $App.IsFramework) { exit 5 }; Remove-AppxPackage -Package $App.PackageFullName -Confirm:$false }; if (Get-AppxPackage | Where-Object { $_.PackageFamilyName -eq $env:Target }) { exit 1 }; exit 0" >nul 2>&1
    set "StatusCode=!ErrorLevel!"
    if !StatusCode! equ 3 goto Unchanged
) else if "!Id!"=="Protection" (
    "!Keyboard!" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $Label='Perfect Windows 11 '+[guid]::NewGuid().ToString('N'); Checkpoint-Computer -Description $Label -RestorePointType MODIFY_SETTINGS; if (Get-ComputerRestorePoint | Where-Object { $_.Description -eq $Label }) { exit 0 }; exit 1" >nul 2>&1
    set "StatusCode=!ErrorLevel!"
    if not !StatusCode! equ 0 (
        set "Queue="
        set "Blocked=Plan stopped. Check System Protection and the 24-hour limit."
        goto Failed
    )
) else (
    !Target! >nul 2>&1
    set "StatusCode=!ErrorLevel!"
)
if !StatusCode! equ 3010 set "Restart=1"
if not !StatusCode! equ 0 if not !StatusCode! equ 3010 (
    if "!Kind!"=="Run" set "PlanFailed=1"
    set "Blocked=Exit code !StatusCode!. Check permissions and device support."
    goto Failed
)
set "Pending.!Id!="
goto Success

:Read
echo(    !Gray!Loading report...!Reset!
set "Report="
set "Native="
if "!Id!"=="StartupFolders" set "Report=Get-ChildItem -LiteralPath ([Environment]::GetFolderPath('Startup')),([Environment]::GetFolderPath('CommonStartup')) -File | Select-Object Name,DirectoryName"
if "!Id!"=="Processes" set "Report=Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object Name,Id,@{Name='MemoryMB';Expression={[math]::Round($_.WorkingSet64/1MB)}}"
if "!Id!"=="Displays" set "Report=Get-CimInstance Win32_VideoController | Select-Object Name,CurrentHorizontalResolution,CurrentVerticalResolution,CurrentRefreshRate"
if "!Id!"=="Devices" set "Report=Get-CimInstance Win32_PnPEntity -Filter 'ConfigManagerErrorCode <> 0' | Select-Object Name,ConfigManagerErrorCode"
if "!Id!"=="Reliability" set "Report=Get-WinEvent -FilterHashtable @{LogName='Application';Id=1000} -ErrorAction SilentlyContinue | Select-Object TimeCreated,@{Name='Application';Expression={$_.Properties[0].Value}}"
if "!Id!"=="Delivery" set "Report=Get-DeliveryOptimizationStatus | Select-Object Status,FileSize,BytesFromHttp,BytesFromPeers"
if "!Id!"=="Connections" set "Report=Get-NetAdapter | Select-Object Name,Status,LinkSpeed"
if "!Id!"=="UpdateHistory" set "Report=Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object HotFixID,Description,InstalledOn"
if "!Id!"=="Installed" set "Report=Get-AppxPackage | Where-Object { -not $_.IsFramework } | Sort-Object Name | Select-Object Name,Version"
if "!Id!"=="Programs" set "Report=Get-ItemProperty 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue | Where-Object DisplayName | Sort-Object DisplayName | Select-Object DisplayName,DisplayVersion"
if "!Id!"=="IndexSize" set "Report=Get-ChildItem -LiteralPath ($env:ProgramData+'\Microsoft\Search\Data\Applications\Windows') -Force -File | Where-Object { $_.Name -in 'Windows.edb','Windows.db' } | Select-Object Name,@{Name='SizeMB';Expression={[math]::Round($_.Length/1MB,1)}}"
if "!Id!"=="StoragePanel" set "Report=Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID,@{Name='FreeGB';Expression={[math]::Round($_.FreeSpace/1GB,1)}},@{Name='TotalGB';Expression={[math]::Round($_.Size/1GB,1)}}"
if "!Id!"=="DriveHealth" set "Report=Get-PhysicalDisk | Select-Object FriendlyName,MediaType,HealthStatus,OperationalStatus"
if "!Id!"=="SystemSecurity" set "Report=Get-MpComputerStatus | Select-Object AntivirusEnabled,RealTimeProtectionEnabled,AntivirusSignatureLastUpdated"
if "!Id!"=="Uptime" set "Report=New-TimeSpan -Start (Get-CimInstance Win32_OperatingSystem).LastBootUpTime -End (Get-Date) | Select-Object Days,Hours,Minutes,Seconds"
if "!Id!"=="Languages" set "Report=Get-WinUserLanguageList | Select-Object LanguageTag,LocalizedName,InputMethodTips"
if "!Id!"=="RestoreList" set "Report=Get-ComputerRestorePoint | Sort-Object SequenceNumber -Descending | Select-Object SequenceNumber,Description,CreationTime"
if "!Id!"=="Dashboard" set "Report='Windows '+$env:Windows+' '+$env:EditionID+' '+$env:DisplayVersion+'   Build '+$env:Build; Get-CimInstance Win32_Processor | ForEach-Object { 'CPU    '+$_.Name }; Get-CimInstance Win32_VideoController | ForEach-Object { 'GPU    '+$_.Name }; 'RAM    '+[Math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB,1)+' GB'; 'Free   '+[Math]::Round((Get-PSDrive -Name ($env:SystemDrive.TrimEnd(':'))).Free/1GB,1)+' GB'"
if "!Id!"=="Adapters" set "Report=Get-CimInstance Win32_VideoController | Select-Object Name,DriverVersion"
if "!Id!"=="RunList" set "Report=foreach ($Hive in 'HKCU','HKLM') { foreach ($Key in 'Run','RunOnce') { $Path=$Hive+':\Software\Microsoft\Windows\CurrentVersion\'+$Key; if (Test-Path -LiteralPath $Path) { foreach ($Entry in (Get-Item -LiteralPath $Path).GetValueNames()) { $Hive+'  '+$Key.PadRight(10)+$Entry } } } }"
if "!Id!"=="ServiceStatus" set "Report=Get-CimInstance Win32_Service | Sort-Object Name | Select-Object Name,StartMode,State"
if "!Id!"=="SessionLog" set "Report=for ($Index=1; $Index -le [int]$env:LogSize; $Index++) { [Environment]::GetEnvironmentVariable('Log.'+$Index) }"
if "!Id!"=="Tasks" set "Native=schtasks.exe /query /fo LIST"
if "!Id!"=="SystemInfo" set "Native=systeminfo.exe /fo LIST"
if "!Id!"=="NetworkStatus" set "Native=netsh.exe interface show interface"
if "!Id!"=="Wifi" set "Native=netsh.exe wlan show interfaces"
if "!Id!"=="Clock" set "Native=w32tm.exe /query /status"
if "!Id!"=="Plans" set "Native=powercfg.exe /list"
if "!Id!"=="SleepStates" set "Native=powercfg.exe /a"
if "!Id!"=="LastWake" set "Native=powercfg.exe /lastwake"
if "!Id!"=="Requests" set "Native=powercfg.exe /requests"
if "!Id!"=="ComponentSize" set "Native=Dism.exe /Online /Cleanup-Image /AnalyzeComponentStore /English"
if "!Id!"=="Analyze" set "Native=defrag.exe $env:SystemDrive /A"
if "!Id!"=="FreeSpace" set "Native=fsutil.exe volume diskfree $env:SystemDrive"
if "!Id!"=="CheckImage" set "Native=Dism.exe /Online /Cleanup-Image /CheckHealth /English"
if "!Id!"=="ScanImage" set "Native=Dism.exe /Online /Cleanup-Image /ScanHealth /English"
if "!Id!"=="CheckFiles" set "Native=sfc.exe /verifyonly"
if defined Native set "Report=$ErrorActionPreference='Continue'; !Native! 2>&1 | ForEach-Object { [string]$_ }; if ($LastExitCode -ne 0) { 'Exit code '+$LastExitCode }"
set "ListView=$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; $FormatEnumerationLimit=-1; $Width=[Math]::Max(20,[Math]::Min(72,[Console]::WindowWidth-6)); $Rows=@(!Report!); $ErrorActionPreference='Stop';"
set "ListView=!ListView! if ($Rows.Count -eq 0) { $Rows=@('No matching entries.') } elseif ($Rows[0] -isnot [string]) { if ($env:Id -in 'Displays','SystemSecurity') { $Rows=@($Rows | Format-List | Out-String -Stream -Width $Width) } else { $Rows=@($Rows | Format-Table -Wrap | Out-String -Stream -Width $Width) } };"
set "ListView=!ListView! $Lines=[Collections.Generic.List[string]]::new(); foreach ($Row in $Rows) { $Text=([string]$Row -replace '\x00','' -replace '[\x01-\x1f]',' ').TrimEnd(); if ($Text.Length -eq 0) { continue }; for ($Start=0; $Start -lt $Text.Length; $Start+=$Width) { $Lines.Add($Text.Substring($Start,[Math]::Min($Width,$Text.Length-$Start))) } };"
set "ListView=!ListView! if ($Lines.Count -eq 0) { $Lines.Add('No output returned.') }; $Size=[Math]::Max(1,[Console]::WindowHeight-8); $Limit=[Math]::Max(0,$Lines.Count-$Size); $First=0; $Last=-1; $Break=[Environment]::NewLine; $Hint='Esc / Q  Back'; if ($Limit -gt 0) { $Hint='Up/Dn  Scroll    Left/Right  Page    Home/End  Jump    '+$Hint };"
set "ListView=!ListView! while ($true) { if ($First -ne $Last) { $Last=$First; $Count=[Math]::Min($Size,$Lines.Count-$First); $Body=$Lines.GetRange($First,$Count) -join ($Break+'    '); $Header=$env:Ink+$env:Label+$env:Gray+'    Lines '+($First+1)+'-'+($First+$Count)+' / '+$Lines.Count;"
set "ListView=!ListView! if ($env:Top) { [Console]::Write($env:Top+$env:End) } else { Clear-Host }; [Console]::Write($env:Frame+$Break+$env:Rule+$Break+'    '+$Header+$Break+$Break+'    '+$env:Gray+$Body+$Break+$env:Rule+$Break+'    '+$env:Blue+$Hint+$env:Reset) };"
set "ListView=!ListView! $Key=[Console]::ReadKey($true).Key.ToString(); if ($Key -in 'Escape','Q','Backspace','D0','NumPad0') { exit 0 }; if ($Key -eq 'UpArrow') { $First-- }; if ($Key -eq 'DownArrow') { $First++ }; if ($Key -in 'LeftArrow','PageUp','A') { $First-=$Size }; if ($Key -in 'RightArrow','PageDown','D','Spacebar','Enter') { $First+=$Size }; if ($Key -eq 'Home') { $First=0 }; if ($Key -eq 'End') { $First=$Limit }; $First=[Math]::Max(0,[Math]::Min($Limit,$First)) }"
"!Keyboard!" -NoLogo -NoProfile -Command "!ListView!" 2>nul
if not errorlevel 1 goto Menu
echo(    !Gold!!Warning! Couldn't load this report. Check permissions and support.!Reset!
echo(
echo(!Rule!
echo(    !Blue!!BackKey! !Gray!Back!Reset!
if defined Pointer (
    set "Actions=0"
    "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
    set /a Reply=!ErrorLevel!-100
    if !Reply! lss 1 set "Pointer="
) else (
    choice.exe /n /c 0 >nul
    set "Reply=!ErrorLevel!"
)
goto Menu

:Unsupported
echo(    !Gold!You'll need Windows 11 or Windows 10 version 1809 or later.!Reset!
echo(    !Gray!Windows Server and unknown builds aren't supported.!Reset!
echo(    !Blue!0 !Gray!Quit!Reset!
if defined Pointer (
    set "Actions=0"
    "!Keyboard!" -NoLogo -NoProfile -Command "!Reader!" 2>nul
    set /a Reply=!ErrorLevel!-100
    if !Reply! lss 1 set "Pointer="
) else (
    choice.exe /n /c 0 >nul
    set "Reply=!ErrorLevel!"
)

:Exit
if defined Reset echo(!Reset!
if defined Alternate <nul set /p "=!Escape![?1049l"
popd
exit /b %Code%

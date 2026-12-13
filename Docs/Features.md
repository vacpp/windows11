# Feature guide

[Perfect Windows 11](../README.md) · [Function checks](Tests.md)

**129 settings** · **4 presets** · **22 actions** · **37 reports** across supported builds. The catalog below combines Windows 10 and 11. Press **T** inside a category to see the tabs available on your build.

## Read the plan

- **=** shows a stored value. **Edit** opens the available choices. **Default** means the value is absent. Windows or a managed policy may supply an effective default.
- **\*** marks a queued change. Presets expand into individual rows. Picking the current value drops the change. Press **P** to remove individual rows or **L** inside the plan to clear it.
- **Heads up** and **HIGH RISK** require a second confirmation. **Admin** means you need to start the batch file with administrator rights. **Pro or higher** marks a policy blocked on Home.
- **E** reviews the plan in execution order. **C** advances, **N** cancels, **Y** confirms and **X** accepts flagged items. Reports run immediately in the same console.
- An optional [restore point](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/checkpoint-computer?view=powershell-5.1) runs first. Windows normally limits it to one per day. After this step, items run independently. A later failure can leave a partly applied plan. A failed power plan switch skips its timers.

### What Restore covers

Settings store the original and last applied values under `HKCU\Software\PerfectWindows11\Undo` or `HKLM\Software\PerfectWindows11\Undo`. Each write is read back. Changing the same setting again preserves its original value. Returning to the original clears the backup. If another tool changed the value, refresh with **F** and check it. **D** then **X** at a conflict discards only the old backup.

**R** restores saved settings. It cannot recover removed files, app data, deleted Recall snapshots, previous power plans, timers or repair results. Some changes take effect after signing back in or restarting. Session history keeps all results until you quit.

## What the switches mean

| Control | Behavior |
| --- | --- |
| Windows diagnostic data | **4 → T → 2 → 1**. On Pro, Required is the minimum. Enterprise and Education offer Off on recent builds and Security on older Windows 10 builds. Home is blocked here. [Diagnostic data](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-system#allowtelemetry) is separate from network traffic for updates, apps and online services. |
| Privacy and AI | **On - allow** lifts the block. **On - per app** restores user control of [Windows app permissions](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-privacy). Neither grants blanket consent. [Windows AI](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-windowsai) depends on updates and hardware. Click to Do uses a preview policy. Turning off Recall can delete snapshots. |
| Game Bar controls | **Off** disables the controller shortcut, capture, Game DVR and background recording. **On** enables the first three. Set background recording separately. **Win + G** remains available. The [machine-wide recording policy](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-applicationmanagement#allowgamedvr) is shown only on Windows 10. |
| GPU scheduling | Starting with build 19041, the app offers a driver-dependent setting. Restart and compare frame times in the same game. Restore the original if pacing gets worse. |
| Background work | [Edge sleeping tabs](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies/sleepingtabsenabled) and other browser policies depend on the Edge version and profile. Limiting background apps can delay mail and notifications. |
| Power and downloads | Only the last chosen [power plan](https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/powercfg-command-line-options) is queued. Timers affect the active plan. [Delivery Optimization](https://learn.microsoft.com/en-us/windows/deployment/do/waas-delivery-optimization-reference) limits affect update traffic. |
| Storage and removal | [Storage Sense](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-storage) can delete files under existing cleanup rules. [Remove-AppxPackage](https://learn.microsoft.com/en-us/powershell/module/appx/remove-appxpackage) targets the current account. Check local data before confirming. |

## Full catalog

Settings show the choices available across builds. App versions, drivers, edition and organization policies can override a stored value.

### Quick picks

| Function | Choices or operation | Warning |
| --- | --- | --- |
| Gaming focus | Queue preset | Heads up |
| Less motion | Queue preset | — |
| Fewer suggestions | Queue preset | Heads up |

### Speed and input

| Function | Choices or operation | Warning |
| --- | --- | --- |
| Check the startup list | Report | — |
| Startup folders | Report | — |
| Memory usage | Report | — |
| Restart apps after sign-in | Off / On | Heads up |
| Key repeat delay | Short / Medium / Long | — |
| Key repeat speed | Fast / Medium / Slow | — |
| Mouse acceleration | Off / On | Heads up |
| Pointer speed | Slow / Normal / Fast | — |
| Wheel scrolling | One line / Three lines / Six lines | — |
| Scroll inactive windows | On / Off | — |
| Num Lock for your account | On / Off | Heads up |
| Menu pop-up delay | 150 ms / 250 ms / 400 ms | — |
| Window animations | Off / On | — |
| Taskbar animations | Off / On | — |
| Desktop peek | Off / On | — |
| Show windows while dragging | Off / On | — |
| Window snapping | On / Off | — |
| Background app limit | Block / Per app | **High risk** |
| Search indexing backoff | On / Off | Heads up |
| Removable drive libraries | Block / Allow | Heads up |
| Edge sleeping tabs | On / Off | Heads up |
| Edge tab sleep timer | 5 min / 15 min / 1 hour | Heads up |

### Desktop and Explorer

| Function | Choices or operation | Warning |
| --- | --- | --- |
| App theme | Dark / Light | — |
| Windows theme | Dark / Light | — |
| Transparency | Off / On | — |
| Accent on title bars | On / Off | — |
| Accent on Start | On / Off | — |
| Lock screen tips | Off / On | — |
| Task View button | Off / On | — |
| Taskbar search | Off / Icon / Search box | — |
| People button | Off / On | — |
| Taskbar badges | On / Off | — |
| Recent items | Off / On | Heads up |
| News and weather | Off / Icon / Icon and text | — |
| Meet Now | Hide / Show | — |
| Widgets button | Off / On | — |
| Taskbar alignment | Left / Center | — |
| Last active window | On / Off | — |
| Group taskbar buttons | Always / When full / Never | — |
| Show seconds | On / Off | — |
| Start menu layout | More pins / Default / Suggestions | — |
| Start menu tips | Off / On | — |
| End Task shortcut | Show / Hide | Heads up |
| Battery percentage | Show / Hide | — |
| File extensions | Show / Hide | Heads up |
| Hidden files | Show / Hide | Heads up |
| Explorer home | This PC / Quick access | — |
| Selection checkboxes | On / Off | — |
| Cloud notifications | Off / On | Heads up |
| Explorer status bar | On / Off | — |
| Compact view | On / Off | — |
| All desktop icons | Show / Hide | — |
| This PC | Show / Hide | — |
| Recycle Bin | Show / Hide | — |
| Your files | Show / Hide | — |
| Network | Show / Hide | — |
| Control Panel | Show / Hide | — |
| File transfer details | On / Off | — |
| Title bar shake | Block / Allow | — |
| Clipboard history | Off / On | Heads up |
| Notification banners | Off / On | Heads up |
| Lock screen notifications | Off / On | Heads up |
| Notification sounds | Off / On | Heads up |
| Snap layouts | On / Off | — |

### Gaming and graphics

| Function | Choices or operation | Warning |
| --- | --- | --- |
| Game Mode | On / Off | — |
| Game Bar controller button | Off / On | — |
| Background recording | Off / On | Heads up |
| Game captures | Off / On | Heads up |
| Game Bar controls | Off / On | Heads up |
| Game DVR | Off / On | Heads up |
| Game recording policy | Off / On - allow | Heads up |
| Capture game audio | Off / On | Heads up |
| Microphone in clips | Off / On | Heads up |
| Mouse cursor in clips | Off / On | — |
| Graphics cards and drivers | Report | — |
| Display mode | Report | — |
| Device issues | Report | — |
| Recent app crashes | Report | — |
| Hardware GPU scheduling | Off / On | **High risk** |

### Privacy and AI

| Function | Choices or operation | Warning |
| --- | --- | --- |
| Advertising ID | Off / On | Heads up |
| Personalized offers | Off / On | Heads up |
| Windows tips | Off / On | — |
| Welcome screen after updates | Off / On | — |
| Suggested apps | Off / On | — |
| Finish setting up your PC | Off / On | — |
| Automatic app suggestions | Off / On - allow | Heads up |
| Windows diagnostic data | Required / Optional / Off or Security | **High risk** |
| Feedback prompts | Off / On | Heads up |
| Activity sharing | Off / On - allow | Heads up |
| Activity feed | Off / On | Heads up |
| Frequently used apps | Off / On | Heads up |
| Typing personalization | Off / On - allow | Heads up |
| Handwriting personalization | Off / On - allow | Heads up |
| Location | Off / On - per app | Heads up |
| Microphone | Off / On - per app | Heads up |
| Camera | Off / On - per app | Heads up |
| Contacts | Off / On - per app | Heads up |
| Calendar | Off / On - per app | Heads up |
| Account info | Off / On - per app | Heads up |
| Notifications access | Off / On - per app | Heads up |
| Startup boost | Off / On | Heads up |
| Edge in the background | Off / On | Heads up |
| Copilot page access | Off / On - allow | Heads up |
| Edge sidebar | Off / On | Heads up |
| Local AI model | Off / On - allow | **High risk** |
| Edge personalization | Off / On | Heads up |
| Explorer search history | Off / On | Heads up |
| Cloud search | Off / On - allow | Heads up |
| Location in search | Off / On - allow | Heads up |
| Clipboard sync | Off / On - allow | Heads up |
| Search highlights | Off / On | Heads up |
| Recommended files in Start | Hide / Show | Heads up |
| Web results in search | Off / On - allow | Heads up |
| Promoted apps | Off / On - allow | Heads up |
| Spotlight in Settings | Off / On | Heads up |
| Account-based content | Off / On | Heads up |
| Copilot for work | Off / On - allow | Heads up |
| AI in Notepad | Off / On - allow | Heads up |
| Paint Image Creator | Off / On - allow | Heads up |
| Generative fill | Off / On - allow | Heads up |
| Paint Cocreator | Off / On - allow | Heads up |
| Recall snapshots | Off / On - allow | **High risk** |
| Click to Do | Off / On - allow | Heads up |

### Power and network

| Function | Choices or operation | Warning |
| --- | --- | --- |
| Power plans | Report | — |
| Switch to Balanced | Switch plan | Heads up |
| Switch to High performance | Switch plan | Heads up |
| Switch to Power saver | Switch plan | Heads up |
| Power throttling | Off / On | **High risk** |
| Available sleep modes | Report | — |
| Fast startup | Off / On | Heads up |
| Turn off hibernation | Admin action | **High risk** |
| Turn on hibernation | Admin action | Heads up |
| What woke your PC? | Report | — |
| What's keeping your PC awake? | Admin report | — |
| Screen off on AC | 10 min / 20 min / 1 hour | Heads up |
| Screen off on battery | 2 min / 5 min / 10 min | Heads up |
| Sleep on AC | 15 min / 30 min / 1 hour | Heads up |
| Sleep on battery | 5 min / 15 min / 30 min | Heads up |
| Share updates with other PCs | HTTP only / Local network | Heads up |
| Update traffic | Report | — |
| Connection status | Report | — |
| Network adapter speeds | Report | — |
| Flush the DNS cache | Admin action | Heads up |
| Wi-Fi signal | Report | — |
| Parallel name resolution | Limit / Allow | **High risk** |
| Installed Windows fixes | Report | — |
| Update cache lifetime | 1 day / 3 days / 7 days | Heads up |
| Update cache size | 5 percent / 10 percent / 20 percent | Heads up |
| Background download limit | Dynamic / 10 percent / 25 percent | Heads up |

### Apps and storage

| Function | Choices or operation | Warning |
| --- | --- | --- |
| Installed Store apps | Report | — |
| Desktop programs | Report | — |
| Store in Open with | Hide / Show | Heads up |
| Remove Weather | Uninstall | **High risk** |
| Remove News | Uninstall | **High risk** |
| Remove Solitaire Collection | Uninstall | **High risk** |
| Remove Clipchamp | Uninstall | **High risk** |
| Remove Microsoft Teams | Uninstall | **High risk** |
| Remove Xbox app | Uninstall | **High risk** |
| Remove Phone Link | Uninstall | **High risk** |
| Check optional services | Report | — |
| Scheduled tasks | Report | — |
| Search index size | Admin report | — |
| Storage breakdown | Report | — |
| Analyze the component store | Admin report | — |
| Clean old Windows components | Admin action | **High risk** |
| Storage Sense | Off / On | **High risk** |
| Temporary file cleanup | Off / On | **High risk** |
| Storage Sense schedule | Low space / Weekly / Monthly | Heads up |
| Free space | Admin report | — |
| Analyze the Windows drive | Admin report | — |
| Optimize the Windows drive | Admin action | Heads up |
| Drive health | Report | — |

### System and repair

| Function | Choices or operation | Warning |
| --- | --- | --- |
| Your rig at a glance | Report | — |
| System report | Report | — |
| Protection status | Report | — |
| Uptime | Report | — |
| Quick image check | Admin report | — |
| Deep image scan | Admin report | — |
| Check system files | Admin report | — |
| Repair the Windows image | Admin action | **High risk** |
| Repair system files | Admin action | **High risk** |
| Long file paths | On / Off | Heads up |
| Detailed startup messages | On / Off | Heads up |
| Time sync status | Report | — |
| Language settings | Report | — |
| Num Lock at sign-in | On / Off | Heads up |
| Create a restore point | Admin action | Heads up |
| Restore points | Admin report | — |
| Session history | Report | — |

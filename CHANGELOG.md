# Perfect Windows 11 · Changelog

## 2.0.0 · All in one · December 13, 2026

Perfect Windows 11 has been rebuilt around one batch file. Pick your settings, review the exact changes, and apply them together. You can also check your PC, read reports, and restore individual settings without leaving Command Prompt.

| Settings | Presets | Actions | Reports | Total |
| ---: | ---: | ---: | ---: | ---: |
| 129 | 4 | 22 | 37 | **192** |

These totals cover Windows 11 and Windows 10 version 1809 or later. Available options depend on your build, edition, hardware and installed apps.

### Upgrading from an earlier version

| What changed | What to do in 2.0.0 |
| --- | --- |
| New entry point | Run [Perfect Windows 11.bat](Perfect%20Windows%2011.bat). It replaces `Start Optimize Windows.bat` and the separate utility scripts. |
| New backup format | Keep your old `_perfectwindows` folder. Restore reads only backups created by 2.0.0. Changes made before upgrading become part of your starting configuration. |
| Optional restore points | Press **S → 1** to add one. It runs first. If Windows can't create it, the rest of the plan stays queued. |
| New Apply key | **P** opens your plan. **E** starts the review from any category. **A** now moves to the previous page. |
| Account permissions | Start under your own account. Use **Run as administrator** for entries marked **Admin**. |
| Session history | Results stay available until you quit. The app no longer writes a running log to the old output folder. |

### A new Command Prompt interface

- Seven categories organize the full catalog. Press **T** to jump to a tab or **1–7** to open a row directly.
- Move with **↑ ↓**, open with **Enter**, change pages with **← →**, and go back with **Esc**. The menu remembers your selection when you return.
- A gray highlight follows the selected row. Each entry has a short description, a value or action label, and a yellow warning when there's a trade-off.
- The header shows your Windows version, build, account privileges and plan size. **F** refreshes stored values and backups.
- Classic CMD requests an 80 × 24 window once at startup and keeps your console font and code page. Windows Terminal manages its own window size.
- Press **M** to toggle motion. Launch with `/Still` to skip animations or `/Plain` for text mode with number keys, **A / D** and **0**.

### Quick picks

Press **S** to start with a preset. Each one expands into individual settings you can edit or remove before applying.

| Preset | What it queues |
| --- | --- |
| **Game Bar controls** | Off disables the controller shortcut, capture, Game DVR and background recording. On restores the first three and leaves background recording up to you. **Win + G** still works. |
| **Gaming focus** | Enables Game Mode and turns off background recording, window animations and taskbar animations. |
| **Less motion** | Turns off window and taskbar animations, desktop Peek and transparency. |
| **Fewer suggestions** | Cuts personalized offers, Windows tips, welcome screens, app suggestions and setup reminders. |

Quick picks also gives you direct access to restore points, file extensions and Game Mode.

### Plan, Apply and Restore

1. **Pick a value.** The menu distinguishes stored values from queued changes. Choose the current value again to drop a pending change.
2. **Edit the plan.** Press **P** to remove individual rows or **L** inside the plan to clear it. Quitting with pending changes asks for confirmation.
3. **Review everything.** Press **E** to see current and proposed values, action counts and warnings. **C** advances through longer plans. **N** cancels the review.
4. **Apply.** Press **Y** to confirm. Plans marked **Heads up** or **HIGH RISK** require a second confirmation with **X**. The progress bar shows the current step, followed by completed, unchanged and failed counts.
5. **Restore.** Press **R** to bring back one saved setting or review all backups. Changing a setting repeatedly preserves its original value. If the value was originally absent, Restore removes it.

The app reads settings back after writing them. If another tool changes a saved value, Restore flags the conflict and leaves the current value alone. A failed step can leave earlier changes in place. Check the results before retrying.

> **Restore covers saved settings.** Power plans, timers, repairs, cleanup and app removal have no built-in undo. Restoring a switch cannot recover deleted files, app data or Recall snapshots.

### What's inside each category

#### 1 · Speed and input

- Inspect startup registry entries, startup folders and every running process sorted by memory use. Choose whether Windows reopens apps after sign-in.
- Tune keyboard repeat delay and speed, Num Lock, mouse acceleration, pointer speed, wheel scrolling and inactive-window scrolling.
- Adjust menu delay, window and taskbar animations, Peek, window dragging and snapping.
- Control background app limits, search indexing backoff, removable drive libraries and Edge sleeping tabs, including the idle timer.

#### 2 · Desktop and Explorer

- Set app and Windows themes independently. Adjust transparency, accent colors and lock screen tips.
- Customize taskbar alignment, grouping, search, badges, seconds, battery percentage, Widgets and version-specific Windows 10 buttons.
- Change Start layout, tips, recent items, last-active-window behavior and the End Task shortcut.
- Configure file extensions, hidden files, Explorer's home page, selection checkboxes, compact view, transfer details, cloud hints and the status bar.
- Choose desktop icons individually and control title bar shake, Snap layouts, clipboard history, notification banners, sounds and lock screen alerts.

#### 3 · Gaming and graphics

- Configure Game Mode, the Game Bar controller shortcut, Game DVR, captures and instant replays independently. Windows 10 also offers a machine-wide recording policy.
- Choose whether clips include game audio, your microphone and the mouse pointer.
- Try hardware GPU scheduling on supported drivers. Restart before comparing frame times.
- Inspect graphics drivers, resolution, refresh rate, device issues and application crashes.

#### 4 · Privacy and AI

- Switch advertising, personalized offers, tips, welcome screens, suggested apps and setup reminders on or off.
- Choose a Windows diagnostic data level. Pro starts at **Required**. Enterprise and Education offer **Off** on recent builds and **Security** on older builds. Home can't use this policy here. Other online services can still connect.
- Manage feedback prompts, activity sharing, app tracking, typing and handwriting personalization.
- Control Windows app access to location, microphone, camera, contacts, calendar, account information and notifications. **On - per app** returns permission decisions to the user.
- Adjust search history, cloud and web results, location-based search, highlights, clipboard sync and Start recommendations.
- Manage Edge startup boost, background activity, sidebar, personalization, Copilot page access and the local AI model.
- Review controls for Notepad AI, Paint Image Creator, generative fill, Cocreator, Recall and Click to Do. **On - allow** lifts a policy block. Hardware requirements and personal consent still apply.

#### 5 · Power and network

- Switch between Balanced, High performance and Power saver. Only the last selected plan stays queued.
- Set separate display and sleep timers for battery and AC power. A failed plan switch skips the timers to protect the current plan.
- Configure power throttling, hibernation and Fast Startup. Check supported sleep modes, the last wake source and active sleep blockers.
- Inspect connections, adapter speeds and Wi-Fi signal. Flush the DNS cache or adjust parallel name resolution.
- Review installed fixes and update traffic. Configure peer downloads, cache lifetime, cache size and background bandwidth.

#### 6 · Apps and storage

- Browse installed Store apps and desktop programs with their versions. Control the Store suggestion in Open with.
- Queue individual removals for Weather, News, Solitaire Collection, Clipchamp, Teams, Xbox and Phone Link. Removal targets the current account and can delete local app data.
- Review service startup modes, scheduled tasks and search index size.
- Check drive health, free space and storage usage. Analyze or optimize the Windows drive and inspect the component store before cleanup.
- Configure Storage Sense, temporary file cleanup and the automatic cleanup schedule.

#### 7 · System and repair

- Check CPU, graphics, RAM and free space at a glance. Open the full system report, protection status or uptime for more detail.
- Run separate quick and deep Windows image checks, verify system files, or queue DISM and SFC repairs.
- Configure long file paths, detailed startup messages and sign-in Num Lock. Inspect time sync and language settings.
- Create or list restore points and review every action result from the current session.

### Reports and fixes

- All 37 reports use the same in-app reader. Long reports scroll with **↑ ↓**. Use **← →** or **Page Up / Page Down** for pages and **Home / End** to jump to either end.
- Short reports fit on one screen. **Esc** or **Q** returns to the menu without triggering a false report error.
- Long names and versions wrap onto additional lines. Process lists, crash reports, installed fixes, restore points and session history no longer stop at ten entries.
- Replaced the mixed Windows paging prompts and removed menu shortcuts that launched external settings windows. Native command output can still follow your Windows language.
- Removed decorative header symbols that appeared as question marks in some CMD configurations.

### Retired from the old toolkit

The standalone scripts for bulk service and task changes, forced browser removal, Start menu replacement and disabling Windows protections or updates are no longer included. Service and task views now provide reports. App removal is limited to the seven listed packages.

### Documentation

The [README](README.md) includes an animated CMD walkthrough using simulated values. The [feature guide](Docs/Features.md) lists individual choices, warnings and compatibility limits. The [function checks](Docs/Tests.md) document simulated setting changes and static checks for commands and reports. Live Windows behavior and performance gains remain unverified.

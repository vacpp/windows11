<h1 align="center">Perfect Windows 11</h1>

<p align="center">
  <strong>2.0.0 &nbsp; · &nbsp; All in one</strong><br>
  One batch file to tune Windows, check your system, and make your PC feel like yours.
</p>

<p align="center">
  <a href="Perfect%20Windows%2011.bat"><strong>Get the batch file</strong></a> &nbsp; · &nbsp;
  <a href="#quick-start">Quick start</a> &nbsp; · &nbsp;
  <a href="Docs/Features.md">Feature guide</a> &nbsp; · &nbsp;
  <a href="Docs/Tests.md">Function tests</a>
</p>

<p align="center">
  <img src="Preview.gif" width="720" alt="Simulated CMD session showing Game Mode, capture settings, a plan review and a scrolling system report."><br>
  <a href="CHANGELOG.md">What's new in 2.0.0</a>
</p>

<p align="center">
  <strong>Windows 11 &nbsp; / &nbsp; Windows 10 (1809+)</strong><br>
  One batch file &nbsp; · &nbsp; Built-in Windows tools &nbsp; · &nbsp; No installer
</p>

## Quick start

1. Download [**Perfect Windows 11.bat**](Perfect%20Windows%2011.bat) with **Download raw file**. Run it under your own account. Use **Run as administrator** for machine-wide changes.
2. Open **S · Quick picks** or choose a category. Each setting shows its stored value and the available choices. Pick one to queue it. Reports run right in the console.
3. Press **E** to review. Check each page with **C**, then press **Y** to apply. Yellow warnings require **X** as a final check. **N** takes you back without applying anything.

> **Try it first** &nbsp; Press **3 → 1** for Game Mode. Pick **On**, then hit **E** to review. If it's already on, there's nothing to apply.

## Find your setup

| I want to… | Go to |
| --- | --- |
| Turn off instant replays, capture and the Xbox button | **S → 2 → Off** · Game Bar controls |
| Prioritize games and cut desktop motion | **S → 3** · Gaming focus |
| Cut tips and personalized offers | **S → 5** · Fewer suggestions |
| Check memory use or limit background work | **1** · Speed and input |
| Change diagnostic data | **4 → T → 2 → 1** · Windows diagnostic data |
| Set screen and sleep timers | **5 → T → 3** · Power and network |
| Remove individual Store apps | **6 → T → 2** · Remove Store apps |

**Game Bar** keeps its **Win + G** shortcut. The On preset allows captures again and leaves instant replays up to you. **Privacy and AI** distinguishes On, allowing a feature, and returning control to each app. Windows edition, hardware and account rules still apply. [Check available settings and limits](Docs/Features.md).

## Controls

Long reports scroll inside the console. Use **↑ ↓** for single lines, **← →** or **Page Up / Page Down** for pages, and **Home / End** for the first or last line. **Esc** or **Q** closes the report. Short reports fit on one screen.

| Key | What it does |
| --- | --- |
| **↑ ↓** · **Enter** · **1–7** | Move, select or jump to a row |
| **← →** · **T** | Change pages or jump to a tab |
| **Esc** · **F** | Go back or refresh stored values |
| **P** · **L** | View your plan. Select a row to drop it or clear the plan with **L** |
| **E** · **N** | Review queued changes or cancel the review |
| **R** | Browse backups. Select one to restore or press **E** to review all |
| **M** · **Q** | Toggle motion or quit |

## Before you apply

**Settings** keep their first saved value across edits. **R** brings it back, including removing a value that was originally absent. If something else changed it, check the conflict before proceeding.

**Actions** include power plans, timers, cleanup, repairs and app removal. Restore doesn't cover them. Removing apps can delete local data. Back up important files first. **S → 1** queues a restore point before other changes. It requires administrator rights and active System Protection. If creation fails, the rest of the plan stays queued.

<details>
<summary><strong>Console and compatibility</strong></summary>

Classic CMD uses the standard Command Prompt shortcut when available. It requests 80 × 24 once and leaves your font and code page alone. Existing terminals keep their own scrollback. Windows Terminal controls its own size.

Built-in Windows PowerShell handles arrow keys, several reports, restore points and app removal. Use `"Perfect Windows 11.bat" /Still` to skip animations or `"Perfect Windows 11.bat" /Plain` for text mode. In text mode, use numbers, **A / D** for pages and **0** for back. Windows command output follows the system language.

[Function checks](Docs/Tests.md) use simulated values and static command checks. Live Windows behavior and performance gains remain unverified. Check [Windows 10 servicing dates](https://support.microsoft.com/en-us/windows/deployment/updates-lifecycle/windows-10-support-has-ended-on-october-14-2025) before relying on an older build.

</details>

---

[Feature guide](Docs/Features.md) &nbsp; · &nbsp; [Function tests](Docs/Tests.md) &nbsp; · &nbsp; [Wallpapers](Wallpaper/) &nbsp; · &nbsp; [MIT license](LICENSE.md)

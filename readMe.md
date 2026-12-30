# Mouse Mover Python Script (macOS and Windows)

### Stay active even when you are away

---

### Nudges your mouse every so often so Teams keeps you green while you're away. Press any key to stop it.

Yo!

I was looking for a software that kept me active on Teams, but could not find anything good or trustworthy.
So, I thought I'd create one.
_Claude told me I wrote some problematic shit here, so I removed it._ :\

This is not polished, but does the job and I will be improving it later.

But no promises.

**Heads up:** I made this for my own machine. If you want to use it on a work device, check your workplace rules first.

## macOS steps

1. Install uv by pasting this into Terminal. It handles Python and pynput for you, so no venv needed.

   ```bash
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```

2. Download the repo and put the folder somewhere permanent. Keep `mouseMover.command` and `script.py` together.
3. In Terminal, type `chmod +x ` (with a space at the end), drag `mouseMover.command` into the window, and press Enter. You only do this once.
4. Double-click `mouseMover.command`. The first run needs internet and might take a bit.
5. If macOS blocks the file, go to `System Settings > Privacy & Security`, scroll down, and click `Open Anyway`.
6. If it asks for permissions, enable `Input Monitoring` and `Device and Data Control` for Terminal, then quit Terminal and try again.
7. It should move your mouse. Press any key to stop it.
8. For a desktop icon, right-click `mouseMover.command`, choose `Make Alias`, and drag the alias to your desktop.

## Windows steps

1. Install uv by pasting this into PowerShell. It handles Python and pynput for you, so no venv needed.

   ```powershell
   powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
   ```

2. Download the repo and put the folder somewhere permanent. Keep `start.bat` and `script.py` together.
3. Double-click `start.bat`. The first run needs internet and might take a bit.
4. It should move your mouse. Press any key to stop it.
5. For a desktop icon, right-click `start.bat` and choose `Send to > Desktop (create shortcut)`. On Windows 11, it's under `Show more options`.

If you move the folder later, make the shortcut again.

## Notes

- I run Caffeine, so my device is awake all the time. If you don't, your Mac might go nighty night before Teams even marks you as away. The mouse movement might keep it awake on its own, but I haven't tested that yet. Will update once I do.
- venv is a virtual environment for Python. Please google it for more info.
- pynput is a third-party library that lets Python control the mouse and keyboard.
- Whatever key you press to stop the program gets typed. Please check where it landed.
- If you are using older macOS versions, you will need to enable `Privacy & Security > Accessibility` for VS Code and Terminal. `Device and Data Control` won't be there.

## Device Info

**macOS**

- MacBook Air M2
- macOS Golden Gate 27.0.1
- Python 3.15.2

**Windows**

- Windows 11 Pro
- Python 3.15.3
- uv 0.14.0

# SBox-AIO-Builder-Updater

Horribly vibe coded batch script that installs, updates, builds, and launches the S&Box source automatically. (It works though 🤷‍♂️)

This script is for Windows machines only.

---

## Requirements

- Git installed and added to PATH
- Windows
- PowerShell (built-in)
- Visual Studio 2026 w/ C# Tools installed
- .NET 10 SDK

---

## How to Run

1. Download or clone this repo
2. Double-click:
```

sbox-aio.bat

```
3. Wait for it to finish

---

## What It Does

- Clones the S&Box repo if missing
- Pulls latest updates if already installed
- Stashes local changes before updating
- Applies AppID patch automatically
- Runs `Bootstrap.bat` if a build is needed
- Launches `sbox-dev.exe` when ready

---

## What to Expect

- First run will take longer (full clone + build)
- Later runs will be faster (only updates if needed)
- If nothing changed, it will skip rebuilding
- Editor launches automatically when ready

## Support My Work

If you find my projects useful, consider supporting me on Ko-fi! Your support helps me continue creating and maintaining cool and useful things.

[![Support me on Ko-fi](https://cdn.prod.website-files.com/5c14e387dab576fe667689cf/670f5a02fcf48af59c591185_support_me_on_kofi_dark.avif)](https://ko-fi.com/kawaiibunga)

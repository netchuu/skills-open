---
name: whatshot
description: Finds out why a Mac is hot or its fans are loud (load test, runaway app, or normal work). Use when the user types /whatshot, or says the Mac is hot, loud or slow. macOS only.
---

Run `scripts/whatshot.sh` from this skill's folder and read its output. It is read-only.

Then tell the user in a few short lines:
1. What is using the CPU and who started it.
2. Whether it is a deliberate load test, a runaway app, or normal work.
3. Whether to run the fans at full (if they use a fan control app), leave them on automatic, or quit something.

Rules:
- Do not kill or change anything. Suggest the command and ask first.
- If a script launched it, read that script (it is often in `/tmp`) before judging.
- Do not blame Spotify, XProtect or macOS background tasks unless the script's verdict says so.

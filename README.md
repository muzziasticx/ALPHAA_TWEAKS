# ALPHAA_TWEAKS

**Safe non-root Android tweaks — VOID ADB / AxManager compatible shell scripts**

This repository starts with a conservative, reversible profile. It does not require Magisk/root and does not claim to unlock hidden CPU/GPU performance.

## Included
- `ALPHAA_TWEAKS.sh` — apply, inspect, and restore the supported Android animation settings.
- `LICENSE` — MIT.

## Compatibility
Android devices where the command runner has permission to use Android's `settings` command (for example, an authorized ADB shell or a compatible privileged shell runner). Infinix/XOS support can vary by firmware. The script checks commands and reports failures.

## Use
1. Download the script or repository ZIP.
2. Run it from VOID ADB / AxManager's shell-script runner, or an authorized ADB shell.
3. Apply: `sh ALPHAA_TWEAKS.sh apply`
4. Check: `sh ALPHAA_TWEAKS.sh status`
5. Undo: `sh ALPHAA_TWEAKS.sh restore`

The script saves original values in `/sdcard/Download/ALPHAA_TWEAKS_backup.txt` when that path is writable; otherwise it uses a temporary backup in `/data/local/tmp` when permitted. Keep the backup file if you want to restore later.

## What it changes
Only these standard Android global animation scales:
- `window_animation_scale`
- `transition_animation_scale`
- `animator_duration_scale`

The apply profile sets them to `0.5` for a snappier interface. This changes animation timing, **not game FPS, network latency, CPU/GPU clocks, or thermal limits**. It does not modify Free Fire files or game data.

## Safety
- No root, boot image, kernel, SELinux, thermal, or CPU/GPU governor changes.
- No package disabling, app killing, or data deletion.
- Restore returns the saved values.
- If a command is denied, do not bypass Android security; use a properly authorized shell.

Community project. Test on your own device and firmware.
# ALPHAA_TWEAKS

**Non-root Android UI animation utility with separate AxManager plugin packaging.**

This repository contains a conservative, reversible animation profile. It does not require Magisk/root and does not claim to unlock hidden CPU/GPU performance.

## Included
- `ALPHAA_TWEAKS.sh` — generic script for an authorized Android shell runner.
- `axmanager/` — installable AxManager plugin, with Action-button apply and QuickShell status/restore command.
- `tools/device_audit.sh` — read-only device diagnostics.
- `tests/test_axmanager_action.sh` — mocked regression test for apply, backup, status, and restore.
- `LICENSE` — MIT.

## Compatibility
The AxManager ZIP is specifically packaged for AxManager plugins (server version 3.0+). The standalone shell script can run only where the shell has permission to use Android's `settings` command. A separate VOID ADB installer/package is **not yet verified or claimed**; do not install the AxManager ZIP as a VOID module.

## AxManager use
1. Install the `ALPHAA_TWEAKS_AXMANAGER.zip` from the latest successful GitHub Actions build.
2. In AxManager, open Plugins and tap **+** to install; re-ignite if requested.
3. Tap the plugin's **Action** button. It now applies the profile by default, verifies the values, and prints the result.
4. In AxManager QuickShell, run `alphaa-tweaks status` to inspect or `alphaa-tweaks restore` to restore the saved originals.

## Standalone script use
Run from an authorized shell:
- `sh ALPHAA_TWEAKS.sh apply`
- `sh ALPHAA_TWEAKS.sh status`
- `sh ALPHAA_TWEAKS.sh restore`

## What it changes
Only these Android global animation scales:
- `window_animation_scale`
- `transition_animation_scale`
- `animator_duration_scale`

The apply profile sets them to `0.5` for snappier interface transitions. This changes UI animation timing, **not game FPS, network latency, CPU/GPU clocks, or thermal limits**. It does not modify Free Fire files or game data.

## Safety
- No boot-time or automatic performance changes.
- No root, boot image, kernel, SELinux, thermal, or CPU/GPU governor changes.
- No package disabling, app killing, or data deletion.
- Original values are backed up once and can be restored.
- If a command is denied or read-back verification fails, the plugin reports failure; do not bypass Android security.

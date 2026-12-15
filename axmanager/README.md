# ALPHAA TWEAKS — AxManager plugin

## Install
1. In AxManager, open **Plugins** and tap **+** to install the ZIP.
2. Re-ignite if requested.
3. Open the plugin's **Action**.

## Apply
AxManager runs `action.sh` without arguments when its Action button is tapped. This build deliberately defaults that no-argument run to **apply**. It saves the three original animation values once, writes 0.5, then reads every value back and reports success only if all three match.

## Status and restore
Open AxManager QuickShell and run:
- `alphaa-tweaks status`
- `alphaa-tweaks restore`

The command is installed in the plugin's `system/bin` directory and is added to AxManager's PATH.

## Scope and safety
Only these Android global animation settings are changed:
- `window_animation_scale`
- `transition_animation_scale`
- `animator_duration_scale`

This changes UI animation timing, not game FPS, CPU/GPU clocks, thermal limits, or network latency. No boot-time changes are made. If a setting write is denied, the action reports failure and keeps the original backup.

Target metadata: `axeronPlugin=30000` (AxManager server 3.0+). Actual write access depends on the active AxManager shell permissions and Android build.

VOID ADB compatibility is not claimed by this AxManager package. A separate VOID-specific package requires verified VOID module-format documentation and device testing.

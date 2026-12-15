# ALPHAA TWEAKS — AxManager plugin

This is a non-root AxManager plugin ZIP package. It provides a user-triggered animation-scale adjustment and restore operation.

## Install
1. Download the `ALPHAA_TWEAKS_AXMANAGER.zip` asset from the GitHub Actions build artifact or Releases.
2. In AxManager, open Plugins and tap **+** to install the ZIP.
3. Re-ignite when AxManager requests it.
4. Open the plugin's **Action**.

## Use
The Action script accepts:
- `status` — read current animation scales.
- `apply` — save the original values once, then set the three global animation scales to 0.5.
- `restore` — restore saved values.

The plugin does not run automatic performance tweaks. It does not claim to increase game FPS, change CPU/GPU clocks, bypass thermal limits, or improve Free Fire network latency. Animation scales affect Android UI transitions only.

## Compatibility and safety
Target metadata is `axeronPlugin=30000` (AxManager server 3.0+). The plugin uses Android's `settings` command in the AxManager shell environment. Actual device behavior can vary by Android build and permission state. Test on-device; if settings writes are denied, the action reports failure.

VOID ADB compatibility is not claimed until its current module installer/runtime format has been independently verified.

# Device Audit (Read-only)

Run from VOID ADB, AxManager, or another Android shell that exposes standard Android utilities:

```sh
sh tools/device_audit.sh
```

The script writes `ALPHAA_DEVICE_REPORT.txt` to `/sdcard/Download` when shared storage is available, otherwise to `/data/local/tmp`.

It reports basic build properties, memory availability, display size/density, battery status/temperature, data-partition storage, and whether common shell commands/global-settings reads are available.

**Privacy:** it deliberately does not collect IMEI, serial number, account information, contacts, installed-app lists, or location. Review the report before sharing because model and build details can still identify a device.

**Safety:** read-only; it does not change Android settings, install packages, require root, or claim to boost FPS.

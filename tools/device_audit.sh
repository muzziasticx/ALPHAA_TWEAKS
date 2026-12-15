#!/system/bin/sh
# ALPHAA TWEAKS - safe, read-only Android device report
# Compatible with Android shell environments where getprop/dumpsys are available.
# Does not collect IMEI, serial number, account data, or installed-app lists.

OUT="/sdcard/Download/ALPHAA_DEVICE_REPORT.txt"
TMP="/data/local/tmp/alphaa_device_report.txt"

if ! command -v getprop >/dev/null 2>&1; then
  echo "ERROR: getprop is unavailable in this shell."
  exit 1
fi

{
  echo "ALPHAA TWEAKS - DEVICE REPORT"
  echo "Generated: $(date 2>/dev/null || echo unknown)"
  echo
  echo "[DEVICE]"
  echo "Manufacturer: $(getprop ro.product.manufacturer)"
  echo "Brand: $(getprop ro.product.brand)"
  echo "Model: $(getprop ro.product.model)"
  echo "Device: $(getprop ro.product.device)"
  echo "Android: $(getprop ro.build.version.release)"
  echo "SDK: $(getprop ro.build.version.sdk)"
  echo "Build: $(getprop ro.build.display.id)"
  echo
  echo "[MEMORY]"
  if command -v awk >/dev/null 2>&1 && [ -r /proc/meminfo ]; then
    awk '/MemTotal|MemAvailable/ {print}' /proc/meminfo
  else
    echo "Memory information unavailable"
  fi
  echo
  echo "[DISPLAY]"
  echo "Resolution/density: $(wm size 2>/dev/null) / $(wm density 2>/dev/null)"
  echo
  echo "[BATTERY]"
  dumpsys battery 2>/dev/null | grep -E 'level:|temperature:|health:|status:' 2>/dev/null
  echo
  echo "[STORAGE]"
  df -h /data 2>/dev/null
  echo
  echo "[SHELL CAPABILITIES]"
  for cmd in getprop settings dumpsys wm df awk; do
    if command -v "$cmd" >/dev/null 2>&1; then
      echo "$cmd: available"
    else
      echo "$cmd: unavailable"
    fi
  done
  echo
  echo "[PERMISSION CHECK]"
  if command -v settings >/dev/null 2>&1; then
    if settings get global window_animation_scale >/dev/null 2>&1; then
      echo "Global settings read: allowed"
    else
      echo "Global settings read: denied"
    fi
  else
    echo "settings command unavailable"
  fi
  echo
  echo "This report is read-only. Review it before sharing; it may contain device/build details."
} > "$TMP" 2>/dev/null

if [ ! -s "$TMP" ]; then
  echo "ERROR: Could not create report. Check shell file permissions."
  exit 1
fi

if [ -d /sdcard/Download ] && cp "$TMP" "$OUT" 2>/dev/null; then
  echo "Report saved: $OUT"
else
  echo "Shared storage unavailable. Report saved: $TMP"
fi

#!/system/bin/sh
# ALPHAA_TWEAKS — conservative, reversible Android UI animation profile
# Usage: sh ALPHAA_TWEAKS.sh {apply|status|restore}

BACKUP="/sdcard/Download/ALPHAA_TWEAKS_backup.txt"
TMP_BACKUP="/data/local/tmp/ALPHAA_TWEAKS_backup.txt"
KEYS="window_animation_scale transition_animation_scale animator_duration_scale"

get_backup_path() {
  if [ -f "$BACKUP" ]; then echo "$BACKUP"
  elif [ -f "$TMP_BACKUP" ]; then echo "$TMP_BACKUP"
  else echo ""; fi
}

save_originals() {
  target="$BACKUP"
  dir="/sdcard/Download"
  if [ ! -d "$dir" ] || [ ! -w "$dir" ]; then
    target="$TMP_BACKUP"
  fi
  if [ -f "$target" ]; then
    echo "Backup already exists: $target (keeping original backup)"
    return 0
  fi
  : > "$target" 2>/dev/null || return 1
  for key in $KEYS; do
    value=$(settings get global "$key" 2>/dev/null)
    [ -z "$value" ] && value="null"
    echo "$key=$value" >> "$target"
  done
  echo "Saved original settings: $target"
}

apply_profile() {
  command -v settings >/dev/null 2>&1 || {
    echo "ERROR: Android settings command unavailable."; exit 1;
  }
  save_originals || {
    echo "ERROR: Could not save a backup. No settings changed."; exit 1;
  }
  failed=0
  for key in $KEYS; do
    settings put global "$key" 0.5 2>/dev/null || failed=1
  done
  if [ "$failed" -eq 0 ]; then
    echo "Applied: UI animation scales set to 0.5."
    echo "This does not increase game FPS or change CPU/GPU performance."
  else
    echo "One or more writes were denied. Check shell authorization."
    echo "Restore if needed: sh ALPHAA_TWEAKS.sh restore"
    exit 1
  fi
}

show_status() {
  for key in $KEYS; do
    printf "%s = " "$key"
    settings get global "$key" 2>/dev/null
  done
}

restore_profile() {
  file=$(get_backup_path)
  if [ -z "$file" ]; then
    echo "ERROR: No backup found. Nothing restored."
    exit 1
  fi
  failed=0
  while IFS='=' read -r key value; do
    case "$key" in
      window_animation_scale|transition_animation_scale|animator_duration_scale)
        if [ "$value" = "null" ] || [ -z "$value" ]; then
          settings delete global "$key" 2>/dev/null || failed=1
        else
          settings put global "$key" "$value" 2>/dev/null || failed=1
        fi
        ;;
    esac
  done < "$file"
  if [ "$failed" -eq 0 ]; then
    echo "Original values restored from: $file"
  else
    echo "Some restore commands were denied. Check shell authorization."
    exit 1
  fi
}

case "$1" in
  apply) apply_profile ;;
  status|"") show_status ;;
  restore) restore_profile ;;
  *)
    echo "Usage: sh ALPHAA_TWEAKS.sh {apply|status|restore}"
    exit 2
    ;;
esac

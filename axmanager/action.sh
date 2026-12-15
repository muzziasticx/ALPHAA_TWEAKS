#!/system/bin/sh
# ALPHAA TWEAKS — AxManager shell plugin
# AxManager's Action button runs action.sh without arguments, so default to apply.
MODDIR=${0%/*}
PLUGIN_ID=alphaa_tweaks
STATE_DIR="${AXERONDIR:-/data/local/tmp}/${PLUGIN_ID}_state"
BACKUP="$STATE_DIR/animation_scales.txt"
KEYS="window_animation_scale transition_animation_scale animator_duration_scale"

get_scale() {
  settings get global "$1" 2>/dev/null | tr -d '\r'
}

fail() {
  echo "ERROR: $*"
  exit 1
}

save_once() {
  mkdir -p "$STATE_DIR" || return 1
  [ -f "$BACKUP" ] && return 0
  tmp="$BACKUP.tmp.$$"
  : > "$tmp" || return 1
  for key in $KEYS; do
    value=$(get_scale "$key")
    [ -n "$value" ] || value=null
    printf '%s=%s\n' "$key" "$value" >> "$tmp" || { rm -f "$tmp"; return 1; }
  done
  mv "$tmp" "$BACKUP" || { rm -f "$tmp"; return 1; }
}

show_status() {
  echo "ALPHAA TWEAKS — AxManager"
  for key in $KEYS; do
    printf '%s=%s\n' "$key" "$(get_scale "$key")"
  done
  if [ -f "$BACKUP" ]; then
    echo "Backup: present"
  else
    echo "Backup: absent"
  fi
}

apply_profile() {
  command -v settings >/dev/null 2>&1 || fail "Android settings command is unavailable."
  save_once || fail "Could not save original settings; no changes attempted."
  failed=0
  for key in $KEYS; do
    settings put global "$key" 0.5 >/dev/null 2>&1 || failed=1
    actual=$(get_scale "$key")
    [ "$actual" = "0.5" ] || failed=1
  done
  if [ "$failed" -ne 0 ]; then
    echo "APPLY FAILED: one or more settings writes were denied or did not stick."
    echo "Original backup retained at: $BACKUP"
    show_status
    exit 1
  fi
  echo "APPLY SUCCESS: all three animation scales verified at 0.5."
  echo "This changes Android UI animation timing only; it does not increase game FPS."
  show_status
}

restore_profile() {
  [ -f "$BACKUP" ] || fail "No backup found; nothing was restored."
  failed=0
  while IFS='=' read -r key value; do
    case "$key" in
      window_animation_scale|transition_animation_scale|animator_duration_scale)
        if [ "$value" = "null" ] || [ -z "$value" ]; then
          settings delete global "$key" >/dev/null 2>&1 || failed=1
        else
          settings put global "$key" "$value" >/dev/null 2>&1 || failed=1
        fi
        ;;
    esac
  done < "$BACKUP"
  [ "$failed" -eq 0 ] || fail "Some restore writes failed. Backup was kept."
  echo "RESTORE SUCCESS: saved original values have been restored."
  show_status
}

case "${1:-apply}" in
  apply) apply_profile ;;
  status) show_status ;;
  restore) restore_profile ;;
  *) echo "Usage: alphaa-tweaks {apply|status|restore}"; exit 2 ;;
esac

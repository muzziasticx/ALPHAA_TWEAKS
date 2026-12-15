#!/system/bin/sh
MODDIR=${0%/*}
STATE_DIR="${AXERONDIR:-${MODDIR%/*}}/alphaa_tweaks_state"
BACKUP="$STATE_DIR/animation_scales.txt"
mkdir -p "$STATE_DIR" || exit 1

get_scale() {
  settings get global "$1" 2>/dev/null
}

save_once() {
  if [ ! -f "$BACKUP" ]; then
    {
      printf 'window_animation_scale=%s\n' "$(get_scale window_animation_scale)"
      printf 'transition_animation_scale=%s\n' "$(get_scale transition_animation_scale)"
      printf 'animator_duration_scale=%s\n' "$(get_scale animator_duration_scale)"
    } > "$BACKUP" || return 1
  fi
}

case "${1:-status}" in
  apply)
    save_once || { echo "Could not save original values."; exit 1; }
    settings put global window_animation_scale 0.5 &&
    settings put global transition_animation_scale 0.5 &&
    settings put global animator_duration_scale 0.5 || {
      echo "Apply failed; use restore if needed."
      exit 1
    }
    echo "Animation scales set to 0.5. This changes UI animation only; it does not unlock FPS."
    ;;
  restore)
    [ -f "$BACKUP" ] || { echo "No backup found."; exit 1; }
    while IFS='=' read -r key value; do
      case "$key" in
        window_animation_scale|transition_animation_scale|animator_duration_scale)
          case "$value" in
            ''|null) echo "Skipping unavailable value for $key";;
            *) settings put global "$key" "$value";;
          esac
          ;;
      esac
    done < "$BACKUP"
    echo "Restore commands sent. Check Android animation settings."
    ;;
  status)
    echo "ALPHAA TWEAKS — AxManager plugin"
    echo "window_animation_scale=$(get_scale window_animation_scale)"
    echo "transition_animation_scale=$(get_scale transition_animation_scale)"
    echo "animator_duration_scale=$(get_scale animator_duration_scale)"
    echo "Backup: $([ -f "$BACKUP" ] && echo present || echo absent)"
    echo "No automatic CPU/GPU/thermal/network changes are made."
    ;;
  *)
    echo "Usage: action.sh {status|apply|restore}"
    exit 2
    ;;
esac

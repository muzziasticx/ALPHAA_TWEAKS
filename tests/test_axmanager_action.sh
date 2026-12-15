#!/system/bin/sh
set -eu
ROOT_DIR=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
ACTION="$ROOT_DIR/axmanager/action.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT HUP INT TERM
mkdir -p "$TMP/bin" "$TMP/axeron"
DB="$TMP/settings.db"
printf 'window_animation_scale=1.0\ntransition_animation_scale=1.0\nanimator_duration_scale=1.0\n' > "$DB"
cat > "$TMP/bin/settings" <<'MOCK'
#!/bin/sh
[ "$2" = global ] || exit 2
key=$3
case "$1" in
  get)
    awk -F= -v k="$key" '$1==k { print $2; found=1 } END { if (!found) print "null" }' "$MOCK_SETTINGS_DB"
    ;;
  put)
    value=$4
    tmp="$MOCK_SETTINGS_DB.tmp"
    awk -F= -v k="$key" '$1!=k { print }' "$MOCK_SETTINGS_DB" > "$tmp"
    printf '%s=%s\n' "$key" "$value" >> "$tmp"
    mv "$tmp" "$MOCK_SETTINGS_DB"
    ;;
  delete)
    tmp="$MOCK_SETTINGS_DB.tmp"
    awk -F= -v k="$key" '$1!=k { print }' "$MOCK_SETTINGS_DB" > "$tmp"
    mv "$tmp" "$MOCK_SETTINGS_DB"
    ;;
  *) exit 2 ;;
esac
MOCK
chmod 0755 "$TMP/bin/settings"
export PATH="$TMP/bin:$PATH"
export MOCK_SETTINGS_DB="$DB"
export AXERONDIR="$TMP/axeron"

sh "$ACTION" apply
for key in window_animation_scale transition_animation_scale animator_duration_scale; do
  value=$(settings get global "$key")
  [ "$value" = "0.5" ] || { echo "FAIL: $key was $value after apply"; exit 1; }
done
[ -s "$AXERONDIR/alphaa_tweaks_state/animation_scales.txt" ] || { echo "FAIL: backup missing"; exit 1; }
sh "$ACTION" status
sh "$ACTION" restore
for key in window_animation_scale transition_animation_scale animator_duration_scale; do
  value=$(settings get global "$key")
  [ "$value" = "1.0" ] || { echo "FAIL: $key was $value after restore"; exit 1; }
done
echo "PASS: apply, read-back verification, backup, status, and restore."

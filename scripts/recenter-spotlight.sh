#!/bin/zsh
#
# Recenter Spotlight
# Resets the macOS 27 Spotlight window to its default centered position.
#
# Based on a tip by u/No-Rice-7478 on r/MacOS:
# https://www.reddit.com/r/MacOS/comments/1wyitj5/comment/19rrrdqbpuayr/
#
# Works in zsh (macOS default) and bash.

APP="Siri AI"
BUNDLE="com.apple.campo"
KEYS=(userHasMovedWindow lastWindowPosition lastVisibleScreenRect)
TITLE="Recenter Spotlight"

notify() {
  osascript -e 'on run argv' \
    -e 'display notification (item 2 of argv) with title (item 1 of argv) sound name (item 3 of argv)' \
    -e 'end run' "$1" "$2" "$3"
}

# Exit 0 after notifying, so Shortcuts doesn't show a second error dialog.
fail() { notify "$TITLE failed" "$1" "Basso"; exit 0; }

clear_keys() {
  for key in "${KEYS[@]}"; do
    defaults delete "$BUNDLE" "$key" >/dev/null 2>&1
  done
}

# 1. Clear the saved position, quit the app, wait for it to fully close,
#    then clear again in case it wrote its position on the way out.
clear_keys
killall -9 "$APP" 2>/dev/null
for i in {1..20}; do
  pgrep -x "$APP" >/dev/null || break
  sleep 0.1
done
clear_keys

# 2. Make sure the saved position is really gone.
if defaults read "$BUNDLE" userHasMovedWindow >/dev/null 2>&1; then
  fail "Couldn't clear the saved window position."
fi

# 3. Relaunch.
if ! err=$(open -b "$BUNDLE" 2>&1); then
  [[ -z "$err" ]] && err="Could not relaunch $APP."
  fail "$err"
fi

notify "$TITLE" "Spotlight is centered again." "Glass"

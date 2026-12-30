#!/bin/bash
# Career HQ installer for Mac.
# Downloads Career HQ from this repository, puts it in Applications and opens it.
# It never asks for your password, and it never touches your saved work, which
# lives in ~/Library/Application Support/Career HQ.
set -euo pipefail

source_url="https://raw.githubusercontent.com/jack-clifford/career-hq/main"

stop() { printf '\n%s\n' "$1" >&2; exit 1; }

main() {
  [[ $(uname -s) == Darwin ]] || stop "This installer is for Mac. On Windows, use the browser version instead."

  if (( $(sw_vers -productVersion | cut -d. -f1) < 14 )); then
    local page="$HOME/Desktop/Career HQ in your browser.html"
    echo "The app needs macOS 14 or newer, so I'm getting the browser version."
    curl -fsSL "$source_url/career-hq-browser.html" -o "$page" || stop "The download didn't finish. Check your internet and try again."
    open "$page"
    echo "Done. It's on your Desktop: Career HQ in your browser."
    return
  fi

  local folder=/Applications
  [[ -w $folder ]] || folder="$HOME/Applications"
  mkdir -p "$folder"
  local app="$folder/Career HQ.app"

  if pgrep -x CareerHQ >/dev/null; then stop "Career HQ is open. Quit it, then run this again."; fi
  if [[ -e $app ]] && [[ $(defaults read "$app/Contents/Info" CFBundleIdentifier 2>/dev/null) != studio.cliffside.careerhq ]]; then
    stop "There's already a different app called Career HQ in $folder. Move it first, then run this again."
  fi

  # Not local: the cleanup runs after main returns.
  work=$(mktemp -d "$folder/.career-hq.XXXXXX")
  trap 'rm -rf "$work"' EXIT

  echo "Downloading Career HQ..."
  curl -fsSL "$source_url/CareerHQ.zip" -o "$work/CareerHQ.zip" || stop "The download didn't finish. Check your internet and try again."
  ditto -x -k "$work/CareerHQ.zip" "$work" && codesign --verify --strict "$work/Career HQ.app" 2>/dev/null ||
    stop "The download was damaged. Nothing was changed. Please try again."

  echo "Adding it to Applications..."
  if [[ -e $app ]]; then mv "$app" "$work/previous.app"; fi
  mv "$work/Career HQ.app" "$app"
  open "$app"
  echo "Done. Career HQ is open, and it's in $folder. You can close this window."
}

# Last line on purpose: a half-finished download runs nothing.
main

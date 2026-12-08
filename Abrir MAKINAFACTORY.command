#!/bin/bash
cd "$(dirname "$0")"
APP="$PWD/MAKINAFACTORY.html"
for B in "Google Chrome" "Microsoft Edge" "Brave Browser" "Chromium"; do
  if [ -d "/Applications/$B.app" ]; then
    open -na "$B" --args --app="file://$APP" --window-size=1100,820
    exit 0
  fi
done
open "$APP"

#!/usr/bin/env bash
# Debug helper: open the installed debug app on a route in the booted iOS simulator and
# save a screenshot. Usage: tool/shot.sh /classes out.png [light|dark]
set -euo pipefail
ROUTE="$1"; OUT="$2"; MODE="${3:-light}"
APP=com.example.jdgymsconcept
xcrun simctl ui booted appearance "$MODE" >/dev/null
DATA=$(xcrun simctl get_app_container booted "$APP" data)
mkdir -p "$DATA/Documents"
printf "%s\n%s\n" "$ROUTE" "${LOGIN:-@nolock}" > "$DATA/Documents/start_route.txt"
xcrun simctl terminate booted "$APP" >/dev/null 2>&1 || true
xcrun simctl launch booted "$APP" >/dev/null
sleep "${WAIT:-6}"
xcrun simctl io booted screenshot "$OUT" >/dev/null

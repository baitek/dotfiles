#!/bin/sh
set -e
udevadm settle --timeout=10 || true
for card in headset Headset; do
  [ -d "/proc/asound/$card" ] || continue
  amixer -q -c "$card" sset 'PCM,0' 100% unmute
  amixer -q -c "$card" sset 'PCM,1' 100% unmute
  amixer -q -c "$card" sset 'Mic,0' 100% unmute
  amixer -q -c "$card" sset 'Mic,1' 100% unmute
done

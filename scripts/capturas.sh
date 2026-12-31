#!/bin/bash
# Abre la app con datos ficticios en un simulador de iPhone y uno de iPad,
# y guarda capturas en claro y oscuro dentro de capturas/.
# Solo funciona en macOS con Xcode (GitHub Actions).
set -euo pipefail

app="$1"
bundle_id="com.espacio.limpieza"
out="capturas"
mkdir -p "$out"

# Imprime el identificador del primer simulador disponible, por orden de preferencia.
elegir_simulador() {
  xcrun simctl list devices available -j | python3 -c '
import json, sys

runtimes = json.load(sys.stdin)["devices"]
for prefix in sys.argv[1:]:
    for runtime in sorted(runtimes, reverse=True):
        if ".iOS-" not in runtime:
            continue
        for device in runtimes[runtime]:
            if device["name"].startswith(prefix):
                print(device["udid"])
                sys.exit()
sys.exit("No hay simulador para: " + ", ".join(sys.argv[1:]))
' "$@"
}

capturar() {
  local nombre="$1" id="$2"
  xcrun simctl boot "$id" || true
  xcrun simctl bootstatus "$id" -b
  xcrun simctl status_bar "$id" override --time "9:41" || true
  xcrun simctl install "$id" "$app"
  xcrun simctl privacy "$id" grant photos "$bundle_id"
  local modo
  for modo in light dark; do
    xcrun simctl ui "$id" appearance "$modo"
    xcrun simctl launch --terminate-running-process "$id" "$bundle_id" -demo
    sleep 8
    xcrun simctl io "$id" screenshot "$out/$nombre-$modo.png"
  done
  xcrun simctl shutdown "$id"
}

iphone="$(elegir_simulador "iPhone 17" "iPhone")"
ipad="$(elegir_simulador "iPad Air 11-inch" "iPad")"
capturar iphone "$iphone"
capturar ipad "$ipad"
ls -la "$out"

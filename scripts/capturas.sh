#!/bin/bash
# Abre la app con datos ficticios en un simulador y guarda capturas de cada caso en capturas/.
# Uso: capturas.sh RUTA.app NOMBRE MODELO [VERSION_DE_IOS]
#   capturas.sh Espacio.app ipad-26 "iPad Air 11-inch" 26.2
# Solo funciona en macOS con Xcode (GitHub Actions).
set -euo pipefail

app="$1"
nombre="$2"
modelo="$3"
version="${4:-}"
bundle_id="com.espacio.limpieza"
out="capturas"
mkdir -p "$out"

# Primer simulador disponible de ese modelo, en la versión pedida o en la más nueva.
id="$(xcrun simctl list devices available -j | python3 -c '
import json, sys

modelo, version = sys.argv[1], sys.argv[2].replace(".", "-")
runtimes = json.load(sys.stdin)["devices"]
for runtime in sorted(runtimes, reverse=True):
    if ".iOS-" + version not in runtime:
        continue
    for device in runtimes[runtime]:
        if device["name"].startswith(modelo):
            print(device["udid"])
            sys.exit()
sys.exit(f"No hay simulador para {modelo} {version}")
' "$modelo" "$version")"

abrir() {
  xcrun simctl launch --terminate-running-process "$id" "$bundle_id" \
    -demo "$1" -AppleLanguages "(es-MX)" -AppleLocale es_MX
}

tomar() {
  local captura="$1" caso="$2"
  abrir "$caso"
  sleep 4
  xcrun simctl io "$id" screenshot "$out/$nombre-$captura.png"
}

xcrun simctl boot "$id" || true
xcrun simctl bootstatus "$id" -b
xcrun simctl status_bar "$id" override --time "9:41" || true
xcrun simctl install "$id" "$app"

# La primera vez que abre tarda más: esa no se captura.
abrir full
sleep 10

for modo in light dark; do
  xcrun simctl ui "$id" appearance "$modo"
  for caso in full roomy permission; do
    tomar "$caso-$modo" "$caso"
  done
done

# Accesibilidad: texto muy grande y, aparte, Reducir movimiento con Reducir transparencia.
xcrun simctl ui "$id" appearance light
xcrun simctl ui "$id" content_size accessibility-extra-extra-extra-large
tomar "texto-grande" full
tomar "texto-grande-cifra-larga" roomy
tomar "texto-grande-permiso" permission
xcrun simctl ui "$id" content_size large
for ajuste in ReduceMotionEnabled EnhancedBackgroundContrastEnabled; do
  xcrun simctl spawn "$id" defaults write com.apple.Accessibility "$ajuste" -bool true
done
tomar "reducir" permission

ls -la "$out"

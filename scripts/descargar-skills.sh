#!/bin/bash
# Descarga las skills de terceros que usa este proyecto en .claude/skills/.
# Cada una queda fija en una versión revisada; para actualizar, cambia la versión y vuelve a leerla.
# Necesita git. En Windows se ejecuta con Git Bash.
set -euo pipefail
cd "$(dirname "$0")/.."

descargar() {
  local nombre="$1" repo="$2" version="$3" ruta="$4"
  local destino=".claude/skills/$nombre" tmp
  tmp="$(mktemp -d)"
  git -C "$tmp" init -q
  git -C "$tmp" config core.autocrlf false
  git -C "$tmp" remote add origin "https://github.com/$repo"
  # Por entrada estándar: como argumento, Git Bash convierte "/ruta" en "C:/Program Files/Git/ruta".
  printf '/%s/\n/LICENSE*\n' "$ruta" | git -C "$tmp" sparse-checkout set --no-cone --stdin
  git -C "$tmp" fetch -q --depth 1 --filter=blob:none origin "$version"
  git -C "$tmp" -c advice.detachedHead=false checkout -q FETCH_HEAD
  if [ ! -f "$tmp/$ruta/SKILL.md" ]; then
    echo "ERROR: $repo no tiene $ruta/SKILL.md en $version" >&2
    rm -rf "$tmp"
    return 1
  fi
  rm -rf "$destino"
  mkdir -p "$destino"
  cp -R "$tmp/$ruta/." "$destino/"
  cp "$tmp"/LICENSE* "$destino/"
  # Solo texto: los scripts y logos que traen algunas son para Mac o adorno.
  rm -rf "$destino/scripts" "$destino/assets" "$destino/agents"
  rm -rf "$tmp"
  echo "ok  $nombre  ($repo)"
}

descargar swiftui-expert-skill  AvdLee/SwiftUI-Agent-Skill            5d05fea14f6a570b347ff20326a874ed8e4e5c0b  skills/swiftui-expert-skill
descargar swiftui-liquid-glass  FloWritesCode/fwc-swiftui-skills      37a292368105538b427b4bda5ceefe166ecfcbfa  skills/swiftui-liquid-glass
descargar swift-concurrency     AvdLee/Swift-Concurrency-Agent-Skill  73194a07a3f1ae43bcd0a2c985a9c49c0a8d371f  skills/swift-concurrency
descargar axiom-media           CharlesWiltgen/Axiom                  1df6cbc70a7a67e759e20390ab1730efce938a96  .claude-plugin/plugins/axiom/skills/axiom-media
descargar axiom-vision          CharlesWiltgen/Axiom                  1df6cbc70a7a67e759e20390ab1730efce938a96  .claude-plugin/plugins/axiom/skills/axiom-vision
descargar background-execution  n0an/Background-Execution-Agent-Skill 09e60576a5b396be0b03610cf9710d5f84a0017d  background-execution
descargar swiftui-pro           twostraws/SwiftUI-Agent-Skill         f2920b63995263f57b3e198674e89a602efba6d2  swiftui-pro

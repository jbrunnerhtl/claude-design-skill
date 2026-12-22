#!/usr/bin/env bash
# Installiert den design-Skill nach ~/.claude (oder nach $CLAUDE_CONFIG_DIR).
# Vorhandene Dateien werden vorher gesichert.
set -euo pipefail
quelle="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ziel="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
sicherung="$ziel/design-skill-sicherung/$(date +%Y-%m-%d-%H%M%S)"

teile=(skills/design)
for f in "$quelle"/agents/design-*.md; do teile+=("agents/$(basename "$f")"); done
for f in "$quelle"/commands/design-*.md; do teile+=("commands/$(basename "$f")"); done

gesichert=0
for t in "${teile[@]}"; do
  if [ -e "$ziel/$t" ]; then
    mkdir -p "$sicherung/$(dirname "$t")"
    cp -R "$ziel/$t" "$sicherung/$t"
    gesichert=1
  fi
done

mkdir -p "$ziel/skills/design" "$ziel/agents" "$ziel/commands"
for t in "${teile[@]}"; do
  if [ -d "$quelle/$t" ]; then
    # Das eigene Feedback-Log bleibt erhalten, die Vorlage kommt nur beim ersten Mal.
    log=""; [ -f "$ziel/$t/log.md" ] && log="$(cat "$ziel/$t/log.md")"
    cp -R "$quelle/$t/." "$ziel/$t/"
    [ -n "$log" ] && printf '%s\n' "$log" > "$ziel/$t/log.md"
  else cp "$quelle/$t" "$ziel/$t"; fi
done

echo "Installiert nach: $ziel"
if [ "$gesichert" = 1 ]; then echo "Alte Fassung gesichert in: $sicherung"; fi
echo "Starte Claude Code neu, damit Skill, Befehle und Spezialisten geladen werden."

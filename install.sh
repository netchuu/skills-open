#!/usr/bin/env bash
# Copy these skills and agents into Claude Code's user folder. Never overwrites what is already there.
#   ./install.sh                 everything except gstack
#   ./install.sh st cdreview     only the named skills (and the review agents)
#   ./install.sh gstack         gstack, through its own setup (needs Bun; adds hooks to settings.json)
#   CLAUDE_CONFIG_DIR=…          another config folder (default ~/.claude)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
target="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
mkdir -p "$target/skills" "$target/agents"
added=0 kept=0

put() { # source, destination
  if [[ -e "$2" || -L "$2" ]]; then echo "kept yours: $2"; kept=$((kept + 1)); else cp -R "$1" "$2"; added=$((added + 1)); fi
}

gstack() {
  if [[ -e "$target/skills/gstack" ]]; then echo "kept yours: $target/skills/gstack"; kept=$((kept + 1)); return; fi
  cp -R "$here/third-party/gstack" "$target/skills/gstack"
  (cd "$target/skills/gstack" && ./setup --pack full)
  added=$((added + 1))
}

if (($#)); then
  for name in "$@"; do
    if [[ "$name" == gstack ]]; then gstack
    elif [[ -f "$here/skills/$name/SKILL.md" ]]; then put "$here/skills/$name" "$target/skills/$name"
    elif [[ -f "$here/third-party/$name/SKILL.md" ]]; then put "$here/third-party/$name" "$target/skills/$name"
    else echo "no skill named $name" >&2; exit 1; fi
  done
else
  for dir in "$here"/skills/*/ "$here"/third-party/*/; do dir="${dir%/}"; [[ "$(basename "$dir")" == gstack ]] || put "$dir" "$target/skills/$(basename "$dir")"; done
fi
for file in "$here"/agents/*.md; do put "$file" "$target/agents/$(basename "$file")"; done
echo "Added $added, kept $kept. Start a new Claude Code session to use them."

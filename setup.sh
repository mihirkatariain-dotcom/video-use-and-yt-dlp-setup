#!/usr/bin/env bash
# Install the tools in this repository for Claude Code (Debian/Ubuntu cloud machine).
set -euo pipefail
R="$(cd "$(dirname "$0")" && pwd)"; T="$R/tools"; K="$HOME/.claude/skills"; mkdir -p "$K"

command -v tesseract >/dev/null || { apt-get update -qq && apt-get install -y -qq tesseract-ocr; }
# yt-dlp is not stored here: fetch the reviewed commit from its own repository.
YT=526601c4a3910b18638c9def33cb677dfa901317
if [ "$(git -C "$T/yt-dlp" rev-parse HEAD 2>/dev/null || true)" != "$YT" ]; then
  git init -q "$T/yt-dlp"
  git -C "$T/yt-dlp" fetch -q --depth 1 https://github.com/yt-dlp/yt-dlp.git "$YT"
  git -C "$T/yt-dlp" checkout -q --detach FETCH_HEAD
fi

pip install --break-system-packages -q "$T/video-use" "$T/yt-dlp[default]" numpy Pillow PyYAML websockets openai-whisper
(cd "$T/remotion-project" && npm ci --no-audit --no-fund)

# Placeholder only: the real key is a network secret added by the cloud proxy.
for d in video-use sfx; do [ -f "$T/$d/.env" ] || echo 'ELEVENLABS_API_KEY=added-by-proxy' > "$T/$d/.env"; done

# A skill folder that already exists (not a link) is left as it is.
link() { if [ -e "$K/$2" ] && [ ! -L "$K/$2" ]; then echo "kept existing $K/$2"; else ln -sfn "$1" "$K/$2"; fi; }
link "$T/video-use" video-use
link "$T/add-zooms" add-zooms
link "$T/b-roll-finder" find-broll
link "$T/color-grade-ai" color-grade
link "$T/dissect/plugins/dissect/skills/dissect" dissect
link "$T/instagram-carousel-skill/instagram-carousel" instagram-carousel
for d in "$T"/remotion-skills/skills/*/; do link "${d%/}" "$(basename "$d")"; done

# suggest-sfx refers to the folder holding its tools, so point it at this clone.
mkdir -p "$K/suggest-sfx"
sed "s#/home/user/video-tools/sfx#$T/sfx#g" "$R/skills/suggest-sfx/SKILL.md" > "$K/suggest-sfx/SKILL.md"

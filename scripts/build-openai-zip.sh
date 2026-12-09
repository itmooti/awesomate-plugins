#!/bin/sh
# Builds the ChatGPT plugin ZIP in OpenAI's portable layout: plugin.json and mcp.json at the root,
# the chat skills under skills/ (openai/skills/<name>/ replaces a Grok-worded skill with ChatGPT's edition), the logo under assets/. Bump "version" in openai/plugin.json before
# each upload: OpenAI refuses a version it has already seen.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
version=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version"])' "$root/openai/plugin.json")
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
cp "$root/openai/plugin.json" "$root/openai/mcp.json" "$stage/"
mkdir -p "$stage/skills" "$stage/assets"
cp -R "$root/skills-chat/." "$stage/skills/"
if [ -d "$root/openai/skills" ]; then cp -R "$root/openai/skills/." "$stage/skills/"; fi
cp "$root/assets/logo.png" "$stage/assets/logo.png"
cp "$root/assets/logo.png" "$stage/assets/icon.png"
mkdir -p "$root/dist"
out="$root/dist/awesomate-chatgpt-$version.zip"
rm -f "$out"
(cd "$stage" && COPYFILE_DISABLE=1 zip -qrX "$out" . -x '.*' -x '*/.*')
echo "$out"

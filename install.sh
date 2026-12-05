#!/bin/sh
# Install Multi-Agent Factory into the current project (default: ./.agent-team).
# Usage: install.sh [dir] [--force]
# Env: MAF_URL (zip URL or local path), MAF_DIR, MAF_FORCE=1
set -eu

DEST=${MAF_DIR:-.agent-team}
URL=${MAF_URL:-https://github.com/MatheusBorgez/multi-agent-factory/releases/latest/download/multi-agent-factory.zip}
FORCE=${MAF_FORCE:-0}

usage() {
  echo "Usage: install.sh [dir] [--force]" >&2
  echo "  dir      Install directory (default: .agent-team, or \$MAF_DIR)" >&2
  echo "  --force  Replace an existing non-empty directory" >&2
  echo "  \$MAF_URL  Zip URL or local file path (default: latest GitHub release)" >&2
  exit "${1:-0}"
}

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help) usage 0 ;;
    --force) FORCE=1 ;;
    --dir)
      if [ $# -lt 2 ]; then echo "install.sh: --dir needs a path" >&2; exit 2; fi
      DEST=$2
      shift
      ;;
    --) shift; break ;;
    -*) echo "install.sh: unknown option: $1" >&2; usage 2 ;;
    *) DEST=$1 ;;
  esac
  shift
done

dir_nonempty() {
  [ -d "$1" ] && [ -n "$(ls -A "$1" 2>/dev/null || true)" ]
}

if [ -e "$DEST" ] && [ ! -d "$DEST" ]; then
  echo "install.sh: $DEST exists and is not a directory" >&2
  exit 1
fi

if dir_nonempty "$DEST"; then
  if [ "$FORCE" != 1 ]; then
    echo "install.sh: $DEST already exists and is not empty (pass --force to replace)" >&2
    exit 1
  fi
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
ZIP=$TMP/multi-agent-factory.zip

fetch_zip() {
  if [ -f "$URL" ]; then
    cp "$URL" "$ZIP"
    return
  fi
  case "$URL" in
    file://*)
      src=${URL#file://}
      cp "$src" "$ZIP"
      return
      ;;
  esac
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$URL" -o "$ZIP"
  elif command -v wget >/dev/null 2>&1; then
    wget -q -O "$ZIP" "$URL"
  else
    echo "install.sh: need curl, wget, or a local file in MAF_URL" >&2
    exit 1
  fi
}

extract_zip() {
  dest=$1
  if command -v unzip >/dev/null 2>&1; then
    unzip -q "$ZIP" -d "$dest"
  elif command -v python3 >/dev/null 2>&1; then
    python3 -c 'import sys, zipfile; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])' "$ZIP" "$dest"
  else
    echo "install.sh: need unzip or python3 to extract the zip" >&2
    exit 1
  fi
}

fetch_zip
test -s "$ZIP" || { echo "install.sh: download produced an empty file" >&2; exit 1; }

EXTRACT=$TMP/extract
mkdir -p "$EXTRACT"
extract_zip "$EXTRACT"

# Unwrap a single top-level directory.
SRC=$EXTRACT
n=0
only=
for p in "$EXTRACT"/* "$EXTRACT"/.[!.]*; do
  [ -e "$p" ] || continue
  n=$((n + 1))
  only=$p
done
if [ "$n" -eq 1 ] && [ -d "$only" ]; then
  SRC=$only
fi

if dir_nonempty "$DEST"; then
  # --force: replace contents
  rm -rf "$DEST"
fi
mkdir -p "$DEST"
# POSIX copy of hidden and normal files.
cp -R "$SRC"/. "$DEST"/

if [ ! -f "$DEST/AGENTS.md" ]; then
  echo "install.sh: extract succeeded but AGENTS.md is missing in $DEST" >&2
  exit 1
fi

echo "Installed Multi-Agent Factory into $DEST"
echo "Next: open your AI and say 'set up my team' (describe how you work)."

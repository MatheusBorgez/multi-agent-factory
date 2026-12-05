#!/bin/sh
# Build multi-agent-factory.zip with kit files only (no .git, no .github).
# Usage: scripts/build-zip.sh [outfile]
set -eu

ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
OUT=${1:-"$ROOT/multi-agent-factory.zip"}
case "$OUT" in
  /*) ;;
  *) OUT=$(pwd)/$OUT ;;
esac

STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT

# Copy the kit; keep installers; drop VCS, GitHub plumbing, and local artifacts.
# (cd + tar) preserves paths without a wrapping folder.
(cd "$ROOT" && tar -cf - \
  --exclude='.git' \
  --exclude='.github' \
  --exclude='*.zip' \
  --exclude='.DS_Store' \
  AGENTS.md SETUP.md README.md LICENSE CHANGELOG.md CONTRIBUTING.md token-economy.md \
  .gitignore install.sh install.ps1 \
  adapters protocol roles skills teams templates) | (cd "$STAGE" && tar -xf -)

# Fail if a required entry point is missing.
test -f "$STAGE/AGENTS.md"
test -f "$STAGE/SETUP.md"

rm -f "$OUT"
# zip from inside STAGE so entries are at the archive root.
if command -v zip >/dev/null 2>&1; then
  (cd "$STAGE" && zip -qr "$OUT" .)
else
  python3 -c '
import os, sys, zipfile
stage, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as zf:
    for root, dirs, files in os.walk(stage):
        for name in files:
            path = os.path.join(root, name)
            zf.write(path, os.path.relpath(path, stage))
' "$STAGE" "$OUT"
fi

echo "Wrote $OUT"

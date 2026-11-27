#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36"

CURRENT=$(sed -nE 's/^[[:space:]]*version = "([^"]+)";/\1/p' package.nix | head -n1)

LATEST=$(
  curl -fsSL -A "$UA" https://ankergames.net/launcher \
    | grep -oE 'launcher-files/v[0-9]+\.[0-9]+\.[0-9]+/AnkerLauncher-[0-9.]+-x86_64\.AppImage' \
    | head -n1 \
    | sed -E 's#.*/v([0-9.]+)/.*#\1#'
)

if [ -z "${LATEST:-}" ]; then
  echo "Could not determine the latest version from https://ankergames.net/launcher" >&2
  exit 1
fi

if [ "$LATEST" = "$CURRENT" ]; then
  echo "Already at $CURRENT"
  exit 0
fi

URL="https://ankergames.net/api/v1/launcher-files/v${LATEST}/AnkerLauncher-${LATEST}-x86_64.AppImage"
echo "Updating $CURRENT -> $LATEST"
echo "Prefetching $URL"

HASH=$(nix store prefetch-file --json "$URL" | sed -E 's/.*"hash":"([^"]+)".*/\1/')

sed -i -E "s/^([[:space:]]*version = )\"[^\"]+\";/\1\"${LATEST}\";/" package.nix
sed -i -E "s|hash = \"sha256-[A-Za-z0-9+/=]+\";|hash = \"${HASH}\";|" package.nix

echo "Updated to ${LATEST} (${HASH})"

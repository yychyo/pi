#!/usr/bin/env bash
set -euo pipefail

# NODE_USE_ENV_PROXY=1 HTTPS_PROXY=http://10.0.42.1:8125 npm run hydrate:model-data
./scripts/build-binaries.sh --offline-model-data --platform linux-x64 --out "$PWD/out"

# Expose the built binary on PATH (~/.local/bin is on PATH in fish and bash).
# Only create the link if absent, so an existing pi (e.g. a package install) is never clobbered.
mkdir -p "$HOME/.local/bin"
if [ ! -e "$HOME/.local/bin/pi" ] && [ ! -L "$HOME/.local/bin/pi" ]; then
	ln -s "$PWD/out/linux-x64/pi" "$HOME/.local/bin/pi"
	echo "linked $HOME/.local/bin/pi -> $PWD/out/linux-x64/pi"
fi


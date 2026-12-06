#!/usr/bin/env bash
# Refresh Formula/zs.rb and Casks/zeroshot.rb from live Zero Shot release feeds.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
R2_BASE="https://pub-41dbdb6445344348bd3f3ab1cd8d37e7.r2.dev"

CLI_VER="$(curl -fsSL https://api.zeroshot.now/version | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); console.log(d.cli_latest_version)')"
CLI_SHA="$(curl -fsSL https://zeroshot.now/download/zs.mjs | shasum -a 256 | awk '{print $1}')"

MAC_VER="$(curl -fsSL "$R2_BASE/latest-mac.yml" | sed -n 's/^version:[[:space:]]*//p' | head -n 1 | tr -d "'\"" )"
ARM_SHA="$(curl -fsSL "$R2_BASE/Zero%20Shot-${MAC_VER}-arm64.dmg" | shasum -a 256 | awk '{print $1}')"
X64_SHA="$(curl -fsSL "$R2_BASE/Zero%20Shot-${MAC_VER}.dmg" | shasum -a 256 | awk '{print $1}')"

echo "CLI:     v${CLI_VER}  sha256=${CLI_SHA}"
echo "Desktop: v${MAC_VER}  arm64=${ARM_SHA}  intel=${X64_SHA}"

ruby -c "$ROOT_DIR/Formula/zs.rb"
ruby -c "$ROOT_DIR/Casks/zeroshot.rb"

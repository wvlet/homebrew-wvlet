#!/bin/bash
# Print the formula of wvlet ${VERSION}, with the checksums of its release packages.
#
# Usage: VERSION=2026.4.0 ./update-formula.sh > wvlet.rb
set -euo pipefail

: "${VERSION:?set VERSION to the wvlet version to release}"
export VERSION
export URL="${URL:-https://github.com/wvlet/wvlet/releases/download/v${VERSION}}"

work=$(mktemp -d)
trap 'rm -rf "${work}"' EXIT

# Chained, as "set -e" doesn't apply within $(...): a failed download must not reach sha256sum
sha256_of() {
  curl -fsSL --retry 5 -o "${work}/$1.tar.gz" "${URL}/wvlet-cli-${VERSION}-$1.tar.gz" &&
    gzip -t "${work}/$1.tar.gz" &&
    sha256sum "${work}/$1.tar.gz" | awk '{ print $1 }'
}

# Assigned before they are exported, as export would hide a failure
SHA256_MACOS_ARM64=$(sha256_of macos-arm64)
SHA256_MACOS_X64=$(sha256_of macos-x64)
SHA256_LINUX_ARM64=$(sha256_of linux-arm64)
SHA256_LINUX_X64=$(sha256_of linux-x64)
export SHA256_MACOS_ARM64 SHA256_MACOS_X64 SHA256_LINUX_ARM64 SHA256_LINUX_X64

envsubst < wvlet.rb.template

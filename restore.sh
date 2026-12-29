#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
src="${ANDROID_BUILD_TOP:-$here/../../..}/vendor/xiaomi/mt6895-common/proprietary/system/framework"
(cd "$src"; sha256sum -c "$here/SHA256SUMS")
while read -r hash file; do
    install -m 644 "$src/$file" "$file"
done < SHA256SUMS
sha256sum -c SHA256SUMS

#!/usr/bin/env bash
# Fetch NoMount, BakaSU and Baseband-guard at upstream HEAD.
# These directories are gitignored: the kernel tree keeps only the symlinks
# (fs/nomount, drivers/kernelsu, security/baseband-guard) plus the Kconfig/
# Makefile integration. No submodule sync needed.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

sync() { # <dir> <url>
  local dir="$1" url="$2"
  if [ -e "$dir/.git" ]; then
    echo "==> $dir: update to origin HEAD"
    git -C "$dir" fetch origin HEAD
    git -C "$dir" reset --hard FETCH_HEAD
  else
    echo "==> $dir: clone $url"
    # No --depth: BakaSU's Kbuild counts commits (git rev-list --count HEAD)
    # for its version code, and a shallow clone makes it unshallow at build.
    git clone --filter=blob:none "$url" "$dir"
  fi
}

sync NoMount        https://github.com/maxsteeel/nomount
sync Baseband-guard https://github.com/vc-teahouse/Baseband-guard
sync BakaSU         https://github.com/RanggaWbp/BakaSU-MultiManager

test -d NoMount/kernel/src
test -d Baseband-guard/tracing
test -d BakaSU/kernel

#!/usr/bin/env bash
set -euo pipefail

feeds_file="${1:?usage: add-package-feeds.sh FEEDS_CONF}"
test -f "$feeds_file"

add_feed() {
  local name="$1"
  local url="$2"
  local branch="$3"

  grep -Eq "^src-git ${name}[[:space:]]" "$feeds_file" && return 0
  printf 'src-git %s %s;%s\n' "$name" "$url" "$branch" >> "$feeds_file"
}

# Lucky (DDNS/port forward/reverse proxy/WOL etc.)
add_feed lucky https://github.com/gdy666/luci-app-lucky.git main

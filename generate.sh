#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

version=0.3.2
linux_x86_64_sha256=9f5761f94e941a2aaa9c89d24d80afc6c5373b703e345a61e211174369b335b7

nexus=openapi-nexus
if [[ "$($nexus --version 2>/dev/null)" != "openapi-nexus $version" ]]; then
  if [[ "$(uname -sm)" != "Linux x86_64" ]]; then
    echo "Install openapi-nexus $version: cargo install openapi-nexus --version $version --locked" >&2
    exit 1
  fi
  tools=$(mktemp -d)
  trap 'rm -rf "$tools"' EXIT
  archive=openapi-nexus-x86_64-unknown-linux-gnu.tar.xz
  curl -fsSL -o "$tools/$archive" "https://github.com/rust-codegen-group/openapi-nexus/releases/download/$version/$archive"
  echo "$linux_x86_64_sha256  $tools/$archive" | sha256sum -c --quiet
  tar -xJf "$tools/$archive" -C "$tools" --strip-components=1
  nexus=$tools/openapi-nexus
fi

for target in go:go-http rust:rust-reqwest typescript:typescript-fetch; do
  rm -rf "${target%%:*}"
  "$nexus" generate -i openapi.yaml -o "${target%%:*}" -g "${target#*:}"
done

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

version=0.3.2
linux_x86_64_sha256=9f5761f94e941a2aaa9c89d24d80afc6c5373b703e345a61e211174369b335b7
spec_url=https://api.tinfoil.sh/openapi.yaml

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL -o "$tmp/openapi.yaml" "$spec_url"

nexus=openapi-nexus
if [[ "$($nexus --version 2>/dev/null)" != "openapi-nexus $version" ]]; then
  if [[ "$(uname -sm)" != "Linux x86_64" ]]; then
    echo "Install openapi-nexus $version: cargo install openapi-nexus --version $version --locked" >&2
    exit 1
  fi
  archive=openapi-nexus-x86_64-unknown-linux-gnu.tar.xz
  curl -fsSL -o "$tmp/$archive" "https://github.com/rust-codegen-group/openapi-nexus/releases/download/$version/$archive"
  echo "$linux_x86_64_sha256  $tmp/$archive" | sha256sum -c --quiet
  tar -xJf "$tmp/$archive" -C "$tmp" --strip-components=1
  nexus=$tmp/openapi-nexus
fi

for target in go:go-http rust:rust-reqwest typescript:typescript-fetch; do
  rm -rf "${target%%:*}"
  "$nexus" generate -i "$tmp/openapi.yaml" -o "${target%%:*}" -g "${target#*:}"
done

cp LICENSE rust/
{ echo; sed -n '/^```rust$/,/^```$/p' README.md; } >> rust/README.md
perl -pi -e 's/^description = .*\K/\nlicense = "Apache-2.0"/' rust/Cargo.toml
perl -pi -e 's/^#!\[allow\(clippy::all\)\]\K/\n#![cfg_attr(not(doctest), doc = include_str!("..\/README.md"))]/' rust/src/lib.rs

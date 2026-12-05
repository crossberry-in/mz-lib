#!/usr/bin/env bash
# mz-lib: build every package into an MZX 2.0 artifact and verify it.
# Usage: MZ=/path/to/mz scripts/build.sh [dist-dir]   (default: dist/)
set -euo pipefail
cd "$(dirname "$0")/.."

MZ="${MZ:-$HOME/.mz/bin/mz}"
DIST="${1:-dist}"
VERSIONS=""

if [ ! -x "$MZ" ]; then
  echo "mz toolchain not found at: $MZ" >&2
  echo "Build it from crossberry-in/mozhi: cargo build --locked --release -p mozhi -p mozhi-engine" >&2
  exit 1
fi

echo "== mz toolchain: $("$MZ" --version)"

mkdir -p "$DIST"
: > "$DIST/checksums-sha256.txt"

for dir in packages/*/; do
  name="$(basename "$dir")"
  version="$(sed -n 's/^version = "\(.*\)"$/\1/p' "$dir/mz.toml" | head -1)"
  src="$dir/src/$name.mz"
  out="$DIST/$name-$version.mzx"
  [ -f "$src" ] || { echo "missing source: $src" >&2; exit 1; }

  echo "-- $name $version"
  "$MZ" check "$src"
  "$MZ" build "$src" --format mzx --mode portable -o "$out"
  "$MZ" verify "$out" | head -1
  "$MZ" run "$out" | tee "/tmp/mzlib_$name.out" | tail -1
  if grep -q "^fail " "/tmp/mzlib_$name.out"; then
    echo "selftest reported failures for $name" >&2
    exit 1
  fi
  grep -q "selftest done" "/tmp/mzlib_$name.out" || { echo "selftest did not complete for $name" >&2; exit 1; }

  sha="$(sha256sum "$out" | cut -d' ' -f1)  $name-$version.mzx"
  printf '%s\n' "$sha" >> "$DIST/checksums-sha256.txt"
  VERSIONS="$VERSIONS $name-$version"
done

echo "== built:$VERSIONS"
echo "== checksums:"
cat "$DIST/checksums-sha256.txt"

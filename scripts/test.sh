#!/usr/bin/env bash
# mz-lib: test every package against the real 3.12.0 toolchain.
# Runs the source selftest AND a built artifact (build -> verify -> run).
# Usage: MZ=/path/to/mz scripts/test.sh
set -euo pipefail
cd "$(dirname "$0")/.."

MZ="${MZ:-$HOME/.mz/bin/mz}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ ! -x "$MZ" ]; then
  echo "mz toolchain not found at: $MZ" >&2
  echo "Build it from crossberry-in/mozhi: cargo build --locked --release -p mozhi -p mozhi-engine" >&2
  exit 1
fi

echo "== mz toolchain: $("$MZ" --version)"

checks=0
for dir in packages/*/; do
  name="$(basename "$dir")"
  src="$dir/src/$name.mz"
  [ -f "$src" ] || { echo "missing source: $src" >&2; exit 1; }

  echo "-- $name"
  "$MZ" check "$src"
  checks=$((checks + 1))

  # source selftest
  "$MZ" run "$src" | tee "$TMP/$name.src.out" > /dev/null
  if grep -q "^fail " "$TMP/$name.src.out"; then
    echo "source selftest reported failures for $name" >&2
    exit 1
  fi
  grep -q "selftest done" "$TMP/$name.src.out" || { echo "source selftest did not complete for $name" >&2; exit 1; }
  checks=$((checks + 1))

  # artifact selftest: build -> verify -> run
  "$MZ" build "$src" --format mzx --mode portable -o "$TMP/$name.mzx"
  checks=$((checks + 1))
  "$MZ" verify "$TMP/$name.mzx" > /dev/null
  checks=$((checks + 1))
  "$MZ" run "$TMP/$name.mzx" | tee "$TMP/$name.art.out" > /dev/null
  if grep -q "^fail " "$TMP/$name.art.out"; then
    echo "artifact selftest reported failures for $name" >&2
    exit 1
  fi
  grep -q "selftest done" "$TMP/$name.art.out" || { echo "artifact selftest did not complete for $name" >&2; exit 1; }
  checks=$((checks + 1))
done

echo "== all mz-lib checks passed ($checks steps)"

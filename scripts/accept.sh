#!/bin/sh
# Merge gate: the maintainer merges a branch only when this passes. Run from anywhere inside the repo.
# Optional local check: LEAK_KEY_FILE=<file> fails if any file in the tree contains that key.
set -eu
cd "$(git rev-parse --show-toplevel)"
export TORPOR_BIN="${TORPOR_BIN:-$PWD/.engine/torpor}" # tests that drive the engine use it
cargo fmt --check
cargo clippy --all-targets --quiet -- -D warnings
cargo test --quiet
if [ -d mock/test ]; then node --test mock/test/*.test.mjs >/dev/null; fi
if [ -f eval/analysis/selftest.mjs ] && ! node eval/analysis/selftest.mjs >/dev/null 2>&1; then
  echo "accept: eval/analysis/selftest.mjs failed (run it to see the problems)" >&2
  exit 1
fi
if [ -f eval/selftest.mjs ] && ! node eval/selftest.mjs >/dev/null 2>&1; then
  echo "accept: eval/selftest.mjs failed (run it to see the problems)" >&2
  exit 1
fi
if [ -n "${LEAK_KEY_FILE:-}" ] && rg -l --hidden --no-ignore -g '!target' -g '!.git' -F -f "$LEAK_KEY_FILE" .; then
  echo "accept: KEY LEAK in the files above" >&2
  exit 1
fi
echo "accept: OK"

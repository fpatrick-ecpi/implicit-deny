#!/bin/sh
# Builds site/game.wasm for the browser. Needs Blood 0.0.26 on PATH, plus `brew install llvm lld`.
set -eu
cd "$(dirname "$0")"
export BLOOD_CC="${BLOOD_CC:-/opt/homebrew/opt/llvm/bin/clang}" BLOOD_WASM_LD="${BLOOD_WASM_LD:-/opt/homebrew/opt/lld/bin/wasm-ld}"
blood build jrpg.web --target wasm32-unknown-unknown --emit cdylib --release -o site/game.wasm

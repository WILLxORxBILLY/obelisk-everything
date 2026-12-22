#!/bin/bash
export STUDY_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export V8_ROOT="/Users/will/Developer/obelisk-v8"
export V7_ROOT="/Users/will/Developer/obelisk-v7"
export TMPDIR="$STUDY_ROOT/.local/tmp"
export CARGO_TARGET_DIR="$STUDY_ROOT/.local/target"
export CARGO_HOME="$V8_ROOT/.local/cargo"
export RUSTUP_HOME="$V8_ROOT/.local/rustup"
export PATH="$V8_ROOT/.local/toolchain/bin:$PATH"
if ! command -v lean >/dev/null 2>&1 && [ -d "/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin" ]; then
  export PATH="/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH"
fi
export CARGO_INCREMENTAL=0
export CARGO_PROFILE_DEV_DEBUG=0
export CLANG_MODULE_CACHE_PATH="$STUDY_ROOT/.local/clang"
export PYTHONDONTWRITEBYTECODE=1
export ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0
export LEAN_PATH="$STUDY_ROOT/lean/.build:$V7_ROOT/.lake/build/lib/lean"
for lib in "$V7_ROOT"/.lake/packages/*/.lake/build/lib/lean; do
  export LEAN_PATH="$LEAN_PATH:$lib"
done
mkdir -p "$TMPDIR" "$CARGO_TARGET_DIR" "$CLANG_MODULE_CACHE_PATH" "$STUDY_ROOT/lean/.build"

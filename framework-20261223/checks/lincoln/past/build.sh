#!/bin/bash
# Builds Finite, Past, OneMark, OneRun, GoBack, One, TwoForward, Apart, News, Which, Ready, Seen, Whole, Blind, Audit21 in order (Lean 4.15.0, core; GoBack imports Past, One imports GoBack, TwoForward imports One, Apart imports GoBack, News imports Apart, Which imports Past, Ready imports Which, Seen imports Ready, Whole imports News, Blind imports Whole and Which, Audit21 imports TwoForward, Audit45Use imports Whole). Written by the framework session. Usage: build.sh LEAN
set -u; L="$1"; H="$(cd "$(dirname "$0")" && pwd)"; T="$(mktemp -d)"; cp "$H"/*.lean "$T"/; cd "$T" || exit 1
for f in Finite Past OneMark OneRun GoBack One TwoForward Apart News Which Ready Seen Whole Blind Audit21 Audit45Use; do out=$(LEAN_PATH="$T" "$L" -o "$f.olean" "$f.lean" 2>&1) || { echo "$out"; exit 1; }; echo "$out" | grep -q "error\|sorryAx" && { echo "$out"; exit 1; }; done
rm -rf "$T"; exit 0

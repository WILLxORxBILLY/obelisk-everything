#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
t=$(mktemp -d)
git show d92abba426b55635cc47e15e88d22c280556e9bf:1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/Conservation.lean > "$t/Conservation.lean"
lean --version
lean -DwarningAsError=true "$t/Conservation.lean"
lean -DwarningAsError=true Loss.lean

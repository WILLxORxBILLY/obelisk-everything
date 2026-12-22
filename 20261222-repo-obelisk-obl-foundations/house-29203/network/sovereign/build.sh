#!/bin/sh
set -eu
cd "$(dirname "$0")"
umask 077
mkdir -p .build ../../../house-29203-live/check
swiftc -parse-as-library -module-cache-path ../../../house-29203-live/check/swift-cache Local.swift -o .build/local
.build/local

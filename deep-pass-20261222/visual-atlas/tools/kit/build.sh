#!/usr/bin/env bash
# Bundle three.js and the atlas's 3D kit into one classic script, so pages work from file://. usage: build.sh NODE_DIR
set -e
H=$(cd "$(dirname "$0")" && pwd); N=$(realpath "$1"); A=$(cd "$H/../.." && pwd)
V=$(node -p "require('$N/node_modules/three/package.json').version")
NODE_PATH="$N/node_modules" "$N/node_modules/.bin/esbuild" "$H/index.js" --bundle --minify --format=iife --global-name=Kit --target=es2020 --legal-comments=none --outfile="$A/assets/kit.js" --banner:js="/* three.js r$V (MIT, licence in assets/licences/) and the atlas 3D kit, bundled by tools/kit/build.sh. Source: tools/kit/. */"
mkdir -p "$A/assets/licences"; cp "$N/node_modules/three/LICENSE" "$A/assets/licences/three-MIT.txt"
ls -la "$A/assets/kit.js" | awk '{print "kit.js", $5, "bytes"}'

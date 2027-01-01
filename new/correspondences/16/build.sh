set -eu
NODE_PATH="$1/node_modules" "$1/node_modules/.bin/esbuild" viewer.js --bundle --minify --outfile=bundle.js
python -IB visual.py --write

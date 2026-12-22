set -eu
export NODE_PATH="$PWD/../frontier-audit-20261220/work/node_modules"
python3 work/assemble.py >work/build.log
node work/render.cjs
node work/test.cjs

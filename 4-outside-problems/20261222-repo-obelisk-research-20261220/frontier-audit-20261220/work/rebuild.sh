set -eu
python3 work/build.py
python3 work/polish.py
node work/render.cjs
python3 work/validate.py
node work/test.cjs

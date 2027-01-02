set -eu
bash build.sh "$1"
cd "$OUT"
"./$1" <input >"$1.out" 2>"$1.log"
tail "$1.log"

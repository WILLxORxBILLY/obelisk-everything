set -eu
bash ../discovery-exact/build.sh "$1"
cd "$OUT"
"./$1" <input >"$1.out" 2>"$1.log"
tail -12 "$1.log"

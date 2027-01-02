set -euo pipefail
bash ../discovery-exact/build.sh toll
cd "$OUT"
one(){ ./toll "price$1" <input >"toll$1.out" 2>"toll$1.log";cat "toll$1.log"; }
if [[ ${PARALLEL:-0} == 1 ]];then one 1 & p=$!;one 2;wait "$p";else one 1;one 2;fi

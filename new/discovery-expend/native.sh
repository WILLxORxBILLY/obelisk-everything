set -euo pipefail
export GIT_DIR=$(git rev-parse --absolute-git-dir)
dir=$PWD
base=$OUT
for k in A B C D;do
  n=$(printf '%d' "'$k")
  d="$base/compiled/$k"
  mkdir -p "$d"/{native,evidence}
  sed -n "$((n-64))p" "$dir/evidence/trees.jsonl" >"$d/evidence/best.json"
  (
   cd "$d"
   export OUT="$d/native"
   export PYTHONPATH="$dir/../discovery-feedback:$dir/../discovery-37:$dir/../force-discovery"
   python3 -B "$dir/../discovery-feedback/compile_policy.py" "$1" >compile.log
   python3 -B "$dir/../discovery-feedback/check.py" "$1" >check.log
   echo "$k"
   tail -1 compile.log
   cat check.log
  )
done

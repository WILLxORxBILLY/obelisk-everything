#!/usr/bin/env bash
# Optional, platform-dependent floating discovery. Work only in an empty scratch directory.
set -euo pipefail
here=$(cd "$(dirname "$0")";pwd)
q=$1
case $q in 25|26) r=20;; *) exit 2;; esac
export M=$(mktemp -d)
echo "Discovery directory $M"
cp "$here"/*.py "$M/"
cd "$M"
mkdir certificates data
export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
for w in 0 1 2;do python3 -u make.py "$q" "$r" "$w" raw;done
python3 -c "from search import dr;dr($q,$r,'R',251)"
# A loss of conditioning can end the optional logarithmic path.
python3 -u - "$q" <<'PY'
from path import *
q=int(sys.argv[1])
try:logdet(q,20,'R')
except np.linalg.LinAlgError as err:
    print('Ending warm start at last saved iterate',err)
    assert os.path.isfile(os.environ['M']+'/v%d-20R.npy'%q)
PY
python3 -u distance.py "$q" "$r"
if [[ $q == 25 ]];then
  cp squared25-20R.npz sol25-20R.npz
  python3 -c 'from exclude import export;export(25,20)'
  python3 -c 'from exclude import verify;verify(25,20,emit=True)'
else
  MARGIN=1e-11 HOT=1 python3 -u distance.py "$q" "$r"
  python3 - <<'PY'
from search import *
from audit import round_table
B,g,ks,ix,D=pack(26,20,'R')
x=np.load('dist26-20R.npy')
assert proj(init(ks,ix),D@x)[1]>0
np.save('v26-20R',x/g)
round_table(26,20,'R')
PY
  python3 -c "from audit import audit;audit(26,20,'R',emit=True)"
fi

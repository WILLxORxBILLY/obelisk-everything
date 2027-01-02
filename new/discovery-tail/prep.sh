set -euo pipefail
bash ../discovery-average/prepare.sh
(cd ../discovery-budget && bash adverse.sh)
cp ../discovery-exact/evidence/final.cost "$OUT/seed"

set -eu
bash build.sh policy
cd "$OUT"
p=quick.out
for i in 1 2 3 4 5 6;do
  ./policy "$p" "i$i" <input >"i$i.txt" 2>"i$i.log"
  cat "i$i.log"
  if cmp -s "$p" "i$i.cost";then cp "$p" seed;exit 0;fi
  p=i$i.cost
done
exit 1

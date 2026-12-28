set -eu
source ./env.sh
lean --version
for f in Fundamental UnifiedDots ForceDictionary;do
 cmp "$f.lean" "../fundamental-9d56c052/lean/$f.lean"
 lean -j1 -DwarningAsError=true -o "$f.olean" "$f.lean" > "$f.log" 2>&1 || { tail -12 "$f.log"; exit 1; }
 echo "$f checked"
done

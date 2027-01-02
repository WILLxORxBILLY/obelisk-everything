set -euo pipefail
base=$OUT
export OUT="$base/native"
mkdir -p "$OUT"
# Use the original compiler unchanged below its input binding.
for name in compile verify_clock;do
    sed -e '/^menu=/c\edit=json.load(open(Path(sys.argv[3])/"inplace.json"));menu=edit["roster"]' \
        -e '/^P=/c\P=edit["tree"]' \
        -e '/^    expr=port(start/i\    reg=[port(a) for a in E]\n    for src,dst in edit["steps"]:reg[dst]=f"turn({reg[src]},{reg[dst]})"' \
        -e 's/port(menu\[a\])/reg[a]/' "../discovery-joint/$name.py" >"$base/$name.py"
    python3 -B "$base/$name.py" "$1" 0 "$base" >"$OUT/$name.log"
    tail -4 "$OUT/$name.log"
done

d="$1"; f="${d%.parts}"; [ -e "$f" ] || cat "$d"/part-* > "$f"
[ "$(sha256sum "$f"|cut -c1-64)" = "$(cut -c1-64 "$d/SHA256")" ] && echo "ok $f" || echo "BAD $f"

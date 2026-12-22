"""verify j3: list every 'pNN RESULT/VERIFY l.X' citation in j3 RESULT.md and print the cited line (truncated)."""
import re, glob, os
base = os.path.abspath("../..")
txt = open("../RESULT.md", encoding="utf-8").read()
pat = re.compile(r"(p\d\d)(?:'s)? (RESULT|VERIFY)(?: [A-Za-z0-9\-()]+)?? l\.(\d+)((?:\s*[–\-,]\s*l?\.?\d+)*)")
seen = set()
for m in pat.finditer(txt):
    pk, kind, ln, rest = m.group(1), m.group(2), int(m.group(3)), m.group(4)
    nums = [ln] + [int(x) for x in re.findall(r"\d+", rest)]
    d = glob.glob(os.path.join(base, pk + "-*"))[0]
    f = os.path.join(d, "RESULT.md" if kind == "RESULT" else "verify/VERIFY.md")
    lines = open(f, encoding="utf-8").read().split("\n")
    for n in nums:
        key = (pk, kind, n)
        if key in seen: continue
        seen.add(key)
        if n > len(lines):
            print(f"{pk} {kind} l.{n}: OUT OF RANGE (file has {len(lines)} lines)")
        else:
            print(f"{pk} {kind} l.{n}: {lines[n-1][:230]}")

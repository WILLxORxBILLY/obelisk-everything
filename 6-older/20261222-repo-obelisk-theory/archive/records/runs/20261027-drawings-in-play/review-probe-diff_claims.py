import json, sys
a = open(sys.argv[1]).read().splitlines(); b = open(sys.argv[2]).read().splitlines()
print("lines", len(a), len(b))
def flat(o, pre=""):
    out = {}
    if isinstance(o, dict):
        for k, v in o.items(): out.update(flat(v, f"{pre}.{k}" if pre else k))
    else: out[pre] = json.dumps(o, ensure_ascii=False)
    return out
for i, (x, y) in enumerate(zip(a, b), 1):
    if x == y: continue
    ox, oy = json.loads(x), json.loads(y)
    fx, fy = flat(ox), flat(oy)
    print(f"--- line {i} id={oy.get('id') or oy.get('key')}")
    for k in sorted(set(fx) | set(fy)):
        if fx.get(k) != fy.get(k):
            tag = "ADDED" if k not in fx else ("REMOVED" if k not in fy else "CHANGED")
            print(f"  {tag} {k}")
    # old values preserved anywhere in the new row?
    sy = json.dumps(oy, ensure_ascii=False)
    for k in sorted(fx):
        if fx.get(k) != fy.get(k):
            v = json.loads(fx[k])
            if isinstance(v, str):
                print(f"    old {k} kept verbatim somewhere in new row: {v in json.loads(sy) if False else (json.dumps(v, ensure_ascii=False)[1:-1] in sy)}")

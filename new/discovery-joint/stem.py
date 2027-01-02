from menu import *
from safe import options
from turn import decide
for a in [71,73,77,103,163,178,203,211]:
    w=next(p for p in json.load(open(D/'single.json'))[str(a)] if p[1]==a)
    f=reached(start,w[0])
    s=blind(w[:1]);fs=reached(f,a);ft=reached(fs,w[2])
    print(a,s.bit_count(),options(s,empty,fs),decide(s,empty,fs,3),decide(blind(w[:2]),empty,ft,2))
    todo={s}
    for i in range(4):
        todo={r^p for r in todo for x in options(r,empty,fs) for p in [r&hits[x]]}
        print(i+1,Counter((r.bit_count(),bool(decide(r,empty,ft,2))) for r in todo))

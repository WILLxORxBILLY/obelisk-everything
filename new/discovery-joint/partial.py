from menu import *
from safe import options
for a in (71,73,77,103,163):
    ws=json.load(open(D/'single.json'))[str(a)]
    w=next(p for p in ws if p[1]==a)
    f=reached(start,w[0])
    fs=set(f)|set(start)
    mask=blind(w[:1])
    layers={allS}
    print(a,w,'grades',len(fs),'dark',mask.bit_count())
    for k in range(11):
        if not layers:break
        print(k,len(layers),min(s.bit_count() for s in layers),mask in layers)
        layers={s^p for s in layers for x in options(s,empty,tuple(sorted(fs))) for p in [s&hits[x]]}

"""Probe the possible residual shapes on reading equality."""
from safe import *
def cells(s,h):
    a=tuple(options(s,h,tuple(axes)))
    return {s&hits[x]:x for x in a}
s=allS;h=empty
for j in range(10):
    opts=cells(s,h)
    print(j,s.bit_count(),Counter(p.bit_count() for p in opts))
    if not opts:break
    s^=max(opts,key=int.bit_count)
@cache
def count(s,h):
    if len(h)==16:return {(1,)}
    pol=set()
    for p,x in cells(s,h).items():
        for u in count(p,grow(h,x)):
            for v in (count(s^p,h) if s^p else [()]):
                pol.add(tuple(a+b for a,b in zip(u+(0,)*20,(0,)+v+(0,)*20))[:1+len(v)] if len(u)<=len(v)+1 else tuple(a+b for a,b in zip(u,(0,)+v+(0,)*20)))
    return pol
x=axes[0]
print(count(hits[x],grow(empty,x)),count.cache_info())

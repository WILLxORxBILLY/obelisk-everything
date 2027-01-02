"""Repeat the actual chart question of 91 on the delivered fixed words."""
from role import *
from geometry import chartspace,operator,transform
from math import lcm
charts,_=chartspace()
@lru_cache(None)
def fixed(f):return {c for c in charts if transform(c,f)==c}
def order(f):
    left=set(range(256));z=1
    while left:
        a=next(iter(left));n=0
        while a in left:left.remove(a);a=f[a];n+=1
        z=lcm(z,n)
    return z
for name in ('orbit','fork','untyped'):
    for t,a in json.load(open(name+'.json')).items():
        A=list(map(abs,a['actors']));p=a['work'];hist=Counter();eq=Counter()
        for i,c in enumerate(p):
            if c['part']:continue
            d=D[t];n=c['at'];o=d['cuts'];B0=o[n]
            F=[]
            for e in (0,1):
                f=tuple(operator([A[z['actor']]for z in rot(p,i)if z['owner']==e]))
                u=operator([abs(d['actors'][z['k']])for z in rot(o,n)if z['owner']==e])
                F.append(f)
                eq[e,list(f)==u]+=1
            f,g=F
            hist[order(f),order(g),len(fixed(f)),len(fixed(g)),len(fixed(f)&fixed(g)),1-c['owner']]+=1
        print(name,t,'equality',sorted(eq.items()),'orders, charts each, both, old bit',sorted(hist.items()))

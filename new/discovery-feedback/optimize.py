from discover_tree import *
INF=10**6
best={}
@cache
def price(s,h,f,t):
    if len(h)==16:return 0
    if not decide(s,h,f,t):return INF
    z=INF
    opts=options(s,h,f)
    for x in opts:
        p=s&hits[x]
        cost=price(s^p,h,f,t) if s^p else 0
        if cost<z:
            cost+=price(p,grow(h,x),f,t)
            if cost<z:
                z=cost;best[s,h,f,t]=x
        if s==p:return z
    if t and z>s.bit_count():
        for j,g in enumerate(moves(f)):
            if g==f:continue
            cost=s.bit_count()+price(s,h,g,t-1)
            if cost<z:
                z=cost;best[s,h,f,t]=-j-1
    return z
if __name__=='__main__':
    print(price(allS,empty,start,6),price.cache_info(),decide.cache_info())
    save('best.json',tree(allS,empty,start,6,best))

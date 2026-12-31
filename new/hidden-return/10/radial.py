"""Full-menu sign rays. Check rational plans and the upper-bound multipliers."""
from verify import *
from collections import Counter
import sys
special='--++-+-++-'
def key(v):return ''.join('+' if a>0 else '-' for a in v)
def rep(v):return min(tuple(transform(v,op)) for op in ops)
def test(w,v,z):
    p=len(w[0][1])
    assert mixture(w)==tuple(z*t for t in v+v[:1]*(p-1))
    return p
def run(d):
    cards=read('rays')
    rays=Counter(key(rep(v)) for v in product((-1,1),repeat=10))
    assert set(cards)==set(rays) and len(rays)==96
    stats=Counter();rows={}
    for k,(r,b,z,w,g,m) in cards.items():
        v=signs(k)
        r,z=F(r),F(z)
        assert z>=r>=F(1,5) and test(b,v,r)==4
        p=test(w,v,z)
        depth,_=check_face(g,m,False)
        assert len(g)==11 and dot(g[1:],v)<0
        u=F(-g[0],dot(g[1:],v))
        assert (z==u and 12%p==0) if k!=special else (z==F(63,227) and u==F(7,25))
        stats[str(u) if z==u else 'gap']+=rays[k]
        rows[k]=dict(hi=u,lo=z,count=rays[k],period=p,lag=depth)
    assert sum(stats.values())==1024
    print('All 1024 rays, by global radius',dict(sorted(stats.items())))
    orders={}
    for p in range(8,17):
        q,g,w=read('orders')[str(p)]
        v=signs(special)
        assert len(g)==10+p and all(type(x)==int for x in g)
        a=dot(g[1:],v+v[:1]*(p-1))
        assert a<0 and F(q)==F(-g[0],a)
        assert test(w,v,F(q))==p
        orders[p]=F(q)
        (d/('p%d'%p)).write_text(' '.join(map(str,g)))
    assert max(orders[p] for p in range(8,16))==F(179,645)<orders[16]
    print('Order gap',orders[16]-orders[10],'above every smaller order (dual minima checked by Rust)')
    save('limits',dict(rays=rows,stats=stats,orders=orders))
if __name__=='__main__':run(Path(sys.argv[1]))

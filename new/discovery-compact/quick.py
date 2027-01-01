"""Direct route from the full relation to the compact 238-product implementation."""
from anonymous import *
from tensor import cuts,build
from reuse_search import shared
import time
if __name__=='__main__':
    t=time.perf_counter()
    payload=Path(sys.argv[1]).read_bytes()
    y=struct.unpack('<'+'Q'*(len(payload)//8),payload)
    T,M,d=separate(y)
    rep=repeated(T);S=shifted(T,rep)
    t1=time.perf_counter()
    if len(sys.argv)>2:
        scores,charges=shared(S)
        dump('search.json',dict(rows=scores,charges=charges))
    else:scores=cuts(S)
    v=scores[0];assert v[0]<scores[1][0]
    g,plan=build(S,v[1],rep)
    verify(g,T)
    t2=time.perf_counter()
    raw,decisions=compile_layer(g,M,d,finalize=rebuild,active=d['active'])
    net,work=share(raw)
    t3=time.perf_counter()
    stats=verify_all(net,y)
    assert stats['products']==238
    dump('net.json',net)
    dump('cost.json',dict(stats=stats,part=v,plan=plan,decisions=decisions,work=work))
    print(stats,d['basis'])
    print(dict(separate=t1-t,static=t2-t1,mix=t3-t2,verify=time.perf_counter()-t3))

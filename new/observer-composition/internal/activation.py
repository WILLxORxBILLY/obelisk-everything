"""Physical dependence order, explicit local resources, and a counter-schedule."""
from physical import *
from heapq import heappop,heappush
from array import array
def schedule(d,stop,run):
    n=d['n'];ops=d['ops'][:stop]
    # Separate one-use edges for the two slot ports, including duplicate predecessors.
    mutable={b for a,b in ops}
    edges=[];last={};depth=[];incoming=[0]*stop;out=[[] for _ in ops]
    for i,(a,b) in enumerate(ops):
        level=1
        for j in [a,b]:
            if j not in mutable:continue
            if j in last:
                p=last[j];edges.append((p,i))
                out[p].append(i);incoming[i]+=1
                level=max(level,depth[p]+1)
            last[j]=i
        depth.append(level)
    ready=[];peaks=[]
    for i,g in enumerate(incoming):
        if not g:heappush(ready,-i)
    sources=len(ready)
    sinks=sum(not t for t in out)
    order=[]
    while ready:
        peaks.append(len(ready))
        k=-heappop(ready);order.append(k)
        for i in out[k]:
            incoming[i]-=1
            if not incoming[i]:heappush(ready,-i)
    assert len(order)==len(ops)
    if run:
        init=initial(d)
        for group,x in zip(d['ins']+[d['x']],[1,4,10]):
            for j,k in enumerate(group):init[k]=1+(x>>j&1)
        state=init.copy();h=standard(n)
        from functools import lru_cache
        e=lru_cache(None)(lambda x,y:comp(n,h,0,x,y))
        def turn(k):
            a,t=ops[k];state[t]^=state[a]*e(state[a],state[t])
        for k in order:turn(k)
        assert state==expected(d,h,0,[1,4])[0]
        for k in reversed(order):turn(k)
        assert state==init
        for k in order:turn(k);turn(k)
        assert state==init
    return dict(turns=stop,edges=len(edges),depth=max(depth),sources=sources,sinks=sinks,
      onceBits=stop+len(edges),issueBits=stop.bit_length(),changedPlaces=sum(k!=i for i,k in enumerate(order)),
      maxReady=max(peaks),clockedCycle=2*stop+2,alternate=hashlib.sha256(array('I',order).tobytes()).hexdigest())
if __name__=='__main__':
    O={}
    for n in [4,6]:
        for short in [True,False]:
            d=machine(n,short);key=str(n)+('s' if short else 'p')
            O[key]=dict(cut=schedule(d,d['stop'],False),full=schedule(d,d['turns'],True))
            print('activation',key,O[key]['cut'])
    Path('activation.json').write_text(json.dumps(O,indent=2)+'\n')

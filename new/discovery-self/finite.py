"""Exact finite-horizon literal simulators and a native audit of all 16 decoders."""
from reuse import *
from collections import Counter
def dot(x,y):
    return ((x>>1&0x55&y).bit_count()+(y>>1&0x55&x).bit_count())%2
def admissible(g):
    live={(x,v) for x in range(4) for v in range(2)}
    while True:
        after={(x,v) for x,v in live if all(any((x^a,b) in live and (g>>(2*v+b)&1)==dot(x,a)
                    for b in range(2)) for a in range(4))}
        if after==live:return live
        live=after
def decoding():
    rows=[]
    for g in range(16):
        L=admissible(g)
        valid=int((0,0) in L)
        # Surjective zero command requires a predecessor for each used output.
        rev=int(valid and all(any(not(g>>(2*c+d)&1) for c in range(2)) for d in range(2)))
        rows.append([g,valid,rev,int(g&1==0 and g&8==0)])
    yes=[g for g,v,r,s in rows if v]
    assert yes==[5,6,9,10] and [g for g,v,r,s in rows if r]==[6,9]
    src=H+''.join(f'read {n} = {list(z)}\n' for n,z in zip(['index','works','rev','silent'],zip(*rows)))
    src+='''read accept = change(rev,silent)
read nil = other(accept,accept)
prove force(nil,0,accept,"free")
prove force(rev,1,silent,"free")
read six = [0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0]
prove force(accept,1,six,1)
prove force(accept,0,six,0)
refute covers(rev,accept)
refute covers(silent,accept)
prove covers([rev,silent],accept)
law = derive([rev,silent],accept)
prove derive([rev,silent],accept)
'''
    rule=native('Decode',src)['values']['law']['expr']
    c=Core();rep=c('class',records=[0]*16,targets=[r&s for _,v,r,s in rows],
          probes=[list(z) for z in list(zip(*rows))[1:]])['repair']
    c.close()
    assert rep['minimum']==2
    dump('decoders.json',dict(rows=rows,rule=rule,repair=rep))
def price(n,t):
    if t<=1:return 1
    return 3*n//2 if t==2 else (3*n-1)*2**(t-3)
def make(n,T):
    # Nested slots tagged with the forced profile and present output up to T-1.
    # The terminal layer may reuse slots of any profile with the right bit.
    tags=[(0,0)];steps=[[] for _ in range(n)]
    for t in range(1,T+1):
        size=len(tags)
        for a in range(n):
            pools={}
            for i,(x,b) in enumerate(tags):
                pools.setdefault((x if t<T else None,b),[]).append(i)
            used=set(steps[a])
            for j in range(len(steps[a]),size):
                x,_=tags[j];goal=(x^a if t<T else None,dot(x,a))
                pool=pools.setdefault(goal,[])
                while pool and pool[-1] in used:pool.pop()
                if pool:i=pool.pop()
                else:i=len(tags);tags.append(goal)
                steps[a].append(i);used.add(i)
    m=len(tags)
    assert m==price(n,T)
    for a in range(n):
        steps[a].extend(sorted(set(range(m))-set(steps[a])))
        assert sorted(steps[a])==list(range(m))
    # All reachable (slot, reference profile) pairs by exact depth.
    now={(0,0)};sizes=[]
    for t in range(1,T+1):
        nxt=set()
        for i,x in now:
            for a in range(n):
                j=steps[a][i]
                assert tags[j][1]==dot(x,a)
                nxt.add((j,x^a))
        now=nxt;sizes.append(len(now))
    return dict(n=n,horizon=T,states=m,sizes=sizes,permutations=steps,bits=[b for x,b in tags])
def lifts(n):
    states={(0,0)};pending=[(0,0)]
    for x,c in pending:
        for a in range(n):
            y,d=x^a,c^dot(x,a)
            assert (y^a,d^dot(y,a))==(x,c)
            if (y,d) not in states:pending.append((y,d));states.add((y,d))
    assert len(states)==2*n
    assert len({(c,tuple(c^dot(x,a) for a in range(n))) for x,c in states})==2*n
    return len(states)
if __name__=='__main__':
    decoding()
    data=[]
    for n,maxT in [(4,12),(16,8),(64,5),(256,3)]:
        d=lifts(n)
        for t in range(1,maxT+1):
            z=make(n,t)
            if (n,t)==(4,6):dump('permutations.json',z)
            data.append([n,t,z['states'],d])
    print(data)
    dump('sizes.json',data)

"""Check the orientation-only version quotient with and without chronological expiry."""
from collections import deque
from itertools import product
from sparse import *
def reach(m,chrono):
    # Topology changes only by one live hit. Advancing a version is external book-keeping.
    # A bound on the compiler state excludes these explicit version pointers.
    first=(5,0,0,(0,)*5)
    seen={first}
    q=deque([first])
    while q:
        r,z,x,v=q.popleft()
        for i in V:
            if chrono and v[i]+1<m[i]:
                w=list(v);w[i]+=1
                u=(r,z,x,tuple(w))
                if u not in seen:seen.add(u);q.append(u)
            if bit(r,i):
                for j in ([v[i]] if chrono else range(m[i])):
                    u=(act(r,i),z^totoggle(r,i),x^(1<<(sum(m[:i])+j)),v)
                    if u not in seen:seen.add(u);q.append(u)
    projected={(r,z,x) for r,z,x,v in seen if not chrono or all(y+1==a for y,a in zip(v,m))}
    assert len(projected)==15*2**(sum(m)-4)
    for r,z,x in projected:
        assert p(r)==sum(parity(x>>sum(m[:i])&((1<<m[i])-1))<<i for i in V)
    return projected
if __name__=='__main__':
    for m in [(1,)*5,(2,1,1,1,1),(3,1,2,1,1),(2,2,2,2,1),(2,)*5,(3,2,2,2,2)]:
        a=reach(m,False);b=reach(m,True)
        assert a==b
        print(m,'both schedules',len(a),'classes,',sum(r==5 for r,z,x in a),'at origin,',(len(a)-1).bit_length(),'bits')
    # Every possible sign assignment at the eight successful calls on either fixed route.
    for base in [0,1]:
        signs=Counter()
        for h in product((0,1),repeat=8):
            result=base^(sum(h)%2)
            for i in range(8):assert result!=(base^((sum(h)^1)%2))
            signs[result]+=1
        assert signs=={0:128,1:128}
        print('fixed gate sign',base,'under 256 orientations',dict(signs))

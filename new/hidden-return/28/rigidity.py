"""Orbit certificate, fixed dictionary order. Exact integers. No group library."""
from collections import Counter
from itertools import product
import json
from pathlib import Path
R=[22,41,73,134,97,146,148,104]
V=range(256)
E=[1<<i for i in range(8)]
def b(x,y):
    return sum((y&r).bit_count() for i,r in enumerate(R) if x>>i&1)%2
def q(x):
    return (x.bit_count()+sum(b(i,x%(i)) for i in E if x&i))%2
Q=list(map(q,V))
B=[[b(x,y) for y in V] for x in V]
O=[x for x in V if Q[x]]
def sign(x):return 1-2*x
def panel(e,f):
    assert e in O and f in O and e!=f
    left=set(V)
    bins=[]
    while left:
        x=min(left)
        w={x,x^e,x^f,x^e^f}
        left-=w
        pts=sorted(w.intersection(O))
        links=[[i,i^a,c] for i in pts for c,a in enumerate([e,f]) if i^a in pts and i<i^a]
        bins.append(dict(v=pts,edges=links,x=x))
    hist=Counter(len(t['v']) for t in bins)
    if B[e][f]:assert hist=={1:36,3:28}
    else:assert hist=={0:10,2:48,4:6}
    return bins
def verify():
    assert len(O)==120 and all(Q[x^y]==Q[x]^Q[y]^B[x][y] for x,y in product(V,repeat=2))
    assert len({tuple(i)for i in B})==256
    waves=[];tree=[];seen=set(E);tested=set()
    while True:
        old=set(seen)
        for i in sorted(old):
            for j in sorted(old):
                if i>=j or(i,j)in tested:continue
                tested.add((i,j))
                if B[i][j] and i^j not in seen:tree.append([i,j,i^j]);seen.add(i^j)
        waves.append([len(seen),len(tested)])
        if old==seen:break
    assert seen==set(O) and waves==[[20,28],[68,190],[120,2278],[120,7140]]
    K=[sum(sign(B[x][i])for i in O) for x in V]
    assert K==[120]+[16*Q[x]-8 for x in range(1,256)]
    assert all(sum(Q[i^x]for i in O)==(56 if x else 120)for x in V)
    turns=[[x^(i*B[x][i]) for x in V] for i in E]
    left={(x,y)for x in range(1,256)for y in range(1,256)if x!=y}
    counts={}
    while left:
        x,y=min(left);key=''.join(map(str,[Q[x],Q[y],B[x][y]]))
        todo=[(x,y)];left.remove((x,y))
        for u,v in todo:
            for t in turns:
                p=t[u],t[v]
                if p in left:left.remove(p);todo.append(p)
        assert key not in counts
        assert all([Q[u],Q[v],B[u][v]]==[Q[x],Q[y],B[x][y]] for u,v in todo)
        counts[key]=len(todo)
    assert len(counts)==8
    vals=[counts[k]//(120 if k[0]=='1' else 135) for k in ['110','111','000','001','100','101','010','011']]
    assert vals==[63,56,70,64,63,72,56,64]
    cases=[]
    for s,t,p,r in product([-1,1],repeat=4):
        h=2-63*s-56*t;j=2-70*p-64*r
        cases.append([s,t,p,r,h,j,8*h-9*j])
    assert [c for c in cases if not c[-1]]==[[-1,1,-1,1,9,8,0]]
    # The sign of each 0,x,y triple is gauge invariant.
    assert all(K[x]*K[y]*K[x^y]==-512*sign(B[x][y])for x in range(1,256)for y in range(1,256)if x!=y)
    # Remove all turns. A relabelling keeps return overlaps and can spoil the orbit conclusion.
    pi=list(V);pi[1],pi[2]=2,1
    assert K[1]*K[4]*K[5]!=K[pi[1]]*K[pi[4]]*K[pi[1]^pi[4]]
    bins=[panel(1,f)for f in (2,8)]
    # Fourier action of the two unit shifts, and all 256 preparations
    for g in bins:
        for x in V:
            for c,a in enumerate([1,g[0]['v'][1]]):
                assert sum(2*sign(B[x][u])*sign(B[x][v]) for z in g for u,v,color in z['edges'] if color==c)==56*sign(B[x][a])
    return dict(odd=O,rows=R,K=K,tree=tree,waves=waves,orbits=counts,cases=cases,bins=bins)
if __name__=='__main__':
    d=verify()
    Path('data/frame.json').write_text(json.dumps(d,sort_keys=True,separators=(',',':'))+'\n')
    print('120 produced, 64770 distinct ordered pairs in eight orbits, 16 sign tests, 128 squares')

"""The same 572 actors. Inserted time and transferred time on the visible future quotient."""
from runpy import run_path
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
import sys
if not __debug__:
    raise RuntimeError("Use assertions")
print('Python',sys.version.split()[0])
m=run_path(str(Path(__file__).parent/'ring.py'))
F,N=m['F'],m['N']
choose,press=m['choose'],m['press']
allowed={a for i in range(F) for a in (m['incoming'](i),m['outgoing'](i))}
def idle(i):
    return next(m['incoming'](j) for j in range(F) if i not in m['incoming'](j)[:2])
def build(K):
    table={}
    for i in range(N):
        for k in range(K):
            cmd,b=choose(i,k%256)
            if K==257:
                if k==0:cmd,b=idle(i),256
            if K==512:b+=k//256*256
            table[i,k]=(cmd,b)
    if K==512:
        # Remove silent (flat 0, slot 2) from lap A and insert it into B.
        # Remove silent (flat 1, slot 259) from B and insert it into A.
        for i,t,u in [(0,2,258),(1,259,3)]:
            for b in [t-1,t,u]:
                a,c=table[i,b]
                assert i not in a[:2] and c==b+1
            for b,c in [(t-1,t+1),(u,t),(t,u+1)]:table[i,b]=table[i,b][0],c
    assert {a for a,b in table.values()}==allowed
    return table

def check(K):
    table=build(K)
    succ={}
    for x,(a,b) in table.items():
        i,r=press(x[0],0,a)
        succ[x]=(i,b)
    assert set(succ.values())==set(table)
    todo=set(table)
    moving=[]
    while todo:
        start=min(todo)
        x=start
        r=0
        T=[]
        while True:
            todo.remove(x)
            i,k=x
            a,b=table[x]
            T.append((i,r,a))
            j,r=press(i,r,a)
            x=(j,b)
            if x==start:break
        assert r==256
        active=[(i,r,a) for i,r,a in T if i in a[:2]]
        # Unique occurrence of the visible transition from last curve to flat 285.
        mark=next(i for i,(v,u,a) in enumerate(active) if v==293 and a[0]==285)
        assert sum(v==293 and a[0]==285 for v,u,a in active)==1
        def normal(i):return [(v,u^active[i][1],a) for v,u,a in active[i:]+[(v,u^256,a) for v,u,a in active[:i]]]
        moving.append(normal(mark))
        flat=Counter()
        early=Counter()
        for v,u,a in T:
            if v<F:flat[v]+=2
            else:
                early[v,u]+=1
                early[v,u^256]+=1
        assert len(flat)==286 and len(early)==4096
        d=Q(sum(y if i<269 else -y for i,y in flat.items()),2*len(T))
        theta=Q(early.total(),2*len(T))
        print("Memory",K,"start",start,"length",2*len(T),"examples differing from 512",
              [(i,x) for i,x in flat.items() if x!=512][:2],
              "signed counts",sorted(Counter(early.values()).items()),"d",d,"theta",theta)
        assert theta==Q(4,147) and d==Q(6,7)
        if K==257:assert set(flat.values())=={514} and Counter(early.values())=={1:4080,2:16}
        elif K==512:assert set(early.values())=={1} and sorted([flat[0],flat[1]])==[510,514]
        else:assert set(flat.values())=={512} and set(early.values())=={1}
    assert len(moving)==K//256
    return moving
all_paths=check(256)+check(257)+check(512)
assert all(p==all_paths[0] for p in all_paths)
print("Every ordered moving exchange with its input agrees after rotation and a rank XOR")
print("PASS")

"""Cost of one physical schedule, counting silent attempts, and source geometry controls."""
from pathlib import Path
from collections import Counter
from itertools import product
import json
s=Path(__file__).resolve().parent
cfg=json.loads((s/'../blueprint-derive/contract.json').read_text())
def eta(x,y):
    return sum(((1<<i|r&((1<<i)-1))&y).bit_count() for i,r in enumerate(cfg['form']) if x>>i&1)%2
def run(c,W,alias,early,gap,sync,signs):
    v=[(c[1],signs)]*(1 if alias else 4)
    def slot(i):return 0 if alias else i
    log=[];hits=[]
    def step(actor,j,inverse=False):
        a,b=(c[actor],0) if actor>0 else v[slot(-actor)]
        k=slot(j);g,h=v[k]
        if eta(a,g)!=eta(g,a):
            v[k]=(g^a,h^b^eta(a,g)^int(inverse))
            if not inverse:hits.append(len(log))
        if not inverse:log.append((actor,j))
    step(3,0)
    if early and not alias:step(3,1)
    if sync:step(3,3)
    step(0,1)
    if not early and not alias:step(3,1)
    for i in range(len(W)+1):
        if i==gap and not alias:step(3,2)
        if i<len(W):step(W[i] or -1,2)
    step(-2,3)
    gate=len(log)-1 in hits
    if not alias and not sync:step(3,3)
    end=[v[slot(i)] for i in range(4)]
    for x,j in reversed(log):step(x,j,True)
    assert v==[(c[1],signs)]*len(v)
    return len(log),len(hits),gate,end
for row in (s/'generated/relay.txt').read_text().splitlines():
    w=list(map(int,row.split()))
    for name,r in cfg['roots'].items():
        if name not in ('E','U'):continue
        c={1:r[0],2:r[1],5:r[3],9:r[5]^r[7]}
        for x,y in [(1,2),(2,5),(2,9),(1,7),(1,11),(5,9)]:c[x^y]=c[x]^c[y]
        costs=Counter()
        for e,k in product((False,True),range(len(w)+1)):
            n,h,gate,_=run(c,w,False,e,k,False,0)
            assert n==len(w)+6
            costs[h]+=1
            if len(w)==45:assert gate
        print(name,len(w),'delayed effective turn counts and multiplicities',sorted(costs.items()))
        for z in [0,1]:
            a=run(c,w,True,True,0,False,z)
            b=run(c,w,False,True,0,True,z)
            assert not a[2] and not b[2]
            assert all(g==r[1] for g,h in a[3]+b[3])
            print('launch sign',z,'shared attempts/effective',a[:2],'early split',b[:2],
                'equal end signs by role',[int(x==y) for x,y in zip(a[3],b[3])])
    for t in ('E','U'):
        p=s/'native'/(('Stable' if len(w)==8 else 'Interleave')+t+'.obl')
        blob=p.read_bytes()
        print(p.name,len(blob),'bytes',blob.count(b' = turn('),'SSA turn expressions',blob.count(b' = produce('),'products')

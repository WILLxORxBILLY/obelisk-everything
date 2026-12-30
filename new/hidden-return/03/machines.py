"""Simultaneous physical readout after every prefix, no exported garbage."""
from itertools import product
from recovery import write
import json
from pathlib import Path

machines={'ideal':(1,0),'idle':(0,1),'once':(3,1,1,3),'delayed':(1,2,3,0)}
def guest(S):
    return [list(range(len(S)))]+[[x if int(2*x>=len(S))==b else y for x,y in enumerate(S)] for b in range(2)]
def next_capacity(actions,c):
    return [max(sum(c[x] for x,z in enumerate(a) if z==y) for a in actions) for y in range(len(c))]
def levels(actions,T):
    C=[[1]*len(actions[0])]
    for _ in range(T):C.append(next_capacity(actions,C[-1]))
    return C

def synth(actions,T):
    # Rank copies in increasing birth level at each destination, per letter.
    C=levels(actions,T)
    V=[(x,j) for x,n in enumerate(C[-1]) for j in range(n)]
    birth={s:next(t for t,c in enumerate(C) if s[1]<c[s[0]]) for s in V}
    W=sorted(V,key=lambda s:(birth[s],s))
    index={s:i for i,s in enumerate(V)}
    perms=[]
    for a in actions:
        edges={};cnt=[0]*len(a)
        for x,j in W:
            if birth[x,j]>=T:break
            y=a[x]
            edges[x,j]=(y,cnt[y])
            cnt[y]+=1
        unused=sorted(set(V)-set(edges.values()))
        for s,z in zip([s for s in V if s not in edges],unused):edges[s]=z
        assert set(edges.values())==set(V)
        perms.append([index[edges[s]] for s in V])
    seen={index[x,0] for x in range(len(C[0]))}
    for t in range(T+1):
        assert [sum(V[i][0]==x for i in seen) for x in range(len(C[0]))]==C[t]
        if t==T:break
        for a,b in zip(actions,perms):
            assert all(V[b[i]][0]==a[V[i][0]] for i in seen)
        seen={b[i] for i in seen for b in perms}
    return C,V,perms

def labels(S):
    n=len(S);sig=[int(i>=n//2) for i in range(n)]
    words=[(i,) for i in sig]
    for _ in range(n):words=[(sig[x],)+words[y] for x,y in enumerate(S)]
    return len(set(words))
def brute(actions,T):
    # Independent disjoint-set enumeration of nested occupancies through level two.
    # Smallest capacity dominates the maximum over per-letter inverse loads.
    n=len(actions[0])
    S={(1,)*n}
    for _ in range(T):
        nxt=set()
        for a in S:
            loads=[[sum(a[i] for i,z in enumerate(f) if z==j) for j in range(n)] for f in actions]
            for v in product(range(1,n**T+1),repeat=n):
                if all(all(x>=y for x,y in zip(v,l)) for l in loads):nxt.add(v)
        S={a for a in nxt if not any(all(u<=v for u,v in zip(b,a)) for b in nxt if a!=b)}
    return min(map(sum,S))

def generate():
    sizes=[];devices={};summary=[]
    for name,S in machines.items():
        actions=guest(S)
        C,V,P=synth(actions,6)
        devices[name]=dict(call=S,letters=actions,levels=C,states=V,perms=P)
        for t,row in enumerate(levels(actions,15)):
            sizes.append(dict(mode=name,t=t,copies=' '.join(map(str,row)),closed=sum(row),
                              bits=(sum(row)-1).bit_length(),tail_types=labels(S)))
    write('capacity',sizes)
    Path('data/permutations.json').write_text(json.dumps(devices,sort_keys=True)+'\n')
    for S in product(range(4),repeat=4):
        F=guest(S);C,V,P=synth(F,4)
        receipts=max(f.count(y) for f in F for y in range(4))
        pivots=sum(x//2!=y//2 for x,y in enumerate(S))
        assert (receipts==1)==(not pivots and len(set(S))==4)
        assert receipts<=3
        summary.append(dict(S=''.join(map(str,S)),states=labels(S),pivot=pivots,
                            receipt=receipts,levels=' '.join(str(sum(c)) for c in C)))
    for S in product(range(2),repeat=2):
        a=guest(S)
        assert brute(a,2)==sum(levels(a,2)[-1])
    write('actuators',summary)
    print('256 physical lifts, 4 horizons, verified reachable copy counts and permutations')
    print('horizon six', {k:len(x['states']) for k,x in devices.items()})
if __name__=='__main__':generate()

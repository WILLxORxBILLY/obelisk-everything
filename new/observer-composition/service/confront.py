"""Independent fault and flow checks. No census values supplied by the issuer."""
from instrument import S,V,B,Q,turn,receipt,actors,mul
from collections import defaultdict,deque,Counter
from itertools import product,combinations,combinations_with_replacement,permutations
from pathlib import Path
import json
def paired(edges,starts):
    # Synchronize delivered observations only. None gives no input, not a zero.
    adj=defaultdict(list)
    for x,a,y in edges:adj[x].append((a,y))
    seen=dict.fromkeys(starts,());q=deque(starts)
    while q:
        x,y=q.popleft()
        for (a,i),(b,j) in product([(False,x)]+adj[x],[(False,y)]+adj[y]):
            if a is False or b is False:
                if not (a is None or b is None):continue
            elif a is None or a!=b:continue
            if (i,j) not in seen:
                seen[i,j]=seen[x,y]+((a,b),);q.append((i,j))
    return seen
def match(L,R):
    # Concrete history types L, required successor sets R by source. Count
    # perfect matchings taking each copy to a type containing its requirements.
    return sum(all(R[s]<=t for s,t in zip(L,v)) for v in permutations(L))
def flow():
    # Two genuinely different prepared trials converge to the same terminal.
    S,T,U=map(frozenset,('a','b','c'));R={S:U,T:U,U:frozenset()}
    for size in (3,4):
        feasible=[]
        for L in combinations_with_replacement([S,T,U],size):
            if set(L)!={S,T,U}:continue
            if match(L,R):feasible.append([next(iter(t)) for t in L])
        assert feasible==([] if size==3 else [['a','b','c','c']])
    # Post-hoc observation could represent ever-hit in two states, while no
    # finite permutation realizes this step. Check the first six budgets.
    for n in range(2,7):
        for i in range(1,n):
            assert not match([S]*i+[T]*(n-i),{S:T,T:T})
    # Echo followed by hiding a restore, same public state as a single hit.
    e=[(0,None,1),(1,789,2),(0,789,3)]
    w=paired(e,[(0,0)])
    assert w[2,3]==((None,False),(789,789))
    assert (2,3) not in paired([(0,0,1),*e[1:]],[(0,0)])
    print('Cut: hidden step collision, genuine zero separator, four-slot reversible minimum, permanent flag obstruction.')
def faults():
    U={receipt(i,a):i for i in S for a in actors}
    assert len(U)==945
    groups=defaultdict(list)
    for c,i in U.items():groups[i].append(c)
    collisions=Counter(U[u^v] if u^v in U else 0 for i,j in combinations(S,2)
                     for u,v in product(groups[i],groups[j]))
    assert collisions[0]==35910 and all(collisions[i]==427*15 for i in S)
    bycode=Counter(u^v for i,j in combinations(S,2) for u,v in product(groups[i],groups[j]))
    assert all(bycode[c]==427 for c in U)
    assert receipt(26,83)==receipt(1,17)^receipt(12,68)==789
    # Shortened Hamming checks. The fault location is a delivered scalar rail.
    check=[i for i in range(1,15) if i&(i-1)]
    def syndrome(x):
        z=x>>10
        for j,c in enumerate(check):
            if x>>j&1:z^=c
        return z
    balls={}
    for c in [0,*U]:
        enc=c|(syndrome(c)<<10)
        for err in [0]+[1<<i for i in range(14)]:
            x=enc^err
            assert x not in balls
            balls[x]=c
    assert len(balls)==14190
    # Count all feasible displacements needed to rule out 13-bit correction.
    assert min((14-r)*max(15,120//(1<<(8-r))) for r in range(4,9))==135
    assert 63*135>8192
    print('Two-site legal-looking collisions',sum(collisions.values())-collisions[0],
          'invalid',collisions[0],'per valid nonzero code',427,'protected ball entries',len(balls))
    return check
def histories():
    # Each entry is actual site, actor, logical instance number. The observer
    # may be reconnected to a shadow at a given installed position.
    cases=[]
    def trial(label,actions=(),secret=0,shadow=False,stale=0):
        x=[1]*65;x[26]=x[64]=1+2*secret;x[12]=4
        raw=x[:];acts=[]
        for i,a,name in actions:
            u=x[i];v=turn(a,u);x[i]=v;acts.append([i,a,name,u,v,Q(a),int(u!=v)])
        z=stale
        for i in S:
            j=64 if shadow and i==26 else i
            z^=receipt(i,x[j]^raw[j])
        cases.append(dict(label=label,acts=acts,wire=shadow,stale=stale,code=z,reply=secret,
                          hit=sum(t[0]==26 and t[-1] for t in acts),post=x[26]))
    a=(26,83,1);d=(27,83,1);s=(64,83,1)
    trial('Requested',[a]);trial('Private one',[a],1);trial('Equal actor copy',[(26,83,2)])
    trial('Different actor',[(26,89,3)]) # x=9, y=5
    trial('Charge violation',[(26,85,4)]) # x=5, y=5
    trial('Substituted site',[s],shadow=True);trial('Replayed evidence',stale=789)
    trial('Three hits',[a,a,a]);trial('Twice',[a,a]);trial('Omitted');trial('Silent attempt',[(26,34,5)])
    trial('Other site',[d]);trial('Two sites',[(1,17,6),(12,68,7)])
    trial('Order A then B',[a,d]);trial('Order B then A',[d,a]);trial('Unsubstituted shadow',[s])
    assert [x['code'] for x in cases]==[789]*8+[0]*3+[837,789,789^837,789^837,0]
    assert cases[3]['acts'][0][-2:]==[1,1] and cases[4]['acts'][0][-2:]==[0,1]
    assert cases[5]['hit']==0 and cases[5]['code']==789
    assert cases[8]['post']==cases[9]['post']==cases[10]['post']
    print('Histories',len(cases),'including first and third, order, shadow, missing and reply controls.')
    return cases
if __name__=='__main__':
    flow()
    Path('confront.json').write_text(json.dumps(dict(check=faults(),cases=histories()),indent=1)+'\n')

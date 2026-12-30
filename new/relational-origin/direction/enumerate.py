"""All local reversible link laws on four labelled values with fixed residue."""
from itertools import product,permutations
from collections import Counter,deque
from pathlib import Path
import json
def comp(f,g):return tuple(f[i] for i in g)
def ax(F,n):
    V=range(n)
    return all(comp(F[r,F[p,u][t]],F[l,u])==comp(F[F[r,p][l],u],F[r,t])
               for r,p,u,t,l in product(V,repeat=5))
def four():
    V=range(4);I=tuple(V)
    perms=[p for p in permutations(V) if all((p[i]^p[0]^i)%2==0 for i in V)]
    table={(f,g):comp(f,g) for f,g in product(perms,repeat=2)}
    def group(F):
        gs=set(F.values());q=deque([I]);seen={I}
        while q:
            a=q.popleft()
            for f in gs:
                t=table[a,f]
                if t not in seen:seen.add(t);q.append(t)
        return seen
    pairs=list(product(range(1,4),repeat=2))
    options=[[p for p in perms if p[0]%2==r*s%2] for r,s in pairs]
    F={(i,j):I for i,j in product(V,repeat=2)}
    cnt=Counter();laws=[]
    for assignment in product(*options):
        cnt['considered']+=1
        gs=set(assignment)
        # A specialization with the middle link zero is commutation.
        if any(table[g,h]!=table[h,g] for g in gs for h in gs):continue
        cnt['commuting']+=1
        F.update(zip(pairs,assignment))
        if not ax(F,4):continue
        cnt['braided']+=1
        g=group(F)
        assert len(g)==4 and len({p[0] for p in g})==4 or len({p[0] for p in g})<4
        connected=len({p[0] for p in g})==4
        record=dict(law=[''.join(map(str,F[x])) for x in product(V,repeat=2)],connected=connected)
        if connected:
            cnt['connected']+=1
            T={p[0]:p for p in g}
            a=lambda u,v:T[u][v]
            m=lambda u,v:F[u,v][0]
            for x,y,z in product(V,repeat=3):
                assert a(x,y)==a(y,x) and a(a(x,y),z)==a(x,a(y,z))
                assert a(m(x,y),z)==F[x,y][z]
                assert m(x,m(y,z))==m(m(x,y),z)
                assert m(x,a(y,z))==a(m(x,y),m(x,z))
                assert m(a(x,y),z)==a(m(x,z),m(y,z))
            kind='C4' if any(a(x,x)!=0 for x in V) else 'C2xC2'
            cnt[kind]+=1
            record.update(add=[list(T[x]) for x in V],mul=[[m(x,y) for y in V] for x in V])
        if all(table[p,p]==I for p in g):cnt['self_inverse']+=1
        laws.append(record)
    print(dict(cnt))
    Path('evidence/laws.json').write_text(json.dumps(laws,indent=1)+'\n')
def six():
    # A fixed-point nonidentity translation rules out a ring on this same set.
    def move(r,s,t):
        bit=(t&1)^((r&s)&1)
        tag=t//2
        if r//2==s//2==2 and tag!=2:tag=1-tag
        return 2*tag+bit
    V=range(6)
    F={(i,j):tuple(move(i,j,x) for x in V) for i,j in product(V,repeat=2)}
    assert all(sorted(p)==list(V) for p in F.values()) and ax(F,6)
    assert F[4,4][4]==4 and F[4,4][0]==2
    print('disconnected size six, F(4,4) moves 0 but fixes 4',F[4,4])
if __name__=='__main__':
    four()
    six()

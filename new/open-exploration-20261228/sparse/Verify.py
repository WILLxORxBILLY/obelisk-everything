"""Check abstract criteria against explicit products of finite word sets."""
from collections import Counter
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'invariant'))
from Motion import laws
from Completion import polynomial, mask
from Hazards import cycle

def minimal(sets):
    return {s for s in sets if not any(t<s for t in sets)}

def submonoids(S,e,table):
    seen={frozenset([e])}
    todo=list(seen)
    while todo:
        T=todo.pop()
        yield T
        for a in S-T:
            work=[a]
            p=set(T)
            while work:
                t=work.pop()
                if t not in p:
                    p.add(t)
                    for z in p:
                        work.extend([table[t,z],table[z,t]])
            U=frozenset(p)
            if U not in seen:
                seen.add(U)
                todo.append(U)

def quotient(T,e,table,v):
    # Find observationally identical rows by looking at all actual words.
    W=sorted(T)
    r={x:mask(i for i,t in enumerate(W) if v(table[x,t])) for x in W}
    R={r[x]:x for x in W}
    reps=list(R.values())
    k={r[x]:i for i,x in enumerate(reps)}
    return (tuple(tuple(k[r[table[x,y]]] for y in reps) for x in reps),
            k[r[e]],tuple(v(x) for x in reps))

def check(table,e,v):
    S=set(range(len(v)))
    R=[set(t) for t in table]
    L=[{table[z][x] for z in S} for x in S]
    J=[set.union(*(R[z] for z in L[x])) for x in S]
    U={x for x in S if e in R[x]}
    Q=[mask(z for z in S if v[table[x][z]]) for x in S]
    assert len(set(Q))==len(v)
    F={u:frozenset(x for x in S if table[x][u]!=x) for u in U}
    H=[frozenset(u for u in U if x not in F[u]) for x in S]
    thin={s for s in S-{e}
          if all(Q[table[x][s]]^Q[x] in {0,Q[e]^Q[s]} for x in S)}
    assert thin<=U
    thinbits={F[s] for s in thin}
    assert len(thinbits)==len(thin)
    for b in thinbits:
        assert all((table[x][z] in b)==(x in b and z in b) for x,z in product(S,repeat=2))
    for y in S:
        I=R[y]
        C=S-I
        left={a for a in C if not any(L[z]<L[a] for z in C)}
        both={a for a in C if not any(J[z]<J[a] for z in C)}
        requirements={frozenset(x for x in S if a in J[x]) for a in both}
        # Raw free choice of a fixed family of unit probes. Remove any
        # unit that would reject a true member of I. Compare the minimal
        # clauses for ALL such choices at once, including empty families.
        safe={u for u in U if y in F[u] or not F[u]&I}
        direct=minimal({(H[y]-H[x])&safe for x in C})
        if J[y]!=I:
            assert direct=={frozenset()}
        else:
            assert safe==U
            edge=minimal({H[y]-H[a] for a in left})
            assert direct==edge
        for choices in (U,thin,{u for u in U if len(F[u])*2==len(S)}):
            actual=I=={x for x in S if H[y]&choices<=H[x]}
            assert actual==((J[y]==I) and all((H[y]-H[a])&choices for a in left))
            if choices==thin:
                assert actual==((J[y]==I) and requirements<=thinbits)
                assert actual==all(H[x]&thin!=H[z]&thin for x in I for z in C)
                for a in both:
                    pair={F[u] for u in thin if (a in F[u])!=(table[y][a] in F[u])}
                    assert pair=={frozenset(x for x in S if a in J[x])}&thinbits
                if actual:
                    minimal_masks={frozenset(F[u] for u in c&thin) for c in direct}
                    assert minimal_masks=={frozenset([r]) for r in requirements}
        for b in requirements:
            mult=all((table[x][z] in b)==(x in b and z in b) for x,z in product(S,repeat=2))
            assert (b in thinbits)==(mult and (Q[e]^mask(b)) in Q)
    return len(S)

def sweep():
    tables=set()
    counts=Counter()
    for c,e,lam in laws(4):
        S=set(range(16))
        def mul(x,y):
            z=0
            for i,j in product(range(4),repeat=2):
                if x>>i & y>>j & 1:
                    z ^= c[i][j]
            return z
        t={(x,y):mul(x,y) for x in S for y in S}
        v=lambda x:(x&lam).bit_count()%2
        for T in submonoids(S,e,t):
            counts['submonoids']+=1
            tables.add(quotient(T,e,t,v))
    print('80 four-dimensional laws, submonoids incl repeats',counts['submonoids'],
          'distinct indexed quotients',len(tables),'sources',sum(check(*q) for q in tables))
    # A noncommuting family with the protected half-count failure.
    S={(h,1) for h in (0,3,7,2,6,32,8,24,40,56)}|{(0,2),(0,0)}
    t={(a,b):(cycle(a[0],b[0]),(a[1]*b[1])%4) for a in S for b in S}
    v=lambda x:((x[0]>>4)^(x[0]>>5)^(x[1]>>1))&1
    q={quotient(T,(3,1),t,v) for T in submonoids(S,(3,1),t)}
    print('noncommuting family, distinct indexed quotients',len(q),'sources',sum(check(*a) for a in q))

def examples():
    S=[0,1,2,4,5,8,10]
    U=[1,5]
    I={polynomial(4,x) for x in S}
    assert I=={0,4,8}=={x for x in S if polynomial(x,5)==x}
    data={'inside':[int(x in I) for x in S], 'moved':[int(polynomial(x,5)!=x) for x in S],
          'now':[x>>3 for x in S], 'after':[polynomial(x,5)>>3 for x in S]}
    for label,table in data.items():
        assert 'read '+label+' = ['+','.join(map(str,table))+']' in Path('Move.obl').read_text()
    def gf(a,b):
        r=a*(b&1)^a*(b&2)
        return r^7 if r&4 else r
    S={(a,b) for a,b in product(range(4),repeat=2) if a==0 or b in {0,a}}
    m=lambda a,b:(gf(a[0],b[0]),gf(a[0],b[1])^gf(a[1],b[0]))
    t={(a,b):m(a,b) for a,b in product(S,repeat=2)}
    assert check(*quotient(S,(1,0),t,lambda a:a[1]>>1))==10
    for a in S:
        bits=lambda x:{u for u in [(1,1),(2,0)] if m(x,u)!=x}
        assert {m(a,b) for b in S}=={x for x in S if bits(x)<=bits(a)}
    print('protected square obstruction and 10-state global unit example passed')

if __name__=='__main__':
    examples()
    sweep()

"""Independent minimax proposal checks."""
from itertools import combinations, permutations
from fractions import Fraction as Q
import json
from pathlib import Path
from collections import Counter
def dot(a,b):
    return (a&b).bit_count()&1
triples = list(combinations(range(5),3))
def minors(x,y,z):
    m = 0
    for j,t in enumerate(triples):
        for a,b,c in permutations(t):
            m ^= ((x>>a)&(y>>b)&(z>>c)&1)<<j
    return m
rows={minors(*t):t for t in combinations(range(1,32),3)}
del rows[0]
L=set(rows)
def span(A):
    s=[0]
    for r in A:s.extend([v^r for v in s])
    return s

def act(A,v):
    return sum(dot(a,v)<<i for i,a in enumerate(A))

def peer():
    D=json.loads(Path('decision.json').read_text())
    assert all(minors(*t)==int(r) for r,t in D['triples'].items())
    R=D['start']
    good=set(D['valid'])
    bad=set(D['false'])
    assert {act(R,d)for d in good}==set(range(32)) and len(good)==32
    assert len(bad)==20 and Counter(act(R,d)for d in bad)=={0:10,7:10}
    # Independent replay for external flip position fixed throughout a trial.
    for flip in range(10):
        hist=Counter()
        for d in good|bad:
            seen=[]
            ans=[]
            def ask(h):
                assert h not in seen and h in L
                seen.append(h)
                b=dot(d,h)^(len(seen)==flip)
                ans.append(b)
                return b
            token=sum(ask(h)<<i for i,h in enumerate(R))
            tree=D['tree'][token]
            while isinstance(tree,list):
                tree=tree[1+ask(tree[0])]
            y=D['labels'][-tree-1]
            assert tree<0 and (d==y or (d in bad and y in bad)) and len(ans)<=9
            hist[tuple(ans)]+=1
        assert sorted(hist.values())==[1]*32+[10]*2
    return R

def free():
    assert len(L)==155
    chi={u:sum(1-2*dot(d,u)for d in L) for u in range(1024)}
    assert all(chi[u]==(155 if not u else 27 if u in L else -5) for u in chi)
    first=[256,31,536,5,52]
    def counts(A):
        T=set(span(A));k=len(A)
        assert len(T)==1<<k and set(A)<=L
        s=len(T&L)
        K={d for d in range(1,1024) if act(A,d)==0}
        n=len(K&L)
        assert (n+5)*(1<<k)==160+32*s
        return n,len(K)-n,s
    miss=[]
    for j in range(1,6):
        n,m,s=counts(first[:j])
        assert j==s and Q(n,155)>Q(m,868)
        miss.append(str(Q(n,155)))
    assert [counts(first+[h])[0] for h in [64,8]]==[2,3]
    assert Q(8*2+3*3,11)==Q(15*155,1023)
    T=span(first)
    reps={min(z^r for z in T):r for r in sorted(L)}
    assert len(reps)==32
    for j in range(6,11):
        miss.append(str(Q((1<<(10-j))-1,1023)))
    return dict(first=first,miss=miss,sixth={'64':'8/11','8':'3/11'},reps=reps)

def spaces(V):
    p=[{frozenset()}]
    while len(p[-1])>1 or len(p)==1:
        p.append({frozenset(set(s)|{r}|{r^t for t in s})for s in p[-1] for r in V-set(s)})
    return p

def trust(R):
    K=[d for d in range(1,1024) if not act(R,d)]
    axes=[]
    for d in K:
        if d not in span(axes):axes.append(d)
    assert axes==[30,42,198,322,584]
    V=set(range(1,32))
    reps={act(axes,r):r for r in sorted(L)}
    M=V-set(reps)
    A={11,22,29};B={14,23,25}
    assert M==A|B
    H=set(span(M))-{0}
    O=V-H
    assert len(H)==15 and all(dot(26,t) for t in O)
    W={j for j in V if sum(dot(j,t)for t in M)==4}
    assert len(W)==18
    for x in V-M:
        assert sum(dot(x,j) for j in W)==(9 if x in O else 8)
    S=spaces(V)
    assert list(map(len,S))==[1,31,155,155,31,1]
    for q in range(1,6):
        fam=[s for s in S[q] if s&O]
        assert all(set(span(s&O))==set(s)|{0} for s in fam)
        misses=[Q(sum(not act(s,j) for s in fam),len(fam)) for j in V-{26}]
        assert set(misses)=={Q((1<<(5-q))-1,30)}
        if q==1:continue
        T=list(S[q])
        if q==2:
            weights={0:Q(7,31),1:Q(6,31),2:Q(18,31)}
            # 0 = all mixed graph, 1 = outside with mixed third,
            # 2 = outside with omitted third.
            T=[s for s in T if s&O or not s&M]
            def group(s):return 0 if not s&O else 1+int(bool(s&M))
            groups=Counter(map(group,T))
            assert set(groups)==set(weights)
            P={s:weights[group(s)]/groups[group(s)] for s in T}
        else:P={s:Q(1,len(T)) for s in T}
        assert all(set(span(s-M))==set(s)|{0} for s in T)
        assert all(sum(w for s,w in P.items()if x in s)==Q((1<<q)-1,31)for x in V)
    return dict(K=axes,miss=['1/2']+[str(Q((1<<(5-j))-1,31))for j in range(2,6)],
                anytime=[str(Q((1<<(5-j))-1,30))for j in range(1,6)],missing=sorted(M),reps=reps)

def gray(m,k):
    if not k:return [0]
    if k==m:return [(1<<m)-1]
    return gray(m-1,k)+[x|(1<<(m-1)) for x in reversed(gray(m-1,k-1))]

def corrupt(R):
    for m in range(3,19):
        Z=gray(m,3)
        assert all((i&j).bit_count()==2 for i,j in zip(Z,Z[1:]))
        assert len(set(Z))==len(Z)==m*(m-1)*(m-2)//6
    Z=[1<<triples.index(tuple(i for i in range(5) if u>>i&1)) for u in gray(5,3)]
    A=[Z[0]]+[a^b for a,b in zip(Z,Z[1:])]
    assert set(A)<=L and len(set(span(A)))==1024 and span(A)[-1]==Z[-1]
    B=[1<<i for i in range(10)]+[798,685,635,998]
    assert set(B)<=L and min(act(B,d).bit_count()for d in range(1,1024))==3
    for d in range(1024):
        for flip in range(13):
            truth=act(A,d)
            answer=truth^((1<<flip-1) if 1<=flip<=10 else 0)
            yes=answer.bit_count()<=1
            if yes:
                challenge=A[answer.bit_length()-1] if answer else Z[-1]
                yes=(all if answer else any)(dot(challenge,d)==(flip==i)for i in [11,12])
            assert yes==(d==0)
    # After all five trusted rows the residual code can use any allowed
    # signatures. Find five independent with available sum for feedback.
    K=trust(R)['K']
    reps={act(K,r):r for r in sorted(L)}
    T=next(list(a) for a in combinations(sorted(set(reps)-{0}),5)
           if len(set(span(a)))==32 and span(a)[-1] in reps)
    P=next(list(a) for a in combinations(sorted(set(reps)-set(T)-{0}),4)
           if min(act(T+list(a),d).bit_count() for d in range(1,32))>=3)
    return dict(fixed=B,adaptive=A,parity=Z[-1],trustedFixed=T+P,trustedAdaptive=T,
                trustedParity=span(T)[-1])

if __name__=='__main__':
    assert __debug__
    R=peer()
    data=dict(free=free(),partial=trust(R),noise=corrupt(R),triples=rows)
    encoded=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    file=Path('panels.json')
    if '--record' in __import__('sys').argv:file.write_text(encoded)
    assert file.read_text()==encoded
    for q in ['free','partial']:print(q,data[q]['miss'])
    print(data['noise'])
    print('520 peer paths, proposal minimax counts, 13312 adaptive one-error paths verified.')

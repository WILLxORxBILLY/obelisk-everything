"""Inverse calibration on the frozen six-bin acquisition, exact rational arithmetic."""
from source.peer import pairfold as pf
from fractions import Fraction as Q
from itertools import permutations,combinations,product
from collections import Counter,defaultdict
from pathlib import Path
from functools import lru_cache
import json
assert __debug__
def dump(file,x):
    Path('data',file+'.json').write_text(json.dumps(x,separators=(',',':'),default=str)+'\n')
def tr(a):return list(map(list,zip(*a,strict=True)))
def times(a,b):
    B=tr(b)
    return [[pf.dot(row,col) for col in B] for row in a]
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def inverse(a):
    n=len(a)
    M=[list(map(Q,r+s)) for r,s in zip(a,eye(n),strict=True)]
    d=1
    for i in range(n):
        k=next((j for j in range(i,n) if M[j][i]),None)
        if k is None:return 0,None
        if i!=k:M[i],M[k]=M[k],M[i];d=-d
        g=M[i][i];d*=g
        M[i]=[x/g for x in M[i]]
        for j in range(n):
            if j!=i and M[j][i]:
                y=M[j][i];M[j]=[a-y*b for a,b in zip(M[j],M[i],strict=True)]
    assert d.denominator==1
    return int(d),[r[n:] for r in M]
def subplan(P,u):return [(t,u[i]) for t,i in P]
def cover(sets):
    goal=set.union(*sets.values())
    if not goal:return []
    keys=list(sets)
    for k in range(1,len(keys)+1):
        for pick in combinations(keys,k):
            if set.union(*(sets[t] for t in pick))==goal:return list(pick)
def square(m,x):
    # Signed triangular mass, mixed inverse of the prefix coordinates
    V=[[Q(0) for i in range(m+1)] for j in range(m+1)]
    for (a,b),v in zip(pf.cells(m),x,strict=True):
        for i,j in product([0,1],repeat=2):V[a+i][b+j]+=(-1)**(i+j)*v
    assert not any(map(sum,V)) and not any(map(sum,tr(V)))
    return V
def positive_test(p,T):
    # Full-support **actual** positive probes. Only the cumulative differences are released.
    n=6;m=5
    base=[[Q((1 if i==j else 2) if i<=j else 0,n*n) for j in range(n)] for i in range(n)]
    assert pf.step(base)==base and pf.record(base)==[Q(j*j,n*n) for j in range(1,n)]
    eps=Q(1,10000)
    def obs(x,u):
        V=square(m,x)
        b=[[base[i][j]+eps*V[i][j] for j in range(n)] for i in range(n)]
        assert all(b[i][j]>0 for i in range(n) for j in range(i,n)) and sum(map(sum,b))==1
        now=pf.trace(b,6);r=pf.record(base)
        return [(now[t][u[i]]-r[u[i]])/eps for t,i in pf.plan(m)+[(t,i) for t in range(5,7) for i in range(3)]]
    out=[]
    for x,xp in zip(eye(10),tr(T),strict=True):
        a=obs(x,(0,1,2));b=obs(xp,p)
        assert a[:10]==b[:10]
        out.append([a,b])
    return out
def six():
    m=5; P=pf.plan(m); C=(0,1,2); alt=(0,1,3)
    base=pf.rows(m,P)
    M={};I={};counts=Counter()
    for p in permutations(range(m),3):
        w=pf.rows(m,subplan(P,p))
        d,k=inverse(w)
        counts[abs(d)]+=1
        if d:M[p]=w;I[p]=k
    assert len(M)==32 and counts[0]==28
    print('Six bins, absolute determinant counts',sorted(counts.items()))
    # The same epsilon gives strictly positive tables for every competing calibration.
    amplitude=max(abs(x) for p in M for col in tr(times(I[p],base))
                  for row in square(m,col) for x in row)
    assert amplitude==23 and amplitude/10000<Q(1,36)
    # Placement equivalence under independent positive rescaling and permuting pure pairs
    def rays(A):
        return sorted(tuple(Q(r,b) for r in v) for v in tr(A) for b in [next(x for x in v if x)])
    same=[p for p in M if rays(M[p])==rays(base)]
    print('Pure input rays',same)
    assert same==[C,(4,3,2)]
    full=[(t,c) for t in range(1,16) for c in range(3)]
    extra=[r for r in full if r not in P]
    def extension(p):
        # Row normalized by the tick denominator already. Convert all probes together.
        return times(pf.rows(m,subplan(extra,p)),I[p])
    X={p:extension(p) for p in M}
    diffs={e:{p for p in M if X[p][k]!=X[C][k]} for k,e in enumerate(extra)}
    resolved=set.union(*diffs.values())
    print('Equivalent through all times',sorted(set(M)-resolved))
    assert set(M)-resolved==set(same)
    for label,questions in [('same horizon',extra[:2]),('later',extra[2:]),('any',extra)]:
        s={e:diffs[e] for e in questions}
        print(label,'survivors',len(M)-len(set.union(*s.values())),'first minimum tests',cover(s))
    print(' | '.join(f'{e} {len(M)-len(diffs[e])}' for e in extra[:8]))
    T=times(I[alt],base)
    assert times(M[alt],T)==base
    out=positive_test(alt,T)
    changes=[(j,r,a[r],b[r]) for j,(a,b) in enumerate(out) for r in range(10,16) if a[r]!=b[r]]
    print('013 mix col 0',*[str(v) for v in tr(T)[0]],'first later change',changes[0])
    # measure how many independent impulse trials are needed for one discriminating tap
    singles=[]
    for k,e in enumerate(extra):
        for j in range(10):
            if all(pf.dot(X[p][k],tr(base)[j])!=pf.dot(X[C][k],tr(base)[j]) for p in resolved):
                singles.append((e,j))
    assert ((4,2),1) in singles and ((5,0),0) in singles
    idx=extra.index((4,2))
    values=[[''.join(map(str,p)),pf.dot(X[p][idx],tr(base)[1])/256] for p in M]
    assert [p for p,v in values if v==values[0][1]]==['012','432']
    dump('placements',values)
    print('Single pulse remeasured after calibration',singles[:4])
    # One designed linear combination works if the chosen new row separates all survivors.
    for k,e in enumerate(extra):
        if diffs[e]==resolved:
            for h in range(1,301):
                z=[h**j for j in range(10)]
                if all(pf.dot(X[p][k],z)!=pf.dot(X[C][k],z) for p in resolved):
                    print('Single designed challenge, powers',e,h)
                    break
            break
    dump('six',dict(P=P,truth=C,alt=alt,base=base,other=M[alt],mix=T,positive=out,
                    extensions=[[list(e),len(M)-len(diffs[e])]for e in extra],singles=singles))
if __name__=='__main__':six()

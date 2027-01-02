"""Finite lower certificates. All letters are F18 directed turns. No hidden choices."""
from itertools import product,combinations
from collections import Counter
from pathlib import Path
import json,subprocess

def put(k,obj):
    Path('data/'+k+'.json').write_text(json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n')
def roll(x,i):return x[i:]+x[:i]
def full(x):return len(set(zip(x,roll(x,1))))==9
def enc(x):return sum((a+1)<<(2*i)for i,a in enumerate(x))
def rank2(rows):
    d={}
    for v in rows:
        while v.bit_length() in d:v^=d[v.bit_length()]
        if v:d[v.bit_length()]=v
    return len(d)
def periods(n,p):
    # X^n = sum c_i X^i. An invertible recurrence with the constant solution in characteristic three.
    ok=set()
    for c in product(range(p),repeat=n):
        if not c[0] or (p==3 and sum(c)%p!=1):continue
        start=(1,)+(0,)*(n-1);v=start
        for i in range(1,p**n+1):
            v=tuple((a+v[-1]*b)%p for a,b in zip((0,)+v[:-1],c))
            if v==start:
                ok.update(j for j in range(9,i+1)if i%j==0);break
        else:raise AssertionError
    return sorted(ok)
def candidates(n):
    periods2=periods(n,2);periods3=periods(n,3)
    common=sorted(set(periods3)&set(periods2))
    cand=set()
    if common:
        for c in product(range(3),repeat=n):
            if not c[0] or sum(c)%3!=1:continue
            for w in product(range(3),repeat=n-2):
                if next((a for a in w if a),0)!=1:continue
                v=[0,0,*w]
                for i in range(max(common)):v.append(sum(a*b for a,b in zip(c,v[i:]))%3)
                k=next((k for k in range(1,max(common)+1)if v[k:k+n]==v[:n]),0)
                if k in common and full(v[:k]):cand.add(tuple(v[:k]))
    raw=[dict(x=x,r=rank2([enc(roll(x,i))for i in range(len(x))]))for x in sorted(cand)]
    alive=[q for q in raw if q['r']<=n]
    print('roles',n,'orders',periods3,'common',common,'candidates',len(raw),'after binary rank',len(alive))
    return dict(binary=periods2,ternary=periods3,common=common,candidates=raw),alive

def bases(x):
    L=len(x)
    R=[enc(roll(x,i))for i in range(L)]
    span={0}
    for z in R:span|={v^z for v in span}
    assert len(span)==64
    A=R+sorted(v for v in span if v not in R and all(v>>(2*i)&3 for i in range(L)))
    S=[A.index((v>>2)|((v&3)<<(2*L-2)))for v in A]
    T={(i,j):A.index(a^b)for i,a in enumerate(A)for j,b in enumerate(A)if (a^b) in A}
    def close(P):
        q=list(P)
        for a in q:
            for b in q:
                z=T.get((a,b))
                if z is not None and z not in q:q.append(z)
        return sorted(q)
    sets=[]
    for r in combinations(range(1,len(A)),5):
        p=(0,)+r
        if rank2(A[i]for i in p)<6:continue
        t=tuple(S[v]for v in p)
        if close(p)==close(t):sets.append(p)
    def canonical(p):
        options=[]
        for _ in range(L):
            if 0 in p: options.append(tuple(sorted(p)))
            p=tuple(S[v]for v in p)
        return min(options)
    reps=sorted(set(map(canonical,sets)))
    proof=[]
    if reps:
        assert len(A)==21 and L==12
        stream=' '.join(str(i) for i in [len(T),*(z for (i,j),v in T.items()for z in (i,j,v)),*S,len(reps),*(i for p in reps for i in p)])
        Path('data/bfs.in').write_text(stream+'\n')
        result=subprocess.check_output(['./shortest'],text=True,input=stream)
        proof=[list(map(int,r.split()))for r in result.splitlines()]
        assert len(proof)==len(reps) and min(r[-1]for r in proof)==18
        print('midpoint search',len(proof),sum(r[-2]for r in proof),'states with repetition, minimum',min(r[-1]for r in proof))
    print('stream',L,'nowhere zero',len(A),'bases surviving',len(sets),'representatives',len(reps))
    return dict(x=x,streams=A,shift=S,bases=sets,reps=reps,cert=proof)

def small():
    # The ordinary optimum, independent of any linear group search.
    def live(x,w):
        X=list(x)
        for i,j in w:X[j]=(-X[i]-X[j])%3
        return tuple(X)
    gens=[(a,b)for a in range(4) for b in range(4)if a!=b]
    tested=0
    for l in range(1,4):
        for w in product(gens,repeat=l):
            for x in product(range(3),repeat=4):
                s=x;v=[]
                while True:
                    v.append(s[0]);s=live(s,w)
                    if s==x:break
                assert not full(v)
                tested+=1
    print('ordinary words under four calls, with starts',tested)
if __name__=='__main__':
    results={};trials=[]
    for n in range(3,7):
        results[n],alive=candidates(n)
        assert not alive or n==6
        if n==6:assert len(alive)==5 and all(c['r']==6 for c in alive)
        for c in alive:trials.append(bases(c['x']))
    assert sum(len(r['bases']) for r in trials)==720
    put('lower',dict(results=results,trials=trials))
    small()

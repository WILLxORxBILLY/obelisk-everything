"""Steps 108 and 110, on every start with up to six items. Python standard library only. Agent-written, Dec 28, 2026.
A start is n charged items, independent, with some pairs other. Only linked starts are run (a start in pieces is its pieces). Two starts are the same when the items can be
renumbered, or when an item t can be turned by another item s that is other to it: then [s, [t, s]] = t (TwoIsForced.round), so both starts make the same things. One start of each
kind is run. For each: (1) which meanings are made; (2) how many different things are left for each when the turn carries firing to firing and nothing is lost
(HowManyAnswers.py); (3) how many bits a one-bit rule on the MADE meanings has beyond names when the turn carries (step 108 took all charged meanings)."""
import importlib.util,itertools,os,sys
from collections import Counter
_s=importlib.util.spec_from_file_location('HowManyAnswers',os.path.join(os.path.dirname(os.path.abspath(__file__)),'HowManyAnswers.py')); _m=importlib.util.module_from_spec(_s); sys.dont_write_bytecode=True; _s.loader.exec_module(_m)
run,Bn=_m.run,_m.Bn
def starts(n):
    """linked graphs on n points, one of each kind: add a point to each smaller one"""
    if n==1: return [frozenset()]
    out={}
    for g in starts(n-1):
        for k in range(1,1<<(n-1)):
            h=frozenset(g|{(i,n-1) for i in range(n-1) if k>>i&1}); out.setdefault(canon(h,n),h)
    return list(out.values())
def canon(g,n):
    A=[[0]*n for _ in range(n)]
    for i,j in g: A[i][j]=A[j][i]=1
    c=[sum(r) for r in A]
    for _ in range(n):
        k=[(c[i],tuple(sorted(c[j] for j in range(n) if A[i][j]))) for i in range(n)]; o={x:i for i,x in enumerate(sorted(set(k)))}; c=[o[x] for x in k]
    cells=[[i for i in range(n) if c[i]==v] for v in sorted(set(c))]; best=None
    for ps in itertools.product(*[itertools.permutations(x) for x in cells]):
        p=[i for x in ps for i in x]; key=tuple(A[p[i]][p[j]] for i in range(n) for j in range(i))
        if best is None or key<best: best=key
    return best
def kinds(n,G):
    """put starts together that a turn takes into each other"""
    C={canon(g,n):g for g in G}; left=set(C); out=[]
    while left:
        k=left.pop(); st=[k]; cls=[k]
        while st:
            g=C[st.pop()]; N=[{j for e in g for j in e if i in e and j!=i} for i in range(n)]
            for i,j in [(i,j) for i in range(n) for j in N[i]]:
                # item i becomes i + j: it is other to those that exactly one of i, j is other to (j stays other to it)
                new=(N[i]^N[j])-{i,j}|{j}; h=canon(frozenset(tuple(sorted(e)) for e in g if i not in e)|frozenset(tuple(sorted((i,m))) for m in new),n)
                if h in left: left.discard(h); st.append(h); cls.append(h)
                assert h in C
        out.append((C[min(cls)],len(cls)))
    return out
def ins(D,v):
    while v:
        h=v.bit_length()-1
        if h in D: v^=D[h]
        else: D[h]=v; return True
    return False
def made(n,B):
    P={1<<i for i in range(n)}; f=list(P)
    while f:
        g=[]
        for p in f:
            for r in list(P):
                if B(p,r) and p^r not in P: P.add(p^r); g.append(p^r)
        f=g
    return sorted(P)
def extra(P,B):
    S=set(P); pl=sorted({tuple(sorted((p,r,p^r))) for p in P for r in P if B(p,r)}); ix={t:i for i,t in enumerate(pl)}; at=lambda p,r: ix[tuple(sorted((p,r,p^r)))]; C={}; Z={}
    for a in P: ins(C,sum(1<<i for i,t in enumerate(pl) if a in t))
    for a in P:
        O=[p for p in P if B(p,a)]
        for p in O:
            for r in O:
                if p<r and B(p,r) and p^r!=a: ins(Z,(1<<at(p,r))^(1<<at(p^a,r^a))^(1<<at(p,a))^(1<<at(r,a)))
    return len(pl)-len(Z)-len(C)
def charged(n,E):
    q=[0]*(1<<n); row=[0]*n
    for i,j in E: row[i]|=1<<j; row[j]|=1<<i
    for v in range(1,1<<n): i=v.bit_length()-1; r=v^(1<<i); q[v]=q[r]^1^(bin(row[i]&r).count('1')&1)
    return sum(q)
if __name__=='__main__':
    top=int(sys.argv[1]) if len(sys.argv)>1 else 6
    for n in range(2,top+1):
        G=starts(n); K=kinds(n,G); print(f'{n} start items: {len(G)} linked starts, of {len(K)} kinds',flush=True)
        for g,many in sorted(K,key=lambda x:len(made(n,Bn(list(x[0]),n)))):
            B=Bn(list(g),n); P=made(n,B); S,M,_,_=run([1<<i for i in range(n)],B,True,4000); c=Counter(M[a] for a in S); e=extra(P,B)
            assert sorted(c)==P and set(c.values())=={2} and e==0
            print(f'  {many} starts: {len(P)} meanings made, of {charged(n,g)} charged; things for each: 2; extra bits: {e}',flush=True)

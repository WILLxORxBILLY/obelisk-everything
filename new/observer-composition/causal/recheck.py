"""Exact audit. No imports from construction, pivot program or positive-certificate solver."""
import json
from itertools import combinations
from pathlib import Path
from collections import Counter
from functools import cache
def gen(v):
    a=[0]
    for x in v:
        if x not in a:a += [i^x for i in a]
    return a
def run(n,data):
    A=[1<<i for i in range(n)]
    V=range(1<<n)
    axes=list(combinations(A,2))
    @cache
    def w(x,y):return sum(int(bool(x&i and y&j)!=bool(x&j and y&i))<<k for k,(i,j) in enumerate(axes))
    W=1<<len(axes)
    @cache
    def law(t):
        m=0
        for j in range(len(axes)):
            if t>>j&1:
                z=1<<j;m^=(((1<<W)-1)//((1<<z)+1))<<z
        return m
    valid=(1<<W)-1
    for x in V[1:]:
        outside=0
        for y in A:outside |= law(w(x,y))
        valid &= outside
    def ids(v):
        while v:
            z=v&-v;yield z.bit_length()-1;v-=z
    def B(h,x,y):return (h&w(x,y)).bit_count()&1
    def hit(x,y):
        assert 0<x<1<<n and 0<y<1<<n and x!=y
        return law(w(x,y))
    start=data['base'];u,c=start[0];tree=data['tree'];reduced=valid
    for x,y in start:reduced &= hit(x,y)
    H=list(ids(reduced))
    assert set(H)==set(map(int,data['proofs'])) and len(H)==(424 if n==6 else 16)
    D={h^g for h in H for g in H}
    if n==6:assert len(D)==1024
    k=n*(n-2)//2-len(start)
    if n==6:
        L=gen([a for q in start[1:] for a in q])
        assert len(L)==16 and len(gen([u,c]+L))==64
        rem=[2,4,8,16]
        Y=[h for h in H if all(not B(h,p,t) for p in [u,c] for t in rem)]
        assert Y==[656]
        words=list(combinations(rem,2))
        d2=next(t for t in combinations(words,2)
                 if len(set(tuple(B(h,*e) for e in t) for h in H))==4)
    else:rem=[1,2]
    details=[];seen=set();bills=Counter();worst=0;err=0
    for h in H:
        minProof=data['proofs'][str(h)]
        assert len(minProof)==k
        F0=start+minProof
        omissions=[]
        for i in range(-1,len(F0)):
            Z=valid
            for j,(a,b) in enumerate(F0):
                if i!=j:Z&=hit(a,b)
            if i<0:assert Z==1<<h
            else:
                assert Z.bit_count()>1
                if i>=len(start):omissions.append(next(ids(Z^(1<<h))))
        # Signed optimum without a policy promise.
        T=reduced;seq=[]
        def ask(a,b):
            nonlocal T
            l=B(h,a,b);seq.append([a,b,l])
            T &= hit(a,b) if l else ~hit(a,b)
            return l
        X=[ask(u,a) for a in rem];skip=None
        if n==6 and any(X):
            for a,b in d2:ask(a,b)
            # Every surviving law has the same odd restriction.
            R=[a for a in gen([u]+rem) if a and all(B(h,a,v)==0 for v in [u]+rem)]
            assert len(R)==1
            skip=next(j for j in rem if j&R[0])
        for a in rem:
            if a!=skip:ask(c,a)
        assert T==1<<h and len(seq)<=(9 if n==6 else 4)

        # The recipient cannot condition the proof on the name of a reached node.
        j=len(tree)-1;U=P=reduced;log=[];miss=0;first=0
        while j>=0:
            assert len(log)<2*k and j<len(tree)
            seen.add(j);a,b,l,r=tree[j];m=hit(a,b)
            assert r>=-1 and r<j and -2<=l<j
            assert bool(U&~m)==(l!=-2) and U&m
            o=B(h,a,b)
            if o: P&=m;U&=m;j=r
            else: U&=~m;j=l;miss+=1
            if U.bit_count()==1 and first==0:first=len(log)+1
            log.append([a,b,o,U.bit_count(),P.bit_count()])
        assert j==-1 and U==P==1<<h
        assert miss<=k
        bills[len(log),miss]+=1
        worst=max(worst,first)
        pos=[(x,y) for x,y,b,*_ in log if b]
        def enough(S):
            z=reduced
            for e in S:z&=hit(*e)
            return z==1<<h
        short=next(i for i in range(k,len(pos)+1) if any(enough(t) for t in combinations(pos,i)))
        if short!=k:err+=1
        details.append([h,seq,log,short,omissions])
    assert err==0
    assert len(seen)==len(tree) and max(bills)[0]==2*k and bills[2*k,k]
    print('rank',n,'bare',len(H),'differences',len(D),'certified trees',len(seen),'worst signed prefix of positive policy',worst,'nonminimal',err,'bills',sorted(bills.items()))
    return dict(start=start,treeSize=len(tree),trace=details,difference=len(D),costs=[[a,b,d] for (a,b),d in sorted(bills.items())])
if __name__=='__main__':
    Path('recheck.json').write_text(json.dumps({s:run(int(s),d) for s,d in json.loads(Path('trees.json').read_text()).items()},separators=(',',':'))+'\n')

"""Two-sided fragments with binary quotas. No labelled grid or suffix search."""
from dataclasses import dataclass
from collections import defaultdict
from itertools import product
import os,sys
from pathlib import Path
sys.path.insert(0,str(Path(os.getenv('DEST',Path(__file__).resolve().parents[1]))/'generated'))
from wire import wire

@dataclass(frozen=True)
class Fragment:
    f:tuple
    w:tuple  # for each actor, allow zero, allow one, toggle
    marks:tuple
    sign:int

def crossing(u,v,blocks):
    z=0
    for I in blocks:
        low=0
        for i in I:
            z^=low&u[i]&1
            low^=v[i]&1
    return z

def merge(a,b,blocks):
    if a is None or b is None:return None
    w=tuple(tuple(wire(*x,*y)) for x,y in zip(a.w,b.w))
    if any(not (x or y) for x,y,_ in w):return None
    f=tuple(i+j for i,j in zip(a.f,b.f))
    t=sum(a.f)
    return Fragment(f,w,a.marks+tuple((i,t+k) for i,k in b.marks),a.sign^b.sign^crossing(a.f,b.f,blocks))

def budget_intervals(P,D,forced,r,start,finish):
    n=len(P);L=[0]*n;U=list(D);par=list(forced)
    if start>=0:L[start]=1
    if finish:
        i,y=finish
        U[i]-=1
        if par[i] not in (-1,y):return
        par[i]=y
    base=0;groups=[[],[]]
    for i,p in enumerate(P):
        if par[i]>=0:
            L[i]+=(L[i]^par[i])&1;U[i]-=(U[i]^par[i])&1
        if L[i]>U[i]:return
        if par[i]>=0 or L[i]==U[i]:base+=(2*p-1)*(L[i]&1)
        else:groups[p].append(i)
    a,b=sum(L),sum(U)
    x,y=[[sum(v[i]&1 for i in g) for g in groups] for v in (L,U)]
    for t in range(len(groups[0])+1):
        h=t+r-base
        if not 0<=h<=len(groups[1]):continue
        low=a+abs(t-x[0])+abs(h-x[1])
        high=b-abs(t-y[0])-abs(h-y[1])
        assert low%2==high%2==r and low<=high
        yield low,high,(L,U,groups,(t,h))

def materialize(k,meta):
    L,U,groups,num=meta
    def pick(v):
        S=set()
        for G,w in zip(groups,num):
            first=[i for i in G if v[i]&1]
            rest=[i for i in G if not v[i]&1]
            S.update((first+rest)[:w])
        return S
    A=pick(L);B=pick(U)
    def top(i):return U[i]-((U[i]^(i in A))&1)
    free=groups[0]+groups[1]
    hi=sum(U)-sum(U[i]-top(i) for i in free)
    for G in groups:
        drops=[i for i in G if i in A and i not in B]
        adds=[i for i in G if i in B and i not in A]
        for i,j in zip(drops,adds):
            if hi>=k:break
            hi-=top(i)+top(j);A.remove(i);A.add(j);hi+=top(i)+top(j)
    a=L.copy();b=U.copy()
    for i in free:a[i]+=(a[i]^(i in A))&1;b[i]=top(i)
    left=k-sum(a);assert 0<=left<=sum(b)-sum(a) and left%2==0
    for i,m in enumerate(b):
        take=min(left,m-a[i]);a[i]+=take;left-=take
    assert not left
    return tuple(a)


def intervals(P,Q,F,W):
    D=[q-f for q,f in zip(Q,F)]
    if min(D,default=0)<0:return
    M=sum(D);K=sum(F)
    if sum((2*p-1)*(q&1) for p,q in zip(P,Q))!=sum(Q)%2:return
    for r in (0,1):
        need=[-1 if x and y else p^r^y for (x,y,_),p in zip(W,P)]
        after=[p^r^(K&1)^(f&1)^1 for p,f in zip(P,F)]
        types=defaultdict(list)
        for i,d in enumerate(D):
            key=P[i],need[i],after[i],min(4,d),d&1
            if len(types[key])<2:types[key].append(i)
        pool=sum(types.values(),[])
        S=[i for i in pool if P[i] and D[i]]+[-1]
        T=[(i,after[i]) for i in pool if D[i]]+[None]
        for s,t in product(S,T):
            a,b=(0 if s<0 else 1),(M if t is None else M-1)
            if s<0:b=min(b,0)
            if t is None:a=max(a,M)
            if a>b:continue
            for lo,hi,meta in budget_intervals(P,D,need,r,s,t):
                lo=max(lo,a+((a^r)&1));hi=min(hi,b-((b^r)&1))
                if lo<=hi:yield lo,hi,meta

class Language:
    """Actors 0..n-1, markers -1,-2,... in order. cuts=None means one free marker."""
    def __init__(self,P,Q,cuts=(),blocks=None):
        self.P=tuple(P);self.Q=tuple(Q);self.n=n=len(P);self.total=sum(Q)
        assert len(Q)==n and all(x in (0,1) for x in P) and all(x>=0 for x in Q)
        self.free=cuts is None
        self.cuts=() if cuts is None else tuple(cuts)
        assert self.cuts==tuple(sorted(self.cuts)) and all(0<=k<=self.total for k in self.cuts)
        self.blocks=(tuple(range(n)),) if blocks is None else tuple(tuple(sorted(I)) for I in blocks)
        self.group={i:j for j,I in enumerate(self.blocks) for i in I}
        assert set(self.group)==set(range(n)) and sum(map(len,self.blocks))==n
        self.empty=Fragment((0,)*n,((1,1,0),)*n,(),0)
    def letter(self,j):
        if j<0:return Fragment(self.empty.f,self.empty.w,((-1-j,0),),0)
        assert j<self.n
        I=self.group[j]
        return Fragment(tuple(int(i==j) for i in range(self.n)),
            tuple((int(i!=j),1,int(i!=j and self.group[i]==I)) for i in range(self.n)),(),0)
    def scan(self,word):
        # Sparse scan. A prefix parity Fenwick tree per clique supplies inversion increments.
        n=self.n;f=[0]*n;need=[-1]*n;mark=[];k=p=0
        where={i:t+1 for I in self.blocks for t,i in enumerate(I)}
        fen=[[0]*(len(I)+1) for I in self.blocks];tot=[0]*len(fen)
        for i in word:
            if i<0:mark.append((-1-i,k));continue
            b=self.group[i];x=1^tot[b]^(f[i]&1)
            if need[i] not in (-1,x) or f[i]>=self.Q[i]:return None
            need[i]=x
            j=where[i];p^=tot[b]
            while j:p^=fen[b][j];j-=j&-j
            j=where[i]
            while j<len(fen[b]):fen[b][j]^=1;j+=j&-j
            f[i]+=1;tot[b]^=1;k+=1
        W=tuple((int(t!=1),int(t!=0),tot[self.group[i]]^(f[i]&1)) for i,t in enumerate(need))
        return Fragment(tuple(f),W,tuple(mark),p)
    def windows(self,z):
        K=sum(z.f);T=self.total
        if self.free:
            if not z.marks or (len(z.marks)==1 and z.marks[0][0]==0):yield 0,T-K,0
            return
        if not z.marks:
            for h,(a,b) in enumerate(zip((0,)+self.cuts,self.cuts+(T,))):
                if a<=b-K:yield a,b-K,h
            return
        h,t=z.marks[0];l=h+len(z.marks)
        if l>len(self.cuts):return
        k=self.cuts[h]-t
        if k<(self.cuts[h-1] if h else 0) or k+K>(self.cuts[l] if l<len(self.cuts) else T):return
        if all(i==h+d and k+s==self.cuts[i] for d,(i,s) in enumerate(z.marks)):yield k,k,h
    def apply(self,z,c,e):
        # c,e assumed live. Return the signed increment or None.
        if z is None:return None
        k=sum(c)
        if self.free:
            if e+len(z.marks)>1 or any(i for i,t in z.marks):return None
        elif not any(a<=k<=b and e==d for a,b,d in self.windows(z)):return None
        new=tuple(x+y for x,y in zip(c,z.f))
        if any(a>b for a,b in zip(new,self.Q)):return None
        for I in self.blocks:
            bit=sum(c[i] for i in I)&1
            if any(not z.w[i][bit^self.P[i]^(c[i]&1)] for i in I):return None
            bit=sum(new[i] for i in I)&1
            if any(new[i]<self.Q[i] for i in I) and not any(new[i]<self.Q[i] and bit^self.P[i]^(new[i]&1) for i in I):return None
        return new,e+len(z.marks),z.sign^crossing(c,z.f,self.blocks)


    def witness(self,z):
        if z is None:return None
        windows=list(self.windows(z))
        if not windows:return None
        def pieces(I):
            return intervals(*[tuple(v[i] for i in I) for v in (self.P,self.Q,z.f,z.w)])
        if len(self.blocks)==1:
            # Consecutive t values for fixed witnesses have contiguous union of step-2 intervals.
            from itertools import groupby
            for _,seq in groupby(pieces(self.blocks[0]),key=lambda item:id(item[2][0])):
                rows=list(seq);lo=min(v[0] for v in rows);hi=max(v[1] for v in rows)
                for a,b,e in windows:
                    k=max(lo,a+((a^lo)&1))
                    if k<=min(b,hi):
                        meta=next(m for l,h,m in rows if l<=k<=h)
                        c=materialize(k,meta)
                        assert self.apply(z,c,e) is not None
                        return c,e
            return None
        c=[0]*self.n
        if not self.cuts:
            for I in self.blocks:
                a=next(pieces(I),None)
                if a is None:return None
                for j,x in zip(I,materialize(a[0],a[2])):c[j]=x
            return tuple(c),0
        # Exact pseudo-polynomial fallback at globally coupled cuts.
        stack=[];reached={0:None}
        for I in self.blocks:
            opts={}
            for lo,hi,m in pieces(I):
                for k in range(lo,hi+1,2):opts.setdefault(k,m)
            reachable={}
            for a in reached:
                for k,m in opts.items():reachable.setdefault(a+k,(a,k,m))
            reached=reachable;stack.append(reached)
        for a,b,e in windows:
            for k in reached:
                if not a<=k<=b:continue
                for I,D in zip(reversed(self.blocks),reversed(stack)):
                    k,t,m=D[k]
                    for j,x in zip(I,materialize(t,m)):c[j]=x
                assert self.apply(z,c,e) is not None
                return tuple(c),e
    def normalized(self,z):
        if self.witness(z) is None:return None
        marks=tuple((i,0) for i,k in z.marks) if self.free else z.marks
        return Fragment(z.f,z.w,marks,z.sign)
    def joined(self,a,b):
        return self.normalized(merge(a,b,self.blocks))
    def distinguish(self,x,y,signed=True):
        for u,v in ((x,y),(y,x)):
            w=self.witness(u)
            if w is not None:
                a,b=self.apply(u,*w),self.apply(v,*w)
                if b is None or a[:2+int(signed)]!=b[:2+int(signed)]:return w
        return None


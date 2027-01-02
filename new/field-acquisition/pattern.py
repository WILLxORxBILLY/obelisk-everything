"""Exact deterministic acquisition under public binary relations and delayed masks."""
from functools import lru_cache
from ordered import rank, dot, solve, row, col, eye, plus, outer, split, edge, factor, pack
from causal import cuts
import json

def coords(B,x):
    n=max([x]+list(B)).bit_length()
    return solve([col(B,t) for t in eye(n)],[(x>>j)&1 for j in range(n)])

def specification(S,release=None,flags=None):
    """First abstract mask is the sensor. Disclose independent generators on demand.
    A flag is a list of public abstract rows whose physical images arrive that slot.
    """
    S=tuple(S)
    if len(S)<2 or min(S)<=0 or 0 in edge(S):raise ValueError("supply a nonconstant cyclic word without equal neighbors")
    m=len(S)-1
    if flags is None:
        if release is None:release=list(range(m))
        if len(release)!=m:raise ValueError("one release per request")
        cuts(release)
        flags=[[S[j+1] for j in range(m) if release[j]==i] for i in range(m)]
    if len(flags)!=m:raise ValueError("one flag increment per slot")
    L=[S[0]]
    known=[]
    for i,A in enumerate(flags):
        for a in A:
            if a<=0 or coords(S,a) is None:raise ValueError("disclose rows in the pattern span")
            if coords(L,a) is None:L.append(a)
        if coords(L,S[i+1]) is None:raise ValueError("request unknown at deadline")
        known.append(len(L))
    A=[coords(L,a) for a in S]
    effective=[next(i for i,f in enumerate(known) if a<1<<f) for a in A[1:]]
    # Each leading independent evaluation on ker D permits a fresh direction.
    D=edge(A)
    K=split(D)[1]
    fresh=split([col(K,x) for x in eye(len(A))])[0]
    locked=[]
    for start,end in zip(fresh,fresh[1:]+[m]):
        for j in range(start,min(end,m)):
            if effective[j]>start:locked.append([start,j])
    rho=rank(D)
    return dict(pattern=list(S),basis=L,known=known,A=A,effective=effective,
                groups=cuts(effective),rho=rho,fresh=fresh,locked=locked)

# X is an ordered basis of known covectors (including any extra rows in
# earlier moves), Y an ordered basis of primal update directions.
# P=X Y, tuple of rows. The current frame is I+Y H X.
def rows(P,y,n):
    x=len(P)
    for a in range(1<<x):yield a,P
    if x<n:
        for v in range(1<<y):
            T=P+(v,)
            if x+1+y-rank(T)<=n:yield 1<<x,T

def columns(P,y,n,visible):
    for a in range(1,1<<y):
        if dot(P[0],a)==visible:yield a,P,y
    if y<n:
        for v in range(visible,1<<len(P),2):
            Q=tuple(r|(((v>>i)&1)<<y) for i,r in enumerate(P))
            if len(Q)+y+1-rank(Q)<=n:yield 1<<y,Q,y+1

def nonsingular(P,H):
    return rank([row(h,P)^e for h,e in zip(H,eye(len(H)))])==len(H)

def trials(P,H,d,n,c,limit):
    # A rank-c difference = v*d plus c-1 invisible outer products.
    def extend(P,H,R,V,extra):
        if len(P)+len(H)>limit:return
        if not extra:
            if nonsingular(P,H):yield (P,H,R,V)
            return
        for w,T,y in columns(P,len(H),n,0):
            if rank(V+(w,))<=len(V):continue
            for e,Q in rows(T,y,n):
                if rank(R+(e,))<=len(R):continue
                yield from extend(Q,plus(H+(0,)*(y-len(H)),outer(w,e,y)),R+(e,),V+(w,),extra-1)
    for v,Q,y in columns(P,len(H),n,1):
        yield from extend(Q,plus(H+(0,)*(y-len(H)),outer(v,d,y)),(d,),(v,),c-1)

class Game:
    def __init__(self,n,spec,budget):
        self.s=spec
        self.m=len(spec['known'])
        self.budget=budget
        self.limit=budget+len(spec['basis'])-spec['rho']
        if n<len(spec['basis']):raise ValueError('ambient dimension below abstract rank')
        self.ambient=n
        self.n=min(n,self.limit)
        self.action={}
        self.win=lru_cache(None)(self._win)
    def _win(self,i,K,P,H,left):
        s=self.s
        if len(P)+len(H)>self.limit:return False
        if i==self.m:return rank(H)<=left
        if left<self.m-i+1 or rank(H)>left:return False
        if len(K)<s['known'][i]:
            return all(self.win(i,K+(a,),T,H,left) for a,T in rows(P,len(H),self.n)
                       if rank(K+(a,))>len(K))
        d=row(s['A'][i]^s['A'][i+1],K)
        tried=set()
        for c in range(1,min(self.n,left-(self.m-i))+1):
            for T,G,R,V in trials(P,H,d,self.n,c,self.limit):
                if (T,G) in tried:continue
                tried.add((T,G))
                if self.win(i+1,K,T,G,left-c):
                    self.action[i,K,P,H,left]=T,G,R,V
                    return True
        return False
    def feasible(self):return self.win(0,(1,),(0,),(),self.budget)

def optimize(n,spec,prune=True):
    k=len(spec['A'])
    if n<len(spec['basis']):raise ValueError('ambient dimension below abstract rank')
    lower=max(k+int(bool(spec['locked'])),spec['rho']+len(spec['groups'])) if prune else k
    counts=[]
    for c in range(lower,2*k-1):
        game=Game(n,spec,c)
        ok=game.feasible()
        counts.append([c,game.win.cache_info().currsize])
        if ok:return game,counts
    raise AssertionError("individual round trips must be feasible")

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int)
    p.add_argument('masks',nargs='+',type=int)
    p.add_argument('--release',nargs='+',type=int)
    a=p.parse_args()
    spec=specification(a.masks,a.release)
    g,c=optimize(a.n,spec)
    print(json.dumps(dict(spec=spec,turns=2*g.budget,states=c,ambient=a.n,model=g.n),indent=2))

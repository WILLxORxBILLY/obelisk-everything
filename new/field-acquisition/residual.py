"""Rank-parameterized public game, minimizing final displacement after unit moves."""
from functools import lru_cache
from ordered import rank,dot,plus,outer,eye,col,span,row
from pattern import specification

def space(vectors):
    B=()
    for x in vectors:B=span(B,x)
    return B

def combinations(B):
    return [row(i,B) for i in range(1<<len(B))]

@lru_cache(None)
def moves(n,P,L,d):
    """n=0 denotes the visible-only game. Rows of P are packed low-bit first."""
    k=len(P)
    r=rank(P)
    columns={col(P,z):z for z in range(1<<k)}
    out=set()
    for h in range(1,1<<k,2):
        T=plus(P,outer(h,d,k))
        if rank(plus(T,eye(k)))<k:continue
        if not n:
            out.add((T,space(T)))
            continue
        if h not in columns or n>k+len(L)-r:
            out.add((T,span(L,d)))
        if h in columns:
            for z in range(1<<k):
                if col(P,z)==h:
                    out.add((T,space(x^(d if dot(x,z) else 0) for x in L)))
    return sorted(out,key=lambda t:(len(t[1]),t))

def reveal(n,P,L):
    k=len(P)
    for q in combinations(L):
        T=P+(q,)
        if not n or k+1+len(L)-rank(T)<=n:yield T

def solve_menu(n,words,release=None,visible=None):
    """Same input as hidden.price. All words start with a common abstract sensor."""
    S=[specification(w,release) for w in words]
    r=max(len(s['basis']) for s in S)
    m=len(words[0])-1
    if n<r or any(len(w)!=m+1 for w in words):raise ValueError('invalid game')
    if visible is None:visible=n>=2*r-1
    if visible and n<2*r-1:raise ValueError('visible-only equality requires the dimension bound')
    ambient=0 if visible else n
    calendar=list(range(m)) if release is None else list(release)
    events=[tuple(j+1 for j,x in enumerate(calendar) if x==i) for i in range(m)]
    future=[]
    for spec in S:
        A=spec["A"]
        W=()
        stages=[None]*(m+1)
        for i in range(m,-1,-1):
            W=span(W,A[i]^1)
            stages[i]=W
        future.append(stages)
    @lru_cache(None)
    def game(i,j,live,P,L,budget):
        if i==m:return len(L)<=budget
        for w in live:
            W=future[w][i]
            if rank(W+L)-len(W)>=budget:return False
        if j<len(events[i]):
            groups={}
            for w in live:
                label=S[w]['A'][events[i][j]]
                groups.setdefault(label,[]).append(w)
            for label,subset in groups.items():
                if label<1<<len(P):
                    if not game(i,j+1,tuple(subset),P,L,budget):return False
                else:
                    assert label==1<<len(P)
                    for T in reveal(ambient,P,L):
                        if not game(i,j+1,tuple(subset),T,L,budget):return False
            return True
        ds={S[w]['A'][i]^S[w]['A'][i+1] for w in live}
        assert len(ds)==1
        d=ds.pop()
        return any(game(i+1,0,live,T,J,budget) for T,J in moves(ambient,P,L,d))
    last=next(c for c in range(1,r+1) if game(0,0,tuple(range(len(S))),(0,),(),c))
    ans=dict(rank=r,visible=visible,turns=2*(m+last),residual=last,states=game.cache_info().currsize)
    game.cache_clear()
    return ans

if __name__=='__main__':
    import json
    from hidden import PAIR
    print(json.dumps([solve_menu(n,PAIR) for n in range(3,7)],indent=2))

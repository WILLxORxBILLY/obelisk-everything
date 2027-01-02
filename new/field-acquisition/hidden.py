"""Incomplete dependency information, branch on observable linear relations only."""
from pattern import *

def menu(words,release=None):
    if not words:raise ValueError('empty menu')
    m=len(words[0])-1
    if release is None:release=list(range(m))
    if len(release)!=m:raise ValueError("one release per slot")
    cuts(release)
    obs=[[] for _ in range(m)]
    for u,W in enumerate(words):
        if len(W)!=m+1:raise ValueError("same number of requests required")
        spec=specification(W,release)
        for i in range(m):
            obs[i].append(tuple(spec['A'][j+1] for j,t in enumerate(release) if t==i))
    return tuple(tuple(column) for column in obs)

class Hidden:
    def __init__(self,n,words,budget,release=None):
        self.events=menu(words,release)
        self.S=[specification(w,release) for w in words]
        self.m=len(self.events)
        self.budget=budget
        self.limit=budget+max(len(s['basis'])-s['rho'] for s in self.S)
        if n<max(len(s['basis']) for s in self.S):raise ValueError("insufficient dimension")
        self.ambient=n
        self.n=min(n,self.limit)
        self.action={}
        self.win=lru_cache(None)(self._win)
    def _win(self,i,j,live,K,P,H,left):
        if len(P)+len(H)>self.limit:return False
        if i==self.m:return rank(H)<=left
        if left<self.m-i+1 or rank(H)>left:return False
        if j<len(self.events[i][0]):
            groups={}
            for w in live:groups.setdefault(self.events[i][w][j],[]).append(w)
            for label,worlds in groups.items():
                if label<1<<len(K):
                    if not self.win(i,j+1,tuple(worlds),K,P,H,left):return False
                else:
                    assert label==1<<len(K)
                    for a,T in rows(P,len(H),self.n):
                        if rank(K+(a,))>len(K) and not self.win(i,j+1,tuple(worlds),K+(a,),T,H,left):return False
            return True
        ds={row(self.S[w]['A'][i]^self.S[w]['A'][i+1],K) for w in live}
        assert len(ds)==1
        tried=set()
        for c in range(1,min(self.n,left-(self.m-i))+1):
            for T,G,R,V in trials(P,H,next(iter(ds)),self.n,c,self.limit):
                if (T,G) in tried:continue
                tried.add((T,G))
                if self.win(i+1,0,live,K,T,G,left-c):
                    self.action[i,live,K,P,H,left]=T,G,R,V
                    return True
        return False
    def feasible(self):
        return self.win(0,0,tuple(range(len(self.S))),(1,),(0,),(),self.budget)

def price(n,words,release=None):
    counts=[]
    for c in range(len(words[0]),2*len(words[0])-1):
        game=Hidden(n,words,c,release)
        ok=game.feasible()
        counts.append(game.win.cache_info().currsize)
        if ok:return dict(n=n,turns=2*c,states=counts)
    raise AssertionError("individual round trips must work")

PAIR=[[1,2,4,3,5,6],[1,2,4,3,7,6]]
if __name__=='__main__':
    print(json.dumps([[price(n,W) for W in ([PAIR[0]],[PAIR[1]],PAIR)] for n in range(3,9)],indent=2))

"""Turn a winning compressed strategy into actual F18 blocks, one release at a time."""
from pattern import *
from hidden import Hidden,PAIR

def independent_solution(n,previous,opposite,values):
    x=solve(opposite,values)
    assert x is not None
    if coords(previous,x) is None:return x
    basis=split([col(opposite,i) for i in eye(n)])[1]
    return next(x^v for v in basis if coords(previous,v) is None)

class Controller:
    """For a public game step takes only new basis masks in basis order.
    For a hidden menu supply every announcement at this slot in question order.
    """
    def __init__(self,game,n,b):
        if not game.feasible() or n!=game.ambient or not 0<b<1<<n:
            raise ValueError("need a winning strategy at the specified width")
        self.game=game
        self.n=n
        self.b=b
        self.X=[b]
        self.Y=[]
        self.P=(0,)
        self.H=()
        self.K=(1,)
        self.left=game.budget
        self.M=eye(n)
        self.i=0
        self.live=tuple(range(len(game.S))) if isinstance(game,Hidden) else None
    def step(self,signals):
        i=self.i
        game=self.game
        if i>=game.m:raise ValueError('no pending slot')
        mixed=self.live is not None
        need=len(game.events[i][0]) if mixed else game.s['known'][i]-len(self.K)
        if len(signals)!=need:raise ValueError('wrong number of signals')
        for j,a in enumerate(signals):
            if not 0<a<1<<self.n:raise ValueError('mask outside carrier')
            known=[row(k,self.X) for k in self.K]
            label=coords(known,a)
            if mixed:
                obs=label if label is not None else 1<<len(self.K)
                self.live=tuple(w for w in self.live if game.events[i][w][j]==obs)
                if not self.live:raise ValueError('incompatible with all templates')
            elif label is not None:raise ValueError('expected an independent signal')
            if label is None:
                r=coords(self.X,a)
                if r is None:
                    r=1<<len(self.X)
                    self.X.append(a)
                    self.P+=(col(self.Y,a),)
                self.K+=(r,)
        key=(self.K,self.P,self.H,self.left)
        if mixed:
            T,G,R,V=game.action[(i,self.live)+key]
            spec=game.S[self.live[0]]
        else:
            T,G,R,V=game.action[(i,)+key]
            spec=game.s
        while len(self.X)<len(T):
            bits=[dot(T[len(self.X)],1<<j) for j in range(len(self.Y))]
            self.X.append(independent_solution(self.n,self.X,self.Y,bits))
        while len(self.Y)<len(G):
            bits=[dot(t,1<<len(self.Y)) for t in T]
            self.Y.append(independent_solution(self.n,self.Y,self.X,bits))
        assert tuple(col(self.Y,x) for x in self.X)==T
        N=self.M
        for r,v in zip(R,V):N=plus(N,outer(row(v,self.Y),row(r,self.X),self.n))
        block=factor(self.M,N)
        assert len(block)==len(R)
        self.left-=len(R)
        self.M=N
        self.P,self.H=T,G
        self.i+=1
        a=row(self.b,N)
        assert a==row(row(spec['A'][self.i],self.K),self.X)
        return a,block
    def close(self):
        if self.i!=self.game.m:raise ValueError('outstanding requests')
        block=factor(self.M,eye(self.n))
        assert len(block)<=self.left
        return block

def test():
    from check_order import verify
    from itertools import permutations
    count=0
    for n in (3,4,9):
        for early in (False,True):
            rel=[0,1,2,2 if early else 3,4]
            g=Hidden(n,PAIR,6 if early else 7,rel)
            assert g.feasible()
            for B in permutations([1,2,3,4,5,6,7] if n==3 else [1,2,3,4,5,1<<(n-1)],3):
                if rank(B)<3:continue
                for seq in PAIR:
                    C=Controller(g,n,B[0])
                    masks=[row(a,B) for a in seq]
                    blocks=[]
                    for i in range(5):
                        a,ops=C.step([masks[j+1] for j,r in enumerate(rel) if r==i])
                        assert a==masks[i+1]
                        blocks.append(ops)
                    blocks.append(C.close())
                    verify(dict(n=n,sensor=B[0],masks=masks+[B[0]],blocks=blocks,turns=2*sum(map(len,blocks))))
                    count+=1
        for seq in PAIR:
            g,_=optimize(n,specification(seq))
            C=Controller(g,n,1)
            for sig in [[2],[4],[],[],[]]:C.step(sig)
            C.close()
    print('PASS',count,'mixed embeddings plus six public runs')
if __name__=='__main__':test()

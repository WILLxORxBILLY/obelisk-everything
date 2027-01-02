# audit 18: one mark, one hand, moves "stay / on by one / to the front"; told the meaning at the mark and whether the list length is odd.
X,Y=('s',0),('s',1)
from functools import lru_cache
memo={}
def mean(t):
    if t in memo: return memo[t]
    r=(1,0) if t==X else (0,1) if t==Y else tuple(a^b for a,b in zip(mean(t[0]),mean(t[1])))
    memo[t]=r; return r
oth=lambda u,v:(mean(u)[0]&mean(v)[1])^(mean(u)[1]&mean(v)[0])
def run(ticks,bit):
    L=[X,Y];S={X,Y};H=X;p=0;q=None;grew=False
    def put(t):
        if t not in S: S.add(t);L.append(t)
    for n in range(ticks):
        u=L[p]; told=len(L)%2 if bit=='parity' else grew; before=len(L)
        if q is None:                       # state 1: probe
            s=Y if mean(u)==(1,0) else X
            q=('r',told)
            if oth(s,u): put((s,u))
        else:
            new=(told!=q[1]) if bit=='parity' else told
            q=None
            if new: H=u;p=0
            else:
                if oth(H,u): put((H,u));put((u,H))
                p+=1
        grew=len(L)!=before
    return L,S
def upto(d):
    A=[X,Y];
    for _ in range(d):
        A=list(dict.fromkeys(A+[(u,v) for u in A for v in A if oth(u,v)]))
    return A
for bit in('parity','grew'):
    L,S=run(400000,bit)
    for d in range(0,4):
        A=upto(d); print(bit,'depth<=',d,'things',len(A),'made',sum(t in S for t in A))
    print(len(L),len(set(L)))

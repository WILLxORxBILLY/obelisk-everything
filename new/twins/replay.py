# separate check by lists. One x and one y; then two linked pairs (1, 2, 4, 8 in a row).
from itertools import product
def frame(G):
    m=len(G); return lambda p,q: sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1
B2=frame([[0,1],[1,0]]); B4=frame([[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]])
class T:                                                     # a thing: shared, so that equal things are one
    pool={}
    def __new__(c,*k):
        if k not in T.pool: o=object.__new__(c); o.k=k; o.n=len(T.pool); T.pool[k]=o
        return T.pool[k]
def mean(t,M={}):
    if t not in M: M[t]=t.k[0] if len(t.k)==1 else mean(t.k[0])^mean(t.k[1])
    return M[t]
def rounds(start,B,D,sel):
    P=[T(s) for s in start]; got=set(P); out=[len(P)]
    for _ in range(D):
        new=[T(a,b) for a in P for b in P if B(mean(a),mean(b)) and sel(a,b)]
        for t in new:
            if t not in got: got.add(t); P.append(t)
        out.append(len(P))
    return P,out
def twins(P):
    S=set(P); made=[t for t in P if len(t.k)==2]; return sum(T(t.k[1],t.k[0]) in S for t in made),len(made)
def pairs_left(P,Q,B):                                       # two others of P with neither twin in Q
    S=set(Q); return sum(1 for a in P for b in P if B(mean(a),mean(b)) and T(a,b) not in S and T(b,a) not in S)
def swap(t,M={}):
    if t not in M: M[t]=T({1:2,2:1}[t.k[0]]) if len(t.k)==1 else T(swap(t.k[0]),swap(t.k[1]))
    return M[t]
def key(a,b): return (min((a.n,b.n),(swap(a).n,swap(b).n)))
for name,B,start,D in (('one x and one y',B2,(1,2),4),('four in a row',B4,(1,2,4,8),3)):
    full,o1=rounds(start,B,D if name[0]=='o' else 2,lambda a,b:True); P,o2=rounds(start,B,D,lambda a,b:a.n<b.n); less,_=rounds(start,B,D-1,lambda a,b:a.n<b.n)
    print(f'{name} | all of it, by rounds: {o1}, twins {twins(full)[0]} of {twins(full)[1]} | one of each two: {o2}, twins {twins(P)[0]} of {twins(P)[1]}, two others of the round before with neither made: {pairs_left(less,P,B)} | meanings there: {sorted({mean(t) for t in P})}')
# with no names, one x and one y: choose for the pair and its mirror together
for D in (1,2,3,4):
    def sel(a,b): swap(a),swap(b); return key(a,b)<=key(b,a)
    P,o=rounds((1,2),B2,D,sel); S=set(P); assert all(swap(t) in S for t in P); tw=[t for t in P if len(t.k)==2 and T(t.k[1],t.k[0]) in S]; assert all(t.k[1]==swap(t.k[0]) for t in tw)
    print(f'no names, {D} rounds: {o[-1]} things, {len(tw)} of them have their twin there, each of them a thing with its own mirror')

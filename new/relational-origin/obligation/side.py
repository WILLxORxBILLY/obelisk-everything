"""Rank of the full walk augmented only by the indicated *initial* cumulative cuts."""
from fold import reduce_rows,apply,buttons,reps,prefix,walk
from itertools import combinations

def design(n):
    pairs=[(i,j) for i in range(n) for j in range(i,n)]
    P=[]
    for i,j in pairs:
        adjacent=[tuple(sorted((min(n-1,max(0,i+x)),min(n-1,max(0,j+y))))) for x,y in
                  ((1,0),(-1,0),(0,1),(0,-1))]
        P.append([adjacent.count(c) for c in pairs])
    C={k:[(1+int(i!=j))*int(j<k) for i,j in pairs] for k in range(1,n)}
    return P,C
def check():
    for n in range(2,11):
        L,C=design(n)
        r=n//2
        assert reduce_rows(L)[0]==len(L)-r
        assert reduce_rows(L+[C[i+1] for i in range(r)])[0]==len(L)
        print(n,'bins | rank',len(L)-r,'| missing dimensions',r)
    L,C=design(6)
    accepted=[S for S in combinations(C,3) if reduce_rows(L+[C[i] for i in S])[0]==len(L)]
    assert accepted==[(1,2,3),(1,3,4),(2,3,5),(3,4,5)]
    print('Six bins | exact triples',accepted)
    P=L
    for t in range(1,5):
        r,_,decoder=reduce_rows(P+[C[i] for i in (1,2,3)])
        assert r==len(L)
        for k,W in reps():
            Wt=W
            for _ in range(t):Wt=walk(Wt)
            v=[4**t*Wt[b] for b in buttons]+[prefix(W,i,i) for i in (1,2,3)]
            assert apply(decoder,v)==[W[b] for b in buttons]
        P=[[sum(x*y for x,y in zip(row,col)) for col in zip(*L)] for row in P]
    print('Three initial header values and each full current table recover all 23 inputs at each positive cut')
if __name__=='__main__':check()

# the share that a thing is sure of, in step: numbers by meaning of all things less deep than it. Exact, whole numbers.
from fractions import Fraction as Fr
from itertools import combinations
def frame(G):
    m=len(G); return [[sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1 for q in range(1<<m)] for p in range(1<<m)]
def run(G,start,D,half=False):
    B=frame(G); M=1<<len(G); st=[start.count(r) for r in range(M)]; c=st[:]; out=[c]
    P=[[p for p in range(M) if B[p][p^r]] for r in range(M)]
    for _ in range(D): c=[st[r]+sum(c[p]*c[p^r] for p in P[r])//(2 if half else 1) for r in range(M)]; out.append(c)
    return out
path=lambda m:[[1 if abs(i-j)==1 else 0 for j in range(m)] for i in range(m)]; full=lambda m:[[1 if i!=j else 0 for j in range(m)] for i in range(m)]
if __name__=='__main__':
    for name,G,st in (('one x and one y',path(2),[1,2]),('four in a row',path(4),[1,2,4,8]),('four, all linked',full(4),[1,2,4,8]),('five in a row',path(5),[1,2,4,8,16])):
        for half in (False,True):
            o=run(G,st,16,half); live=[i for i,v in enumerate(o[-1]) if v]; r=[]
            for d in (4,8,12,16): c=[o[d][i] for i in live]; r.append((round(float(Fr(min(c)*len(c),sum(c))),3),round(float(Fr(max(c)*len(c),sum(c))),3)))
            print(f'{name:17s}| {"each two once" if half else "both orders  "}| lowest and highest share, times even, for EVERY thing one deeper than 4, 8, 12, 16: {r}')
    # of the things of depth up to d, into how many did every start item go? (Those do not have to know the start.)
    G,st=path(4),[1,2,4,8]; N={T:[sum(c) for c in run(G,list(T),6)] for k in range(5) for T in combinations(st,k)}
    for d in range(2,7): a=sum((-1)**(4-len(T))*N[T][d] for T in N); print(f'four in a row, up to depth {d}: every start item went into {a} of {N[tuple(st)][d]} things, {float(Fr(a,N[tuple(st)][d])):.6f}')

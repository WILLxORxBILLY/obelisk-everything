"""Exact 010 branch. Gaussian integers as pairs. No package imports."""
from itertools import product,combinations,permutations
from fractions import Fraction
from pathlib import Path
import json,sys
def plus(*z):return tuple(map(sum,zip(*z)))
def mul(z,w):
    a,b=z;c,d=w
    return a*c-b*d,a*d+b*c
def prod(items):
    z=(1,0)
    for w in items:z=mul(z,w)
    return z
def det(M):
    n=len(M)
    return plus(*(prod([((-1)**sum(x>y for x,y in combinations(p,2)),0)]+[M[i][j] for i,j in enumerate(p)])for p in permutations(range(n))))
def matrix(A,B):
    return [[plus(*(mul(a,b)for a,b in zip(row,col)))for col in zip(*B)]for row in A]
o=(0,0);u=(1,0)
A=[[(1,2),o],[o,(1,-2)]]
B=[[u,(2,0)],[(-2,0),u]]
D=[[u,(0,2)],[(0,2),u]]
def build(word,phase):
    T={}
    for x,y,z in product(range(2),repeat=3):
        P=[[u,o],[o,u]]
        for c in word:
            l=c.lower()
            bit=dict(x=x,y=y,z=z)[l]^c.isupper()
            U=(D if l=='y' else B) if bit else A
            P=matrix(U,P)
        for i,j in product(range(2),repeat=2):T[x,y,z,i,j]=mul(((-1)**(x*phase),0),P[i][j])
    return T
def idx(h,S):return sum(2**i*h[j]for i,j in enumerate(reversed(S)))
def cuts(T):
    ranks=[];prob=None
    for S in combinations(range(5),2):
        M=[[o]*8 for _ in range(4)]
        for h,v in T.items():M[idx(h,S)][idx(h,[j for j in range(5)if j not in S])]=v
        G=matrix(M,[[(a,-b)for a,b in col]for col in zip(*M)])
        d=det(G);assert d[1]==0 and d[0]>=0
        if not d[0]:assert det([row[:3]for row in G[:3]])[0]>0
        ranks.append(4 if d[0] else 3)
        if S==(0,2):
            W=matrix([[u,(-1,0),(-1,0),u]],M)[0]
            norm=lambda xs:sum(a*a+b*b for a,b in xs)
            prob=Fraction(norm(W),4*norm(T.values()))
    return ranks,prob
def main():
    w='xXyYzZyYZzyYxX'
    cases=[('Replay',w,0,0),('Reverse pair','xXyYzZyYZzYyxX',0,Fraction(516947968,6103515625)),
           ('Flip x phase',w,1,Fraction(7424,15625))]
    results=[]
    for name,word,phase,expected in cases:
        ranks,p=cuts(build(word,phase))
        assert ranks==[4,4 if word!=w else 3]+[4]*8 and p==expected
        results.append([name,ranks,str(p),float(p)])
        print(name,ranks,p)
    return results
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    results=main()
    sys.path.insert(0,str(Path(__file__).resolve().parent))
    from display import render
    for name,body in render(results).items():
        if '--write' in sys.argv:Path(name).write_text(body)
        assert Path(name).read_text()==body

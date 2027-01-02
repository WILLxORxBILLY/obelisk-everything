"""Apply two necessary tests to every surviving linear kernel, including payload."""
from pathlib import Path
import sys,json,collections
from functools import reduce
from operator import xor
sys.path.insert(0,str(Path('../dual27/peer').resolve()))
from cut import I,rank,pack
def allspan(V):
    W=[0]
    for a in V:W+=[a^w for w in W]
    return W
def bits(y,mask):return pack(y>>i&1 for i in mask)
def quadratics(r):
    return [pack(i&y==i for i in range(1<<r) if i.bit_count()<=2)for y in range(1<<r)]
quad={r:quadratics(r)for r in (6,7)}
def groups(K):
    piv=[(v&-v).bit_length()-1 for v in K]
    rest=[i for i in range(10)if i not in piv]
    S=allspan(K)
    P=[[]for _ in range(1<<len(rest))]
    for w in I:
        z=bits(w,piv)
        P[bits(w^S[z],rest)].append(z)
    return P,piv,rest
class Matrix:
    def __init__(self):self.m={}
    def append(self,v,u=0):
        while v:
            j=v.bit_length()-1
            if j not in self.m:
                self.m[j]=v,u;return u
            w,k=self.m[j];v^=w;u^=k
        assert not u
    def reduce(self,v):
        w=u=0
        while v:
            j=v.bit_length()-1
            if j in self.m:
                a,b=self.m[j];v^=a;u^=b
            else:w|=1<<j;v^=1<<j
        return w,u
def solve(K,fullonly=False):
    # t counts suffix positions effectively available for the original keys.
    t=len(K)-2;r=8-t;q=len(K);n=1+r+r*(r-1)//2
    Q=quad[r]
    P,piv,rest=groups(K)
    assert max(map(len,P))==1<<t
    E=Matrix()
    for y,F in enumerate(P):
        if len(F)==(1<<t):
            E.append(y|(1<<r),reduce(xor,F) if t==2 else 0)
    assert len(E.m)==r+1
    C=[E.reduce(y|(1<<r))[1]for y in range(1<<r)]
    H=Matrix();test=[]
    for y,F in enumerate(P):
        if len(F)<t+1 or (fullonly and len(F)<4):continue
        F=F.copy()
        if len(F)==3:F.append(C[y]^reduce(xor,F))
        assert len(set(F))==1<<t
        D=allspan([a^F[0]for a in F[1:]])
        test.append(y)
        for w in range(1,1<<q):
            if all((w&d).bit_count()%2==0 for d in D):
                H.append(sum(Q[y]<<(n*j)for j in range(q)if w>>j&1))
    for y in test:
        # Evaluation rank on the nullspace via the row quotient.
        L=[H.reduce(Q[y]<<(n*j))[0]for j in range(q)]
        actual=rank([(v<<1)|(C[y]>>j&1)for j,v in enumerate(L)])-bool(C[y])
        if actual<t:return [t,*K,y,C[y],q*n-len(H.m),actual]
    return None
if __name__=='__main__':
    for path in sys.argv[1:]:
        full=0;ct=collections.Counter();ok=[];records=[]
        for j,line in enumerate(open(path)):
            t,*K=map(int,line.split())
            res=solve(K)
            if t==2 and solve(K,True) is None:full+=1
            if res is None:ok.append(K)
            else:
                ct[res[-1]]+=1
                records.append(res)
        print(t,'kernels',j+1,'fail by available rank',dict(ct),'survive',len(ok),ok[:2],flush=True)
        assert full==(2048 if t==2 else 0)
        assert not ok and json.loads(Path(str(t)+".data").read_text())==records

"""Raw coefficient and multiplication certificates. Columns packed by row."""
from itertools import combinations
from contour import data,Path
def col(ys,j):return sum(((x>>j)&1)<<i for i,x in enumerate(ys))
def cols(ys,n):return [col(ys,j) for j in range(n)]
def parity(x):return x.bit_count()&1
def selected(mask):
    while mask:
        i=mask&-mask;mask^=i
        yield i.bit_length()-1
def add(ys):
    z=0
    for y in ys:z^=y
    return z
class Space:
    def __init__(self,vals=()):
        self.b={};self.accepted=[]
        for x in vals:self.take(x)
    def reduce(self,x):
        z=0
        while x and x.bit_length() in self.b:
            y,v=self.b[x.bit_length()];x^=y;z^=v
        return x,z
    def coef(self,x):
        y,z=self.reduce(x)
        assert y==0
        return z
    def take(self,x):
        y,z=self.reduce(x)
        if not y:return False
        self.b[y.bit_length()]=y,z^(1<<len(self.b));self.accepted.append(x)
        return True
    def __len__(self):return len(self.b)
def axis(Y):
    n=len(Y);p=n.bit_length()-1;assert 1<<p==n
    buckets={}
    for i,y in enumerate(Y):buckets.setdefault(y,[]).append(i)
    diffs={i^j for h in buckets.values() for i in h for j in h}
    q=len(diffs);assert diffs==set(range(q)) and not q&(q-1)
    reps=[Y[j::q] for j in range(q)]
    idle,={v for v in reps if reps.count(v)>1}
    shift,=[h for h in range(65) if all(((x>>h)&(n//q-1))==i for i,x in enumerate(idle))]
    return q,shift,[a for a,r in enumerate(reps) if r==idle]
def matrix(Y,live):
    q,shift,idles=axis(Y)
    A=[Y[8*i+a]^(i<<shift) for a in range(q) for i in live]
    n=len(live);U=[v for a in range(q) for v in cols(A[n*a:n*(a+1)],64)]
    P=[(1<<n)-1]+cols(live,10)
    return U,P,idles
def audit(Y,live):
    U,P,idles=matrix(Y,live)
    I=U[64*idles[0]:64*idles[0]+64];V=Space(P);S=Space(P+U)
    print('Dimensions pins idle idle+pins commands total',*[len(Space(x)) for x in (P,I,I+P,U,U+P)])
    while True:
        L=Space(S.accepted);n=len(V)
        products=0
        for a,b in combinations(V.accepted[:],2):
            x=a&b;res,coef=L.reduce(x)
            if res:L.take(x)
            else:
                proj=add(S.accepted[i] for i in selected(coef) if i<len(S))
                V.take(proj)
            products+=int(S.reduce(x)[0]==0)
        print('relaxed intersection',n,len(V),'outside dimension',len(L)-len(S),'direct pairs',products)
        if len(V)==n or len(V)==len(S):break
    if len(V)<len(S):return
def main():
    Y,live,_,R=data(Path(__file__).resolve().parents[1].joinpath('raw.bin').read_bytes())
    print('inferred commands, copy shift, idles',axis(Y));audit(Y,live);audit(Y,list(range(1024)))
if __name__=='__main__':main()

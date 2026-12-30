"""Exact cyclic and open preparations for the seven-name guard.
The four quadrature phases are summed symbolically. Only sign words remain.
Bit 1 represents +1. No sampling, floating point, or live random source.
"""
from fractions import Fraction as F
from itertools import product,permutations
from collections import defaultdict
from pathlib import Path
import json,sys,struct,math

def save(key,data):
    Path('data/'+key+'.json').write_text(json.dumps(data,default=str,sort_keys=True,separators=(',',':'))+'\n')
def trig(k):
    # cos(k theta), sin(k theta)/sqrt(15)
    x,y=F(1),F(0)
    for _ in range(abs(k)): x,y=(x-15*y)/4,(x+y)/4
    return x,y if k>=0 else -y
def cos(k):return trig(k)[0]
C=lambda j:F(5,16)*cos(j)
def r(j):return [F(1),F(93,256)][abs(j)] if abs(j)<=1 else C(j)/(4 if j%2 else 1)
def delta(n):return (1-r(n))/(2*n)
labels=['X','A','B','C','S0','S1','S2']
coef=[2,-1,2]
def gram():
    M=[[F(int(i==j)) for j in range(7)] for i in range(7)]
    def assign(i,j,x):M[i][j]=M[j][i]=x
    for i in range(1,4):
        assign(0,i,C(i-2))
        for j in range(1,4):assign(i,j,r(i-j))
    v=lambda i:sum(t*M[i][j] for j,t in enumerate(coef,1))
    assert v(0)==0
    second=sum(t*v(j) for j,t in enumerate(coef,1))
    for s in range(4,7):
        for i in range(4):assign(i,s,v(i)/3)
        for k in range(4,s):assign(k,s,(second-3)/6)
    g=[0,2,-1,2,-1,-1,-1]
    assert all(sum(w*x for w,x in zip(g,row))==0 for row in M)
    return M
G=gram()
def base(n):
    # X_0...X_(n-1) and one sign per double cell meeting [-1,n].
    for offset in range(2):
        heads=sorted({t-(t-offset)%2 for t in range(-1,n+1)})
        phases=[trig(i) for i in range(n)]
        phases+=[tuple((x+y)/2 for x,y in zip(trig(h),trig(h+1))) for h in heads]
        terms=[]
        for axis in range(2):
            # Conjugate pair of phases. Store 1+u sqrt(15) and 1+u.
            for e in (1,-1):
                terms.append([(1,e*p[1]) if axis else (1+e*p[0],0) for p in phases])
        def rec(i,w,p):
            if i==len(phases):
                assert sum(x[1] for x in p)==0
                mass=sum(x[0] for x in p)/(8*2**len(phases))
                assert mass>=0
                if mass:
                    Y=dict(zip(heads,w[n:]))
                    y=[Y[t-(t-offset)%2] for t in range(-1,n+1)]
                    yield mass,w[:n],y
                return
            for s in (-1,1):
                q=[]
                for (a,b),arm in zip(p,terms):
                    x,z=arm[i];x=1+s*(x-1);z*=s
                    q.append((a*x+15*b*z,a*z+b*x))
                yield from rec(i+1,w+[s],q)
        yield from rec(0,[],[(F(1),0)]*4)

def tables(n):
    weights=defaultdict(F)
    for mass,x,y in base(n):
        raw=[]
        for i in range(n):
            a,b,c=y[i:i+3];u=2*a-b+2*c
            assert abs(u) in (1,3)
            raw.append([x[i],a,b,c]+[1 if 2*j<3+u else -1 for j in range(3)])
        for perm in permutations(range(4,7)):
            word=tuple(sum((row[v]>0)<<j for j,v in enumerate([0,1,2,3,*perm])) for row in raw)
            weights[word]+=mass/6
    assert sum(weights.values())==1
    return weights

def matrix(n,W):
    den=math.lcm(*(m.denominator for m in W.values()))
    Z=[(w,int(m*den)) for w,m in sorted(W.items())]
    def expect(i,a,j,b):
        return F(den-2*sum(z for w,z in Z if (w[i]>>a ^ w[j]>>b)&1),den)
    for i in range(n):
        for a in range(7):
            assert 2*sum(z for w,z in Z if w[i]>>a&1)==den
            for b in range(7):assert expect(i,a,i,b)==G[a][b]
        for j in range(n):
            assert expect(i,0,j,2)==C(j-i)
            for k in range(4,7):assert expect(i,0,j,k)==0
        for a in [2,3]:
            assert expect(i,a,(i+1)%n,a-1)==(1 if i<n-1 else r(n))
    return Z,den
def main():
    save('guard',dict(names=labels,local=G,one=[[2,1,1],[3,2,1]],every=[[0,k,0] for k in range(4,7)]))
    stats=[]
    for n in range(1,7):
        W=tables(n);Z,den=matrix(n,W)
        assert den<2**64
        stats.append(dict(n=n,words=len(W),points=n*len(W),den=den,delta=delta(n)))
        if n in (1,3,5):
            save('word'+str(n),dict(den=den,words=Z))
        if n==5:
            with (Path(sys.argv[1])/'signs.bin').open('wb') as f:
                f.write(struct.pack('<Q',den))
                for w,z in Z:f.write(bytes(w)+struct.pack('<Q',z))
    save('stats',stats)
    series=[]
    for i in range(65):
        x,y=trig(i)
        assert x*x+15*y*y==1
        if i:assert x.denominator==2**(i+1) and C(i).denominator==2**(i+5)
        assert 2*C(i)-C(i+1)+2*C(i+2)==0
        series.append(dict(j=i,x=x,y=y,c=C(i),delta=delta(i) if i else None))
    save('series',series)
    print('open and cyclic plans 1..6,',sum(v['words'] for v in stats),'positive words; every ordered pair, wrap and margin verified')
if __name__=='__main__':main()

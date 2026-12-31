"""Rational bounds on both supporting lines. Natural units in the certificate."""
from fractions import Fraction as Q
from math import log2
import json,os,sys,runpy
from pathlib import Path
here=Path(__file__).resolve().parent
if not __debug__:raise RuntimeError("use assertions")
p=runpy.run_path(str(here.parent/'glue/panel.py'))
os.chdir(here)
W,b,I=p['W'],p['b'],p['I']
def save(file,x):
    path=here/(file+'.json')
    v=json.dumps(x,default=str,separators=(',',':'))+'\n'
    if '--build' in sys.argv:path.write_text(v)
    assert path.read_text()==v
def g(u):
    return -sum(x*log2(x) for x in ((1+float(u))/2,(1-float(u))/2) if x)
def f(u):return g(float(u)**.5)
a=Q(4,147);d=Q(6,7);y=Q(112,151)
u,v=Q(220,256),Q(222,256)
def t(x):return d*d+a*(1-x*x)
assert (d*d+a)==(1+a)*y
def bounds(z,k): # log 2 - entropy for k=0, minus its derivative k=1
    assert 0<z<1
    w=sum(z**(j-k)/(2*(1 if k else j)*(2*j-1)) for j in range(1,151))
    err=z**(151-k)/(1-z)
    assert 0<err<Q(1,10**15)
    return w,w+err
def certificate():
    kl,kh=bounds(t(u),1)
    data=[]
    c,r=Q(221,255),Q(221,257)
    for x in [u,v,c,r]:
        ol,oh=bounds(x*x,0)
        dl,dh=bounds(x*x,1)
        low,high=kl*x*x-oh,kh*x*x-ol
        rl,rh=2*x*(kl-dh),2*x*(kh-dl)
        assert low-x*rh>Q(1,10) and 2*kh<1/(1-x*x)
        data.append((low,high,rl,rh))
    assert data[0][2]>Q(4,1000) and data[1][3]<-Q(14,1000)
    assert data[0][0]-data[1][1]>Q(37,10**6)
    hi,lo=data[2:]
    assert hi[0]-c*hi[3]>lo[1]-r*lo[2]
    assert data[0][0]-(255*hi[1]+257*lo[1])/512>Q(14,10**6)
    for n in range(221,257,2):
        assert n<=255
        assert (n*hi[1]+hi[3]*(221-c*n)+(512-n)*lo[1]+lo[2]*(221-r*(512-n)))/512<data[0][0]
    print("Odd middle case, score separation > 14 / 1000000")
    print("Natural units. Tangent checks passed, score separation > 37 / 1000000")
    return [[float(l),float(h),float(l1),float(h1)]for l,h,l1,h1 in data]
def mark(w):return int((w%128^23)<9)
E=[mark(w) for w in W]
Z=[i^j for i,j in zip(E,b)]
if __name__=='__main__':
    bounds0=certificate()
    assert [i for i in range(128) if mark(i)]==list(range(16,24))+[31]
    def counts(bits):return [[sum(x==i and y==j for x,y in zip(b,bits))for i in [0,1]]for j in [0,1]]
    assert counts(E)==[[238,238],[18,18]]
    assert counts(Z)==[[238,18],[18,238]]
    # The optimal receipt need only read the sign and seven additional raw axes.
    # A balanced error count fails on this slightly different cylinder.
    assert counts([int(w%128<9) for w in W])[1]!=[18,18]
    assert all((36%(1<<(9-i)))!=0 for i in range(7))
    assert all(any(E[i]!=mark(W[i]^1<<j)for i in I) for j in range(7))
    # Since each active word contributes unit weight, every deterministic field
    # has mean absolute bias k/256 in that address.
    for k in range(257):assert Q(k,256)<=u or k==221 or Q(k,256)>=v
    candidates=[]
    for k in range(257):
        x=Q(k,256)
        candidates.append(dict(k=k,t=t(x),C=float(a)*g(x),S=f(t(x)),attainEqual=k%2==0))
    # For opposite biases and zero mean each sign of the bias gets 256 rows.
    assert max((r["C"]+r["S"],r['k'])for r in candidates if r['attainEqual'])[1]==220
    for name,x in [('blank',0),('finite',u),('weighted',float(y)**.5),('exact sign',1)]:
        print(name,'r^2',t(x),'C %.12f S %.12f total %.12f'%(float(a)*g(x),f(t(x)),float(a)*g(x)+f(t(x))))
    save('equilibrium',dict(y=y,certificate=bounds0,mark=E,receipt=Z,phaseWords=W,minus=b,values=candidates))
    print('PASS')

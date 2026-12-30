"""Rational bounds for the address and packet optima. Floats for display only."""
import json,sys,csv,hashlib,os
from collections import Counter,defaultdict
from pathlib import Path
from fractions import Fraction as Q
from math import sqrt,log2
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError("assertions required")
def save(name,d):
    p=Path(name+'.json')
    s=json.dumps(d,separators=(',',':'),sort_keys=True)+'\n'
    if '--build' in sys.argv:p.write_text(s)
    assert p.read_text()==s
def rank(V):
    B={}
    for x in V:
        while x:
            j=x.bit_length()
            if j in B:x^=B[j]
            else:B[j]=x;break
    return len(B)
def dim(V):return rank([v^V[0] for v in V])
def g(a):
    if abs(a)==1:return 0.
    return 1-((1+a)*log2(1+a)+(1-a)*log2(1-a))/2
def series(x,n=16):
    a=sum(x**j/(2*j+1) for j in range(n))
    return a,a+x**n/((2*n+1)*(1-x))
def bounds():
    lo,hi=[2*x/3 for x in series(Q(1,9))]
    assert Q(69,100)<lo<hi<Q(7,10)
    half=Q(1,2)
    assert (Q(1,12)+Q(1,30)+Q(3,224))/hi>Q(18,100)
    x=Q(505,1000);n=10
    assert (sum(Q(j-1,2*(2*j-1))*x**(j-2) for j in range(2,n))+x**(n-2)/(4*(1-x)))/lo<Q(56,100)
    y,z=Q(181,255)**2,Q(181,257)**2
    t=1-Q(181**2,255*257)
    assert max(y,z,t)<x
    gap=(255*(y-half)**2+257*(z-half)**2+512*(t-half)**2)*Q(28,100)
    lim=Q(22,10000)
    assert gap<lim
    budget=lim/Q(18,100)
    assert (half-Q(62,100)**2)**2>budget
    var=budget/Q(132,100)**2
    assert 512*var/4<Q(96,100)**2
    assert 181**2<256**2*half<Q(18102,100)**2
    assert 512*var/2<4
    assert series(Q(52,100))[1]/(2*lo)<Q(11,10)
    assert 1/(hi*(1-Q(62,100)**2))>Q(22,10)
    assert (half-t)**2<half**2/10000 and budget/512<Q(2,100)**2
    print('Address | scaled tangent gap < 0.0022 | deviations force imbalance 181, sizes 255 and 257')
    c=Q(55,64);u=Q(4,147);t0=Q(36,49)+u*(1-c*c)
    a,b=Q(8612,10000),Q(8613,10000)
    assert a*a<t0<b*b
    x0,x1=series(t0,48)
    assert Q(108,100)<x0/(2*hi)<x1/(2*lo)<Q(11,10)
    assert 1/((1-Q(79,100)**2)*hi)-Q(22,10)>Q(155,100)
    assert 1/((1-b*b)*lo)-Q(216,100)<Q(36,10)
    budget=Q(35,10000)
    assert 512*Q(18,10)*(b-c)**2<budget<Q(775,1000)*(a-Q(79,100))**2
    v=budget/Q(775,1000)
    assert 512*v/4<a*a
    assert 220<a*256<b*256<221
    print('Packet | scaled tangent gap < 0.0035 | deviations force imbalance 220, equal orientation sizes')
    return t,t0
p=Path('../signed/atlas/partition1.csv')
assert hashlib.sha256(p.read_bytes()).hexdigest()=='b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
rows=[(*map(int,r[:4]),r[4]) for r in list(csv.reader(p.open()))[1:]]
assert len(rows)==4382
assert [r[:4] for r in rows]==[(i,0,1 if i<269 else -1,512) for i in range(286)]+[(i,q,(-1)**(q&1),1) for i in range(286,294) for q in range(512)]

def bins(label):
    B=defaultdict(lambda:[0,0])
    for i,q,s,w,h in rows:
        B[label(i,q,s,h)][int(s<0)]+=w
    return B
def stats(B):
    n=sum(map(sum,B.values()))
    M=[(Q(a+b,n),Q(a-b,a+b)) for a,b in B.values()]
    d=sum(p*m for p,m in M)
    b=[sum(p*(1-m*m)*m**j for p,m in M)for j in range(5)]
    t=d*d+b[0]
    assert n==150528 and d==Q(6,7)
    return dict(names=len(B),M=[[a,z,n]for (a,z),n in sorted(Counter(map(tuple,B.values())).items())],
        d=str(d),t=str(t),V=str(1-t),residual=str(64*b[0]-3*t*t),b=list(map(str,b)),
        C=sum(float(p)*g(float(m))for p,m in M),S=g(sqrt(float(t))),H=g(float(d)),plane=str(b[1]/b[0]) if b[0] else None,
        signed=len(B)+sum(abs(m)<1 for _,m in M))
def make():
    t,t0=bounds()
    print('Continuous address equilibrium',2*g(2**-.5))
    print('Finite address S+C',g(sqrt(t))+(255*g(181/255)+257*g(181/257))/512,'t',t)
    def label(q):
        return 2*(q>>8)+((q&1)^int((q>>1&127)>=119))
    X=[label(q)for q in range(512)]
    Y=X[:]
    for i in (0,1):Y[i],Y[256+i]=Y[256+i],Y[i]
    for A,d0 in [(X,8),(Y,9)]:
        cells=[[q for q in range(512) if A[q]==j]for j in range(4)]
        assert all(dim(C)==d0 and len(C)==128 and sum(q%2==j%2 for q in C)==119 for j,C in enumerate(cells))
    def L(a):return (lambda i,q,s,h: (i,a[q]) if i>=286 else (i,0))
    a=stats(bins(lambda i,*_:i));r=stats(bins(lambda i,q,s,h:h))
    v=stats(bins(L(X)));w=stats(bins(L([i%2 for i in X])))
    assert a['t']==r['t']=='16/21' and a['plane']=='0' and r['plane']=='6/7'
    assert r['b'][1]=='8/343' and a['signed']==302
    assert v==stats(bins(L(Y))) and w['b']==v['b'] and Q(v['t'])==t0
    allstats=dict(old=a,repair=r,coarse=w,split=v)
    for name,m in allstats.items():print(name,m['names'],m['b'][:3],'t',m['t'],'crossing residual',m['residual'],'signed',m['signed'])
    save('equilibrium',dict(views=allstats,split=X,swap=Y,disk_t=str(t)))
    print('PASS')
if __name__=='__main__':make()

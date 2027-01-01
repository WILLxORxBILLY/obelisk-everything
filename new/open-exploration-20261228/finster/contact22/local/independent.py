"""Integer cell covers, exact support-function evaluation at the directed checker's weakest leaves."""
import csv,gzip,math,sys
from pathlib import Path
from flint import fmpq as Q
assert __debug__
def exact(x):
    return Q(*float.fromhex(x).as_integer_ratio())
def up(x):
    z=1<<130
    a=Q(1+math.isqrt(int(x.numerator)*z*z//int(x.denominator)),z)
    assert (a-1/Q(z))**2<=x<a**2
    return a
def cover(bits,weak):
    M=1<<42; A=M+M//1024
    it=iter(bits.decode())
    n=k=miss=worst=depth=0
    def walk(a,b,d):
        nonlocal n,k,miss,worst,depth
        n+=1
        depth=max(depth,d)
        ch=next(it)
        if ch=='x':
            assert any(1024*max(a[i],-b[i])>1025*b[i-1] for i in (3,6))
            miss+=1
        elif ch=='+':
            k+=1
            if a+b==weak:worst+=1
        else:
            i=int(ch)
            assert 0<=i<7 and a[i]<b[i] and (a[i]+b[i])%2==0
            v=(a[i]+b[i])//2
            p=b.copy();p[i]=v;walk(a,p,d+1)
            p=a.copy();p[i]=v;walk(p,b,d+1)
    for i,v in ((1,-M),(1,M),(2,M)):
        a=[0,-M,0,-A,-M,0,-A];b=[M,M,M,A,M,M,A]
        a[i]=b[i]=v
        walk(a,b,0)
    assert next(it,None)==None and worst==1 and (miss+k)*2==n+3
    return n,k,miss,depth

def weakest(path,weak):
    a,b=weak[:7],weak[7:]
    lines=iter(path.read_text().splitlines())
    n,_,tail=next(lines).split();tail=exact(tail)
    terms=[]
    for line in lines:
        l=line.split()
        typ=int(l[0]); p=tuple(map(int,l[1:8]));u,v=map(exact,l[8:])
        assert u<=v and sum(p[1:])==p[0]+2*(1-typ)
        terms.append((typ,p,u,v))
    assert len(terms)==int(n)
    def h(x,i):return up(x[i]**2+x[i+1]**2)
    def value(x):
        # Exact min/max for coefficients enclosed independently, with a single dot product per level.
        s=t=Q(0)
        powr=[[v**j for j in range(7)] for v in x]
        for typ,p,u,v in terms:
            m=math.prod(pw[j] for pw,j in zip(powr,p))
            if typ:t+=max(m*u,m*v)
            else:s+=min(m*u,m*v)
        return s-max(t,0)*h(x,2)*h(x,5)
    import itertools
    values=[value(x) for x in itertools.product(*[sorted({l,r})for l,r in zip(a,b)])]
    assert len(values)==64
    m=[max(abs(x),abs(y)) for x,y in zip(a,b)]
    e,f=h(m,2),h(m,5)
    loss=Q(0)
    for i in range(7):
        if a[i]==b[i]:continue
        U=Q(0)
        for typ,p,u,v in terms:
            d=p[i];c=max(abs(u),abs(v))
            if d==0:continue
            if not typ and not p[0] and d==2:U+=2*v;continue
            base=c*math.prod(x**k for j,(x,k) in enumerate(zip(m,p)) if i!=j)
            if d>1:U+=base*d*(d-1)*m[i]**(d-2)*(e*f if typ else 1)
            if typ and i in (2,3,5,6):U+=2*base*d*m[i]**(d-1)*(f if i<4 else e)
        loss+=max(U,0)*(b[i]-a[i])**2/8
    return min(values),loss,tail*b[0]**5

def audit(root):
    rows=[]
    for name in ['23_200','3_20']:
        for tag in ['same','opp','other']:
            f=root/name
            bits=(f/(tag+'.w')).read_bytes()
            assert gzip.decompress(Path('ledger',name+'_'+tag+'.w.gz').read_bytes())==bits
            counts,point,status=(f/(tag+'.log')).read_text().splitlines()
            counts=counts.split();status=status.split()
            weak=list(map(exact,point.split()[1:]))
            grid=[int(v*(1<<42)) for v in weak]
            assert all(v*(1<<42)==x for v,x in zip(weak,grid))
            n,k,x,d=cover(bits,grid)
            assert [n,k,x,d]==list(map(int,[status[1],status[3],counts[1],counts[3]]))
            assert 64*(n-x)==int(counts[5])
            ch,cost,tail=weakest(f/(tag+'.dat'),weak)
            lower=ch-cost-tail
            reported=-exact(status[-1])
            assert lower>=reported>Q(1,1<<17)
            p=10**15
            low=lambda v:int((v*p).floor())
            row=[name,tag,n,k,x,d,counts[5],counts[7],low(ch),-low(-cost),-low(-tail),low(lower),low(reported)]
            rows.append(row)
            print('rational replay',name,tag,'lower x 10^15 floor',row[-2])
    for i in (2,3,4,6,7): print(('visited','accepted','discarded','','corners','distinct term evaluations')[i-2],sum(int(r[i]) for r in rows))
    with open(root/'results.csv','w') as h:
        w=csv.writer(h,lineterminator='\n')
        w.writerow('price tag visited accepted outside depth corners monomials vertexLo curvatureHi tailHi replayLo directedLo'.split())
        w.writerows(rows)
    assert Path('results.csv').read_bytes()==(root/'results.csv').read_bytes()
if __name__=='__main__':audit(Path(sys.argv[1]))

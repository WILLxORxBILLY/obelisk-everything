"""Tagged binary power sums and stationary reversible event registers. Python 3.10+."""
from functools import lru_cache, reduce
from itertools import product, combinations
from math import comb
from operator import xor
from pathlib import Path
import json
import sys


@lru_cache(65536)
def mult(e,a,b):
    """Successive quadratic extensions. Top basis vector has trace 1."""
    if a<2 or b<2:
        return a*b
    h=e//2
    v=1<<h
    c,d=a%v,a>>h
    f,g=b%v,b>>h
    s=mult(h,c,f)
    u=mult(h,d,g)
    return (s ^ mult(h,v//2,u)) | ((mult(h,c^d,f^g)^s)<<h)


class Field:
    def __init__(self,e):
        assert e>0 and not e&(e-1)
        self.e=e

    def mul(self,x,y):
        return mult(self.e,x,y)

    def inv(self,x):
        assert x
        z=1
        for _ in range(self.e-1):
            z=self.mul(z,x)
            z=self.mul(z,z)
        assert self.mul(z,x)==1
        return z

    def rank(self,A,k):
        """Row-reduce a list of field rows on first k columns."""
        i=0
        for j in range(k):
            p=next((p for p in range(i,len(A)) if A[p][j]),None)
            if p is None:
                continue
            A[i],A[p]=A[p],A[i]
            s=self.inv(A[i][j])
            A[i]=[self.mul(c,s) for c in A[i]]
            for b in range(len(A)):
                if b!=i and A[b][j]:
                    A[b]=[x^self.mul(y,A[b][j]) for x,y in zip(A[b],A[i])]
            i+=1
        return i

    def solve(self,A,w):
        rows=[[*line,b] for line,b in zip(A,w)]
        assert self.rank(rows,len(w))==len(w)
        return [r[-1] for r in rows]

    def clean(self,f):
        while f and not f[-1]:
            f.pop()
        return f

    def div(self,f,g):
        f=f[:]
        scale=self.inv(g[-1])
        q=[0]*max(0,len(f)-len(g)+1)
        while len(f)>=len(g):
            i=len(f)-len(g)
            q[i]=k=self.mul(f[-1],scale)
            for j,c in enumerate(g):
                f[i+j]^=self.mul(c,k)
            self.clean(f)
        return q,f

    def gcd(self,f,g):
        while g:
            f,g=g,self.div(f,g)[1]
        s=self.inv(f[-1])
        return [self.mul(t,s) for t in f]

    def split(self,f):
        """Split a simple, rational-root locator with deterministic binary traces."""
        factors=[f]
        for j in reversed(range(self.e)):
            if all(len(g)==2 for g in factors):
                break
            y=[0,1<<j]
            tr=[0]*(len(f)-1)
            for _ in range(self.e):
                for i,c in enumerate(y):
                    tr[i]^=c
                square=[z for c in y for z in (self.mul(c,c),0)]
                y=self.div(self.clean(square),f)[1]
            tr=self.clean(tr)
            nexts=[]
            for g in factors:
                r=self.gcd(g,tr)
                if 1<len(r)<len(g):
                    v,w=self.div(g,r)
                    assert not w
                    nexts.extend([r,v])
                else:
                    nexts.append(g)
            factors=nexts
        assert all(len(g)==2 for g in factors)
        return sorted(g[0] for g in factors)


def plan(a,d,t):
    assert a>=1 and d>=0 and 1<=t<=1<<a
    e=1<<(a-1).bit_length()
    b=(d+e-1)//e
    # Schoolbook field products via e^2 variable products. Even powers are linear.
    return dict(a=a,d=d,t=t,e=e,chunks=b,degree=t.bit_length() if d else min(a,t.bit_length()),
                width=1+e*t*(1+b),products=e*e*(t-1)*(1+b)+e*t*(1+b))


def acquire(p,events):
    """Pairs (tick,payload), every listed opportunity here is active."""
    a,d,t,e,b=[p[k] for k in ('a','d','t','e','chunks')]
    K=Field(e)
    c=0
    odd=[0]*t
    mixed=[[0]*t for _ in range(b)]
    for x,z in events:
        assert 0<=x<1<<a and 0<=z<1<<d
        c^=1
        powers=[1]
        for j in range(1,2*t):
            powers.append(K.mul(x,powers[-1]) if j%2 else K.mul(powers[j//2],powers[j//2]))
        for j in range(t):
            odd[j]^=powers[2*j+1]
            for i in range(b):
                mixed[i][j]^=K.mul((z>>(i*e))%(1<<e),powers[j])
    return c,odd,mixed


def recover(p,panel):
    a,d,t,e,b=[p[k] for k in ('a','d','t','e','chunks')]
    K=Field(e)
    c,odd,mixed=panel
    seq=[c]
    for j in range(1,2*t):
        seq.append(odd[j//2] if j%2 else K.mul(seq[j//2],seq[j//2]))
    s=K.rank([seq[j:j+t] for j in range(t)],t)
    if not s:
        assert not c and not any(odd) and all(not any(row) for row in mixed)
        return []
    f=K.solve([seq[j:j+s] for j in range(s)],seq[s:2*s])+[1]
    ticks=K.split(f)
    assert len(set(ticks))==s and all(0<=x<1<<a for x in ticks)
    V=[[1]*s]
    for _ in range(1,s):
        V.append([K.mul(x,y) for x,y in zip(ticks,V[-1])])
    values=[0]*s
    for i,row in enumerate(mixed):
        for j,z in enumerate(K.solve(V,row[:s])):
            values[j]|=z<<(i*e)
    result=list(zip(ticks,values))
    assert all(0<=z<1<<d for z in values)
    assert acquire(p,result)==panel
    return result


class Register:
    """Stationary fired-word register. Extra layers report overflow through t+delay hits."""
    def __init__(self,d,t,delay):
        self.B=B=1<<d
        self.S=(B**(t+1)-1)//(B-1)
        self.Q=B**t
        self.L=self.S-self.Q
        self.D=delay
        self.n=self.S+delay*self.Q

    def act(self,r,x):
        if x is None:
            return r
        if self.L<=r<self.n-self.Q:
            return r+self.Q
        if r>=self.S:
            r-=self.D*self.Q
        return (self.B*r+1+x)%self.S

    def undo(self,r,x):
        if x is None:
            return r
        if r>=self.S:
            return r-self.Q
        y=(-(r-1-x)*self.L)%self.S # B*L = S-1
        return y if y<self.L else y+self.D*self.Q

    def read(self,r):
        if r>=self.S:
            return None
        ans=[]
        while r:
            r,x=divmod(r-1,self.B)
            ans.append(x)
        return ans[::-1]


class Wheel:
    """Rotate ages mod T, then transpose blank and x at age zero whenever both legal."""
    def __init__(self,T,d,t):
        self.T,self.d,self.t=T,d,t
        self.off=[0]
        for j in range(t+1):
            self.off.append(self.off[-1]+(comb(T,j)<<(d*j)))
        self.n=self.off[-1]

    def pack(self,z):
        j=len(z)
        rank=data=0
        for i,(p,x) in enumerate(sorted(z.items())):
            rank+=comb(p,i+1)
            data|=x<<(self.d*i)
        return self.off[j]+(rank<<(self.d*j))+data

    def unpack(self,r):
        j=next(i for i in range(self.t+1) if r<self.off[i+1])
        rank,data=divmod(r-self.off[j],1<<(self.d*j))
        z={}
        for i in range(j,0,-1):
            lo,hi=i-1,self.T
            while lo+1<hi:
                m=(lo+hi)//2
                if comb(m,i)<=rank:
                    lo=m
                else:
                    hi=m
            rank-=comb(lo,i)
            z[lo]=(data>>(self.d*(i-1)))%(1<<self.d)
        assert not rank and self.pack(z)==r
        return z

    def act(self,r,x,reverse=False):
        z=self.unpack(r)
        if not reverse:
            z={(p+1)%self.T:w for p,w in z.items()}
        if x is not None:
            if z.get(0)==x:
                del z[0]
            elif 0 not in z and len(z)<self.t:
                z[0]=x
        if reverse:
            z={(p-1)%self.T:w for p,w in z.items()}
        return self.pack(z)

    def read(self,r):
        return sorted((self.T-1-p,x) for p,x in self.unpack(r).items())


def calendar(T,d,t,events):
    W=Wheel(T,d,t)
    R=Register(d,t,2)
    p=plan((T-1).bit_length(),d,t)
    panel=acquire(p,events)
    assert recover(p,panel)==events
    trace=[]
    w=r=0
    for j in range(T):
        x=dict(events).get(j)
        w1=W.act(w,x)
        r1=R.act(r,x)
        assert W.act(w1,x,True)==w and R.undo(r1,x)==r
        trace.append(dict(tick=j,word=x,wheel=str(w1),register=str(r1)))
        w,r=w1,r1
    assert W.read(w)==events
    assert R.read(r)==[x for j,x in events]
    return dict(T=T,d=d,t=t,tag=p,parity=reduce(xor,R.read(r),0),panel=panel,trace=trace,events=events,
                total=W.n,wheelbits=(W.n-1).bit_length(),firedstates=R.n,firedbits=(R.n-1).bit_length())


def audit():
    tested=0
    for a,d,t in [(2,2,4),(3,1,3),(1,1,1),(4,0,2)]:
        p=plan(a,d,t)
        for k in range(t+1):
            for T in combinations(range(1<<a),k):
                for z in product(range(1<<d),repeat=k):
                    graph=list(zip(T,z))
                    assert recover(p,acquire(p,graph))==graph
                    tested+=1
    print('Sparse graphs and ordinary sets',tested)
    rows=[]
    for T,d,t,E in [(4,1,2,3),(6,2,3,2),(3,1,3,0)]:
        B=1<<d
        W,R=Wheel(T,d,t),Register(d,t,E)
        for x in [None,*range(B)]:
            assert sorted(W.act(s,x) for s in range(W.n))==list(range(W.n))
            assert sorted(R.act(s,x) for s in range(R.n))==list(range(R.n))
            for s in range(W.n):
                assert W.act(W.act(s,x),x,True)==s
            for s in range(R.n):
                assert R.undo(R.act(s,x),x)==s
        for r in range(W.n):
            z=W.read(r)
            assert reduce(W.act,(dict(z).get(i) for i in range(T)),0)==r
        for k in range(t+E+1):
            for u in product(range(B),repeat=k):
                r=reduce(R.act,u,0)
                assert R.read(r)==(list(u) if k<=t else None)
        assert R.read(reduce(R.act,[0]*(t+E+1),0)) is not None # overflow beyond contract
        rows.append(dict(T=T,d=d,t=t,e=E,wheel=W.n,fire=R.n,limit=R.S,terminal=R.Q,
                         live=sum(B**k for k in range(t+1)),words=sum(B**k for k in range(t+E+1))))
    print('All reversible states and bounded words',rows)
    return rows


def reversal():
    rows=[]
    for k in range(7):
        # Difference of the two graphs is the full (k+1)-cube.
        left=list(range(1<<k))
        right=[x+(1<<k) for x in left]
        masks=range(2<<k)
        vals=lambda s:[sum((i&m)==m for i in s)%2 for m in masks]
        a,b=vals(left),vals(right)
        assert a[:-1]==b[:-1] and a[-1]!=b[-1]
        rows.append(dict(k=k,t=1<<k,left=a,right=b))
    # No additive tag graph decoder can separate two equal hits sharing a tag from idle.
    p=plan(3,10,3)
    assert acquire(p,[(2,789)]*2)==acquire(p,[])
    return rows


class Transport:
    """Two systematic parity words for ten acquired values. Each tick uses the same linear map."""
    poly={4:0x13,5:0x25,6:0x43,7:0x83}

    def __init__(self,w):
        assert w>=4
        self.w=w
        self.widths=[4]*(w//4-1)+[4+w%4]

    @staticmethod
    def shift(x,k):
        return (x<<1) ^ (Transport.poly[k] if x>>(k-1) else 0)

    @classmethod
    @lru_cache(None)
    def times(cls,x,k,n):
        for _ in range(n):
            x=cls.shift(x,k)
        return x

    def A(self,x,n):
        y=j=0
        for k in self.widths:
            y|=self.times(x%(1<<k),k,n)<<j
            x>>=k
            j+=k
        assert x==0
        return y

    def encode(self,data):
        a=b=0
        for z in data:
            a^=z
            b=self.A(b,1)^z
        return [*data,a,b]

    def H(self,i,x):
        return (x,self.A(x,9-i)) if i<10 else (x,0) if i==10 else (0,x)

    def syndrome(self,y):
        x=self.encode(y[:10])
        return x[10]^y[10],x[11]^y[11]

    def correct(self,y):
        z=y[:]
        u,v=self.syndrome(z)
        if u:
            i,= [i for i in range(11) if self.H(i,u)==(u,v)]
            z[i]^=u
        else:
            z[11]^=v
        assert self.syndrome(z)==(0,0)
        return z

    def restore(self,y,i,j):
        # Two erasures. Solve over binary columns, without looking at erased words.
        z=y[:]
        z[i]=z[j]=0
        u,v=self.syndrome(z)
        piv={}
        for k in range(2*self.w):
            a,b=self.H((i,j)[k//self.w],1<<(k%self.w))
            x=a|(b<<self.w)
            c=1<<k
            while x.bit_length() in piv:
                w,d=piv[x.bit_length()]
                x^=w
                c^=d
            assert x
            piv[x.bit_length()]=x,c
        x,c=u|(v<<self.w),0
        while x:
            w,d=piv[x.bit_length()]
            x^=w
            c^=d
        z[i]=c%(1<<self.w)
        z[j]=c>>self.w
        return z


def protect(z,w):
    t=Transport(w)
    x=t.encode(z['first'])
    y=t.encode(z['second'])
    i=z['slot']
    assert [j for j,(u,v) in enumerate(zip(x,y)) if u!=v]==[i,10,11]
    corrupt=x[:]
    corrupt[i]=y[i]
    err=x[i]^y[i]
    for pos in range(12):
        for change in [err,(1<<w)-1]:
            r=x[:]
            r[pos]^=change
            assert t.correct(r)==x
    for a,b in combinations(range(12),2):
        assert t.restore(x,a,b)==x
    assert t.correct(corrupt)==x and t.correct(y)==y
    return dict(first=x[-2:],second=y[-2:],syndrome=t.syndrome(corrupt),error=err,
                blocks=t.widths,source=z['first'][i],changed=z['second'][i])


def pair_control():
    """Consume only printed plans and samples. Simulate custody assumptions separately."""
    plans=json.loads(Path(__file__).with_name('pair.json').read_text())['chosen']
    checks=[]
    for entry in plans:
        taps,inv,den=[entry[k] for k in ('taps','inverse','divide')]
        for z in entry['omissions']:
            # All probes are bounded by 4^5 times the initial mass.
            w=(1024*z['mass']).bit_length()
            d=w+3
            def events(values):
                assert len(values)==10 and all(0<=x<1<<w for x in values)
                return [(i,(taps[i%2]<<w)+x) for i,x in enumerate(values)]
            def certificate(history):
                if len(history)!=10:return None
                if any(i!=j or x>>w!=taps[j%2] for j,(i,x) in enumerate(history)):return None
                data=z['margins'][:-1]+[x%(1<<w) for i,x in history]
                q=[sum(a*b for a,b in zip(row,data,strict=True)) for row in inv]
                if any(x<0 or x%den for x in q):return None
                return [x//den for x in q]
            def store(history):
                W=Wheel(10,d,10)
                r=reduce(W.act,(dict(history).get(i) for i in range(10)),0)
                st=W.read(r)
                p=plan(4,d,10)
                assert st==recover(p,acquire(p,history))==history
                return str(r),certificate(st)
            L,R=events(z['first']),events(z['second'])
            i=z['slot']
            omit=L[:i]+L[i+1:]
            assert omit==R[:i]+R[i+1:]
            swap=L[:i]+[R[i]]+L[i+1:]
            assert swap==R and swap!=L
            bad_id=L[:]
            bad_id[i]=(i,L[i][1]^(1<<w))
            u,v,m,n=map(store,[L,swap,omit,bad_id])
            assert u[1]==z['left'] and v[1]==z['right'] and u[1]!=v[1]
            assert m[1] is None and n[1] is None
            assert len({x[0] for x in (u,v,m,n)})==4
            checks.append(dict(taps=taps,i=i,w=w,transport=protect(z,w),panel=plan(4,d,10)['width'],
                               states=dict(left=u[0],right=v[0],omit=m[0],wrongID=n[0])))
    assert len(checks)==40
    print('PairFold',len(checks),'pairs × 4 traces, correct or alternative, omission and wrong ID')
    for k in range(4,8):
        assert {Transport.times(1,k,j) for j in range((1<<k)-1)}==set(range(1,1<<k))
    print('Two parity words, all',len(checks)*66,'erasure pairs and',len(checks)*24,'corruptions')
    return checks


def run():
    examples=[calendar(6,10,3,g) for g in [
        [(0,789),(2,789),(5,837)], [(0,789),(2,837),(5,789)],
        [(0,789),(1,789),(3,837)], [(5,837)], [], [(0,789),(1,789)]]]
    a,b,c,d,e,f=examples
    assert a['parity']==b['parity']==c['parity']==d['parity']==837
    assert e['parity']==f['parity']==0
    assert a['trace'][-1]['register']==c['trace'][-1]['register']
    assert len({z['trace'][-1]['wheel'] for z in examples})==6
    for z in examples:
        print('Six opportunities',z['events'],'XOR, fired, wheel',z['parity'],z['trace'][-1]['register'],
              z['trace'][-1]['wheel'])
    controls=audit()
    boundary=reversal()
    sparse=[]
    for a,d,t,g in [(72,0,2,[(0,0),(1<<71,0)]),(12,0,3,[(0,0),(16,0),(32,0)]),
                    (20,128,4,[(7,0),(998713,1<<122)]),(8,0,3,[(15,0),(79,0),(218,0)])]:
        p=plan(a,d,t)
        panel=acquire(p,g)
        assert recover(p,panel)==g
        sparse.append(dict(**p,events=[[str(i),str(x)] for i,x in g],
                           odd=[str(s) for s in panel[1]],mixed=[[str(s) for s in m] for m in panel[2]]))
        print('Power sums a,d,t,degree,bits',a,d,t,p['degree'],p['width'])
    R=Register(10,3,2)
    y=0
    trail=[]
    for x in [789,789,837,837,789,837]:
        y=R.act(y,x)
        trail.append(dict(word=x,state=y,read=R.read(y)))
    assert trail[-2]['read'] is None and trail[-1]['read'] is not None
    print('Exhaustive and reversal controls PASS')
    return dict(cases=examples,ordinary=sparse,lower=boundary,controls=controls,overflow=trail,pair=pair_control())


if __name__=='__main__':
    s=json.dumps(run(),indent=2)+'\n'
    p=Path(__file__).with_suffix('.json')
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s

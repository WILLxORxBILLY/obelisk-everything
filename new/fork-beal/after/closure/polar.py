"""Disclosed bounded-degree ANFs times an explicitly printed finite-state sign.
Small instances exercise every branch. norm.py handles the larger certificates.
"""
from pathlib import Path
import functools,itertools,json,sys
from math import isqrt
from fractions import Fraction as F
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'packets'))
from quadratic import product,modulus

def size(n,e):
    return max(1,((n-1)*e).bit_length())  # field > (n-1)/rho, rho=1/e

def directions(n,e,force=False):
    d=size(n,e)
    if not force and n<=2*d:
        yield from range(1<<n)
        return
    Q=1<<d
    g=modulus(d)
    for a in range(Q):
        power=1
        cols=[0]*d
        for j in range(n):
            for i in range(d):cols[i]|=(((power>>i)&1)<<j)
            power=product(power,a,g)
        # all linear functionals on the field, including zero
        words=[0]
        for c in cols:words.extend([v^c for v in words])
        yield from words

def shifted(P,y):
    out=set()
    for m in P:
        sub=m&y
        j=sub
        while True:
            out.symmetric_difference_update([m^j])
            if not j:break
            j=(j-1)&sub
    return frozenset(out)

def restrict(P,b):
    return frozenset(x>>1 for x in P if x%2==0)^(
        frozenset(x>>1 for x in P if x%2) if b else frozenset())

def minus(k):
    return 1-2*(k%2)

def machine(n,m,phase):
    return tuple(tuple(((x*3+phase+i)%m,(x*3+phase+i+1)%m) for x in range(m))
                 for i in range(n)),tuple(minus(x&1) for x in range(m))

def base(T,Y):
    # Simultaneous shifted copies of one stream. State keys include offsets
    # from a fixed prefix. Prefix transitions have already been applied.
    edges,out=T
    states={tuple(a for a,y in Y):1}
    for i,layer in enumerate(edges):
        nxt={}
        for s,count in states.items():
            for b in range(2):
                dst=tuple(layer[u][b^((y>>i)&1)] for u,(a,y) in zip(s,Y))
                nxt[dst]=nxt.get(dst,0)+count
        states=nxt
    return F(sum(c*minus(sum(out[u]<0 for u in s)) for s,c in states.items()),1<<len(edges))

def simplify(Y):
    r=set()
    for t in Y:r.symmetric_difference_update([t])
    return tuple(sorted(r))

class Solver:
    def __init__(self):
        self.calls=[0]*10
        self.nshift=0
        self.paths=[]
    def estimate(self,P,T,Y,D,trace=False):
        self.calls[max([0]+[m.bit_count() for m in P])]+=1
        n=len(T[0])
        if not any(P):return minus(0 in P)*base(T,Y)
        # Target 1/D. Magnitude grid 1/B. Squared estimate error <=1/B².
        B=(4*n+2)*D
        e=2*B*B
        def magnitude(p,t,w):
            if not t[0]:return abs(base(t,w))
            total=F(0)
            count=0
            for y in directions(len(t[0]),e):
                count+=1
                der=p^shifted(p,y)
                h=simplify(w+tuple((a,x^y) for a,x in w))
                total+=self.estimate(der,t,h,e)
            self.nshift+=count
            z=max(F(0),min(F(1),total/count))
            return F(isqrt((B*B*z.numerator)//z.denominator),B)
        mag=magnitude(P,T,Y)
        path=[]
        while T[0]:
            t=(T[0][1:],T[1])
            trial=[]
            for b in range(2):
                p=restrict(P,b)
                w=simplify(tuple((T[0][0][a][b^(x&1)],x>>1) for a,x in Y))
                trial.append((magnitude(p,t,w),p,w))
            j=int(trial[1][0]>trial[0][0])
            path.append([str(trial[0][0]),str(trial[1][0]),j])
            _,P,Y=trial[j]
            T=t
        sign=base(T,Y)*minus(0 in P)
        if trace:self.paths.append(dict(mag=str(mag),path=path,sign=int(sign)))
        return sign*mag

def value(P,T,x):
    a=0
    for i,layer in enumerate(T[0]):a=layer[a][x>>i&1]
    return T[1][a]*minus(sum(x&m==m for m in P))

def test():
    # Audit only. All cube sums below are outside the solver.
    s=Solver()
    trials=[]
    for n in [3,4,5]:
        for p in [frozenset([7,3,0]),frozenset([1,6,5]),frozenset([7,3,1])]:
            T=machine(n,5,1)
            true=F(sum(value(p,T,i) for i in range(1<<n)),1<<n)
            est=s.estimate(p,T,((0,0),),16,True)
            assert abs(est-true)<=F(1,16)
            trials.append(dict(n=n,terms=sorted(p),exact=str(true),estimate=str(est),**s.paths[-1]))
    tests=[]
    for n,e in [(6,2),(9,2),(14,2)]:
        a=list(directions(n,e,True))
        # Walsh transform checks every nontrivial character independently
        from collections import Counter
        freq=Counter(a)
        h=[freq[j] for j in range(1<<n)]
        for i in range(n):
            for j in range(1<<n):
                if (j>>i)&1:continue
                k=j^(1<<i)
                h[j],h[k]=h[j]+h[k],h[j]-h[k]
        r=max(map(abs,h[1:]))
        assert e*r<=len(a)
        tests.append(dict(n=n,terms=len(a),distinct=len(freq),worst=str(F(r,len(a)))))
    # Reversal. The false sign for opposite answer phases would pass every derivative.
    P=frozenset([7])
    assert all(P^shifted(P,y)==(P^{0})^shifted(P^{0},y) for y in range(8))
    assert sum(minus((i&7)==7) for i in range(8))==6
    print('PASS 9 sign walks, recursion calls',s.calls[:4],'shift evaluations',s.nshift)
    print('Walsh tests',tests)
    return dict(paths=trials,shifts=tests)
if __name__=='__main__':
    path=root/'polar.json'
    text=json.dumps(test(),separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(text)
    assert path.read_text()==text

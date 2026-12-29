"""Exact Walsh tests and check of the native four-change input table."""
from pathlib import Path
from collections import Counter
from ast import literal_eval
import sys
if not __debug__:raise RuntimeError('Enable assertions')

def walsh(v):
    a=list(v)
    m=1
    while m<len(a):
        for i in range(0,len(a),2*m):
            for j in range(i,i+m):
                a[j],a[j+m]=a[j]+a[j+m],a[j]-a[j+m]
        m*=2
    assert m==len(a)
    assert sum(y*y for y in a)==len(a)*sum(x*x for x in v)
    return a

def pilot(r,u):
    if r<=1:return u & ((1<<r)-1)
    x=u
    out=0
    if r%2:
        out=int(u&7==7); x>>=3
    while x:
        out^=int((x&3)==3); x>>=2
    return out

def audit():
    print('Python',sys.version.split()[0])
    for r in range(10):
        v=[(-1)**pilot(r,x) for x in range(1<<r)]
        w=walsh(v)
        assert walsh(w)==[(1<<r)*a for a in v]
        assert all(w[1:])
        cost=0 if r<=1 else (r+1)//2
        if cost:
            assert (1<<(2*(cost-1)))<(1<<r)-1<=(1<<(2*cost))
        print('remaining bits',r,'gates',cost,'absolute spectrum',sorted(Counter(map(abs,w)).items()))
    n=512
    h=[(x&448).bit_count()%2 for x in range(n)]
    g=[pilot(8,x&255) for x in range(n)]
    assert Counter(zip(h,g))==Counter({(0,0):136,(1,0):136,(0,1):120,(1,1):120})
    lines=Path(__file__).with_name('Sensor.obl').read_text().splitlines()
    assert sum(s.count('change(') for s in lines)==4
    for j in range(9):
        row=next(s for s in lines if s.startswith('read x%d ='%j))
        assert literal_eval(row.partition('=')[2].strip())==[(u>>j)&1 for u in range(n)]
    modes=lambda rows: {k for row in rows for k,x in enumerate(walsh(row)) if x}
    historical=modes([h,[1-y for y in h]])
    assert historical=={0,448}
    both=modes([[int(h[x]==a and g[x]==b) for x in range(n)] for a in [0,1] for b in [0,1]])
    assert len(both)==512
    print('historical plus name rank',294+8*(len(historical)-1),'with pilot',294+8*(len(both)-1))
    # 294 symbols. At each early name use its own output exactly when
    # the five-gate pilot is one. Send the other ranks to flat zero.
    y=[pilot(9,x) for x in range(512)]
    assert len(modes([y]))==512
    # The non-sink outputs form the indicated diagonal rows in every
    # nonzero character. At zero include the 286 flat columns as well.
    z=walsh(y)
    assert z[0]>0 and all(z[1:])
    print('294-symbol diagonal coefficients',sorted(Counter(z).items()))
    # A nonzero signed contrast invisible at all historical readings.
    d=[1-2*(x&1) for x in range(n)]
    assert modes([d])=={1} and not modes([d])&historical
    for t in range(n):
        assert sum(d[x]*h[x^t] for x in range(n))==0
    print('PASS')
audit()

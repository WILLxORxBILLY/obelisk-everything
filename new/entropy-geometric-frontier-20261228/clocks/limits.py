"""Exact controls for exposure, hidden clocks, reversible ports and calendar bounds."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import lcm
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("use assertions")

def prob(w):
    return Q(1,2)*Q(7,9)**sum(x==y for x,y in zip(w,w[1:]))*Q(2,9)**sum(x!=y for x,y in zip(w,w[1:]))

def counts(s,n):
    assert 1<=n<=len(s)
    t=s+s[:n-1]
    return Counter(t[i:i+n] for i in range(len(s)))

def tour(k, fixed):
    """Euler cycle on words. Retain reversed edge stack, including parallel edges."""
    law={''.join(w):prob(w) for w in product("01",repeat=k)}
    den=lcm(*(p.denominator for p in law.values()))
    assert den==2*9**(k-1)
    adj=defaultdict(list)
    for w,p in law.items():
        adj[w[:-1]].extend([w]*int(den*p))
    edges=[]
    stack=['0'*k]  # only its suffix is used
    while stack:
        out=adj[stack[-1][1:]]
        if out:
            stack.append(out.pop())
        else:
            edges.append(stack.pop())
    seq=''.join(w[-1] for w in edges[-2::-1])
    if k==2:seq=fixed
    assert len(seq)==den
    assert counts(seq,k)=={w:den*p for w,p in law.items()}
    assert den*prob("0"*(k+1)) % 1
    print(k,'letter law, shortest calendar',len(seq),'next all-zero witness',prob('0'*(k+1)))

    return dict(k=k,seq=seq,open=str(prob("0"*(k+1))),closed=str(Q(counts(seq,k+1)["0"*(k+1)],den)))

def calendars():
    fixed=json.loads((Path(__file__).parent/'atlas/data.json').read_text())['calendar']
    assert all(counts(fixed,2)[w]==18*prob(w) for w in ['00','01','10','11'])
    assert counts(fixed,3)['000']==6 and prob('000')==Q(49,162)
    assert counts(fixed,4)['0101']==0 and prob('0101')==Q(4,729)
    print('Plate 8, earliest separation 000',Q(6,18),prob('000'))
    tours=[tour(k,fixed) for k in range(1,7)]
    assert all(t['open']!=t['closed'] for t in tours)
    return tours

def ports():
    # Rows (1/3, 2/3) and (1/2, 1/2) require copies (3,4) and 6 ports.
    rows=[[Q(1,3),Q(2,3)],[Q(1,2),Q(1,2)]]
    D=lcm(*(v.denominator for row in rows for v in row))
    assert D==6
    c=[3,4]
    assert c[0]*rows[0][1]==c[1]*rows[1][0]
    stubs=defaultdict(list)
    for i,m in enumerate(c):
        for u in range(m):
            for x in range(D):
                stubs[i,int(x>=D*rows[i][0])].append((i,u,x))
    gate={}
    for (i,j),pairs in stubs.items():
        assert len(pairs)==len(stubs[j,i])
        gate.update(zip(pairs,stubs[j,i]))
    assert len(gate)==42 and all(gate[gate[x]]==x for x in gate)
    for i,m in enumerate(c):
        for u in range(m):
            row=Counter(gate[i,u,x][0] for x in range(D))
            assert [Q(row[j],D) for j in range(2)]==rows[i]
    print('Open gate, 7 copies x 6 ports, all 42 inverse and 7 transition rows verified')

def stability():
    for s in map(Q,['11/10','3/2','2','3','100']):
        hi=1/(1+s)
        z=(1-hi)+hi*s*s
        assert z==s and hi*s*s/z-hi==(s-1)/(s+1)
    for p in [Q(1,294),Q(1,2),Q(1)]:
        # close on second hit, survival matrix [[1-p,p],[0,1-p]]
        b=1/p
        a=(1+p*b)/p
        assert a==2/p==1/(p/2)
        assert 1-p+p==1 and 1-p/2<1
        for n in (10,100,1000):
            eps=p/n
            assert (1/p-1/(p+eps))/eps==Q(n,n+1)/(p*p)
    for n in (10,100,1000):
        e=Q(1,n)
        occ=(1/e)/(1/e+1/e**2)
        assert occ==e/(1+e)
    print('Sharp TV, delayed closure, inverse sensitivity and small hazards verified')

if __name__=='__main__':
    stability()
    ports()
    import sys
    path=Path(__file__).parent/'atlas/calendars.json'
    data=json.dumps(calendars(),indent=1)+'\n'
    if '--build' in sys.argv:path.write_text(data)
    assert path.read_text()==data
    print('PASS')

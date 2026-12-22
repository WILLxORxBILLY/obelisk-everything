"""Exact replay for changing measurements. Python 3.9+, standard library."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import product,combinations
from math import lcm,ceil
from pathlib import Path
import json,sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled')
here=Path(__file__).parent
D=(3**33-1)//2
N=(938525771385702,972412021026704,1007145558470145,1041889556256827,
   1042318494501108,1008008601352550,973269833742351,938091470606255)
X=tuple(9*F(a,D)%1 for a in N)
M=F(1,2)
settings=[('reset',0,M),('unit',1,M),('clock',9,M),('edge',17,M),
          ('fold',18,M),('align',18,F(31,63)),('over',19,M),('passive',81,M)]

def read(y,q=9):
    return tuple(int(q*(z%1)) for z in (y,y+M,-y,M-y))

def step(y,g,c=M,p=18,A=81):
    # Normalized angle in [0,1). Read first, write, then advance exactly.
    i=int(p*y)
    return (F(A*i,p)+(g*(p*y-i)+(A-g)*c)/p)%1

def trace(y,g,c,n):
    r=[]
    for _ in range(n):
        r.append([str(y),int(18*y),list(read(y))])
        y=step(y,g,c)
    return r

def counts(S,g,c,k):
    groups=defaultdict(list)
    for j,y in enumerate(S):
        seq=[]
        for t in range(k+1):
            seq.append(read(y))
            if t<k:y=step(y,g,c)
        groups[tuple(seq)].append((j,y))
    m=max(map(len,groups.values()))
    full=max(max(Counter(y for j,y in vals).values()) for vals in groups.values())
    return [len(groups),m,(m-1).bit_length(),full]

def finite():
    out={}
    for key,g,c in settings:
        rows=[trace(y,g,c,34) for y in X]
        lens=[]
        for k in range(34):
            prefix=Counter(tuple(tuple(r[2]) for r in row[:k+1]) for row in rows)
            last=Counter(tuple(row[k][2]) for row in rows)
            exact=len(set(row[k][0] for row in rows))
            joint=Counter((tuple(tuple(r[2]) for r in row[:k+1]),row[k][0]) for row in rows)
            lens.append([exact,len(last),len(prefix),max(last.values()),max(prefix.values()),max(joint.values())])
        print(key,'(exact states, readings, histories, largest last/history/joint classes)',*lens[:3])
        out[key]=dict(gain=g,anchor=str(c),rows=rows,stats=lens)
    assert all(t==[1,1,4,8,2,2] for t in out['reset']['stats'][1:])
    assert out['passive']['stats'][1][4]==1
    assert out['clock']['stats'][1]==[8,1,4,8,2,1]
    assert out['clock']['stats'][2]==[8,4,8,2,1,1]
    assert all(t[0]==8 for t in out['unit']['stats'])
    assert all(t[1]==1 for t in out['unit']['stats'][1:])
    assert all(t[4]==2 for t in out['unit']['stats'])
    assert pow(9,33,D)==1 and pow(81,33,D)==1
    a=out['passive']['rows']
    b=out['clock']['rows']
    for u,v,y in zip(a,b,X):
        assert len(set(row[0] for row in v))==len(set(row[0] for row in u))==33
        assert u[0]==u[33] and v[0]==v[33]
        for j in range(34):
            assert u[j]==v[(2*j)%33]
            assert F(u[j][0])==81**j*y%1 and F(v[j][0])==9**j*y%1
    for j in range(1,13,2):
        assert {tuple(v[j][2]) for v in b}=={(3,7,5,1)}
    assert len({tuple(v[13][2]) for v in b})==2
    for j in range(7):
        assert all(v[2*j]==u[j] for u,v in zip(a,b))
    print('All eight periods 33. Checked 264 permuted positions. Read 14 breaks the silent pattern.')
    print('Numbers of starts producing each distinct full-cycle histogram:',
          sorted(Counter(tuple(sorted(Counter(tuple(r[2]) for r in row[:33]).items())) for row in a).values()))
    return out

def mixed():
    # Index k is measured in effective double rounds, i.e. one factor of 9.
    total=0
    for bits in product([1,2],repeat=8):
        for s in X:
            y=s
            for j,b in enumerate(bits):
                y=step(y,9**b)
                assert y==s*pow(9,sum(bits[:j+1]),D)%1
                total+=1
    return total

def calibration():
    p=18
    ks=[1,2,3]
    summaries={}
    for key,g,c in settings:
        vals=[]
        for k in ks:
            ys=[F(2*j+1,2*p**(k+1)) for j in range(p**k)]
            v=counts(ys,g,c,k)
            assert v[1]>=1 and v[3]>=1
            if key=='align':assert v==[p**k,1,0,1]
            if key=='reset':assert v==[1,p**k,(p**k-1).bit_length(),p**k]
            if key=='unit':assert v==[1,p**k,(p**k-1).bit_length(),1]
            if 0<g<=p:assert v[3]==1
            vals.append(v)
        summaries[key]=vals
        print(key,'fixed grids (histories, worst multiplicity, bits, joint multiplicity)',*vals)
    return summaries

def ambiguity():
    tests=0
    for q in range(2,21):
        p=lcm(q,2)
        seen=set()
        for i in range(p):
            for t in [F(0),F(1,7)]:
                sig=read((i+t)/p,q)
                assert sig not in seen
                seen.add(sig)
        for g in [p-F(3,4),p-F(1,2),F(p),p+F(1,9),F(81)]:
            a=p/(2*(g+1))
            y,z=(M-a)/p,(M+a)/p
            for j in range(36):
                assert y!=z and read(y,q)==read(z,q) and abs(y-z)==F(1,g+1)
                u,v=step(y,g,p=p),step(z,g,p=p)
                assert v-u==y-z
                y,z=u,v
                tests+=1
            if g>p:
                assert step((M-p/(2*g))/p,g,p=p)==step((M+p/(2*g))/p,g,p=p)
        for g in [F(1),F(p-1),F(p)]:
            A=81
            c=F((A-p)//2,A-p) if g==p else M
            for i in range(p):
                for j in range(13):
                    t=F(2*j+1,26)
                    v=step((i+t)/p,g,c,p)
                    if g==p:assert int(p*v)==(A*i+int((A-p)*c)+int(p*t))%p
    print(tests,'alternating-pair steps and boundary signatures for Q=2..20 checked.')
    for order in [(F(9),F(1,9)),(F(1,9),F(9))]:
        for i in range(18):
            samples=[(i+F(2*j+1,2*900))/18 for j in range(900)]
            buckets=Counter()
            for y in samples:
                a=step(y,order[0])
                b=step(a,order[1])
                buckets[read(y),read(a),read(b)]+=1
            assert max(buckets.values())==(100 if order[0]==9 else 900)
    print('Reverse-order gain schedules. Equal product 1, maximum matching grid counts 100 vs 900 per 900.')

def secret():
    # Centered integer dynamics. Unrestricted initial state. Demonstrate all 5^k
    # hidden paths with the very same terminal point under passive evolution.
    p=18
    n=5
    ys=set()
    for digits in product(range(-36,37,18),repeat=n):
        z=F(0)
        for d in reversed(digits):z=(z+d)/81
        y=(M+z)/p
        ys.add(y)
    assert len(ys)==5**n
    assert counts(ys,81,M,n)==[1,5**n,12,5**n]
    print('Passive hidden paths:',len(ys),'starts, one history and one identical final state after five transitions.')

if __name__=='__main__':
    results=finite()
    print(mixed(),'controlled clock steps checked.')
    data=dict(samples=results,grid=calibration(),starts=list(map(str,X)))
    ambiguity()
    secret()
    dest=here/'records.json'
    if sys.argv[1:]==['--write']:
        with dest.open('x') as f:json.dump(data,f,separators=(',',':'))
    assert json.loads(dest.read_text())==data
    print('Finite checks passed. General continuum and minimax arguments are written proofs.')

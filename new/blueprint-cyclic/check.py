"""Independent sparse integer checks. Standard library only."""
import csv
import json
from pathlib import Path
from fractions import Fraction
from itertools import product
from math import ceil
DATA=Path(__file__).resolve().parent/'evidence'

def verify(g,r,p):
    n=g['states']; rows=g['rows']
    seen=set();targets=set()
    ray='ray' in p
    y=list(map(int,p['ray' if ray else 'prices']))
    assert min(y,default=0)>=0 and len(rows)==len(y)
    residual=[0]*n
    for (a,t,sources),u in zip(rows,y):
        assert (a,t) not in targets and sources and 0<=t<n
        targets.add((a,t))
        residual[t]+=r*u
        for s in sources:
            assert 0<=s<n and (a,s) not in seen
            seen.add((a,s))
            residual[s]-=u
    if ray:
        assert max(residual)<=0 and min(residual)<0
        return None
    d=int(p['den'])
    c=list(map(int,p['numerators']))
    assert len(c)==n and min(c)>=d>0 and max(residual)<=d
    assert all(r*c[t]>=sum(c[s] for s in src) for _,t,src in rows)
    assert sum(c)-n*d == -sum(residual)
    return [Fraction(v,d) for v in c]

def step(g,r,c):
    out=c[:]
    for _,t,src in g['rows']:
        out[t]=max(out[t],(sum(c[i] for i in src)+r-1)//r)
    return out

def growth(item):
    g=item['graph'];r=item['radix'];n=g['states']
    bounded=verify(g,r,item['proof']) is not None
    reach=[{j} for j in range(n)]
    for _,t,src in g['rows']:reach[t].update(src)
    for j in range(n):
        for s in reach:
            if j in s:s.update(reach[j])
    scc={tuple(i for i in range(n) if i in reach[j] and j in reach[i]) for j in range(n)}
    assert len(scc)==len(item['components'])
    large=False
    for part in item['components']:
        vs=part['blocks'];scc.remove(tuple(vs))
        rows=[]
        for a,t,src in g['rows']:
            if t in vs and set(vs).intersection(src):
                rows.append([a,vs.index(t),[vs.index(i) for i in src if i in vs]])
        assert part['graph']==dict(states=len(vs),rows=sorted(rows))
        large |= verify(part['graph'],r,part['proof']) is None
    assert not scc and not (bounded and large)
    assert item['regime']==('exponential' if large else 'bounded' if bounded else 'critical')
    return g

def check():
    items=[json.loads(line) for line in (DATA/'controllers.jsonl').read_text().splitlines()]
    assert len(items)==19
    for item in items:
        g=growth(item['growth'])
        r=item['radix']
        v=verify(g,r,item['yes'])
        assert v is not None
        if r>1:assert verify(g,r-1,item['no']) is None
        else:assert item['no'] is None
        c=list(map(ceil,v))
        for _ in range(item['steps']):c=step(g,r,c)
        assert c==list(map(int,item['least']))==step(g,r,c)
        assert item['reversed']==sum(len(src) for _,_,src in g['rows'])
    print('Verified 19 controllers, sparse primal/dual equalities, growth regimes, radix neighbors and least vectors.')
    for item in items:
        if not item['name'].startswith(('shared','chain.','split')) or item['name']=='shared_log': continue
        g=item['growth']['graph'];r=item['growth']['radix'];c=[1]*g['states']
        for t in range(257):
            if item['name']=='shared': assert c==[1+(t+1)//2,1+t//2,1]
            if item['name']=='shared.fast':assert sum(c[:2])==3*2**t-1
            if item['name']=='split':assert c==[1,1,1]
            new=step(g,r,c)
            if item['name'].startswith('chain.'):
                for j in range(1,len(c),2):
                    assert new[j]==new[j+1]==c[j]+(c[j-1]+1)//2
            c=new
    print('Bounded, critical, exponential and degrees 1 through 5 checked at 257 horizons.')
    count=0
    for m in range(3,28):
        B=1<<(4*m*m).bit_length()
        for h in range(m):
            d=m-2+h
            for x in range(B,B+2*m):
                assert d*(x-B)<B
                a=((B-d)*x+B-1)//B
                b=(a+m-1)//m
                assert a==x-d and (m*b+h<=x)==((x+1)%m!=h)
                assert (m*((2*(B-d)+m-1)//m)+h)<=2*B
                count+=1
    for a,b,m in product(range(1,32),repeat=3):
        D=1<<(m-1).bit_length()
        assert (b*m>=a)==(b>=((a+(D-m)*b+D-1)//D))
        assert (b>=a)==(2*b>=a+b)
        assert (m>=a+b)==(2*m>=a+b+m)
        v=a
        for _ in range(D.bit_length()-1):v=(v+1)//2
        assert v==(a+D-1)//D
    print('Integer lower bound controls:',count,'residue cases and',31**3,'positive row triples.')
    for row in csv.DictReader((DATA/'scaling.csv').open()):
        k=int(row['k']);x=(1<<k)+1
        assert int(row['least_max'])==x and int(row['naive_rounds'])>=x-1
        assert int(row['least_bits'])==sum(t.bit_length() for t in [x,1]+[x-(1<<(k-j)) for j in range(1,k+1)])
    last=list(csv.DictReader((DATA/'hub.csv').open()))[-1]
    assert int(last['count0'])==int(last['count1'])==2**255
    assert int(last['mass1'])==3**256 and int(last['mass0'])==0 and last['force']=='both'
    print('Scaling coordinates and 256-target conditional ledger checked.')

if __name__=='__main__':check()

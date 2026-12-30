"""GF(2) one-sided rank obstruction. Small controls and exact source lengths."""
from collections import Counter
from itertools import combinations, permutations, product
from math import comb
import json
from pathlib import Path
import sys

here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'replace'))
from examples import Bank,sizes

def rank(rows):
    pivots={}
    for s in rows:
        x=int(s,2)
        while x:
            i=x.bit_length()-1
            if i not in pivots:
                pivots[i]=x
                break
            x^=pivots[i]
    return len(pivots)

def digits(seq):
    return ''.join(str(int(v)) for v in seq)

def grid(p,r,sign):
    k=2*p-1
    sets=[sum(1<<x for x in a) for a in combinations(range(2*k),k)]
    N=len(sets)
    D=comb(2*k,p-1)
    z=int(r==2)
    mask,enable,sandwich,wrong,overlap=[],[],[],[],[]
    def live(s):return z^int(s%3!=2)
    assert live(r) and not live(r+sign*p)
    for a in sets:
        t=[(a&b).bit_count() for b in sets]
        overlap.append(digits(t))
        M=[int((k-v)%p==0) for v in t]
        assert M==[comb(v,p-1)%2 for v in t]
        E=[live(r+sign*(k-v)) for v in t]
        # Compare the two diagonal embeddings directly on the pair products.
        inputs=sets if sign<0 else [b^((1<<(2*k))-1) for b in sets]
        assert E==[live(r-(k if sign<0 else 0)+(a&b).bit_count()) for b in inputs]
        both=[m&e for m,e in zip(M,E)]
        assert both==[int(a==b) for b in sets]
        flip=[m&live(r-sign*(k-v)) for m,v in zip(M,t)]
        if not z:assert sum(flip)>1
        mask.append(digits(M))
        enable.append(digits(E))
        sandwich.append(digits(both))
        wrong.append(digits(flip))
    assert rank(mask)<=D and rank(sandwich)==N
    # Dropping an arbitrary set of diagonal witnesses preserves only those pivots.
    kept=[s if i%3 else '0'*N for i,s in enumerate(sandwich)]
    assert rank(kept)==sum(i%3!=0 for i in range(N))
    # Reversal at k=2p. An additional gap 2p reaches the other true residue.
    if not z:assert live(r+sign*2*p)
    return dict(p=p,k=k,sign=sign,residue=r,N=N,D=D,maskRank=rank(mask),
                mask=mask,enable=enable,sandwich=sandwich,wrong=wrong,overlap=overlap)

def graph(l):
    n=1<<l
    return sorted({tuple(sorted((i,j))) for i in range(n)
                   for j in [(2*i)%n,(2*i+1)%n] if i!=j})

def fixture(l=3):
    n=1<<l
    edges=graph(l)
    B=Bank(n+1)
    a=B.gate
    register=[n+2,n+1,n+1]
    for i,j in edges:
        x=a(i,j)
        register=[B.either(a(a(x),register[t]),a(x,register[t-1])) for t in range(3)]
    en=B.xor(n,a(register[2]))
    E=len(edges)
    z=sizes(n+1,10*E+3,12*E+5)
    assert len(B.ops)==z['A']+z['T']
    cases=[]
    truth=[]
    for seed in product((0,1),repeat=n+1):
        vals=list(seed)+[0,1]
        for op in B.ops:
            vals.append(1-vals[op[0]] if len(op)==1 else vals[op[0]]&vals[op[1]])
        answer=seed[-1]^int(sum(seed[i]*seed[j] for i,j in edges)%3!=2)
        assert vals[en]==answer
        truth.append(answer)
        if len(cases)<12 and seed[:-1].count(1) in (0,2,4):
            if seed[-1]==0:cases.extend([(seed,answer),(seed[:-1]+(1,),1-answer)])
    assert sum(truth)==1<<n
    v=B.encode(en,cases)
    assert all(v[k]==q for k,q in z.items())
    print('simple graph, edges',E,'seeds',len(truth),'enabled',sum(truth),
          'H L c paidUpper',z['H'],z['L'],z['c'],4*E)
    return dict(edges=edges,truth=digits(truth),paidUpper=4*E,**v)

def histogram():
    rows=[]
    for sign in (-1,1):
        words=[0,0,0,3,3,3] if sign<0 else [1,1,1,2,2,2]
        counts=Counter(permutations(words+[0,3]))
        assert len(set(counts.values()))==1
        rows.append(dict(sign=sign,distinct=len(counts),multiplicity=next(iter(counts.values()))))
    return rows

def run():
    grids=[grid(p,r,s) for p in (1,2) for r in (0,1,2) for s in (-1,1)
           if (r+s*p)%3==2 or r==2]
    for a in grids:
        print('p r sign N D rank',*[a[k] for k in ('p','residue','sign','N','D','maskRank')])
    scale=[]
    for l in range(10):
        p=1<<l
        k=2*p-1
        scale.append(dict(p=p,k=k,m=16*p,N=str(comb(2*k,k)),D=str(comb(2*k,p-1))))
    print('permutation controls',histogram())
    return dict(cuts=grids,scale=scale,histogram=histogram(),source=fixture())

if __name__=='__main__':
    out=here/'residue.json'
    data=json.dumps(run(),separators=(',',':'))+'\n'
    if '--write' in sys.argv:out.write_text(data)
    assert out.read_text()==data
    print('PASS')

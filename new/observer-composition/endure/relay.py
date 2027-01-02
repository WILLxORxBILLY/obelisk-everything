"""Unchosen grade differences, live separation, and first cycle."""
from bank import *
from pathlib import Path
from tour import record
from functools import lru_cache
import json,sys
MATCH=['01','23','45','67']
def pairs(n):
    return [e for q in MATCH for e in [q,q[::-1]]*(n//2)]
def cases():
    for bank in 'EU':
        yield bank+'Minimum',pairs(4)
        yield bank+'Loop',pairs(6)
        yield bank+'Palindrome',pairs(4)+pairs(4)[::-1]
    yield 'Exchange',['01','10']
    yield 'Hidden',['01','10','10','01']
    yield 'Tree','07 01 10 31 63 46 26 52'.split()
    for name,s in [('words','Mixed'),('active','Active')]:
        for l in Path(name+'.txt').read_text().splitlines():
            k,*w=l.split();yield k+s,w
def installed(name):return U if name.startswith('U') or name=='Tree' else E
def responses(g,d):
    return sum(k*B(x,d)for k,x in zip(E,g))
@lru_cache(None)
def girth(H):
    # columns list all in-neighbours. Search backwards for a shortest cycle.
    best=9
    for i in E:
        seen=0;q=i
        for n in range(1,9):
            now=0
            for a,w in zip(E,H):
                if a&q:now|=w
            if now&i:best=min(best,n);break
            seen|=q;q=now&~seen
            if not q:break
    return best
@lru_cache(None)
def risk(g):
    return tuple(responses(g,d)for d in V)
def go(name,w):
    g0=g=installed(name);before=risk(g);held=list(before)
    T={lin(m,g):m for m in V}
    assert set(before)==set(V)
    D=[0]*8;H=[0]*8
    result=[]
    for e in w:
        i,j=map(int,e)
        if B(g[i],g[j]):
            H[j]|=T[g[i]];D[j]|=1<<i
        g=step(g,i,j)
        after=risk(g)
        assert all(a&b for a,b in zip(before[1:],after[1:]))
        held=[a&b for a,b in zip(held,after)]
        missing=[d for d in V if d and not held[d]]
        k=min((risk(g0)[d].bit_count() for d in missing),default=9)
        assert k==girth(tuple(H)) and (k==9)==(girth(tuple(D))==9)
        result.append([len(missing),0 if k==9 else k])
        before=after
    assert all(any(Q[x^d] for x in R) for d in V)
    if name.endswith(('Minimum','Loop','Palindrome')):
        assert result[-1][0]==255
        assert (g==g0)==(not name.endswith('Minimum'))
    if name in ('Exchange','Hidden'):assert missing==[22]
    if name=='Hidden':assert g==g0
    print(name,len(w),'steps, first loss',next((i+1 for i,(n,k) in enumerate(result) if n),None),
          'lost',result[-1][0],'minimum weight',result[-1][1],'restored',g==g0)
    return dict(name=name,w=w,g=list(g0),record=result)
if __name__=='__main__':
    assert Q[1] and Q[23] and 1^23==22
    assert all(B(g[i],g[j])for g in (E,U)for i,j in (map(int,q)for q in MATCH))
    data=[go(name,w)for name,w in cases()]
    print('16, 24 and 32 hit witnesses verified on both original installations.')
    record('evidence/relay.json',json.dumps(data,separators=(',',':'))+'\n')

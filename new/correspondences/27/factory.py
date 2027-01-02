"""Compile literal, chronological raw calls. Capital means complement BOTH occupations."""
from itertools import product
from collections import Counter
from fractions import Fraction as F

programs={
 'direct':('xXyYXx',(0,1)),
 'tail':('xXyYzZYy',(1,2)),
 'gap':('xXyYzZyYZzyYxX',(0,2))}
def route(r):
    if r[0]==r[1]:return 'direct'
    assert len(r)==3
    if r[1]==r[2]:return 'tail'
    assert r[0]==r[2]
    return 'gap'
def idx(letter):return 'xyz'.index(letter.lower())
def compile_calls(r,h,word=None):
    if word is None:word=programs[route(r)][0]
    out=[]
    for token in word:
        i=idx(token)
        a=h[i]^int(token.isupper())
        out.append((a,a^r[i]))
    return out
def histories(r,word=None):
    name=route(r)
    for h in product((0,1),repeat=len(r)):
        keep=programs[name][1]
        yield h, tuple(h[i]for i in keep),tuple(h[i] for i in range(len(r))if i not in keep),compile_calls(r,h,word)
def reports():
    for r,s in product((0,1),repeat=2):
        if r==s:yield (r,s)
        else:
            for t in range(2):yield (r,s,t)

def polynomial(calls):
    # initial column, current row, packed commuting monomial
    assert len(calls)<16
    cur=Counter({(0,0,0):1,(1,1,0):1})
    for a,b in calls:
        nxt=Counter()
        for (i,k,p),v in cur.items():
            for j in range(2):
                entry=8*a+4*b+2*j+k
                nxt[i,j,p+(1<<(4*entry))]+=v
        cur=nxt
    return cur
def audit(r,word=None):
    sums={}
    for h,(i,j),private,calls in histories(r,word):
        total=sums.setdefault(private,Counter())
        for k,v in polynomial(calls).items():
            total[k]+=(-1)**(i+j)*v
    return [(len(a),sum(v!=0 for v in a.values())) for a in sums.values()]
def bills():
    C=Counter()
    for R in product(reports(),repeat=3):
        C[sum(len(programs[route(r)][0])for r in R)]+=F(1,2**sum(map(len,R)))
    assert sum(C.values())==1 and max(C)==42
    assert sum(i*v for i,v in C.items())==F(51,2)
    return C
if __name__=='__main__':
    for r in reports():
        name=route(r)
        word,keep=programs[name]
        sums=audit(r)
        print(''.join(map(str,r)),name,word,keep,'buckets and defects',sums)
        assert all(d==0 for _,d in sums)
        assert len(sums)==2**(len(r)-2)
    print('3 packet contact law',[(n,str(p))for n,p in sorted(bills().items())])
    for word in ['xXyYzZyYZzYyxX','xXyYzZyYZzyYXx','xXyYzZyYXxyYzZ']:
        wrong=audit((0,1,0),word)
        print('mutation',word,wrong)
        assert any(d>0 for _,d in wrong)

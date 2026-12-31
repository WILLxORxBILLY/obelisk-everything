"""A continuing writable root. Integers with bit 0 first. No hidden ID in the transition."""
from itertools import combinations,product,permutations
from functools import reduce
from operator import xor
import json
from pathlib import Path
def save(name,data):
    Path('data',name+'.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
def parity(x):return x.bit_count()&1
def add(items):return reduce(xor,items,0)
base=json.load(open('../17/data/seam.json'))
valid=base['valid'];false=base['false']
menu={int(k):v for k,v in base['menu'].items()}
expansion={q:[q] for q in menu}
for i,j in combinations(menu,2):expansion.setdefault(i^j,[i,j])
def dot(v,w):return parity(v&w)
def cubic(D,x,y,z):return add(dot(a,x)&dot(a,y)&dot(a,z) for a in D)
def form(W):
    return sum(cubic(W,1<<i,1<<j,1<<k)<<l for l,(i,j,k) in enumerate(combinations(range(5),3)))
def banks():
    answers={}
    def gen(R,F):
        if len(F)==6:
            t=form(F);assert t not in answers
            answers[t]=list(F)+[1,1]
            return
        for j,x in enumerate(R):
            gen([y for y in R[j+1:] if not dot(x,y)],F+[x])
    gen([x for x in range(64) if parity(x)],[])
    assert set(answers)==set(valid)
    for h in combinations(range(6),3):
        H=sum(1<<i for i in h);K=63^H
        W=[1<<i for i in range(6) if i not in h]+[K,H]+[63^(1<<i) for i in h]
        t=form(W);assert t not in answers;answers[t]=W
    assert set(answers)==set(valid+false)
    for d,F in answers.items():
        assert len(F)==8 and all(parity(w) for w in F)
        assert all(add(a for a in F if a>>i&1)==1<<i for i in range(6))
        assert all((cubic(F,x,y,z)^parity(x&y&z))==dot(d,q) for q,(x,y,z) in menu.items())
    return answers

# Six-dimensional data and four-dimensional alternating contact carrier.
def dual(x):return ((x&341)<<1)|((x&682)>>1)
def B(v,w):return dot(dual(v),w)
def T(v,w):return w^(v if B(v,w) else 0)
tags=[1,2,4,8,3,5,9,6]
first=[e&-e for e in tags]
last=[1<<(e.bit_length()-1) for e in tags]
origin=[dual(a)<<6 for a in first]
def pulse(w,i):
    v=w|(tags[i]<<6)
    return T(v,63)^63
def hit(i,j):return dot(tags[i],first[j])&dot(tags[i],last[j])
def word(q,delta):
    # The same latch collects one or two normalized scalar contributions.
    value=0;trail=[]
    for u in expansion[q]:
        x,y,z=menu[u]
        value^=parity(x&y&z)
        for w in delta:
            value^=dot(w,x)&dot(w,y)&dot(w,z)
        trail.append(value)
    return value,trail
def scan(W,route,q,stale=0):
    P=[pulse(x,i) for i,x in enumerate(W)]
    # 8 is omission, 9 is a separate decoy. Hold the route through local undo.
    roots=origin+[0,origin[0]];Z=roots[:]
    if stale:Z[0]^=stale
    pre=Z[:];steps=[]
    for i,j in enumerate(route):
        if j!=8:
            z=Z[j];Z[j]=T(P[i],z)
            steps.append([i,j,z,Z[j]])
    delta=[u^v for u,v in zip(roots,Z)]
    meters=[dot(w>>6,l) for w,l in zip(delta,last)]
    value,trail=word(q,delta[:8])
    trit=str(value) if all(meters) else '!'
    # Replay the inverse on these exact roots. Keep the actual routing operands.
    assert value^word(q,delta[:8])[0]==0
    for i,j,z,y in reversed(steps):
        assert Z[j]==y
        Z[j]=T(P[i],Z[j]);assert Z[j]==z
    assert Z==pre and all(T(v,v^63)==63 for v in P)
    return dict(route=route,after=steps,delta=delta[:8],meters=meters,latch=trail,trit=trit,clean=Z==roots)
def cap(d,r):
    from math import comb
    return sum(comb(d,l) for l in range(1,min(r+1,d)+1))
def run():
    A=banks();idlist=list(range(8))
    assert all(hit(i,i) and all(not hit(i,j) for j in range(i+1,8)) for i in range(8))
    cases={}
    for d,F in A.items():
        assert add(F)==63
        for q in list(menu)+[63,281,33]:
            assert scan(F,idlist,q)['trit']==str(dot(q,d))
        trials={}
        for name,r in [('true',idlist),('omit',[8]+idlist[1:]),('shadow',[9]+idlist[1:]),
                       ('cross',[1,0]+idlist[2:]),('merge',[1]+idlist[1:])]:
            t=scan(F,r,63)
            assert (t['trit']!='!')==(name=='true') and t['clean']
            trials[name]=t
        trials['stale']=scan(F,[8]+idlist[1:],63,pulse(F[0],0))
        assert trials['stale']['trit']==trials['true']['trit'] and not trials['stale']['clean']
        cases[d]=trials
    assert sum(all(hit(i,j) for i,j in enumerate(p)) for p in permutations(range(8)))==1
    # An untagged numerical sum can ignore a complete redundant loss.
    assert add(A[0][:-2])==63 and form(A[0][:-2])==0
    e,f=A[0],A[1023]
    assert e!=f and form(e)!=form(f)
    data=dict(banks=A,root=origin,tag=tags,ingress=first,projection=last,
              matrix=[[hit(i,j) for j in range(8)] for i in range(8)],
              cases=cases,capacity=[[d,r,cap(d,r)] for d in (2,4,6,8) for r in range(5)])
    save('bank',data)
    print('32 padded frames and 20 redundant banks, 8060 cubic bits, 8216 rooted scans, 40320 routings and stale controls')
if __name__=='__main__':run()

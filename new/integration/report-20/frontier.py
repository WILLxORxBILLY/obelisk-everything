"""Integer primal and dual of the paid-sign problem. Rational thresholds only."""
import json,sys,itertools as it
from pathlib import Path
from fractions import Fraction as Q
from functools import lru_cache
from collections import Counter

def save(file,obj):
    f=Path('data/'+file+'.json')
    t=json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:f.write_text(t)
    assert t==f.read_text()

c=json.load(open('inputs/descent.json'))
records=c['records']
def parts(rec):
    lab=rec['labels']
    for i,j in enumerate(rec['action']):
        if j<i:continue
        A,B=[sorted(sum(lab[x]==i for x in cyc) for cyc in c['orbits'] if (cyc[0]&51).bit_count()%2==a and i in [lab[x]for x in cyc]) for a in (0,1)]
        assert set(B)=={8 if i==j else 4}
        yield tuple(A),tuple(B),[i] if i==j else [i,j]
def cuts(A,L):
    # A subset of positive cycles may impose an extra dual obstruction.
    sizes=sorted(set(A))
    for ns in it.product(*(range(A.count(x)+1)for x in sizes)):
        sel=[x for z,x in zip(ns,sizes) for _ in range(z)]
        yield sum(sel),[sum((A.count(x)-n)for n,x in zip(ns,sizes)if k*x%L==0) for k in range(L)]
def rank_options(cap,L):
    orbits=[[i for i in range(L) if (i&-i)==k]for k in sorted({j&-j for j in range(L)})]
    for v in it.product(*(it.combinations_with_replacement(range(cap[O[0]]+1),len(O))for O in orbits)):
        R=[0]*L
        for O,choices in zip(orbits,v):
            for i,a in zip(O,choices):R[i]=a
        yield R
@lru_cache(None)
def cost(A,B):
    L=B[0];m=sum(B);n=sum(A)
    caps=[min(len(B),sum(a*k%L==0 for a in A))for k in range(L)]
    C=list(cuts(A,L))
    counts=Counter();best={};u={};opt={}
    for R in rank_options(caps,L):
        r=sum(R)
        counts[r]+=1
        W=[(sum(max(0,q-e)for q,e in zip(R,P)),s) for s,P in C]
        e,s=max(((Q(t,m+s),s) for t,s in W),key=lambda z:z[0])
        if r not in best or e<best[r][0]:best[r]=(e,R,s)
        if all(n*t<=s*r for t,s in W):u[r]=R
        if r and r not in u:opt.setdefault(r,[]).append(R)
    rows=[]
    for r,(e,R,s) in sorted(best.items()):
        if r not in u:print('nonuniform',A,B,r,e,len(opt[r]))
        rows.append(dict(r=r,sign=str(e),R=R,cut=s,uniform=u.get(r),count=counts[r]))
    return dict(A=A,B=B,caps=caps,stair=rows,klass=L*min(A.count(L),len(B)))

def table():
    types=[];out=[]
    for i,rec in enumerate(records):
        labels=[];cl=q=no=0
        for A,B,js in parts(rec):
            z=cost(A,B)
            if z not in types:types.append(z)
            labels.append([types.index(z),js])
            cl+=len(js)*z['klass'];q+=len(js)*sum(z['caps'])
            no+=len(js)*max(sum(A),sum(B))
        assert (cl,q)==(16,24)
        out.append(dict(id=i+1,cells=labels,plain=no,klass=64-cl,quant=64-q,peak=rec['peak'],mass=rec['mass'],labels=rec['labels'],action=rec['action']))
    return types,out
if __name__=='__main__':
    types,out=table()
    print('types',len(types),'sign thresholds',sum(len(t['stair']) for t in types))
    print('sign minima at saturation', [max(Q(types[i]['stair'][-1]['sign'])for i,j in r['cells']) for r in out])
    print('certificate rows',sum(a['count']for t in types for a in t['stair']))
    save('frontier',dict(types=types,records=out))

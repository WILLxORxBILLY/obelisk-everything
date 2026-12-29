"""Exact minimum support for four rational biases, with unrestricted weights."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from functools import reduce
from collections import Counter
from math import lcm,prod
from pathlib import Path
import sys,runpy
if not __debug__:raise RuntimeError('Use assertions')
g=runpy.run_path(str(Path(__file__).resolve().parent/'generic.py'))
laws=g['laws']

def inverse(tags):
    # For the independent columns (1,3f) act on an augmented identity.
    # Last rows become affine compatibility equations.
    k=len(tags)
    rows=[[F(x) for x in v]+[F(j==i) for j in range(5)]
          for i,v in enumerate(zip(*[(1,)+r for r in tags]))]
    for j in range(k):
        a=next(a for a in range(j,5) if rows[a][j])
        rows[j],rows[a]=rows[a],rows[j]
        rows[j]=[x/rows[j][j] for x in rows[j]]
        for i in range(5):
            if i!=j:rows[i]=[x-rows[i][j]*y for x,y in zip(rows[i],rows[j])]
    def scaled(r):
        m=lcm(*(x.denominator for x in r))
        return (tuple(int(m*x) for x in r),m)
    return [scaled(r[k:]) for r in rows[k:]+rows[:k]]

def catalogue():
    best={}
    def collect(tags,n,group):
        if tags not in best or n<best[tags][0]:
            best[tags]=n,tuple(sorted(group,key=laws.get))
    g['lower'](list(laws),collect)
    for x in best:
        n,group=best[x]
        assert tuple(laws[k] for k in group)==x and reduce(int.__or__,group).bit_count()==n
    return [(n,t,w,inverse(t)) for t,(n,w) in sorted(best.items(),key=lambda r:r[1][0])]

def solve(f,cat):
    assert len(f)==4 and all(abs(x)<=1 for x in f)
    m=lcm(*(x.denominator for x in f))
    a,b,c,d=[int(x*3*m) for x in f]
    for n,tags,group,test in cat:
        weights=[]
        for i,((h,r,s,t,u),k) in enumerate(test):
            value=h*m+r*a+s*b+t*c+u*d
            if i<5-len(tags):
                if value:break
            elif value<=0:break
            else:weights.append(F(value,m*k))
        else:
            assert sum(weights)==1 and all(sum(w*tag[i] for w,tag in zip(weights,tags))==3*f[i] for i in range(4))
            return n,dict(zip(group,weights))
    return 28,{}

def normalized(f):
    a,b,c,d=sorted(map(abs,f),reverse=True)
    return (a,b,c,-d if prod(f)<0 else d)

def fallback(f):
    f=normalized(f)
    s=sum(f)
    if s<=2:
        c=[(s-2*x)/4 for x in f]
        slack=(1-sum(map(abs,c)))/2
        w=[max(0,c[0])+slack,*c[1:],max(0,-c[0])+slack,0]
    else:w=[(1-x)/2 for x in f]+[0,s/2-1]
    assert min(w)>=0 and sum(w)==1
    answer={k:v for k,v in zip(g['masks'],w) if v}
    assert all(sum(v*laws[k][i] for k,v in answer.items())==3*f[i] for i in range(4))
    assert reduce(int.__or__,answer).bit_count()==28
    return answer

def report(f,cat):
    f=tuple(map(F,f))
    n,cert=solve(f,cat)
    print('profile',*map(str,f),'minimum support',n)
    if n==28:
        cert=fallback(f)
        print('in normalized coordinates',*map(str,normalized(f)))
    for k,v in cert.items():print(format(k,'016x'),g['u']['fmt'](laws[k]),str(v))

if __name__=='__main__':
    cat=catalogue()
    if sys.argv[1:]:
        report(sys.argv[1:],cat)
    else:
        print('Labelled simplices',len(cat),sorted(Counter(n for n,t,w,b in cat).items()))
        seen=set()
        for n,t,w,b in cat:
            key=g['u']['canon'](tuple((0,r) for r in t))
            seen.add((n,tuple(y for x,y in key)))
        print('Up to even flips and permutations',len(seen))
        for n,t in sorted(seen):print(n,*t)
        print('First occurrences at squared radius 1/2 by denominator m')
        examples={}
        for m in range(1,41):
            for x in combinations_with_replacement(range(m,0,-1),4):
                if sum(k*k for k in x)!=2*m*m:continue
                f=tuple(F(y,m) for y in x)
                n,_=solve(f,cat)
                if n not in examples:
                    examples[n]=m
                    report(f,cat)
            if len(examples)==5:break
        print('First denominators found',sorted(examples.items()))

"""Exact finite conditional-expectation compiler for a projection atlas.
Worst-case single exponential in the square of the ambient dimension.
The full-size exhaustive runs are intentionally distinguished from fixtures.
"""
from fractions import Fraction
from itertools import combinations
from late import Chart, parameters, eye, rank, row, col, intersect, basis, coords

def cover(conditions):
    """Each condition is a dict site -> set of acceptable entries.
    Entries at one site initially independent uniform over 0..size-1.
    A condition wants at least one hit. No random choice in this routine.
    """
    conditions=list(conditions)
    sizes={}
    for c in conditions:
        for x,(size,opts) in c.items():
            assert size==sizes.setdefault(x,size)
            assert all(0<=v<size for v in opts)
    def miss(c):
        p=Fraction(1)
        for count,good in c.values():p*=Fraction(count-len(good),count)
        return p
    expected=sum(map(miss,conditions),Fraction())
    if expected>=1:raise ValueError('union bound insufficient')
    table={}
    for x,size in sizes.items():
        scores=[Fraction() for _ in range(size)]
        for c in conditions:
            if x in c:
                _,opts=c.pop(x)
                prob=miss(c)
                for v in opts:scores[v]+=prob
                c[x]=(size,opts)
        v=max(range(size),key=scores.__getitem__)
        table[x]=v
        conditions=[c for c in conditions if x not in c or v not in c.pop(x)[1]]
        old=expected
        expected=sum(map(miss,conditions),Fraction())
        assert expected<=old
    assert not conditions
    return table

def spaces(n,d):
    """One ordered basis per d-space via reduced binary echelon rows."""
    for piv in combinations(range(n),d):
        free=[(i,j) for i,x in enumerate(piv) for j in range(x+1,n) if j not in piv]
        for code in range(1<<len(free)):
            A=[1<<x for x in piv]
            for t,(i,j) in enumerate(free):
                if code>>t&1:A[i]^=1<<j
            yield A

def entry(n,s,a,value):
    """Decode the flag and n by n bit block in the canonical ambient basis."""
    S=list(eye(s))
    internal=bool(value&1)
    if internal and a>=1<<s:return None
    D=[a] if internal else basis(S+[a])
    need=(s if internal else n)-len(D)
    mask=(1<<(s if internal else n))-1
    D+=[(value>>(1+n*i))&mask for i in range(need)]
    if internal:D+=list(eye(n))[s:]
    if rank(D)!=n:return None
    return internal,D

def compile_atlas(n,s,stage=None):
    """Canonical S first. The coefficient flags are fixed before any play.
    For mathematical sizes this is a finite algorithm, not a quick search.
    """
    r,h,c,res=parameters(n,stage)
    assert res<=s<=n and s<=r*r
    S=list(eye(s))
    width=1<<(n*n+1)
    def conditions():
        # Cover every dimension to preserve the actual overlap potential.
        for W in (A for j in range(res,n+1) for A in spaces(n,j)):
            V=intersect(S,W)
            inner=len(V)>=c
            want=V if len(V)>=h else W
            choices={}
            for code in range(1,1<<len(want)):
                a=row(code,want)
                if len(V)<h and a<1<<s:continue
                accept=set()
                for value in range(int(inner),width,2):
                    rec=entry(n,s,a,value)
                    if rec is None:continue
                    _,D=rec
                    z=Chart(1<<n,list(eye(n+1)),list(eye(n)),S,1<<(n+1),a,inner,0)
                    z.D=D
                    if z.lifts(V if inner else W):accept.add(value)
                choices[a]=(width,accept)
                if len(choices)>=64*n*n:break
            yield choices
    return cover(conditions())

def compile_markers(n,dim,colors):
    """Make every dim-space see all colors on nonzero rows."""
    def conditions():
        for W in spaces(n,dim):
            for j in range(colors):
                yield {row(c,W):(colors,{j}) for c in range(1,1<<dim)}
    return cover(conditions())

if __name__=='__main__':
    import json
    t=compile_markers(6,5,5)
    tests=0
    for W in spaces(6,5):
        assert {t[row(i,W)] for i in range(1,32)}=={0,1,2,3,4}
        tests+=1
    print(json.dumps(dict(spaces=tests,rows=len(t),colors=5)))

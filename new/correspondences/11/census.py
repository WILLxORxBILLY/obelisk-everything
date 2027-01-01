"""Complete census of connected S-saturated closed sets in ambient rank eight."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from axes import H0,S0,Z0,hit,Counter,combinations
from decide import decide
from fibres import forms
def census():
    slots=[(z,w) for z in sorted(Z0) for w in (S0,H0,{0}) if z or w!={0}]
    parts=[{z^x for x in w} for z,w in slots]
    index={v:i for i,P in enumerate(parts) for v in P}
    n=len(parts)
    assert len(index)==255 and n==47
    T=[[sum(1<<i for i in {index[x^y] for x in P for y in Q if hit(x,y)}) for Q in parts] for P in parts]
    def add(X,F):
        while F:
            i=(F&-F).bit_length()-1
            X|=1<<i
            r=X
            while r:
                j=(r&-r).bit_length()-1
                F|=T[i][j]
                r&=r-1
            F&=~X
        return X
    # 16 refinements with specified restrictions on W.
    basis=[]
    for z in sorted(Z0):
        if z and z not in span:basis.append(z)
        if z==0:span={0:0}
        else:
            if z==basis[-1]:span.update({x^z:a^(1<<(len(basis)-1)) for x,a in span.items()})
    assert len(basis)==4 and len(span)==16
    def q(z,s):
        x=span[z]
        return ((s&x).bit_count()+sum(hit(u,v) for u,v in combinations([a for i,a in enumerate(basis) if x>>i&1],2)))%2
    allowed=[sum(1<<i for i,(z,P) in enumerate(slots) if q(z,s)==(P!=S0)) for s in range(16)]
    generators={1:[]};seen={1};todo=[1];count=Counter()
    while todo:
        X=todo.pop()
        size=sum(len(parts[i]) for i in range(n) if X>>i&1)
        kind='open' if X&2 else 'quadratic' if any(X&~a==0 for a in allowed) else 'exception'
        count[kind,size]+=1
        assert decide(forms[8],H0,set().union(*(parts[i] for i in range(n) if X>>i&1)))==kind
        assert decide(forms[8],H0,generators[X])==kind
        for j in range(1,n):
            if X>>j&1:continue
            if slots[j][1]=={0} and not any(X>>i&1 and T[i][j] for i in range(n)):continue
            Y=add(X,1<<j)
            if Y not in seen:generators[Y]=generators[X]+[min(parts[j])];seen.add(Y);todo.append(Y)
    print('reachable closed sets',len(seen),sorted(count.items()))
    assert sum(v for (k,n),v in count.items() if k=='exception')==count['exception',45]==6
    # Dimension-free subset arithmetic, through graph size 258.
    for m in range(10,259,4):
        for k in range(4,m//2+1,2):
            x=set(range(k));y=set(range(3,k+3))
            assert len(x&y)%2 and len(x^y)==6 and max(y)<m
        x=set(range(6))
        while len(x)<m-4:
            y={min(x)}|set(sorted(set(range(m))-x)[:5])
            assert len(x&y)==1
            x^=y
        assert m-len(x)==4
    print('PASS subset construction at 63 graph sizes')
if __name__=='__main__':census()

"""Certify matching from complementary calls. No prior calibration of the interstage map."""
from audit import *
from routing import modes,run
def compute(R):
    n=len(R);u=(1<<n)-1
    I=axes(n); A=table(R);S=close(A,I)
    fs=[F for F in orthos(n) if set(F)<=S and close(A,F)==S]
    base=list(range(1,u//2+1))
    positive=[x for x in base if A.index(x) in S and A.index(u^x) in S]
    PP={x:[tuple(MA(F,x,y) for y in I) for F in fs] for x in base}
    # Collision relation on all unordered frame pairs. Each bit is a pair of distinct frames.
    def collisions(x):
        d={};bad=0
        for j,t in enumerate(PP[x]):
            for i in d.get(t,[]):bad|=1<<(j*(j-1)//2+i)
            d.setdefault(t,[]).append(j)
        return bad
    diff=[v^w for F in fs for v,w in combinations(F,2)]
    diff=sorted(set(diff))
    blind={x:sum(dot(x,v)<<j for j,v in enumerate(diff)) for x in base}
    col={x:collisions(x) for x in base}
    def cost(menu,mixing):
        for k in range(1,5):
            good=[]
            for panel in combinations(menu,k):
                if mixing:
                    active=-1
                    for x in panel:active&=blind[x]
                    if active:continue
                a=-1
                for x in panel:a&=col[x]
                if not a:good.append(panel)
            if good:return dict(price=k,minimums=len(good),examples=good[:5])
        raise AssertionError('no cover')
    table0=[cost(choices,m) for m in (False,True) for choices in (base,positive)]
    test=(1,2,4,8) if n==6 else (3,68,71)
    assert list(test)==sorted(test) and set(test)<=set(positive)
    assert len({tuple(PP[x][j] for x in test) for j in range(len(fs))})==len(fs)
    assert all(any(dot(v,x)==0 for x in test) for v in diff)
    assert len(test)==table0[-1]['price']
    for tag,(F,G,D) in modes(n).items():
        obs=[any(run(F,G,D,x,y)^run(F,G,D,u^x,y)^y for y in I) for x in test]
        assert any(obs)==(tag not in ('axes','rival'))
        if tag=='extra' and n==8:assert obs==[False,False,True]
    pairs=[[A.index(x),A.index(u^x)] for x in test]
    print('Return certificates',n,'eligible selectors',len(positive),'(known unit / unknown routing) x (any / positive)',[(p['price'],p['minimums']) for p in table0])
    print('No unit',test,'launch pairs',pairs)
    return dict(n=n,menu=positive,counts=table0,selectors=test,inputs=pairs)
if __name__=='__main__':put('coupling',[compute(R) for R in [small,big]])

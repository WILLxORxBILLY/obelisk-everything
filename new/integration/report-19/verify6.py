"""Exact fixed terminal pricing on the rank-six orbit. Pure incidence certificate."""
from audit import *
from collections import Counter
PANELS={
1:[(3,13,21),(4,11,19),(5,11,18)],
3:[(1,10,18),(2,12,21),(4,9,17),(6,11,17),(7,9,19),(7,11,19)],
5:[(1,10,22),(2,9,21),(3,13,21),(4,9,17),(4,11,18),(5,10,19),(6,11,17),(7,8,19),(7,11,18)],
6:[(1,10,22),(2,9,21),(3,13,16),(3,13,21),(4,9,17),(4,11,18),(5,10,19),(6,11,17),(7,8,19),(7,11,18)],
7:[(1,10,22),(2,9,17),(3,5,25),(3,13,21),(4,10,18),(5,9,16),(5,10,19),(6,11,17),(6,11,18),(7,8,17),(7,9,19),(7,11,18)]
}
def price(t):return max(3,5*(2*t+1)//3+1)
def panel(t):
    d=2*t+1
    j=1 if d==1 else (d-3)%6+3
    return PANELS[j]+PANELS[6]*((d-j)//6)
def main():
    L=list(frames(6));A=axes(6);assert L[0]==A
    rivals=L[1:];J=[63^a for a in A];assert set(rivals[-1])==set(J)
    assert all(len(set(E)&set(A))==2 for E in rivals[:15])
    assert all(1 in E for E in rivals[:5])
    def supp(q):return sum((cubic(E,*q)^cubic(A,*q))<<j for j,E in enumerate(rivals))
    cols={}
    for q in combinations(range(1,32),3):cols.setdefault(supp(q),q)
    assert len(cols)==156 and 0 in cols
    bins=Counter()
    for w in cols:
        a,b,c=(w&32767).bit_count(),(w>>15&32767).bit_count(),w>>30
        assert a+5*c<=12 and (w&31).bit_count()%2==0
        bins[a,b,c]+=1
    assert all((v|w)<(1<<31)-1 for v in cols for w in cols)
    weights={}
    for d,P in PANELS.items():
        weights[d]=[sum((supp(q)>>j)&1 for q in P)for j in range(31)]
        assert min(weights[d])==d
    for t in range(101):
        P=panel(t)
        assert len(P)==price(t)
    # Actual scalar panel after changing to each possible candidate chart.
    for F in L:
        for d,P in PANELS.items():
            Q=[tuple(mix(F,x)for x in q)for q in P]
            table=[sum(cubic(E,*q)!=cubic(F,*q)for q in Q) for E in L if E!=F]
            assert sorted(table)==sorted(weights[d])
    data=dict(prices=[[t,price(t)] for t in range(101)],panels=PANELS,weights=weights,frames=rivals,counts=[[*g,k] for g,k in sorted(bins.items())],
              columns=[[w,*q]for w,q in cols.items()])
    print('Rank-six terminal test',data['counts'],'weights',[(d,min(v))for d,v in weights.items()],'all 32 charts')
    save('verify6',data)
if __name__=='__main__':main()

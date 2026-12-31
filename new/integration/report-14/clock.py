"""Exact finite divisibility games. A dual cover is one or two actual return times."""
from itertools import combinations
from math import lcm
from streams import save
def prove(K):
    sets=[]
    for t in range(1,K+1):
        for S in combinations(range(1,K+1),t):
            if sum(S)>K:continue
            cover=next((a for r in (1,2) for a in combinations(range(1,K+1),r)
                         if all(any(k%j==0 for k in a) for j in S)),None)
            assert cover
            assert (len(cover)==1)==(lcm(*S)<=K)
            sets.append([S,cover])
    u=next((S for S,a in sorted(sets,key=lambda z:sum(z[0])) if len(a)==2),None)
    if u:
        assert len(u)==2 and all(sum(int(k%j==0) for j in u)<=1 for k in range(1,K+1))
    limit=sum(u) if u else K+1
    return dict(dual=sets,third=u,thirdSize=limit,exact=K+1)
def run():
    tests={str(k):prove(k) for k in range(1,13)}
    assert tests['6']['thirdSize']==7 and tests['10']['thirdSize']==7
    assert sorted((i-j)%7 for i in (0,1,3) for j in (0,1,3) if i!=j)==list(range(1,7))
    # Squared overlap numerator reduction modulo 1+x+...+x^6.
    for k in range(7):
        counts=[0]*7
        for i in (0,1,3):
            for j in (0,1,3):counts[k*(i-j)%7]+=1
        assert [x-counts[-1] for x in counts]==[9 if k==0 else 2]+[0]*6
    save('clocks',tests)
    print(sum(len(v['dual']) for v in tests.values()),'finite classical supports with exact dual plays, seven root-of-unity tests')
if __name__=='__main__':run()

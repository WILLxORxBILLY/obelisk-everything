from itertools import combinations
def B(x,y):
    return bin(x & y).count('1')%2
def T(q,x):
    return x^q if B(q,x) else x
for r in range(2,18,2):
    X=[1+(1<<i) for i in range(1,r+1)]
    S={a^b for a,b in combinations(X,2)}
    assert len(S)==r*(r-1)//2
    assert {T(q,X[0]) for q in S}|{X[0]}==set(X)
    for q in S:
        assert sum(T(q,x)!=x for x in X)==2
        for x in X:
            assert T(q,T(q,x))==x
            for z in X:
                assert B(T(q,x),T(q,z))==B(x,z)
    print(r, "targets",len(S),"controllers PASS")

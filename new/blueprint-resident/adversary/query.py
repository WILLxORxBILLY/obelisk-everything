from itertools import combinations, permutations
from functools import reduce
from operator import xor
N=6
K=range(6)
E=[1<<i for i in K]
T=list(combinations(range(5),3))
def tf(d):
    m=[[1<<i if i==j else 0 for j in K] for i in K]
    for t,tri in enumerate(T):
        if d>>t&1:
            for tup in combinations((*tri,5),3):
                for i,j,k in permutations(tup):
                    m[i][j]^=1<<k
    return m
def apply(M,y):
    return reduce(xor,(M[i] for i in K if y>>i&1),0)
def mult(m,x):return [apply(col,x) for col in m]
def defect(m,x):
    M=mult(m,x)
    return [apply(M,y)^y for y in M]
def passed(d):
    m=tf(d)
    return not any(any(defect(m,x)) for x in E)
def slots(m):
    return [v for v in range(1,32) if any(defect(m,v))]
Q=[[3,4,8],[21,3,12]]
B=[36,20,11,4,2,1]
PP=[(18,12,33),(12,32,16)]
TP=[(1,2,32),(4,8,16),(18,1,32)]
def ambient(query):return [apply(B,i) for i in query]
def answer(m,x,y,z):
    M=mult(m,x)
    u=apply(M,y);v=apply(M,u)
    return [u,v,((u^v)&z).bit_count()%2]
def majority(A):return sum(int((A&sum(E[i] for i in t)).bit_count()>=2)<<p for p,t in enumerate(T))
def frames():
    z={}
    for c in (0,63):
        for q in [0]+[v for v in range(64) if v.bit_count()==4]:
            f=[i^q if i&q else i for i in E]
            f=[v^c for v in f]
            d=0
            for k,t in enumerate(T):
                mask=sum(E[i] for i in t)
                d|=(sum(v&mask==mask for v in f)%2)<<k
            M=tf(d)
            for i in K:
                for j in K:
                    assert M[i][j]==reduce(xor,(v for v in f if v&E[i] and v&E[j]),0)
            assert d not in z
            z[d]=f
    return z
def enumerate_rows():
    F=frames()
    maj={majority(A):A for A in range(64) if A.bit_count()==3}
    assert len(maj)==20 and not set(maj)&set(F)
    rows=[]
    for d in range(1024):
        m=tf(d);basis=passed(d)
        assert basis==(d in F or d in maj)
        if not basis:continue
        A=maj.get(d,0)
        for x in range(64):
            assert apply(mult(m,x),x)==x and apply(mult(m,x),63)==x
            if A:
                def even(a):return (x&a)^(a if (x&a).bit_count()%2 else 0)
                u,v=even(A),even(63^A)
                assert defect(m,x)==[(u*bool(v&w))^(v*bool(u&w)) for w in E]
            else:assert not any(defect(m,x))
        w=[answer(m,*q) for q in Q]
        h=[answer(m,*ambient(q)) for q in PP]
        t=[answer(m,*ambient(q)) for q in TP]
        assert sum(i[2] for i in w)==sum(i[2] for i in h)==int(bool(A))==int(any(i[2] for i in t))
        rows.append(dict(d=d,A=A,valid=not A,witness=w,positive=h,repair=t))
    return rows
def panel():
    return dict(queries=Q,positive_ambient=PP,repair_ambient=TP,rows=enumerate_rows())
if __name__=='__main__':
    import json
    print(json.dumps(panel(),indent=1))

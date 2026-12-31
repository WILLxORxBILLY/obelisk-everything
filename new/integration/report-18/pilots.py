"""All endpoint catalogues modulo common reordering, after the rank test."""
from echo import *
def catalogue(n,u):
    # Transform to G=F+t1^T coordinates (independent of the ordering of F).
    E=[1<<j for j in range(n)]
    labels=E+[u]
    out=[]
    for Q in itertools.combinations(labels,n):
        if len({evalcols(Q,v) for v in range(1<<n)})!=2**n:continue
        P=[]
        for i in range(n):
            matches=[v for v in labels if all(parity(v&w)==(i==k) for k,w in enumerate(Q))]
            if not matches:break
            assert len(matches)==1
            P+=matches
        if len(P)==n:
            assert all(add(p for p,q in zip(P,Q) if q&e)==e for e in E)
            out.append([Q,P])
    assert len(out)==1+2*(u.bit_count()==2)
    return out
def audit():
    fixtures=[]
    for n in [6,8]:
        frames,cols,inv,B,T,raw=bank(n)
        t=inv[(1<<n)-1]
        for F in frames:
            a=sum(parity(t&v)<<j for j,v in enumerate(F))
            assert evalcols(F,a)==t
            assert len(catalogue(n,a))==1
            fixtures.append([n,a,a.bit_count()])
            # Paired response on each individual path, including nontraversal
            for v,w,y in itertools.product(F+[0],F+[0],[1<<i for i in range(n)]):
                z=T(v,y)
                assert T(w,T(t,z))^T(w,z)==(t^w)*B(t^v,y)
    # Minimal rank-two ambiguity, t=3. Compare every possible y.
    def turn(a,x):return x^((parity((((a&1)<<1)|(a>>1))&x))*a)
    def run(F,W,x,y):return add(turn(w,turn(x,turn(v,y)))^y for v,w in zip(F,W))
    rows=[]
    for y in range(4):
        a,b=([run(F,W,x,y) for x in (0,3)] for F,W in [([1,2],[1,2]),([0,2],[1,0])])
        assert a[0]^a[1]==b[0]^b[1]
        if y:assert b[0]!=a[0]
        rows.append([y,a,b])
    counts=[]
    for n in range(2,11,2):
        r=[len(catalogue(n,u)) for u in range(1,1<<n)if not parity(u)]
        counts.append([n,len(r),r.count(1),r.count(3)])
    print('Endpoint audits after rank test',counts,'twins',fixtures,'rank-two paired control',rows)
    return dict(twins=fixtures,counts=counts,exception=rows)
if __name__=='__main__':save('pilots',audit())

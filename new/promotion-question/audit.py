"""Independent count of all positive product functions and the cost of program retention."""
from study import *
def retention(M):
    D=[sum(x<<i for i,x in enumerate(row))for row in M.B]
    codes={}
    functions=set()
    for a,b in it.combinations(M.V,2):
        if not M.B[a][b]:continue
        h=a^b
        f=D[a]&D[b]
        assert f==D[a]&~D[h]
        assert f.bit_count()==1<<(M.r-2)
        # Delete the high bit of h to choose one representative, then
        # delete a pivot for the equation B(a,h) = 1. Reconstruct both.
        j=1<<(h.bit_length()-1)
        x=a if not a&j else b
        k=next(i for i in M.E if i!=j and M.B[h][i])
        F=[i for i in M.E if i!=j and i!=k]
        v=sum(int(bool(x&i))<<l for l,i in enumerate(F))
        code=(h<<(M.r-2))|v
        u=sum(i*((v>>l)&1)for l,i in enumerate(F))
        y=u^(k*(1^M.B[h][u]))
        assert {y,y^h}=={a,b}
        assert code not in codes and f not in functions
        codes[code]=f;functions.add(f)
    assert len(codes)==(2**M.r-1)*2**(M.r-2)
    print('Rank',M.r,'programs',len(codes),'fixed-length bits',(len(codes)-1).bit_length())
    return [len(codes),(len(codes)-1).bit_length()]
def checkThree():
    # How often can one linear reader answer simultaneously?
    B=small.B
    F=[B[1][x]*B[2][x]for x in small.V]
    for k in range(5):
        for S in it.combinations(small.V,k):
            a=[c for c in small.V if all(B[c][x]==F[x]for x in S)]
            assert bool(a)==(not {1,2,3}.issubset(S))
def nativeGate():
    B=small.B;P=lambda x,y:x*B[x][y]
    rows=[]
    for x,y,z in it.product(small.V,repeat=3):
        u=P(x,y);v=P(y^z,u);w=P(z^v,u)
        assert w^v==B[x][y]*z
        rows.append([x,y,z,u,v,w,w^v])
    return rows
if __name__=='__main__':
    checkThree()
    save('audit',dict(retention=[retention(m)for m in (small,four,cube)],gate=nativeGate()))

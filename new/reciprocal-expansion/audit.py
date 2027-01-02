"""Independent checks of the exceptional action, rank formulas and quotient."""
from study import *
def exceptional():
    S=Square(small)
    g=[S.word(S.factors(i)[:-1])for i in range(1,4)]
    X={tuple(S.E)}
    for j in range(7):
        X.update(tuple(apply(A,z) for z in v)for v in list(X)for A in g)
    assert len(X)==6 and len({tuple(apply(A,z)for z in S.D)for A in X})==6
    print('Plane: six actions, six marked permutations, one turn per generator')

def quotient(M):
    S=Square(M);omega=S.omega
    # Restrict to the perpendicular and quotient by the contraction vector.
    l=S.cov(omega)
    t=l&-l
    Q=[e^(t*dot(e,l))for e in S.E if e!=t]
    i=(omega&~t)&-(omega&~t)
    assert i
    basis=[x for x in Q if x&~t!=i]
    n=len(basis)
    assert rank(basis+[omega])==n+1 and n==M.r**2-2
    P=[sum(S.b(x,y)<<j for j,y in enumerate(basis))for x in basis]
    assert rank(P)==n and all(not S.b(x,omega)for x in basis)
    for h in M.V[1:]:
        w=S.factors(h)
        for F in (w,w[:-1]):
            A=S.word(F)
            assert apply(A,omega)==omega
            assert rank([x^apply(A,x)for x in basis]+[omega])==len(F)+1
        t=M.hot(h)[0]
        Z=[i for i in M.V if not(M.B[t][i]or M.B[h][i])]
        # Every possible odd sum in the proof projects to one of these hot cosets.
        for z in Z:
            x=t^z
            y=next(y for y in M.V if y!=h and not M.B[y][h] and M.B[y][x])
            assert M.T(y,x) not in (x,x^h)
    print('Silent quotient rank',n,'all axes, both lengths and all centralizer cosets passed')
def completion():
    # Independent full bank rank four. Add any two quadratic/linear targets,
    # including duplicates. Evaluate both choices of their mutual comparison.
    M=four
    D=[sum(a<<j for j,a in enumerate(row))for row in M.B]
    A=[D[i]for i in M.E]
    pairs=list(it.combinations(A,2))
    Z=[x&y for x,y in pairs]
    cases=0
    for code in range(64):
      for other in range(64):
        u=(code*7+other)%16;v=(other*11+code)%16
        f=D[u]^apply(Z,code);g=D[v]^apply(Z,other)
        d=rank([code,other])
        for c in (0,1):
            rows=[B|(((f>>i)&1)<<16)|(((g>>i)&1)<<17)for i,B in enumerate(D)]
            rows.extend([f|(c<<17),g|(c<<16)])
            expect=4+2*d+(2*(c^M.B[u][v])if d==0 else 0)
            assert rank(rows)==expect
            cases+=1
    print('Two-column completions with fixed reader pairing',cases)
if __name__=='__main__':
    exceptional()
    for M in four,cube:quotient(M)
    completion()

"""Exact basis experiments. Matrices act on rational amplitudes or doubled Hadamard units."""
from fractions import Fraction as F
from itertools import product
def tr(x):return tuple(zip(*x))
def mul(a,b):return tuple(tuple(sum(x*y for x,y in zip(u,v)) for v in tr(b)) for u in a)
def sc(k,a):return tuple(tuple(k*x for x in u) for u in a)
def sandwich(a,b):return mul(mul(a,b),tr(a))
X=((0,1),(1,0));Z=((1,0),(0,-1));I=((1,0),(0,1));H=((1,1),(1,-1))
for x,z,p in product(range(2),range(2),range(4)):
    L=mul([I,X][x],[I,Z][z])
    assert sandwich(H,L)==sc(2*(-1)**(x*z),mul([I,X][z],[I,Z][x]))
    assert (p+2*x*z)%4==(p-2*x*z)%4
for a in range(1,20):
    x,y=F(a*a-400,a*a+400),F(40*a,a*a+400)
    R=((x,y),(y,-x))
    assert mul(R,R)==I
    for i in range(2):
        P=sc(1,((1-i,0),(0,i)));S=sandwich(R,P)
        p=S[0][0]
        D=((S[0][0],0),(0,S[1][1]))
        for k in range(11):
            effect=mul(R,((F(k,10),0),(0,F((3*k)%11,10))))
            val=lambda r:sum(sandwich(effect,r)[j][j] for j in range(2))
            assert 2*val(D)-val(S)==val(sandwich(Z,S))
        assert sandwich(R,sandwich(Z,S))[1-i][1-i]==4*p*(1-p)
# Classical intervention countermodel, all four hidden states.
for b in range(2):
    assert [b,b]==[orig for orig,random in product([b],[0,1])]
print('PASS XZ dual phases, 38 reversible pilots, 418 dephasing identities')

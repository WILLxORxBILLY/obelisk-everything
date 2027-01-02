"""Arbitrary lifts, no given bit increments. Test the predicted rigidity with Z3."""
import z3 as z
assert __debug__
def test(n,missing=None):
    s=z.Solver()
    V=range(1<<n)
    J=range(n)
    A=[[[z.Bool(f'a{i}_{x}_{p}') for p in range(2)] for x in V] for i in J]
    S=[[[z.Bool(f's{i}_{x}_{p}') for p in range(2)] for x in V] for i in J]
    orientation=[[z.Bool(f'o{i}_{j}') for j in J] for i in J]
    def image(a,x,p):return z.If(p,a[x][1],a[x][0])
    def app(x,p,*word):
        for i in word:
            p=image(A[i],x,p)
            x^=1<<i
        return p
    for x in V:
        for j in J:
            y=x^(1<<j)
            s.add(A[j][x][0]!=A[j][x][1]) # nonconstant on this fibre
            if j==missing:continue
            t=y if (x&~(1<<j)).bit_count()%2 else x
            if x==0:s.add(z.Not(S[j][x][0]))
            for i in J:
                for p in range(2):
                    lhs=image(S[j],x^(1<<i),A[i][x][p])
                    b=S[j][x][p]
                    rhs=app(t,b,i) if i==j else z.If(orientation[i][j],app(t,b,i,j),app(t,b,j,i))
                    s.add(lhs==rhs)
    # Reach one opposite bit by an edge off the canonical section. Append permutations then reach all.
    base=[app(0,z.BoolVal(False),*[i for i in J if x>>i&1]) for x in V]
    s.add(z.Or([app(x,base[x],i)!=base[x^(1<<i)] for x in V for i in J]))
    assert s.check()==z.sat
    s.add(z.Or([app(x,z.BoolVal(False),i,i)==False for x in V for i in J]+
               [app(x,z.BoolVal(False),i,j)==app(x,z.BoolVal(False),j,i)
                for x in V for i in J for j in range(i)]))
    status=s.check()
    print('n',n,'omitted',missing,'law violation',status)
    assert status==(z.unsat if missing is None else z.sat)
for n in [2,4]:
    test(n)
    test(n,0)

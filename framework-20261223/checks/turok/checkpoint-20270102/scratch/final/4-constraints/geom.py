"""Second-order action of full quadratic gravity, from the metric itself.  Signature (+,-,-,-)."""
import sympy as sp
t,x,y,z,e=sp.symbols('tau x y z epsilon'); X=(t,x,y,z)
def curv(d):                                   # d = diagonal metric; returns sqrt|g|, R, Riem^2-2Ric^2+R^2/3 exactly
    n=4; d=[sp.sympify(k) for k in d]; gi=[1/k for k in d]
    G=[[[0]*n for _ in range(n)] for _ in range(n)]
    for a in range(n):
        for b in range(n):
            for c in range(n):
                s=0
                if a==c: s+=sp.diff(d[a],X[b])
                if a==b: s+=sp.diff(d[a],X[c])
                if b==c: s-=sp.diff(d[b],X[a])
                G[a][b][c]=gi[a]*s/2
    def Rm(a,b,c,f):
        return sp.diff(G[a][b][f],X[c])-sp.diff(G[a][b][c],X[f])+sum(G[a][c][m]*G[m][b][f]-G[a][f][m]*G[m][b][c] for m in range(n))
    return gi,Rm
def order(expr,k): return sp.simplify(sp.diff(expr,e,k).subs(e,0)/sp.factorial(k))
def build(d,weyl=True):
    gi,Rm=curv(d); n=4; low={}
    Ric=[[0]*n for _ in range(n)]
    up={}
    for a in range(n):
        for b in range(n):
            for c in range(n):
                for f in range(c+1,n):
                    r=Rm(a,b,c,f); up[a,b,c,f]=r; up[a,b,f,c]=-r
    for b in range(n):
        for f in range(n): Ric[b][f]=sum(up.get((a,b,a,f),0) for a in range(n))
    R=sum(gi[a]*Ric[a][a] for a in range(n)); out=[-R]      # sign chosen so that de Sitter has R>0
    if weyl:                                                # Riem, Ric to first order are enough on flat space
        r1={k:order(v,1) for k,v in up.items()}; c1=[[order(Ric[a][b],1) for b in range(n)] for a in range(n)]; g0=[sp.simplify(sp.sympify(k).subs(e,0)) for k in gi]
        R1=sum(g0[a]*c1[a][a] for a in range(n)); d0=[1/k for k in g0]
        Ri2=sum(d0[a]*g0[b]*g0[c]*g0[f]*v**2 for (a,b,c,f),v in r1.items()); Rc2=sum(g0[a]*g0[b]*c1[a][b]**2 for a in range(n) for b in range(n))
        out.append(sp.simplify(Ri2-2*Rc2+R1**2/3))
    return out

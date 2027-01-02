"""Integer matrix families inside the two local matching algebras."""
from four import *
import sympy as sy
from functools import reduce
def idx(p,real,w):
    return (OI if real else UI)[flip(p,w)]
def sign(t):return (-1)**sum(i>j for i,j in combinations(t,2))
def compose(p,q):
    # stack diagrams. Each inner loop contributes the local dimension.
    groups=list(range(12))
    for a,b in list(p)+[(i+4,j+4)for i,j in q]:
        u=groups[a];v=groups[b]
        groups=[u if x==v else x for x in groups]
    ext=groups[:4]+groups[8:]
    loops=len(set(groups)-set(ext))
    r=mp((i,j)for i,j in combinations(range(8),2)if ext[i]==ext[j])
    assert len(r)==4
    return r,loops
@lru_cache(None)
def mul(real,w):
    words=[flip(p,w) for p in (O if real else U)]
    ind={p:i for i,p in enumerate(words)}
    t=np.array([[(ind[r],k)for r,k in [compose(a,b)for b in words]]for a in words])
    return t[:,:,0],t[:,:,1]
def ints(x):
    # rational array, remove positive common factor
    a=np.asarray(x,dtype=object)
    den=lcm(*(int(sy.denom(u))for u in set(a.flat)))
    b=[int(t*den)for t in a.flat]
    k=gcd(*b)
    assert k!=0
    return np.array([v//k for v in b],dtype=np.int64).reshape(a.shape)
def reps(w):
    # irreducibles for the subgroup of permitted permutations of the uncontracted positions
    group=[s for s in S if all((i<w)==(s[i]<w) for i in range(4))]
    one=np.ones((len(group),1,1),dtype=int)
    yield 'p',one
    alt=np.array(list(map(sign,group)))[:,None,None]
    yield 'm',alt
    if w==2:
        a=np.array([sign(g[:2]) for g in group])[:,None,None]
        yield 'x',a;yield 'y',alt*a
    else:
        # differences from the last coordinate span the standard representation
        P=np.array([np.eye(4,dtype=int)[list(g)] for g in group])
        H=np.eye(4,dtype=int)[w:3].T
        H[3]=-1
        yield 'v',H.T@P@H
        if w==0:
            yield 'u',alt*(H.T@P@H)
            matchings=list(match(tuple(range(4))))
            P=np.array([np.eye(3,dtype=int)[[matchings.index(rel(p,g))for p in matchings]] for g in group])
            H=np.array([[1,0],[0,1],[-1,-1]])
            yield 'z',H.T@P@H
@lru_cache(None)
def local(d,real,w):
    # order of real cases independent of the number of conjugated copies
    k=0 if real else w
    grp=[g for g in S if all((i<k)==(g[i]<k)for i in range(4))]
    n=105 if real else 24
    M=np.eye(n,dtype=np.int64)
    def word(p):return M[idx(mp(p),real,w)]
    def allowed(a):return real or a[0]<w<=a[1]
    dual=[p for p in match((0,1,2,3)) if all(map(allowed,p))]
    ends=[p for p in combinations(range(4),2) if allowed(p)]
    fam={}
    if dual:
        fam['d']=np.stack([[word(a+tuple((x+4,y+4)for x,y in b))for b in dual]for a in dual])
    def eq(a,b):
        i,j=[z for z in range(4)if z not in a]
        l,h=[z+4 for z in range(4)if z not in b]
        ab=[a,(b[0]+4,b[1]+4)]
        return (word(ab+[(i,l),(j,h)]),
                word(ab+[(i,h),(j,l)]) if k!=2 else None,
                word(ab+[(i,j),(l,h)]) if real or k==2 else None)
    if ends:
        for f in ('a','b') if k!=2 else ('a',):
            L=[]
            for a,b in product(ends,repeat=2):
                A,Y,C=eq(a,b)
                if k==2:v=d*A-C
                elif f=='a':v=d*(A+Y)-2*C if real else A+Y
                else:v=A-Y
                L.append(v)
            fam[f]=ints(np.array(L).reshape(len(ends),len(ends),n))
    # Solve for the central projector against the lower ideal via the diagram trace metric.
    p=np.array([word(perm(g))for g in grp])
    proj=p[0].copy()
    if fam:
        J,L=mul(real,w)
        lower=[i for i in range(n) if not any(row[i] for row in p)]
        # annihilate every pair insertion by imposing the linear equations
        # P T_ab=0. It suffices to check generators T_ab T_ab^*.
        eqs=[]
        for a in ends:
            j=int(np.argmax(eq(a,a)[0]))
            A=M[J[:,j]]*(d**L[:,j,None])
            eqs.extend(A.T)
        lhs=np.array(eqs)
        G=sy.Matrix(lhs[:,lower]);Y=sy.Matrix(-lhs@proj)
        r=G.row_join(Y).rref()[0]
        assert r[:len(lower),:-1]==sy.eye(len(lower))
        proj=proj.astype(object);proj[lower]=list(r[:len(lower),-1])
        proj=ints(proj)
        assert not (lhs@proj).any()
        P=np.array([proj[np.argsort(J[row.argmax()])] for row in p])
    else:P=p
    for f,T in reps(k):
        fam[f]=ints(np.einsum('gij,gm->ijm',T,P))
    assert sum(len(v)**2 for v in fam.values())==n
    return fam
if __name__=='__main__':
    for r in (True,False):
        for w in range(3):
            f=local(16 if r else 32,r,w)
            print(r,w,{k:(len(v),int(abs(v).max()),np.count_nonzero(v)//len(v)**2) for k,v in f.items()})

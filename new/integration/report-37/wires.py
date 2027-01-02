"""Grams of contracted networks with a specified external permutation type."""
from five import *
import os,sys,time
from scipy import sparse
from math import factorial
def maps(t,w=2,real=True):
    # free endpoints in increasing order
    n=5
    def ok(p):return real or all(i<n-w<=j for i,j in p)
    return [p for S in combinations(range(n),n-t)for p in match(S)if ok(p)]
def words(k):
    # For three open ends use either a symmetric, alternating, or mixed component.
    if k=='d':return [((),1)]
    if k=='i':return [((0,1,2),1)]
    if k=='a':return [((0,1,2),1),((1,0,2),1)]
    if k=='b':return [((0,1,2),1),((1,0,2),-1)]
    if k=='c':return [((0,1,2),1),((2,1,0),-1)]
    return [(g,1 if k=='p' else (-1)**sum(i>j for i,j in combinations(g,2)))for g in permutations(range(3))]
def make(s,k,real,w=2):
    t=1 if k=='d' else 3
    f=maps(t,w,real)
    left=[i if i<5-w else i+5 for i in range(5)]
    right=[(i+5)%10 for i in left]
    idx=s.A if real else s.E
    def glue(x,y,p):
        a=[i for i in range(5)if not any(i in e for e in x)]
        b=[i for i in range(5)if not any(i in e for e in y)]
        return idx[pairs(rel(x,left)+rel(y,right)+tuple((left[u],right[b[p[j] if p else 0]])for j,u in enumerate(a)))]
    return [(np.array([[glue(x,y,p)for y in f]for x in f]),h)for p,h in words(k)]
def Lmaps(s):
    @lru_cache(None)
    def pre(k,i,w):return make(s,k,i<2,w)
    def compute(key,w=2):
        M=[pre(k,i,w)for i,k in enumerate(key)]
        return M
    return compute
def canon(key,w=2):
    # quotient by copy permutations when dangling ends are symmetrized
    f=[maps(1 if k=='d'else 3,w,i<2)for i,k in enumerate(key)]
    shape=tuple(map(len,f))
    y=np.indices(shape,dtype=np.int32).reshape(4,-1)
    if 'c'in key or 'i'in key or 'a'in key[:2] or 'b'in key[:2]:return y
    unique=np.arange(y.shape[1])
    for g in permutations(range(5)):
        if any(g[i]>=5-w for i in range(5-w)):continue
        z=np.array([np.array([t.index(rel(q,g))for q in t])[x]for t,x in zip(f,y)])
        unique=np.minimum(unique,np.ravel_multi_index(z,shape))
    return y[:,np.unique(unique)]
def addr(s,M,Y,Z):
    for group in product(*M):
        a,b,e,q=[V[y[:,None],z[None,:]] for y,z,(V,h) in zip(Y,Z,group)]
        yield s.idx(a,b,e,q),int(np.prod([h for V,h in group]))
def probe(s,M,Y,v):
    B=np.zeros((Y.shape[1],)*2,dtype=v.dtype)
    for x,h in addr(s,M,Y,Y):B+=v[x]*h
    return B
def columns(A,pr=1000003):
    # modular basis of independent columns via FLINT
    import flint
    Z=flint.nmod_mat((A%pr).tolist(),pr)
    T,k=Z.rref()
    a=np.array(T.tolist()[:k],dtype=np.int64)
    return np.argmax(a!=0,axis=1)if k else np.array([],dtype=int)

"""Exact binary compiler. Rows/columns are integers with bit zero first.
The metered algorithms are specified in Proof.md. Python integers are convenient
finite controls, not unit-cost gates. Input W is a list of r-bit columns."""
from itertools import combinations,product

def bits(v):
    while v:
        j=v&-v
        yield j.bit_length()-1
        v^=j
def axes(r):return [1<<i for i in range(r)]
def xor(xs):
    z=0
    for v in xs:z^=v
    return z
def dot(x,y):return (x&y).bit_count()%2
def combine(w,x):return xor(w[i] for i in bits(x))
def coords(w,x):return sum(dot(v,x)<<i for i,v in enumerate(w))
def gram(w):return [coords(w,x) for x in w]
def trans(w,r):return [coords(w,x) for x in axes(r)]
def mul(w,x,y):return combine(w,coords(w,x)&coords(w,y))
def need(p,s):
    if not p:raise Reject(s)
class Reject(ValueError):pass

def basis(w,limit=None):
    piv={};out=[]
    for v in w:
        x=v
        while x:
            i=x.bit_length()
            if i not in piv:
                need(limit is None or len(out)<limit,"rank")
                piv[i]=x;out.append(v);break
            x^=piv[i]
    return out
def compress(w):
    piv={};k=0;out=[]
    for x in w:
        z=0
        while x:
            i=x.bit_length()
            if i not in piv:piv[i]=x,1<<k;k+=1
            a,b=piv[i];x^=a;z^=b
        out.append(z)
    return out,k

def finish(v,d):
    # Split the restricted multiplication into simultaneous image/kernel spaces.
    L=basis(v)
    need(len(L)==d,'span')
    cells=[L] if d else []
    for x in L:
        new=[]
        for cell in cells:
            a=[mul(v,x,y) for y in cell]
            b=[y^z for y,z in zip(cell,a)]
            children=[q for q in [basis(a),basis(b)] if q]
            new+=children
        need(sum(map(len,new))==d,'split')
        cells=new
    need(len(cells)==d,'line')
    f=[cell[0] for cell in cells]
    need(gram(f)==axes(d),'orthogonal')
    for i,x in enumerate(f):
        for j,y in enumerate(f):
            need(mul(v,x,y)==(x if i==j else 0),'multiplication')
    return f

def compile_table(r,w,G,log=None):
    """Exact same-word Gram table required. No true-frame promise."""
    m=len(w);s=m-r
    need(s>=0,'width')
    bound=s+(7*s//6 if s>=6 else 0)
    e=[u^(1<<i) for i,u in enumerate(G)]
    cover=0;k=0
    for i,row in enumerate(e):
        if cover>>i&1:continue
        edge=row&~cover
        if edge:
            k+=1;need(k<=bound,'matching')
            cover|=(1<<i)|(edge&-edge)
    X=list(bits(cover))
    V=[w[i] for i in X]
    small,a=compress(V)
    # residual contraction vanishes iff its small coefficient matrix vanishes
    keep=[];bad=[];mask=0
    for i in range(m):
        if cover>>i&1:continue
        form=[0]*a
        for j,v in zip(X,small):
            if G[i]>>j&1:
                for h in bits(v):form[h]^=v
        if any(form):bad.append(i)
        else:keep.append(w[i]);mask|=1<<i
    need(len(bad)<=bound and len(keep)<=r,'residual')
    Y=X+bad
    v=[w[i]^combine(w,G[i]&mask) for i in Y]
    if log is not None:log.update(cover=len(X),bad=len(bad),kept=len(keep),dimension=r-len(keep))
    return keep+finish(v,r-len(keep))

def orthogonal_instance(A,B,C):
    # Hyperbolic pairs (3,6) plus the fixed line 7 on disjoint triples.
    n=len(A);m=3*n
    L=axes(m);R=axes(m)
    for i in range(n):
        L[n+i]^=A[i];L[2*n+i]^=(B[i]<<n)^C[i]
        R[n+i]^=A[i];R[2*n+i]^=B[i]<<n
    D=trans(R,m)
    w=[]
    for i in range(m):
        u=xor(3<<(3*j) for j in bits(L[i]))
        v=xor(6<<(3*j) for j in bits(D[i]))
        f=7<<(3*i)
        w.extend([v^f,u^v^f,u^f])
    return w

def projection_check(w,r,E):
    """ONLY if WW^t=I has already been established independently."""
    s=len(w)-r;rows=basis(E,s)
    need(len(rows)==s,'rank')
    need(all(combine(w,u)==0 for u in rows),'kernel')
    need(all(coords(E,u)==u for u in rows),'projector')
    need(E==trans(E,len(w)),'symmetry')

def candidate_gram(w,r):
    from sketch import estimate
    m=len(w);s=m-r;need(s>=0,'width')
    b=s+(7*s//6 if s>=6 else 0)
    if not b:return axes(m)
    return [x^y for x,y in zip(axes(m),estimate(w,r,b))]

def compile_words(r,w,*,calibrated=False,mmv=None):
    G=candidate_gram(w,r)
    if calibrated:
        projection_check(w,r,[x^y for x,y in zip(G,axes(len(w)))])
    else:
        if mmv is None:raise ValueError('provide an exact matrix-product verifier')
        need(mmv(trans(w,r),w,G),'matrix product')
    return compile_table(r,w,G)

def compile_blocks(r,w,G,t):
    """Exact for the conjunction of frame and post-cancellation local cap t.
    G must be the actual Gram. Reference implementation uses integer masks."""
    # Cancel on a working copy only. Keep surviving original indices.
    parity={}
    for i,x in enumerate(w):
        if x:
            if x in parity:del parity[x]
            else:parity[x]=i
    live=sum(1<<i for i in parity.values())
    b=t+(7*t//6 if t>=6 else 0)
    need(sum((G[i]&live).bit_count() for i in bits(live))<=(1+4*b)*len(parity),'edges')
    groups=[]
    while live:
        todo=live&-live
        live^=todo;J=[]
        while todo:
            i=(todo&-todo).bit_length()-1
            J.append(i);todo^=1<<i
            q=G[i]&live;todo|=q;live^=q
        g=[sum((G[i]>>j&1)<<k for k,j in enumerate(J)) for i in J]
        X=0
        for i,row in enumerate(g):
            if X>>i&1:continue
            e=(row^(1<<i))&~X
            if e:X|=(1<<i)|(e&-e)
            need(X.bit_count()<=2*b,'local cover')
        R=((1<<len(J))-1)^X
        schur=[(g[i]^combine(g,g[i]&R))&X for i in bits(X)]
        d=R.bit_count()+len(basis(schur))
        need(len(J)-d<=t,'local excess')
        groups.append((d,J,g))
    need(sum(d for d,_,_ in groups)==r,'global span')
    return [u for d,J,g in groups for u in compile_table(d,[w[i] for i in J],g)]

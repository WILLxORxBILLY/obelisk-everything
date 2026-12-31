"""Generic transfer spaces of a finite forced support. Rational functions and real-root isolation."""
from edge import *
from predict import components
import sympy as S
z,t=S.symbols('z t')
def realparts(u):
    # Only signs matter. Multiply by the positive squared denominator.
    n,d=S.fraction(S.cancel(u.subs(z,(1+S.I*t)/(1-S.I*t))))
    e=S.expand(n*d.subs(S.I,-S.I))
    return (
        S.Poly(e.coeff(S.I,0),t,domain='QQ'),S.Poly(e.coeff(S.I,1),t,domain='QQ'))
def transfer(labels,E,part):
    arcs=[(v,w) for v in part for w in E[v] if w in part]
    D=S.Matrix([[int(w==j)-z*int(v==j) for v,w in arcs] for j in part])
    Z=S.Matrix([[labels[v][i] for v,w in arcs] for i in [0,1]])
    L=D.nullspace()
    cols=[(S.cancel(a),S.cancel(c)) for a,c in (Z*v for v in L)]
    a,c=next(((a,c) for a,c in cols if a!=0 or c!=0),(0,0))
    if any(S.cancel(a*y-c*x)!=0 for x,y in cols):return 'plane'
    if a==0:return 'A'
    if c==0:return 'C'
    return S.cancel(a/c)
def cr(a,b):return a[0]*b[1]-a[1]*b[0]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def viable(d,vs):
    v=(-d[0],-d[1])
    if any(cr(v,a)==0 and dot(v,a)>0 for a in vs):return True
    return any(cr(a,b)>0 and cr(a,v)>=0 and cr(v,b)>=0 for a in vs for b in vs)
def cells(ratios):
    lines=[realparts(u) for u in ratios]
    if not lines:return []
    P=S.Poly(t,t)
    for a in lines:
        for b in lines:
            for q in [cr(a,b),dot(a,b)]:
                if not q.is_zero:P=P.lcm(q)
    eps=S.Rational(1,128)
    while True:
        roots=P.sqf_part().intervals(eps=eps)
        if all(b[0][1]<a[0][0] for b,a in zip(roots,roots[1:])):break
        eps/=2
    # Open t-intervals avoiding every zero. One sample per sign cell.
    gaps=[(b[0][1],a[0][0]) for b,a in zip(roots,roots[1:])]
    gaps.insert(0,(roots[0][0][0]-1,roots[0][0][0]))
    gaps.append((roots[-1][0][1],roots[-1][0][1]+1))
    out=[]
    for a,b in gaps:
        assert a<b
        out.append((a,b,[tuple(f.eval((a+b)/2) for f in v) for v in lines]))
    return out
def classify(labels,E):
    p=list(components(E))
    # A flow on an n-vertex component has a nonzero n by n pivot of degree <=n.
    # Augmenting by either or both label rows never increases the degree beyond n.
    bmax=max([1]+[2*len(j)**2 for j in p])
    w=[transfer(labels,E,s) for s in p]
    meta=dict(spaces=list(map(str,w)),vertices=list(map(len,p)))
    if 'plane' in w:return dict(meta,status='unbounded relaxation',plane=w.index('plane'))
    ids=[j for j,x in enumerate(w) if not isinstance(x,str)]
    grid=cells([w[i] for i in ids])
    rem=list(range(len(ids)));drops=[]
    while rem:
        for a,b,v in grid:
            lost=[i for i in rem if not viable(v[i],[v[j] for j in rem])]
            if not lost:continue
            width=(b-a)/(4*(1+max(abs(a),abs(b))**2))
            # Conservative primitive-root bound. n > (16/width)^4 suffices.
            bound=int(S.ceiling((16/width)**4))
            drops.append(dict(indices=[ids[i] for i in lost],interval=[str(a),str(b)],bound=bound))
            bmax=max(bmax,bound)
            rem=[i for i in rem if i not in lost]
            break
        else:return dict(meta,status='unbounded relaxation',core=[ids[i] for i in rem],drops=drops)
    return dict(meta,status='bounded',maxOrderOfMode=bmax,drops=drops)

T=list(product((-1,1),repeat=3))
good=[14,1,-9,0,8,2,-2,-5,-6,-4,4,-2,3,0,-2,4,-14,-14,4,-2,0]
bad=[7,1,2,0,-1,0,2,2,0,-2,2,2,1,0,2,0,2,2,0,2,0]
def cert(r,x):
    # Includes AC' and CA' after the ten public coordinates, followed by vertex potentials.
    slopes=r[1:11];slopes[0]+=r[11]+r[12]
    assert r[0]+sum(s*t for s,t in zip(slopes,x))==0
    def price(i,j):
        a,c,b=T[i];u,v,w=T[j]
        return sum(t*s for t,s in zip(r,[1,*edge(a,c,b,u,v,w),a*v,c*u]))+r[13+i]-r[13+j]
    assert min(price(i,j) for i,j in product(range(8),repeat=2))==0
    return {i:[j for j in range(8) if not price(i,j)] for i in range(8)}
def paths(E,n):
    v=[(i,) for i in E]
    for j in range(n-1):v=[(*w,u) for w in v for u in E[w[-1]]]
    return v
def common(E,n):
    v=paths(E,n)
    F0=S.Matrix([[T[i][k] for k in (0,1) for i in w] for w in v])
    # Detect a joint dependence before either endpoint alone has one.
    return (len(v),F0[:,:n].rank(),F0[:,n:].rank(),[list(map(str,c)) for c in F0.nullspace()])
def tests():
    V=dict(enumerate(T))
    x=[F(i,3) for i in [0,1,0,-1,1,-1,1,2,1,-2]]
    N=[F(i,5) for i in [-1,-1,1,1,1,-3,-5,1,3,-3]]
    G=cert(good,x);H=cert(bad,N)
    for w in paths(G,4):
        a,c,b=zip(*(T[i] for i in w))
        assert a[0]+a[3]==c[3]-c[0]
    for w in paths(H,4):
        a,c,b=zip(*(T[i] for i in w))
        assert a[0]-a[1]+a[2]==-c[3]
    sr=common(G,4)
    assert sr[:3]==(16,4,4) and len(sr[3])==1
    from predict import analyze
    assert analyze(V,G)==analyze(V,H)==None
    w=[0,2,1,4,7,5]
    assert vec([signs(a) for a in zip(*(T[i] for i in w))])==x
    def moment(s):
        return [F(sum(q),len(s)) for q in zip(*(edge(*T[i],*T[j]) for i,j in zip(s,s[1:]+s[:1])))]
    # The second input is genuinely balanced through one lag.
    cycles=[]
    for n in range(1,9):
        for s in paths(H,n):
            if s[0] in H[s[-1]] and len(set(s))==n and min(s)==s[0]:
                a,c,_=zip(*(T[i] for i in s))
                cycles.append((s,moment(s)+[F(sum(a[i]*c[(i+j)%n] for i in range(n)),n) for j in [1,-1]]))
    W,Y=old.simplex([[1]*len(cycles)]+[[1+y[j] for s,y in cycles] for j in range(12)],[1]+[1+v for v in N+[N[0]]*2])
    assert W and not Y
    balanced=[[p,cycles[i][0]] for i,p in W.items()]
    assert classify(V,G)['status']==classify(V,H)['status']=='bounded'
    # Three separated examples on graph inputs. These are tests of the necessary spectral layer.
    def laggraph(rules):
        labels={};E={}
        for j,(lag,s) in enumerate(rules):
            for w in product((-1,1),repeat=lag+1):
                labels[j,w]=(w[0],s*w[-1],1)
                E[j,w]=[(j,w[1:]+(b,)) for b in (-1,1)]
        return classify(labels,E)
    layer=[laggraph([(0,1),(1,1)]),laggraph([(0,1),(0,-1)]),
           laggraph([(0,1),(0,-1),(1,1)]),classify(V,{v:list(V) for v in V})]
    assert [a['status'] for a in layer]==['bounded']+['unbounded relaxation']*3
    assert len(layer[2]['core'])==2
    save('filters',dict(good=dict(point=x,cost=good,graph=G,gram=sr,word=w,**classify(V,G)),
         bad=dict(point=N,cost=bad,graph=H,gram=common(H,4),balanced=balanced,**classify(V,H)),layer=layer))
    print('128 edge costs, both filter identities, two branching graphs, analytic deletion and cancellation controls passed')
if __name__=='__main__':tests()

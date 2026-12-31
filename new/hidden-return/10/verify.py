"""Stand-alone exact proof checker. No numerical optimization or libraries."""
from fractions import Fraction as F
from itertools import product, combinations
from pathlib import Path
from math import gcd,lcm
import json
from functools import lru_cache
labels=['AC','AB','CB','BB1','AA1','CC1','AB1','CB1','BA1','BC1']
read=lambda key:json.loads(Path('data',key+'.json').read_text())
def save(key,d):
    Path('data',key+'.json').write_text(json.dumps(d,default=str,sort_keys=True,separators=(',',':'))+'\n')
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def primitive(a):
    d=gcd(*a)
    assert d
    return tuple(x//d for x in a)
def link(a,b,r,s):return primitive([r*x+s*y for x,y in zip(a,b)])
def dual(points):
    # Generate the extreme rays of the homogeneous dual cone by exact cuts.
    pts=sorted(set(points));n=len(pts[0])
    assert all(len(v)==n and v[0]>0 for v in pts)
    normals=[tuple(int(i==j) for j in range(n)) for i in range(n)]
    for i in range(n):
        j=next(j for j in range(i,len(pts)) if dot(normals[i],pts[j]))
        pts[i],pts[j]=pts[j],pts[i]
        a=dot(normals[i],pts[i])
        if a<0:normals[i]=tuple(-x for x in normals[i]);a=-a
        for k in range(n):
            if i!=k:normals[k]=link(normals[k],normals[i],a,-dot(normals[k],pts[i]))
    rays=[(u,(1<<n)-1-(1<<i)) for i,u in enumerate(normals)]
    for i,v in enumerate(pts[n:],n):
        pos=[];neg=[];new=[]
        for f,m in rays:
            a=dot(f,v)
            if a>0:pos.append((f,m,a));new.append((f,m))
            elif a<0:neg.append((f,m,-a))
            else:new.append((f,m|1<<i))
        if neg:
            # Adjacent iff the common active constraints contain just these rays.
            incidence=[0]*i
            for j,(_,m) in enumerate(rays):
                while m:
                    c=m&-m;incidence[c.bit_length()-1]|=1<<j;m^=c
            for f,m,r in pos:
                for g,k,s in neg:
                    a=b=m&k
                    if a.bit_count()<n-2:continue
                    hit=-1
                    while b:
                        c=b&-b;hit&=incidence[c.bit_length()-1];b^=c
                        if hit.bit_count()==2:break
                    if hit.bit_count()==2:new.append((link(f,g,s,r),a|1<<i))
        rays=new
    return {f for f,_ in rays}
def transform(x,op):
    # Negate A, negate C, exchange A and C, reverse mathematical indexing.
    a,c,swap,rev=op
    y=list(x)
    for j in ([0,1,6,8] if a else [])+([0,2,7,9] if c else []):y[j]=-y[j]
    if swap:y=[y[i] for i in (0,2,1,3,5,4,7,6,9,8)]
    if rev:y=[y[i] for i in (0,1,2,3,4,5,8,9,6,7)]
    return y
def perm(op):return [abs(v)-1 for v in transform(range(1,11),op)]
ops=list(product([0,1],repeat=4))
def group(T):return [o for o in ops if {perm(o)[j] for j in T}==set(T)]
def move(w,op):
    a,c,b=w
    flip=lambda s:s.translate(str.maketrans('+-','-+'))
    if op[0]:a=flip(a)
    if op[1]:c=flip(c)
    if op[2]:a,c=c,a
    return [s[::-1] if op[3] else s for s in (a,c,b)]
def edge(a,c,b,x,y,z):
    return (a*c,a*b,c*b,b*z,a*x,c*y,a*z,c*z,b*x,b*y)
def signs(s):
    assert set(s)<=set('+-')
    return [1 if x=='+' else -1 for x in s]
def moments(word):
    a,c,b=map(signs,word);n=len(a)
    assert n==len(c)==len(b)>0
    M=list(zip(a,c,b))
    return tuple(F(sum(q),n) for q in zip(*(edge(*M[i-1],*M[i]) for i in range(n))))+tuple(
        F(sum(a[i]*c[(i+j)%n] for i in range(n)),n) for j in range(1,n))
def mixture(w):
    p=[F(u[0]) for u in w]
    assert min(p)>0 and sum(p)==1 and len({len(v[1]) for v in w})==1
    return tuple(dot(p,q) for q in zip(*(moments(v[1:]) for v in w)))
def project(v,T):return (v[0],*(v[i+1] for i in T))
def image(v,T,op):return project([v[0],*transform(v[1:],op)],T)
def expand(vv,T):return {image(v,T,o) for v in vv for o in group(T)}
def arcs(h):
    # Vertex stores h past A,C pairs and the last B. Keep both sign orientations.
    for s in product((-1,1),repeat=2*h+4):
        a=s[:h+1];c=s[h+1:-2];b,z=s[-2:]
        src=a[:-1]+c[:-1]+(b,);dst=a[1:]+c[1:]+(z,)
        v=edge(a[-2],c[-2],b,a[-1],c[-1],z)
        residual=[x*c[-1]-a[-1]*c[-1] for x in a[:-1]]+[a[-1]*y-a[-1]*c[-1] for y in c[:-1]]
        yield src,dst,v,residual
def check_face(g,l,zero):
    if l=='orbit':
        assert g==[2,-2,0,0,-1,1,0,-1,0,1,0]
        return 0,0
    q,k,*u=l
    assert q>0 and (k==0 or zero) and all(type(x)==int for x in g+l)
    h=len(u)//2;assert 1<=h<=5 and 2*h==len(u)
    E=[];D={}
    for x,y,v,r in arcs(h):
        cost=q*(g[0]+dot(g[1:],v))+k*v[0]+dot(u,r)
        E.append((x,y,cost));D[x]=0
    for _ in range(len(D)):
        if all(D[y]<=D[x]+c for x,y,c in E):break
        for x,y,c in E:D[y]=min(D[y],D[x]+c)
    assert all(c+D[x]>=D[y] for x,y,c in E),(g,l)
    return h,len(E)
def verify(code,C):
    T=C['tests'];G=C['facets'];V=C['vertices']
    assert [i for i in T if i>=3]==list(map(int,code)) and {1,2}<=set(T)
    assert T==sorted(set(T)) and all(i in range(10) for i in T)
    counts=0;depth=0
    for f,l in G:
        assert len(f)==11 and all(not f[j+1] for j in range(10) if j not in T)
        d,n=check_face(f,l,0 not in T)
        depth=max(depth,d);counts+=n
    for v,w in V:
        assert len(v)==11 and v[0]>0
        r=mixture(w)
        assert sum(len(row[1]) for row in w)<=12
        assert all(r[j]*v[0]==v[j+1] for j in T)
        assert all(z==r[0] for z in r[10:]) and (0 in T or r[0]==0)
        for op in group(T):
            z=mixture([[p,*move(s,op)] for p,*s in w])
            assert z[:10]==tuple(transform(r[:10],op)) and all(x==z[0] for x in z[10:])
    vv=expand([v for v,w in V],T)
    gg=expand([f for f,l in G],T)
    actual=dual(vv)
    assert actual<=gg,(code,actual-gg)
    assert min(dot(v,g) for v in vv for g in gg)>=0
    assert dual(actual)==vv
    periods=sorted({len(w[0][1]) for _,w in V})
    assert 12%lcm(*periods)==0
    print(code,len(vv),'vertices',len(actual),'facets',len(gg),'cuts',counts,'edge checks',periods,flush=True)
    return dict(vertices=len(vv),facets=len(actual),cuts=len(gg),edges=counts,periods=periods,depth=depth)
def options(tests,kzero,books):
    for key,C in books.items():
        t=set(C['tests'])
        if 0 not in t and not kzero:continue
        for op in ops:
            if set(tests)<={perm(op)[i] for i in t}:yield key,op
if __name__=='__main__':
    books=read('certificates')
    stats={k:verify(k,v) for k,v in books.items()}
    menus={}
    for z in [False,True]:
        for n in range(8):
            sub=list(combinations(range(3,10),n))
            ok={''.join(map(str,t)):next(options(t,z,books),None) for t in sub}
            print('zero' if z else 'general',n,sum(bool(x) for x in ok.values()),'of',len(ok))
            assert n>4 or all(ok.values())
            if not z and n<=4:
                local={k:v for k,v in books.items() if k!="34568"}
                misses=[t for t in sub if not list(options(t,z,local))]
                assert misses==([] if n<4 else [(3,4,6,8),(3,5,7,9)])
            menus[str(int(z))+'-'+str(n)]=ok
    save('summary',dict(stats=stats,menus=menus))

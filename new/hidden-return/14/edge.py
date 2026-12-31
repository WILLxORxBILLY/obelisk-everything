"""Rank-two completion on equality in the orbit inequality, with signed time symmetries."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path('../13').resolve()))
from pairs import F,read,save,signs,transform,move,unpack,mixture
from predict import old,edge,product
from itertools import permutations
from math import lcm,isqrt

def elt(a,b,u,v):return (a+u+v-b)//2
def vec(w):
    r=mixture([[1,*w]])
    assert all(q==r[0] for q in r[10:])
    return list(r[:10])
def active():
    for n in range(1,5):
        for w in permutations(product((-1,1),repeat=2),n):
            if min(w)!=w[0]:continue
            if all(elt(*i,*j) in (0,1) for i,j in zip(w,w[1:]+w[:1])):
                a,b=zip(*w)
                yield [signs(a),'+'*n,signs(b)]
def recipes():
    for w in active():yield vec(w),[[F(1),*w]]
    for a,b in [('+--+','++--'),('+-+-','++++')]:
        for alt in [True,False]:
            # L=(A+A'+B'-B)/2, so B is NEGATIVE on the first positive A of a tile.
            b0=b.translate(str.maketrans('+-','-+'))
            r=[[F(1,2),a,c,b0] for c in (('+-+-','-+-+') if alt else ('++++','----'))]
            x=mixture(r)
            assert all(t==0 for t in x[10:])
            yield list(x[:10]),r

def cost(x):
    k,b,c,d,a,e,f,g,j,i=x
    return 1+(a-d+f-j)/2-k
def direct(x,force=None):
    rows=list(recipes())
    slots=[j for j,v in enumerate(x) if v is not None]
    M=[[1]*len(rows)]+[[1+z[j] for z,w in rows] for j in slots]
    rhs=[F(1)]+[1+x[j] for j in slots]
    if force!=None:
        M.append([1+z[5] for z,w in rows]);rhs.append(1+force)
    w,y=old.simplex(M,rhs)
    if y:
        d=sum(rhs[i]*v for i,v in y.items())
        norm=sum(abs(v) for i,v in y.items() if i)
        return dict(status='no',dual=y,slots=slots,margin=d/norm)
    plans=[[q*p,*words] for i,q in w.items() for p,*words in rows[i][1]]
    r=1 if len({v[5] for i,(v,_) in enumerate(rows) if i in w})==1 else 2
    return dict(status='yes',order=lcm(*(len(w[1]) for w in plans)),rank=r,plans=plans)

def solve(raw):
    x=unpack(raw)
    for op in product(range(2),repeat=4):
        y=transform([v or F(0) for v in x],op)
        slots=transform([int(v!=None) for v in x],op)
        if not all(slots[j] for j in (0,3,4,6,8)):continue
        gap=cost(y)
        if gap>0:continue
        if gap<0:return dict(status='no',op=op,deficit=-gap)
        y=[v if a else None for v,a in zip(y,slots)]
        s=direct(y)
        if s['status']=='no':return dict(s,op=op)
        if y[5]==None:
            for force in (1,-1):
                t=direct(y,force)
                if t['status']=='yes':
                    s=t;break
        a,c,sw,r=op
        inv=(c,a,sw,r) if sw else op
        w=[[v,*move(z,inv)] for v,*z in s['plans']]
        order=s['order']
        z=mixture([[v,*[t*(order//len(t)) for t in u]] for v,*u in w])
        assert all(v==None or v==j for v,j in zip(x,z)) and all(q==z[0] for q in z[10:])
        assert s['rank']==1+(abs(z[4 if sw else 5])!=1)
        return dict(s,op=op,side='A' if sw else 'C',plans=w)
    return dict(status='outside')

def slow(h):
    p=max(5,isqrt(4*h+2))
    u=F(1,2*h+1);t=F(1,p)
    w=u/(2*t*t+u)
    from density import target
    bad=[u,0,0,1-2*u,2*u-1,1-2*u,-2*u,-2*u,2*u,2*u]
    x=[w*v+(1-w)*z for v,z in zip(target(t),bad)]
    assert cost(x)==0 and all(abs(a)<1 for a in x)
    return dict(h=h,p=p,weight=w,k=x[0],drift=x[2]-x[7],x=x)
def window(h):
    q=slow(h)
    from density import law
    u=F(1,2*h+1)
    b='-'*(2*h)+'+'*(2*h+2)
    a=''.join(c if i%2==0 else ('+' if c=='-' else '-') for i,c in enumerate(b))
    c='-'*h+'+'*(2*h+1)+'-'*(h+1)
    b=b.translate(str.maketrans('+-','-+'))
    z=mixture([[1,a,c,b]])
    l=[z[0],*z[10:]]
    assert all(l[i]==u for i in range(-h,h+1)) and l[h+1]!=u
    x=mixture(law(q['p']))
    assert all(r==x[0] for r in x[10:])
    assert all(q['weight']*v+(1-q['weight'])*r==s for v,r,s in zip(x,z,q['x']))
    return dict(q,words=[a,c,b],lags=[q['weight']*x[0]+(1-q['weight'])*l[i] for i in range(-h-2,h+3)])
def tests():
    v=list(recipes())
    assert len(v)==11
    for x,w in v:
        assert cost(x)==0
        for op in product(range(2),repeat=4):
            a=solve(transform(x,op))
            assert a['status']=='yes' and 12%a['order']==0
    vecs=[x for x,w in v]
    x=[sum(col)/len(v) for col in zip(*vecs)]
    assert all(abs(a)<1 for a in x) and solve(x)['rank']==2
    d=[window(h) for h in (1,2,3,4,5,8,12,16,25,40)]
    for h in [*range(1,200),500,1000,10000,10**6]:
        q=slow(h)
        assert F(1,12)<h*q['drift']**2<=8
        x0=q['x']
        for mask in ('34678','3456789'):
            s=solve([v if j<3 or str(j) in mask else None for j,v in enumerate(x0)])
            assert s['status']=='no' and s['margin']>0
    save('face',dict(plans=v,mixed=x,yes=solve(x),no=solve(d[3]['x'])))
    save('windows',d)
    save('decay',[slow(h) for h in [*range(2,100),*range(100,2000,10),10000,10**6]])
    print('11 recipes, 176 symmetry tests, 406 exact window rejections, lag and seam controls passed')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(solve(json.loads(sys.argv[1])),default=str))

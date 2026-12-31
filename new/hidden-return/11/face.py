"""The forced zero-budget face. Each class has a four-vertex graph."""
from boxes import F, move, transform, unpack, old, save, lcm
from verify import moments, edge
from itertools import permutations, product
import sys,json

states=list(product((-1,1),repeat=2))

def words(alt,path):
    # Constant A normalized to +, or alternating C starting at +.
    s=path*2 if alt and len(path)%2 else path
    def sign(a):return ''.join('+' if x==1 else '-' for x in a)
    u,v=zip(*s)
    if not alt:return ['+'*len(s),sign(u),sign(v)]
    c=[(-1)**i for i in range(len(s))]
    return [sign(a*b for a,b in zip(u,c)),sign(c),sign(a*b for a,b in zip(v,c))]

def allowed(alt,i,j):return alt or (i[0],j[0])!=(1,1)

def cycles():
    for alt in [False,True]:
        for n in range(1,5):
            for path in permutations(states,n):
                if min(path)!=path[0] or not all(allowed(alt,path[t-1],path[t]) for t in range(n)):continue
                w=words(alt,path)
                v=moments(w)
                assert all(u==v[0]*((-1)**j if alt else 1) for j,u in enumerate(v[10:],1))
                assert 12%len(w[0])==0
                yield alt,w,[v[0] if alt else 0,*v[:10]]

def upper(y):
    bounds=[F(1)]
    if y[5] is not None:bounds.append((1+y[5])/2)
    for j in [7,9]:
        if y[2] is not None and y[j] is not None:bounds.append(1-abs(y[2]-y[j])/2)
    return min(bounds)

def solve(v):
    x=unpack(v)
    for swap in [0,1]:
        # permute first since transform cannot negate a missing cell
        y=transform(x,(0,0,swap,0))
        u=upper(y)
        if u<abs(x[0]):return dict(status='no',repeatUpper=u,endpoint='CA'[swap])
        if u!=abs(x[0]):continue
        flip=int(x[0]>0)
        if flip:
            for i in [0,1,6,8]:
                if y[i] is not None:y[i]=-y[i]
        cols=list(cycles());rhs=[F(0),*y]
        active=[i for i,z in enumerate(rhs) if z is not None]
        b=[1]+[1+rhs[j] for j in active]
        M=[[1]*len(cols)]+[[1+v[i] for _,_,v in cols] for i in active]
        z,f=old.simplex(M,b)
        if f:return dict(status='no',dual=f,swap=swap,flip=flip)
        plans=[]
        for i,p in z.items():
            word=move(cols[i][1],(flip,0,swap,0))
            plans.append([p,*word])
        period=lcm(*(len(a) for _,a,c,b in plans))
        assert 12%period==0 and sum(p for p,*_ in plans)==1
        rows=[(p,moments(w)) for p,*w in plans]
        assert all(t is None or sum(p*v[i] for p,v in rows)==t for i,t in enumerate(x))
        for j in range(period):
            def lag(v):
                a=j%(len(v)-9)
                return v[9+a] if a else v[0]
            assert sum(p*lag(v) for p,v in rows)==x[0]
        return dict(status='yes',order=period,plans=plans)
    return dict(status='outside forced face')

def audit():
    # Verify the eight-date lower form using shortest paths with prescribed endpoints.
    mins=[]
    for alt in [False,True]:
        def cost(i,j):
            a,c,b=(i[0],1,i[1]) if alt else (1,*i)
            d,f,g=(-j[0],-1,-j[1]) if alt else (1,*j)
            k,u,v,s,_,_,x,y,z,_=edge(a,c,b,d,f,g)
            return 4-2*int(alt)*k-2*u-4*v+2*s-3*x-4*y+z
        for i in states:
            v={i:0}
            for _ in range(8):
                v={j:min(w+cost(t,j) for t,w in v.items() if allowed(alt,t,j))
                   for j in states if any(allowed(alt,t,j) for t in v)}
            mins.append(v[i])
    assert min(mins)>=0
    rows=[[F(11,12),'++--','+-+-','-++-'],[F(1,12),'+++','+--','++-']]
    y=[sum(t*moments(w)[j] for t,*w in rows) for j in range(10)]
    assert all(abs(x)<1 for x in y)
    for t,*w in rows:
        a=moments(w)
        assert all(v==a[0] for v in a[10:])
    k,b,c,d,_,e,f,g,j,_=y
    assert (1+e)/2==-k and (2-f+j)/2==F(1,12)
    assert 4-2*b-4*c+2*d-3*f-4*g+j==F(-1,18)
    for sw in [0,1]:
        for flip in [0,1]:
            for x in [y,[a if i not in [4,9] else None for i,a in enumerate(y)]]:
                assert solve(transform(x,(flip,0,sw,0)))['order']==12
    # With C=+-- the flips depart 0 and 2. B aligned there forces the bound from BC1.
    test=[]
    for bword in ['+--','++-']:
        test.append(moments(['+++','+--',bword]))
    v=[(t+u)/2 if i not in (4,5) else None for i,(t,u) in enumerate(zip(*test)) if i<10]
    assert upper(v)==abs(v[0]) and solve(v)['status']=='yes'
    assert solve([0]*10)['status']=='outside forced face'
    bad=list(y);bad[1]=F(19,20)
    assert solve(bad)['status']=='no'
    print('Zero budget:',len(list(cycles())),'simple cycles. Eight-date minimum costs:',mins)
    print('Minimum order 12 on 35678. Both endpoint choices and signs checked.')
    save('face',dict(rows=rows,input=y,minima=mins,inferred=v,example=solve(v),bad=bad))
if __name__=='__main__':
    if len(sys.argv)==1:audit()
    else:print(json.dumps(solve(json.loads(sys.argv[1])),default=str))

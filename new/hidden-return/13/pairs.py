"""Exact all-step completion of the equality surface, optional b,e,i.
Run in 13. Inputs are rational strings in the ten named coordinates.
"""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path('../12').resolve()))
from boundary import F,full,vmax,decide as isolated,M,mixture,save
from sector import read,unpack,transform,move
def signs(a):return ''.join('+' if i==1 else '-' for i in a)
def row(p,d,n,x):
    # d marks defects, n marks positive A repetitions.
    A=[];B=[];C=[];a=1 if 0 in n else -x
    for i in range(2*p):
        A.append(a);B.append(a*x);C.append(1-2*(i in d))
        if i not in d:x=-x
        if i not in n:a=-a
    assert a==A[0] and x==A[0]*B[0]
    assert all(A[i]+A[i-1]+B[i]-B[i-1]==1-C[i-1] for i in range(2*p))
    return [A,C,B]
def corner(p,high):
    q=F(1,p)
    if p%2:
        fixed=[(2*q,row(p,(0,1),(1,p+1),1))]
        groups=[[row(p,(0,p),(i,p+i),(-1)**(i+1)) for i in range(r,p,2)] for r in (2,3)]
    else:
        fixed=[(q,row(p,(0,1),(1,p),1)),(q,row(p,(0,1),(0,p+1),-1))]
        groups=[[row(p,(0,p),(j,p+i),1) for i in range(2,p,2) for j in (i-1,i+1)]]
    for w,s in fixed:yield [w,*map(signs,s)]
    for g in groups:
        for (a,c,b),(h,_,_) in zip(g,reversed(g)):
            y=a.copy();spin=[s*t for s,t in zip(a,b)]
            for i,x in enumerate(spin):
                if high and x<0 and i%p and (i%p//2)%2:
                    for u in (i,(i+1)%(2*p)):y[u]=h[u]
            yield [q,signs(y),signs(c),signs([s*t for s,t in zip(y,spin)])]
def mirror(w):
    a,c,b=w;n=len(a)
    return [''.join(a[-i] for i in range(n)),c[::-1],''.join('+' if b[-i]=='-' else '-' for i in range(n))]
def vector(p,b,v,h):
    y=full(p,b,v)
    y[5]+=4*h;y[9]+=4*h
    return y
def build(p,b,v,h):
    q=F(1,p)
    m=vmax(p);l=m-2*(p-3)*q*q
    assert l>=0
    theta=h/(q*q)
    r=v/(m-2*(p-3)*h) if v else F(0)
    plans=[]
    for u,weight in enumerate([1-r,r]):
        if not weight:continue
        if theta!=1:
            y=full(p,b,u*m)
            for prob,*w in isolated([y[i] for i in M])['plans']:
                plans.append([weight*(1-theta)*prob,*[x*(2*p//len(x)) for x in w]])
        if theta:
            for prob,*w in corner(p,u):
                for s in ([1,-1] if p%2 else [1]):
                    z=(1+s*b*p*p)/2 if p%2 else F(1)
                    if z:plans.append([weight*theta*z*prob,*(mirror(w) if s<0 else w)])
    if not h and p%2:
        plans=[[prob,*[x[:p] for x in w]] for prob,*w in plans]
    assert list(mixture(plans)[:10])==vector(p,b,v,h)
    return plans
def canonical(x):
    k,b,c,d,a,e,f,g,j,i=x
    if any(z is None for z in (k,d,a,f,j)):return None
    s=1+(a-d+f-j)/2;delta=s-k
    # Detect equality from a specified c,g. No missing measurement may be inferred by assuming equality.
    if c is None or g is None:return None
    t=delta/2+(c-g)/4
    if not (0<t<F(1,4) and delta==2*t*t):return None
    p=1//t
    def no(reason):return dict(status='no',reason=reason)
    if t*p!=1:return no('reciprocal')
    v=a-2*t+1
    b0=(f+j)/2
    w=full(p,b0,v)
    if any(z is not None and z!=w[r] for r,z in enumerate(x) if r not in (5,9)):return no('forced equality rows')
    if abs(b0)>(p%2)*t*t:return no('skew')
    h=(e-w[5])/4 if e is not None else (i-w[9])/4 if i is not None else F(0)
    if i is not None and i!=w[9]+4*h:return no('inconsistent defect readings')
    if not 0<=h<=t*t:return no('pair interval')
    if not 0<=v<=vmax(p)-2*(p-3)*h:return no('overlap')
    plans=build(p,b0,v,h)
    return dict(status='yes',minimum=len(plans[0][1]),plans=plans,p=p,b=b0,h=h,v=v)
def solve(raw):
    x=unpack(raw)
    for sw in [0,1]:
        for rev in [0,1]:
            for a in [0,1]:
                for c in [0,1]:
                    op=(a,c,sw,rev)
                    y=transform([z or F(0) for z in x],op)
                    slots=transform([int(z is not None) for z in x],op)
                    z=canonical([v if t else None for v,t in zip(y,slots)])
                    if z is None:continue
                    if z['status']=='yes':
                        inverse=(c,a,sw,rev) if sw else op
                        z['plans']=[[w,*move(v,inverse)] for w,*v in z['plans']]
                        vals=mixture(z['plans'])
                        assert all(u is None or u==v for u,v in zip(x,vals)) and all(h==vals[0] for h in vals[10:])
                    return dict(z,transform=op)
    return dict(status='outside equality test')
def tests():
    demo=[];n=0
    for p in range(5,23):
        q=F(1,p)
        for h in [F(0),q*q,F(2,5)*q*q]:
            limit=vmax(p)-2*(p-3)*h
            b=(p%2)*q*q
            for v in [F(0),limit,limit*F(2,3)]:
                x=vector(p,b,v,h)
                s=solve(x)
                assert s['minimum']==(2*p if h or p%2==0 else p)
                if p<=8:demo.append(dict(s,x=x,limit=limit))
                n+=1
            bad=vector(p,b,limit+F(1,10000),h)
            assert solve(bad)['reason']=='overlap'
            if h:
                y=vector(p,-b/3,limit/2,h)
                for op in [(0,1,1,0),(1,0,0,1),(1,1,1,1)]:
                    assert solve(transform(y,op))['status']=='yes'
                for j in (5,9):
                    y0=y.copy();y0[j]=None
                    assert solve(y0)['minimum']==2*p
                y[9]+=F(1,10000)
                assert solve(y)['status']=='no'
        assert solve(vector(p,b,0,q*q*F(101,100)))['status']=='no'
    save('region',demo)
    print(n,'full boundary laws p=5..22, all offsets. Extra skew, symmetry, deletion and rejection checks passed')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(solve(json.loads(sys.argv[1])),default=str))

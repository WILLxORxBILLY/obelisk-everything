"""Input-dependent rank and period certificates. Conventions from 15 and 13."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path('../15').resolve()))
from phase import *
from pairs import vector,build
from math import isqrt
import sympy as S

def shape(t,bad=False):
    u=2*t-2*t*t
    return [t-2*t*t,0*t,u,(1-2*t)**2,2*t-1,(1-2*t)**2,-u,-u,u,u-bad*t*t]
def gap(x,t):
    k,b,c,d,a,e,f,g,j,i=x
    delta=1+(a-d+f-j)/2-k
    return (1-2*t)*delta-t*(c-g)+2*t*t
def defect(x,t):
    k,b,c,d,a,e,f,g,j,i=x
    return 2*k+c-i-1+2*t+e
def scale(p):return F(1,2**(4*p+10)*p**6)
def rad(p):return scale(p)/(4*(p*p+9*p))
def box(p,bad=False):
    return [(1-scale(p))*u for u in shape(F(1,p),bad)]
def decide(raw):
    x=unpack(raw)
    if None in x or x[0]<=0:return dict(status='outside')
    # k=(p-2)/p^2 implies 1/k lies between p+2 and p+4, even after thickening.
    b=1//x[0]
    for p in range(max(5,b-5),b+1):
        if any(p%j==0 for j in range(2,isqrt(p)+1)):continue
        for bad in [False,True]:
            y=box(p,bad)
            if max(abs(s-u) for s,u in zip(y,x))>rad(p):continue
            t=F(1,p);H=gap(x,t)
            assert 0<=H<=6*scale(p)
            if bad:
                assert abs(defect(x,t))>t*t/2
                assert 24*H/t**2<t*t/4 and 2*H<t**4/16
                return dict(status='no',p=p,H=H,violation=defect(x,t))
            assert x[5]>1-4*t+2*t*t and H<t**3/2**(4*p-4)
            return dict(status='yes',p=p,H=H,rank=2*p-1,order=2*p,
                        perturbation=[(s-u)/scale(p) for s,u in zip(x,y)])
    return dict(status='outside')

def mix(plan):
    z=average(plan)
    assert sum(v[0] for v in plan)==1
    return z
def controls():
    results={}
    # Quadratic Bernstein interpolation on t in [0,1/5].
    for label,bad,omit in [('ci',False,[7]),('minus',True,[7]),('g',False,[2,9])]:
        z=shape(F(0),bad);x=shape(F(1,5),bad)
        mid=[2*y-(a+b)/2 for a,b,y in zip(z,x,shape(F(1,10),bad))]
        res=[]
        for y in (z,mid,x):
            r=cap([u if i not in omit else None for i,u in enumerate(y)],2)
            assert r['status']=='yes' and 12%r['order']==0
            v=r['cycles']
            assert all((c*2)[2:2+len(c)]==c for _,a,c,b in v if len(c)>=2)
            target=mix(v)
            assert all(j in omit or w==target[j] for j,w in enumerate(y))
            if label=='g':assert target[9]==y[7]
            res.append(dict(plan=v,x=target))
        results[label]=res
    return results
def fourier(rows):
    z=S.Symbol('z')
    p=len(rows[0][1]);f=S.Poly(z**p-1,z)
    for a,b,w,c in rows:
        f=f.gcd(S.Poly(sum((1 if s=='+' else -1)*z**j for j,s in enumerate(w)),z))
    return p-f.degree()
def case(p):
    t=F(1,p);x=shape(t)
    assert x==vector(p,0,0,t*t)
    rows=build(p,F(0),F(0),t*t)
    assert mix(rows)==x and fourier(rows)==2*p-1 and gap(x,t)==defect(x,t)==0
    no=shape(t,True)
    assert defect(no,t)==t*t and not gap(no,t)
    for bad in (False,True):
        for j in range(10):
            for s in [-1,1]:
                u=box(p,bad);u[j]+=s*rad(p)
                assert decide(u)['status']==('no' if bad else 'yes')
    n=2*p
    def w(h):return sum(a*F(sum(1 if b[i]==c[(i+h)%n] else -1 for i in range(n)),n) for a,_,c,b in rows)
    v=[w(j) for j in range(n)]
    errors=[]
    for q in range(2,n+1,2):
        pr=[sum(v[(h+j*q)%n] for j in range(n))/n for h in (-1,0,1)]
        errors.append([q,pr,[v[h]-u for h,u in zip((-1,0,1),pr)]])
    assert all(any(d) for q,u,d in errors[:-1]) and not any(errors[-1][2])
    return dict(p=p,x=x,no=no,epsilon=scale(p),radius=rad(p),plan=rows,w=v,errors=errors,
                rank=2*p-1,order=2*p)
def run():
    c=controls()
    tests=[case(p) for p in [5,7,11,13,17,19,23,29,31]]
    save('residual',dict(bernstein=c,samples=tests))
    print('9 prime families, 360 box perturbations, 9 small periodic plans, exact ranks and projected BC residuals')
if __name__=='__main__':
    if len(sys.argv)==1:run()
    else:print(json.dumps(decide(json.loads(sys.argv[1])),default=str))

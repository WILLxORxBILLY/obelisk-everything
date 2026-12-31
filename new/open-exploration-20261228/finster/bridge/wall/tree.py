"""The full-product obstruction in Trees.md. Each cubical interpolation is certified by exact corners."""
from itertools import combinations, product
from math import prod
from check import test,Q,json,isqrt
from sympy import Matrix
if not __debug__:raise SystemExit('enable assertions')
class I:
    def __init__(self,l,h=None):
        self.lo=Q(l)
        self.hi=Q(l if h is None else h)
        assert self.lo<=self.hi
    def __add__(self,x):return I(self.lo+iv(x).lo,self.hi+iv(x).hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,x):return self+(-x)
    def __rsub__(self,x):return -self+x
    def __mul__(self,x):
        z=[p*q for p in (self.lo,self.hi) for q in (iv(x).lo,iv(x).hi)]
        return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,x):
        y=iv(x);assert y.lo*y.hi>0
        return self*I(1/y.hi,1/y.lo)
def iv(x):return x if isinstance(x,I) else I(x)
def root(a):
    h=10**25;t=isqrt(a.numerator*h*h//a.denominator)
    return I(Q(t,h),Q(t+1,h))
def swap(l,i,j):
    v=list(l);v[i],v[j]=v[j],v[i]
    return v
def eig(row):
    a,f=map(Q,row)
    m,n=(a-1+2*f)/4,(a-1-2*f)/4
    return [(1+sg*root(1+4*z))/2 for sg in [1,-1] for z in [m,n]],m*n
# Permuted eigenvalue indices, then three edges in chronological order, then
# squared-sine box centers in units of 10^-10.
controls=[
 [('1023','03 23 13',9899788914,6933399307,6402095026),
  ('2301','13 02 12',11056645,3417883841,3224435361)],
 [('2301','01 13 02',2488,9988980390,7524755090)],
 [],
 [('0213','03 13 02',8344459283,1192080946,4497293641),
  ('1203','01 02 13',8146931997,4445790553,8940013629)],
 [('0312','01 13 02',8384025535,8763159613,4600608074),
  ('0321','23 02 13',1811049139,5449681828,1104059999)],
 [('1230','12 13 02',9988050597,7727685828,2038635333),
  ('2103','01 02 13',31272,7917205424,2230904319)]]
bits=list(product([0,1],repeat=3))
def verify(cut,control,data):
    i,j=cut[:2]
    w,s,r,x,t,_,_=map(Q,cut[2:])
    assert t==s
    X,d=eig(data['types'][i]);Y,b=eig(data['types'][j])
    p=r*r;q=d*b/p
    if control is None:
        a,f=map(Q,data['types'][i])
        m,n=(a-1+2*f)/4,(a-1-2*f)/4
        assert i==j and (p,q,s/2+x,s/2-x)==(m*m,n*n,1+2*m,1+2*n)
        return I(1)
    perm,edges,*center=control
    edges=[tuple(map(int,e)) for e in edges.split()]
    assert sorted(perm)==list("0123") and len(edges)==len(set(edges))==3
    assert all(0<=i<j<4 for i,j in edges) and len(set(sum(edges,())))==4
    center=[Q(z,10**10) for z in center]
    radius=Q(1,10**8)
    assert all(radius<c<1-radius for c in center)
    target=(s,p+q+(s/2+x)*(s/2-x),p*(s/2-x)+q*(s/2+x))
    vals=[]
    for mask in bits:
        P=list(map(int,perm))
        for on,e in zip(mask,edges):
            if on:P=swap(P,*e)
        z=[v*Y[j] for v,j in zip(X,P)]
        vals.append([sum(prod(terms) for terms in combinations(z,k)) for k in (1,2,3)]+
                    [Q(sum((-1)**(r+v) for r,v in enumerate(P)),4)])
    def value(u,k):
        return sum(prod(a if flag else 1-a for flag,a in zip(m,u))*v[k] for m,v in zip(bits,vals))
    # Any nonsingular preconditioner is allowed. Choose the inverse of a
    # rounded central Jacobian, with all rounding here done in rational arithmetic.
    def partial(k,i):
        f=lambda z:value(center[:i]+[Q(z)]+center[i+1:],k)
        v=f(1)-f(0)
        return Q((v.lo+v.hi)*10**15//2,10**15)
    J=Matrix([[partial(k,i) for i in range(3)] for k in range(3)])
    assert J.det()
    B=[[Q(y) for y in row] for row in J.inv().tolist()]
    err=Q(0);sign=[]
    for mask in bits:
        u=[c+radius*(2*flag-1) for flag,c in zip(mask,center)]
        g=[value(u,k)-target[k] for k in range(3)]
        for c,z,row in zip(center,u,B):
            residual=z-c-sum(q*x for q,x in zip(row,g))
            err=max(err,residual.hi,-residual.lo)
        sign.append(value(u,3))
    assert err<radius,(perm,float(err))
    lo,hi=min(sign),max(sign)
    print(' ',perm, 'max self-map error <',err*10**11//1+1,'times 10^-11, R/(fg) in',
          lo*10**6//1,hi*10**6//1+1,'times 10^-6')
    return I(lo,hi)
if __name__=='__main__':
    test('actual',Q(39,500),-1)
    data=json.load(open('actual.json'))
    assert len(controls)==len(data['cuts'])
    records={}
    for step,(cut,choices) in enumerate(zip(data['cuts'],controls)):
        i,j=cut[:2];print('row',step+1,'spectral types',i,j)
        if not choices:print('  exact diagonal')
        vals=[verify(cut,c,data) for c in choices or [None]]
        a,b=records.get((i,j),(Q(0),Q(0)));w=Q(cut[2])
        records[i,j]=(a+w*vals[0].hi,b+w*vals[-1].lo)
    assert sorted(records)==[(0,0),(0,1),(1,1)]
    for (i,j),(a,b) in records.items():
        y=Q(data['Y15'][3*i+1][3*j+1])
        fg=Q(data['types'][i][1])*Q(data['types'][j][1])
        assert fg*a<y<fg*b
        print('block',i,j,'actual R brackets dual entry with margin >=',
              min(y-fg*a,fg*b-y)*10**8//1,'times 10^-8')

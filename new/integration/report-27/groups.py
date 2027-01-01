"""Exhaust multiplication tables, real Wedderburn coordinates and actual product laws."""
from itertools import product
from math import prod
from functools import reduce
import sys,json
sys.path.insert(0,'inputs')
from bloch import s,Q,add,mul,neg,term
def scalar(v):return (s.Integer(v),)
def mat(*x):return tuple(x)
def times(x,y,typ):
    if typ=='R':return scalar(x[0]*y[0])
    if typ=='M':return tuple(s.expand(sum(x[2*i+k]*y[2*k+j] for k in range(2)))for i in range(2)for j in range(2))
    a,b,*u=x;c,d,*v=y
    if typ=='C':return a*c-b*d,a*d+b*c
    e,f=u;g,h=v
    return a*c-b*d-e*g-f*h,a*d+b*c+e*h-f*g,a*g-b*h+c*e+f*d,a*h+b*g-e*d+c*f
def chars(i,j):return tuple(scalar((-1)**k)for k in [i,j,i+j])
def table(name):
    if name=='V4':return ['R']*3,[chars(i,j) for i,j in product(range(2),repeat=2)]
    if name=='C4':return ['R','C'],[(scalar((-1)**i),z)for i,z in enumerate([(1,0),(0,1),(-1,0),(0,-1)])]
    if name=='Q8':
        return ['R']*3+['H'],[chars(i%2,i//2)+(tuple(sign*int(j==i)for j in range(4)),)for sign in [1,-1]for i in range(4)]
    q=3 if name=='S3' else 4
    R=(-Q(1,2),-s.sqrt(3)/2,s.sqrt(3)/2,-Q(1,2)) if q==3 else (0,-1,1,0)
    t=[]
    for i,j in product(range(q),range(2)):
        x=reduce(lambda a,b:times(a,b,'M'),[R]*i,(1,0,0,1))
        x=times(x,(1,0,0,(-1)**j),'M')
        t.append(((scalar((-1)**j),)if q==3 else chars(i,j))+(x,))
    return (['R']if q==3 else ['R']*3)+['M'],t
def check(name):
    typ,t=table(name)
    size={'R':(1,1),'M':(1,2),'C':(2,1),'H':(4,1)}
    q=len(t)
    ex=range(q)
    def star(i,j):return t.index(tuple(times(a,b,u)for a,b,u in zip(t[i],t[j],typ)))
    P=[[star(i,j)for j in ex]for i in ex]
    assert P[0]==list(ex) and all(sorted(a)==list(ex)for a in P)
    A=s.Matrix([[1]+[s.sqrt(prod(size[u]))*v for b,u in zip(row,typ)for v in b]for row in t])
    assert A.T*A==q*s.eye(q)
    gamma=0
    for u in typ:
        m,d=size[u]
        basis=list(map(tuple,s.eye(m*d*d).tolist()))
        def tr(v):return v[0]+(v[-1]if u=='M'else 0)
        V=[tr(times(times(a,b,u),c,u)) for a,b,c in product(basis,repeat=3)]
        assert set(V)<={-1,0,1} and sum(map(abs,V))==d**3*m**2
        gamma+=sum(map(abs,V))/s.sqrt(m*d)
    counter=None
    for i,j,k in product(ex,repeat=3):
        assert P[P[i][j]][k]==P[i][P[j][k]]
        assert A[P[i][j],1:].dot(A[[v for v in ex if P[k][v]==0][0],1:])==q*int(P[P[i][j]][k]==0)-1
        if P[P[i][j]][k]==0 and P[P[j][i]][k]!=0:counter=[i,j,k]
    assert bool(counter)==(name in ('Q8','D4','S3'))
    return dict(q=q,blocks=typ,gamma=str(s.simplify(gamma)),swap=counter,table=P)
def f(q,x):
    a=(1+(q-1)*x)/q
    b=(1-x)/q
    return add(mul(-1,term(a,a)),mul(1-q,term(b,b)),mul(q,term(Q(1,q),Q(1,q))))
def grid(y):return [int(s.floor(y[0]*10**14)),int(s.ceiling(y[1]*10**14))]
def letters(q,n,r):
    rows=range(q)
    signs=[v for v in product([1,-1],repeat=n)if prod(v)==1]
    chars=table('V4')[1] if q==4 else [((1,),),((-1,),)]
    C=[[int(row[j][0]) for row in chars] for j in range(q-1)]
    t=r**n/(q-1)
    total=[]
    for X in product(rows,repeat=n):
        values=[prod(1+r*e*c[x] for e,x in zip(eps,X)) for c in C for eps in signs]
        assert sum(values)==len(values)*(1+t*(q*int(reduce(int.__xor__,X)==0)-1))
        if reduce(int.__xor__,X)==0:total.append(values)
    assert set(map(sum,zip(*total)))=={q**(n-1)*(1+(q-1)*t)}
    return dict(q=q,n=n,t=str(t),r=str(r),labels=len(values),samples=q**n,capacity_grid14_bits=grid(add(mul(n,f(2,r)),neg(f(q,t)))))
def explicit():
    r=Q(1,10**6);v=Q(101,100)
    assert (1+16*r)/(1-r*r)<=1+20*r and Q(1,3)*Q(10,9)**2<Q('0.42')
    assert (20*r*Q(3,2))*(1+20*r)*6<=200*r
    assert (1+Q('0.0083')+10*r)<=v and Q('0.0083')**2>=200*r/3
    assert (v**3-1)/v<Q('.174')**2 and (v+Q('.174'))**2<Q('1.42')
    assert (200*r+(28*r)**2)/(2*(1-16*r))<Q('.0002')
    assert 2*(1+16*r)/(1-16*r)**2<Q('2.001')
    assert Q('.0002')+2*Q('.021')<Q('.05') and Q('2.001')*Q('.0002')<Q('.021')**2
    assert Q('1.42')<Q('1.192')**2 and Q('.0002')+(Q('1.192')+28*r)**2*Q('2.001')<3
    assert Q('.96')**3*Q('1.1')<1 and r**4/(1-r**6)<Q('.01') and (Q('.41')*3)**3>Q(10,9)**4
    assert Q('.41')/(2*Q('.95')**3)<Q('.24') and 3*Q('.24')*Q('1.01')<1
    return True
if __name__=='__main__':
    data={name:check(name)for name in ['V4','C4','S3','D4','Q8']}
    data['laws']=[letters(4,3,Q(1,2))]+[letters(2,n,Q(1,10**6))for n in range(3,7)]
    lower=grid(add(mul(3,f(4,Q(1,3))),neg(f(4,Q(1,24)))))
    assert Q(1,3)**3<Q(1,24) and lower[0]>data['laws'][0]['capacity_grid14_bits'][1]
    data.update(isotropic_lower_grid14_bits=lower[0],small=explicit())
    print(json.dumps(data,sort_keys=True))

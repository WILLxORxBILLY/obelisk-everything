"""Integer and rational certificates for Report 27."""
from fractions import Fraction as Q
from math import isqrt,gcd
from pathlib import Path
from itertools import product
import json,csv
def dump(name,rows):
    with open('data/'+name+'.csv','w')as f:
        w=csv.DictWriter(f,rows[0],lineterminator='\n')
        w.writeheader();w.writerows(rows)
def floor(n):return (3*n-isqrt(5*n*n)-1)//2 if n else 0
L=''.join('AB'[floor(i+1)-floor(i)]for i in range(15000))
z=L[1:]
def sub(w):
    return ''.join('AAB' if c=='A' else 'AB' for c in w)
assert sub(L).startswith(L)
def shear(w):
    a,d,f,g=1,0,0,1
    for x in w:
        if x=='A':d+=a;g+=f
        else:a+=d;f+=g
    return a,d,f,g
def dec(x,d=21,upper=False):
    n=x*10**d
    k=n.__ceil__() if upper else n.__floor__()
    i=str(abs(k)).zfill(d+1)
    return ('-'if k<0 else '')+i[:-d]+'.'+i[-d:]
def bound(a,b,d=21):return [dec(a,d),dec(b,d,True)]
def F(y):return 1+3*y+y*y
def m(y):return (9-y/F(y))/16
a,d,f,g=shear(z[:4400])
y,Y=Q(f,a),Q(g,d)
assert y<Y<1 and Y-y<Q(1,10**1500)
lo,hi=m(Y),m(y)
J=json.load(open('../26/data/results.json'))['values']
assert Q(J['mid'][0])<lo<hi<Q(J['mid'][1])
data={'values':J,'L':L[:512],'y':bound(y,Y),'kappa':[bound((1+2*y+2*y*y)/F(Y),(1+2*Y+2*Y*Y)/F(y)),bound((2+2*y+y*y)/F(Y),(2+2*Y+Y*Y)/F(y))]}
r=[];w='A';tr=[]
for i in range(15):
    a0,_,_,g0=shear(w);X=a0+g0;tr.append(X)
    if i>=3:assert X==tr[-2]*tr[-3]-tr[-4]
    if i>=2:
        a,d,f,b=shear(w[:-2])
        assert w[:-2]==w[:-2][::-1] and a==b and a*a-d*f==1 and X==d+3*a+f and z.startswith(w)
        p=9*X-a;q=16*X;c=Q(p,q);assert c<lo
        A,B=16*X*X*(lo-c),16*X*X*(hi-c)
        assert B-A<Q(1,10**80) and 0<A<B<2
        r.append(dict(i=i,N=len(w),X=str(X),a=str(a),p=str(p),q=str(q),gcd=gcd(p,q),gap_bits=((1/(lo-c)).numerator//(1/(lo-c)).denominator).bit_length()-1,k0=dec(A),k1=dec(B,21,True)))
    w=''.join('AB'if c=='A'else'A'for c in w)
data['contacts']=r;dump('contacts',r)
# ln(x) via exact atanh after binary range reduction. 1 <= x <= 2.
def logbase(x):
    assert 1<=x<=2
    s=(x-1)/(x+1)
    a=2*sum(s**(2*j+1)/(2*j+1) for j in range(42))
    return a,a+2*s**85/(85*(1-s*s))
def ln(x):
    x=Q(x);p=0
    while x>=2:x/=2;p+=1
    while x<1:x*=2;p-=1
    lo,hi=logbase(x);a,b=logbase(Q(2))
    return lo+min(p*a,p*b),hi+max(p*a,p*b)
def dot(i,j):return min(x*y for x in i for y in j),max(x*y for x in i for y in j)
def add(i,j):return i[0]+j[0],i[1]+j[1]
def flip(i):return -i[1],-i[0]
def subI(i,j):return add(i,flip(j))
s=10**36;t=isqrt(5*s*s)
phi=(Q(s+t,2*s),Q(s+t+1,2*s))
gamma=subI((2,2),phi);a=subI((1,1),gamma)
def norm(k):
    l,r=map(Q,J[k]);return ln(1/r)[0],ln(1/l)[1]
xi=add(dot(a,norm('u')),dot(gamma,norm('b')))
data['xi']=bound(*xi)
def factors(q):
    r={};q=abs(q);p=2
    while p*p<=q:
        while q%p==0:r[p]=r.get(p,0)+1;q//=p
        p+=1
    if q>1:r[q]=1
    return r
def orders(q):
    return {**factors(q.numerator),**{p:-v for p,v in factors(q.denominator).items()}}
bands=[]
for label,x,y0 in [('Binary',Q(1,2),Q(1,2)),('Signed',Q(-1,3),Q(1,5)),('Cancellation',Q(2,3),Q(1,4)),('Local expansion',Q(2),Q(1,8)),('Height loss',Q(2,101),Q(2,101)),('Phase gap',Q(2,19),Q(2,19)),('Slow',Q(2,3),Q(2,3))]:
    X,Y=orders(x),orders(y0);d=(0,0);B=(0,0)
    for p in sorted(set(X)|set(Y)):
        h,k=X.get(p,0),Y.get(p,0)
        l=dot(add(dot(a,(h,h)),dot(gamma,(k,k))),ln(p))
        assert l[0]*l[1]>0
        d=subI(d,l)
        if l[1]<0:B=subI(B,l)
    D=dot(dot(phi,phi),d);U=subI(D,B)
    R=xi;j=0
    while R[1]<B[0]:R=dot(R,phi);j+=1
    assert R[0]>B[1] and (U[1]<R[0] or R[1]<U[0])
    bands.append(dict(name=label,x=x,y=y0,d=bound(*d),B=bound(*B),U=bound(*U),j=j,R=bound(*R),excluded=R[1]<U[0]))
assert [a['excluded']for a in bands]==[True]*5+[False,False]
data['bands']=bands
print('13 palindrome contacts. Seven signed rate tests checked by rational log enclosures.')
def score(n,k):return n*n-3*n*k+k*k
def H(n,k,t):
    return Q(score(n,k),1-t)+(2*n-3*k)*t/(1-t)**2+t*(1+t)/(1-t)**3
def matrix(l):
    return [[1,1,l,1-3*l+l*l],[0,1,0,2-3*l],[0,0,1,2*l-3],[0,0,0,1]]
def vec(c,t):
    return [H(1,1,t)+c,-1/(1-t)+2*t/(1-t)**2,-1/(1-t)-3*t/(1-t)**2,1/(1-t)]
def step(x,l,c,t):
    return [t*(sum(i*j for i,j in zip(row,x))+l*k) for row,k in zip(matrix(l),vec(c,t))]
def bary(x):
    p=(1-sum(x))/5
    return [p]+[z+p for z in x]
def column(z):return [Q(v)for v in z]
t=Q(1,1024)
vs=[[-1]*4]+[[int(i==j) for i in range(4)] for j in range(4)]
data['devices']=[]
for c in [Q(0),Q(1,2)]:
    v=vec(c,t);assert max(map(abs,v))<3
    T=[[bary(step(x,l,c,t))for x in vs]for l in (0,1)]
    assert all(min(row)>0 and sum(row)==1 for mat in T for row in mat)
    data['devices'].append(dict(c=c,columns=T,read=[Q(1,2)+Q(x[0],8)for x in vs],v=v))
    for n in range(11):
        for word in product(range(2),repeat=n):
            x=[0]*4
            for l in word:x=step(x,l,c,t)
            p=Q(0);j=0
            for i,l in enumerate(word[::-1],1):
                if l:j+=1;p+=t**i*(H(i,j,t)+c)
            assert x[0]==p
rows=[]
for j in range(1,81):
    win=L.index('B')+1 if j==1 else pos+1+L[pos:].index('B')
    pos=win
    for n in range(max(j,win-3),win+4):
        k=score(n,j)
        assert (n>=win)==(k>0)
        for c in [Q(0),Q(1,2)]:
            assert H(n,j,t)+c-t*(H(n+1,j,t)+c)==k+(1-t)*c
        rows.append(dict(j=j,n=n,win=win,q=k))
dump('switch',rows)
data['switch']=rows[:83]
Path('data/results.json').write_text(json.dumps(data,default=str,indent=1)+'\n')
print('4094 affine readings equal the independently summed rewards. Two five-state kernels, 80 ordered switches.')

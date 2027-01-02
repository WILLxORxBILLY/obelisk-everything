"""Rational Bernstein ledger for the determinant-floor contact."""
from math import comb
import sympy as S
from pathlib import Path
import sys
assert __debug__
q=S.Rational
B=q(104,35)
lo=q('1.15165'); hi=q('1.15166')
assert 3*(B*lo+1)**2>10*(B*lo-1)**2 and 3*(B*hi+1)**2<10*(B*hi-1)**2
assert q('.72')/(2*hi)>q('.3124') and q('.77')/(2*lo)<q('.3344')
assert q('.77')*(1+q('1.415'))<2*lo
a=B-1-q('.1'); b=B-1+q('.6')
assert a- B/2>q('.38')
assert (3*q('.72')-1)**2*b*(b+6)<(b+3)**2
assert (3*q('.77')-1)**2*a*(a+6)>(a+3)**2
v=q('.38')
assert v*(v+6)>(v+3*q('.38'))**2
assert 4*(q('1.38')+2*v/3)/(3*B)>hi**2/2
u,t=S.symbols('u t')
def residual(r,z,h):
    d=1+r*r
    w=1+2*r-r*r
    e=1-2*r-r*r
    c=h*(z+h/2)/q('.6')
    j=w*w-d*d
    return (B/2*((w-d)**2*d*d-((w-d)*d-q('.3124')*j)**2)
            +(h*e-c*d)*d**3+q('.3344')*j*((z+h)*e-(c+q('.6'))*d)*d)

R=q('.414214')
assert (R+1)**2>2
def blocks():
    for lo,hi,h in [('0','.3','.05'),('.3','.525','.031')]:
        for z in (lo,hi): yield z+'_'+h,residual(R*u,q(z),q(h))
    a=q('.075')
    for name,r,b in [('strip',a+(R-a)*u,a*t),('wedge1',a*u,a*u*t),('wedge2',a*u*t,a*u)]:
        yield name,residual(r,q('.6')-b,q('.4')*b)
def bern(p):
    m,n=map(int,p.degree_list())
    def matrix(d):
        return S.Matrix(d+1,d+1,lambda i,j:q(comb(i,j),comb(d,j)))
    return matrix(m)*S.Matrix(m+1,n+1,lambda i,j:p.nth(i,j))*matrix(n).T

def split(a):
    a=list(a)
    l=[];r=[]
    while a:
        l.append(a[0]);r.append(a[-1])
        a=[(x+y)/2 for x,y in zip(a,a[1:])]
    return l,r[::-1]
def splitu(m):
    z=[split(m[:,j]) for j in range(m.cols)]
    return [S.Matrix([e[i] for e in z]).T for i in (0,1)]
rows=[]
def cert(m,prefix,depth=0):
    if min(m)>=0:
        rows.append(f'{prefix} {m.rows-1} {m.cols-1} {min(m)} {sum(c==0 for c in m)}')
        return
    assert depth<14,prefix
    if m.cols==1 or depth%2==0:
        for i,n in enumerate(splitu(m)):cert(n,prefix+'u'+str(i),depth+1)
    else:
        for i,n in enumerate(splitu(m.T)):cert(n.T,prefix+'v'+str(i),depth+1)
for name,p in blocks():
    m=bern(S.Poly(p,u,t,domain='QQ'))
    cert(m,name+'/')
data='case/path deg_u deg_t minimum_coefficient zeros\n'+'\n'.join(rows)+'\n'
if sys.argv[1:]==['--build']: Path('ledger.txt').write_text(data)
assert Path('ledger.txt').read_text()==data
print('rational contact certificate PASS',len(rows),'Bernstein rectangles')

"""Second reader. Direct quotient matrices, Gram reconstructions, count matching and cubic identities."""
import itertools, csv,json
from pathlib import Path
from fractions import Fraction as Q
from sympy import symbols,expand,Matrix,Rational as V,Poly
assert __debug__
D=json.loads(Path('../../closure20/lower/dual.json').read_text())
a1,a2=map(lambda t:Q(t[0]),D['types'])
A,B,_,G,P,*rest=[Q(r[6])-1 for r in D['cuts']]
def quotient(sizes,j,shift):
 groups=[(0,k) for k in sizes]+([(1,j)] if j else [])
 def entry(i,l):
    f,m=groups[i]; g,n=groups[l]
    if i!=l:return m*n*(G if f!=g else A)
    h,v=[(a1,B),(a2,P)][f]
    return m*(h*(1+shift)+(m-1)*v)
 return Matrix(len(groups),len(groups),entry)
def check(G,ok=True):
 for k in range(1,G.rows):
    assert G[:k,:k].det()!=0 or not ok
 if ok:
    assert all(G[:k,:k].det()>0 for k in range(1,G.rows+1))
 else:assert G.det()<0
expected=set()
for m in range(5):
 for q in itertools.combinations_with_replacement(range(1,17),m):
    if sum(q)<=16:expected.add(q)
for i,w in enumerate(csv.DictReader(open('cut.csv'))):
 p=tuple(int(w[k]) for k in ('k1','k2','k3','k4') if w[k]!='0')
 expected.remove(p); j=int(w['ones']);ok=w['positive']=='1'
 assert j+sum(p)==16 and i==int(w['id'])
 Z=quotient(p,j,Q(-1 if ok else 1,1000))
 check(Z,ok)
 H=quotient(p,j,0)
 def ratio(M):
    F=M.copy()
    for u in range(len(p)):
        for v in range(len(p)):F[u,v]-=p[u]*p[v]*A
        if j:F[u,-1]=F[-1,u]=0
    return M.det()/F.det()
 assert ratio(H)==1-Q(w['nominal']) and abs(ratio(Z))==Q(w['margin'])
assert not expected
print('all 359 quotient tests passed')
protos=['a b cd','a bb cdefg','abcde fghij','abcdd efghi','abcde fghijk','abcde fghii jklmn','']
mix=list(map(Q,Path('mixture.txt').read_text().split()))
assert sum(mix)==1 and min(mix)>0
mass=[Q(0)]*7
for i,v in enumerate(protos):
 u=[(p,ord(c)) for p,g in enumerate(v.split()) for c in g]
 n=15-len(u)
 h=([0]*7+[1]*8 if i==6 else list(range(n)))
 if i==2:h[-1]=0
 u+=[(-1,x) for x in h]
 def which(x,y):
    if y[0]<x[0]:return which(y,x)
    if x==y:return 6 if x[0]<0 else 2
    if x[0]!=y[0]:return 3 if x[0]<0 else 0
    if x[0]<0:return 5 if i==6 else 4
    return 1
 for x,y in itertools.permutations(u,2):mass[which(x,y)]+=mix[i]/210
 if i<6:
    e=list(set(u))
    Gm=Matrix(len(e),len(e),lambda x,y:Q(D['cuts'][which(e[x],e[y])][6])-1)
    check(Gm)
assert mass==[(1+(x[0]!=x[1]))*Q(x[2]) for x in D['cuts']]
print('all 7 ordered-angle masses from 15-site arrays matched')
q=Q(3,14);nu=Q(8,465)
for r in list(csv.reader(open('curve.csv')))[1:]:
 s,f,b,y,k,h=map(Q,r)
 L=(3*s-1)/4 if s<=Q(1,2) else s**3
 assert f==Q(3,17)*s*s+Q(17,14)*max(0,L-Q(3,17)*s)**2
 assert b==q*s*s+max(0,L-q*s)**2/(1-q)
 T=max(0,L)
 val=max(q*max(0,s-nu/2)**2,2*s*T-s*s)
 if T>=s-nu/2:val=max(val,T**2)
 elif T>=q*(s-nu/2):val=max(val,T**2+Q(3,11)*(s-nu/2-T)**2)
 assert val==k and f<=b<=y,(s,val,k,f,b,y)
 if h:assert y==b and s<=Q(4,7)
 else:
    K=s*(1-s)**2
    assert y==s**6+Q(3,8)*(s-s**3-K)**2+K**2
t,x=symbols('t x')
a=t*t*(7*t-3)/2;v=t*(1-t)*(7*t-4)/2;g=a*x**3-v*x*(1-x)**2
assert min(Poly(expand((-a-g+(t+1)*g.diff(x)).subs(x,t).subs(t,x+V(4,7))),x).all_coeffs())>0
rows=D['cuts'][4:]
M,T=[sum(Q(r[2])*9*((Q(r[6])-1)/a2)**j for r in rows) for j in [1,3]]
for j,c in [(0,M),(81,(80*M+3)/83)]:
 eta=Q(1,87)
 assert c>=Q(1,4) and 4*eta**2*c>nu**2
 u=(c-q+q*eta)/(1-q);l=1-u-eta
 def tangent(y):
    return 2*u*(2*c*y-c*c)-u*u*y+q*(2*l*(1-u)*y-l*l*y-l*eta*(c+y))
 if j==0:assert (tangent(M)-T)*a2**3>Q(1480443,10**6)
 else:assert tangent(c)>(80*T+3)/83
print('201 exact curve rows, high branch tangent and split cutoff passed')

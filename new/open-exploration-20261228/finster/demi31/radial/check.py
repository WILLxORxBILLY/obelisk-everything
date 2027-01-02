"""Exact decisions in QQ. Variable r is the squared radius."""
import sympy as s
from orbit import V,classes
from pathlib import Path
from math import comb
from collections import Counter
import sys
assert __debug__
Q=s.Rational
t,r=s.symbols('t r')
a,b=Q(5,4),Q(5,2)
u=Q(24,25)*r*(b-r)
v=Q(16,25)*r*(a-r)
base=Q(7,50)*(r-1)**2-Q(47,50)
def adj(B):return s.Matrix([[int((i^j).bit_count()==2) for j in B] for i in B])
A=adj(V)
assert A*A==4*s.eye(16)+6*s.ones(16)
def positive(g,x,l,h,open_right=False):
    f=s.Poly(g,x,domain='QQ')
    if open_right:
        while f.eval(h)==0:
            assert not f.is_zero
            f=f.exquo(s.Poly(h-x,x,domain='QQ'))
    assert f.eval(l)>0 and f.eval(h)>0 and f.count_roots(l,h)==0,(g,l,h)
def nonnegative(g,x,l,h):
    if g==0:return
    f=s.Poly(g,x,domain='QQ')
    while f.eval(l)==0:f=f.exquo(s.Poly(x-l,x,domain='QQ'))
    positive(f.as_expr(),x,l,h,True)
def checkrat(f,x,l,h,strict=False):
    N,D=s.fraction(s.factor(f))
    if D.subs(x,l)<0:N,D=-N,-D
    positive(D,x,l,h)
    if strict:positive(N,x,l,h)
    else:nonnegative(N,x,l,h)
def gap(k,m,vv):
    return s.factor(base+k*(vv+(4*r-vv)*m.subs(t,(u-vv)/(4*r-vv)))/16)
panels={7:V[:7],8:V[:8],10:(0,3,5,6,9,10,12,17,18,20),11:(0,3,5,6,9,10,12,17,18,20,24),12:V[:12]}
def profile(k,skip,lo,hi):
    B=panels[k]
    M=s.eye(k)+t*adj(B)
    z=s.Matrix([0]*skip+list(M[skip:,skip:].inv(method="DM")*s.ones(k-skip,1)))
    z=z.applyfunc(s.factor)
    for f in set(z):checkrat(f,t,lo,hi)
    for f in set(M*z-s.ones(k,1)):checkrat(f,t,lo,hi)
    return s.factor(1/sum(z))
m7=profile(7,0,0,Q(1,3));m8=profile(8,0,0,Q(1,3))
m10=profile(10,1,Q(27,100),Q(1,3))
m11=profile(11,1,Q(1,4),Q(1,3));m12=profile(12,0,0,Q(1,3))
M=s.eye(10)+t*adj(panels[10])
m10all=s.factor(1/sum(M.inv(method='DM')*s.ones(10,1)))

cuts={7:420*r*r-343*r-880,8:11*r-16,10:-(117*r**3+471*r**2-3505*r+3600),11:-(194*r*r-575*r+400)}
brackets={7:('1.91231943','1.91231944'),8:('1.45454545','1.45454546'),10:('1.35915577','1.35915578'),11:('1.11542622','1.11542623')}
for k,fun in cuts.items():
    x,y=map(Q,brackets[k])
    assert fun.subs(r,x)<0<fun.subs(r,y)
    assert s.Poly(fun,r).count_roots(1,{7:b,8:b,10:Q(11,8),11:a}[k])==1
    print('cut',k,fun,brackets[k])
for k,m in [(7,m7),(8,m8),(10,m10)]:
    checkrat(-gap(k,m,v),r,1,a,True)
    hi=Q(11,8) if k==10 else b
    checkrat(gap(k,m,0)/cuts[k]/(b-r if k!=10 else 1),r,a,hi,True)
checkrat(gap(10,m10all,0),r,Q(11,8),Q(16,11),True)
checkrat(gap(11,m11,v)/cuts[11],r,1,a,True)
checkrat(gap(11,m11,0),r,a,Q(34,25),True)
checkrat(gap(12,m12,v),r,1,Q(28,25),True)
for vv,L,H in [(v,1,a),(0,a,b)]:
    checkrat((u-vv)/(4*r-vv),r,L,H)
    checkrat(Q(1,3)-(u-vv)/(4*r-vv),r,L,H)
    checkrat((u-vv)/(4*r-vv)-Q(27,100),r,L,min(H,Q(11,8)))
special={
(0,3,5,6,9,10,12,15,17):[75,75,75,125,75,125,125,125,200],
(0,3,5,6,9,10,12,17,18):[25,75,113,113,113,113,150,150,150],
(0,3,5,6,9,10,12,15,17,18):[43,43,86,86,86,86,129,129,156,156],
(0,3,5,6,9,10,12,15,17,30):[82]*8+[174,174],
(0,3,5,6,9,10,12,17,18,23):[44,44,76,76,116,116,148,116,116,148],
(0,3,5,6,9,10,12,15,17,18,20):[14,56,56,56,97,97,97,138,130,130,130]}
counts=Counter();rows=[];used=set()
for B,n in classes():
    k=len(B);counts[k]+=n
    row=' '.join(map(str,B))
    if k>11:continue
    if B==panels.get(k):
        rows.append(f'{row};{n};KKT');continue
    if B in special:used.add(B)
    p=s.Matrix(special.get(B,[1]*k))
    assert min(p)>0 and len(p)==k
    rows.append(f'{row};{n};'+' '.join(map(str,p)))
    p=p/sum(p)
    A=(p.T*p)[0];E=(p.T*adj(B)*p)[0]
    top={7:Q('1.913'),8:Q('1.455'),9:Q('1.455'),10:Q('1.36'),11:Q('1.116')}.get(k,b)
    for vv,L,H in [(v,1,min(a,top)),(0,a,top)]:
        if L>=H:continue
        val=base+Q(k,16)*(4*r*A+u*E+vv*(1-A-E))
        positive(-val,r,L,H,True)
        if H!=b:assert val.subs(r,H)<0
assert used==set(special)
assert all(counts[k]==comb(15,k-1) for k in range(1,17))
data='labels;rooted orbit size;trial weights or exact stationary panel\n'+'\n'.join(rows)+'\n'
if sys.argv[1:]==['--build']:Path('orbits.csv').write_text(data)
assert Path('orbits.csv').read_text()==data
print('rooted representatives through size 11',len(rows),'fixed nonuniform trials',len(used))
print('all sign intervals and both endpoints PASS')

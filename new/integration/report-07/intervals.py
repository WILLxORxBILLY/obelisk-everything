"""Exact determinant comparisons, rounded side pairs, simultaneous demand lists."""
from fractions import Fraction as F
from itertools import product,combinations
def mat(a,b):return a,0,b
def inv(A):
    x,y,z=A
    return mul((z,-y,x),1/det(A))
def mul(A,r):return tuple(x*r for x in A)
def add(A,B):return tuple(x+y for x,y in zip(A,B))
def det(A):
    x,y,z=A
    return x*z-y*y
def rot(a,b,c,s):return a*c*c+b*s*s,(a-b)*s*c,a*s*s+b*c*c
I=mat(F(1),F(1))
total=0
for (i,j),(m,n) in product(combinations(range(6),2),[(3,4),(5,12),(8,15)]):
    r=F(m,n)
    c,s=(1-r*r)/(1+r*r),2*r/(1+r*r)
    a,b=F(1,2**j),F(1,2**i)
    S=mul(add(mat(a,b),rot(a,b,c,s)),F(1,2))
    l,h=(a+b-c*(b-a))/2,(a+b+c*(b-a))/2
    assert S[1] and det(S)==l*h and S[0]+S[2]==l+h
    for u in range(1,8):
        A,B=max(a,F(1,2**u)),max(b,F(1,2**u))
        P,Q=mat(A,B),rot(A,B,c,s)
        for w in range(u+1):
            z=F(1,2**w)
            M=inv(add(I,mul(inv(Q),z)))
            ratio=det(add(I,mul(add(inv(P),inv(Q)),z)))/det(add(I,mul(inv(Q),z)))
            assert ratio==det(add(P,mul(M,z)))/det(P)
            assert ratio>=max(1,z*l/A)*max(1,z*h/B)
            for d in range(u+1):
                def f(w,a):return max(1,F(1,2**w)/max(a,F(1,2**u)))
                assert ratio*f(d,l)*f(d,h)>=f(w+d,a)*f(w+d,b)
                total+=1
rounded=0
for n in range(2,34):
    for i,j in combinations(range(n+1),2):
        old,new=F(j,n),F(i,n)
        mass=(1-old)/(1-new)
        assert 0<=mass<=1 and mass*(1-new)==1-old
        rounded+=1
widths=[]
for p in (F(1,4),F(1,3),F(2,5)):
    slots=[F(1)]
    for time in range(1,11):
        reset=sorted(slots+[p*x for x in slots],reverse=True)
        gate=sorted([(1-p)*x for x in slots]*2,reverse=True)
        slots=list(map(max,reset,gate))
        for x in set(slots):
            count=sum(y>=x for y in slots)
            assert count==max(sum(y>=x for y in vals) for vals in (reset,gate))
            for s in (1,2,3):
                assert count*x**s<=max(1+p**s,2*(1-p)**s)**time
        widths.append(len(slots))
print(total,'noncommuting interval tests,',rounded,'side-pair roundings,',len(widths),'ideal list steps at three powers')

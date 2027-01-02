"""Replay by interpolation of the homogeneous polynomial on each terminal box."""
import csv,sys
from fractions import Fraction as R
from functools import lru_cache
from math import factorial
if not __debug__:raise SystemExit("enable assertions")
rows={}
for name,path in list(csv.reader(open(sys.argv[1] if len(sys.argv)>1 else "cover.csv")))[1:]:
    assert not set(path)-set("01") and len(path)<40
    rows.setdefault(name,[]).append(path)

@lru_cache(None)
def matrix(n):
    # Lagrange interpolants at 1 through n+1, times n!
    M=[]
    for i in range(1,n+2):
        a=[factorial(n)];b=1
        for j in range(1,n+2):
            if j==i:continue
            a=[s-j*t for s,t in zip([0]+a,a+[0])]
            b*=i-j
        M.append([R(x,b) for x in a])
    return list(zip(*M))
def positive(fun,a,b,c,d):
    g=[]
    for i in range(1,9):
        r=[]
        for j in range(1,8):
            r.append((1+i)**7*(1+j)**6*fun((a+i*b)/(1+i),(c+j*d)/(1+j)))
        g.append([sum(x*y for x,y in zip(v,r))for v in matrix(6)])
    for col in zip(*g):
        if any(sum(x*y for x,y in zip(v,col))<0 for v in matrix(7)):return False
    return True
count=0
def check(name,z0,z1,y0,y1,*funcs):
    global count
    paths=rows.pop(name)
    assert sum(R(1,1<<len(p))for p in paths)==1
    for path in paths:
        assert sum(path.startswith(t)for t in paths)==1
        lo=[R(z0),R(y0)]; hi=[R(z1),R(y1)]
        for k,bit in enumerate(path):
            i=k%2
            (lo if bit=="1" else hi)[i]=(lo[i]+hi[i])/2
        assert any(positive(f,lo[0],hi[0],lo[1],hi[1])for f in funcs),(name,path)
        count+=1
def at(r,y):return sum(a*y**i for i,a in enumerate(r))/R(1000)
critical=R(4418,11637)
for n,ys,knots in [
(10,'1.415',[(0,[-592,0,1245,0]),(1,[-830,1643,1882,-1078])]),
(16,'1.291',[(0,[-733,0,2042,0,0]),('.5',[-814,711,2304,-442,0]),('.75',[-836,1725,2358,-1391,66]),('.9',[-704,1985,1351,-1728,639])])]:
    q=R(1)if n==10 else R('1.5')
    Y=R(ys);a=q+1;c=64*a/n**2;h=8*a/n+R('.28')*q**2
    assert Y*Y>=a/q
    for i,((u,x),(v,w))in enumerate(zip(knots,knots[1:])):
        u,v=R(u),R(v)
        for A in (x,w):
            assert len(A)==4 or A[4]>=0
            assert A[0]+A[2]*a/(5*q)+(A[4]*critical if n==16 else 0)<-10
        def P(z,y):
            k=(z-u)/(v-u)
            return c-R('2.176'if n==10 else '2.01')*z*y+z*z*((1-k)*at(x,y)+k*at(w,y))
        def S(z,y):return q*(1+z*y)**2/(1-z*z)
        def N(z,y):return (1-z*z)*(h-R('.28')*q*S(z,y))
        def gap(z,y):return (P(z,y)*(1-z*z)**2*(1+S(z,y))-N(z,y)**2)/(z*z)
        def weak(z,y):return (1-z*z)*(1+S(z,y))*P(z,y)-h*N(z,y)
        name=str(n)+'x'+str(i)
        check(name+'p',u,v,-Y,Y,P)
        check(name+'lg',u,v,-Y,-1,gap,weak,lambda z,y:-N(z,y))
        check(name+'rg',u,v,-1,Y,gap,weak,lambda z,y:-N(z,y))

def square(y):return (c/h*(1-3*y+R(2586,3125)*(3*y*y-1)))**2
B=[380,-2300,3780,4050,-4480]
def P(z,y):return square(y)+(1-z)*at(B,y)
assert R(B[0])+R(B[2],3)+B[4]*critical<-50
assert R(2586,3125)**2*(9*critical-1)+4==h*h/c
check("edge",".9",1,-Y,Y,lambda z,y:P(R('.9'),y))
check("left",".9",1,-Y,-1,weak)
check("mid",".9",".99",-1,"-.9",weak)
check("mid2",".99",".999",-1,"-.9",weak)
check("mid3",".999",1,"-.999","-.9",weak)
check("right",".999",1,-1,"-.999",lambda z,y:weak(z,y)-6*(y+1-R('.6')*(1-z))**2)
check("far",".9",1,"-.9",Y,weak)
assert not rows
print("PASS homogeneous replay",count,"boxes, exact tiling and expectations")
fixture=[(-1,R(59,324)),(R(1,11),R(1331,1836)),(R(5,4),R(128,1377))]
assert [sum(p*x**i for x,p in fixture) for i in range(5)]==[1,0,R(1,3),0,R(9,22)]
assert fixture[0][1]*h*h>c and sum(p*max(0,h-R('.42')*S(R('.999'),y))**2/(1+S(R('.999'),y))for y,p in fixture)>c
print("PASS strict counterexample for three moments alone")
assert (c*R(7758,3125)/h)**2-R(".448")>R(".23")
assert R(".23")*(critical-R(".104")*R(25,9))>R(".02")

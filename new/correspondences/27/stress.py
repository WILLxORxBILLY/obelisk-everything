from fractions import Fraction as Q
from random import Random
from itertools import product
from collections import Counter
def mul(q,r):
    a,b,c,d=q;e,f,g,h=r
    return (a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e)
def norm(q):return sum(a*a for a in q)
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from factory import reports,histories
from triad import decode
def amplitudes(M,r,word=None):
    V={}
    for bits,(i,j),key,calls in histories(r,word):
        v=(1,0,0,0)
        for a,b in calls:v=mul(M[2*(a^b)+a],v)
        if word=="xXyYXx":(i,j),key=bits[:2],bits[2:]
        V.setdefault(key,{})[i,j]=v
    result=[]
    for t in V.values():
        d=norm(t[0,0])
        assert all(norm(v)==d for v in t.values())
        W=[tuple(sum((-1)**(a*i+b*j)*v[k]for (i,j),v in t.items())for k in range(4))
           for a,b in product(range(2),repeat=2)]
        assert sum(map(norm,W))==16*d
        result.append((W,16*d))
    return result
def weights(M,r,word=None):
    V=amplitudes(M,r,word)
    return [sum(Q(norm(w[i]),d)for w,d in V)/len(V)for i in range(4)]
I=(1,2,0,0)
J=(1,0,2,0)
K=(1,0,0,2)
M=(I,J,I,K)
for r in reports():
    W=weights(M,r)
    assert W[3]==0
    print(r,*W)
assert weights(M,(0,0))==[Q(n,15625)for n in [3577,10000,2048,0]]
crossed=weights(M,(0,1,0),'xXyYXx')
assert crossed[-1]==Q(1024,3125)
wrong=weights(M,(0,1,0),'xXyYzZyYZzYyxX')
print('old crossed and swapped replay defect',crossed[3],wrong[3])
assert wrong[3]>0
rng=Random(27)
def quat():
    while not norm(v:=tuple(rng.randint(-7,7)for _ in range(4))):pass
    return v
for i in range(1024):
    m=tuple(quat()for _ in range(4))
    for r in reports():
        for w,d in amplitudes(m,r):assert not norm(w[3])
print('1024 quadruples x 10 spectator-resolved checks')
for rs in product(reports(),repeat=3):
    P=[weights(M,r) for r in rs]
    for i,j,k in product(range(4),repeat=3):
        w=(i//2,i%2,j//2,j%2,k//2,k%2)
        if decode(w)[2]:assert P[0][i]*P[1][j]*P[2][k]==0
print('13824 report and sign records')
# Exact phase rotation with tan(theta/2)=1/n on the first contact only.
for n in [1,10,100,1000]:
    e2=Q(4,n*n+1)
    W=weights(M,(0,0))
    p0,p1=W[1],W[3]
    leak=(1-e2/4)*p1+e2/4*p0
    assert leak*W[1]/4==Q(16,625)*e2
    print('squared deviation',e2,'lower witness',leak*W[1]/4)
assert 3*(36*2+64+196)//4==249
from physical import ket,apply,add,phase,proj,turn
for t in range(16):
    for x in range(4):
        v=add(ket(x),phase(ket(x+60),2))
        for j in range(4):v=proj(v,j,4+2*j,(t>>j)&1)
        for j in range(4):v=turn(v,j,5+2*j,(t>>j)&1)
        parity=(x.bit_count()+t.bit_count())%2
        assert v==(Counter() if parity else Counter({(x,0):32})),(t,x,v)
print('minus resource reverses exactly the reported sign on 64 basis-tag pairs')

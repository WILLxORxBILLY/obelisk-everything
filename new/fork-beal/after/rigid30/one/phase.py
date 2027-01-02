"""Check the exact section identities and replay the native example in both directions."""
from pathlib import Path
import sys,os
sys.path.insert(0,str(Path('../../closure21').resolve()))
from native import run,array
from itertools import product
from collections import Counter
G=[0,1,2,4,8,15]
def F(z):return int(z in G[1:])
def dots(x,y):return (x&y).bit_count()%2
def wal(d):
    return [sum((-1)**(F(z)^(z==d)^dots(z,t)) for z in range(16))//2 for t in range(16)]
odd=wal(-1)
print("odd",odd)
assert all(y%4==3 and abs(y)in(1,3) for y in odd)
B=[int(abs(y)==3)for y in odd]
assert sum(B)==6
rows=[[B[z^v]^B[z]^B[v]^B[0]for z in range(16)]for v in range(16)]
assert len(set(map(tuple,rows)))==16
assert all(r[x]^r[y]==r[x^y] for r in rows for x,y in product(range(16),repeat=2))
for d in range(1,16):
    a=wal(d)
    assert all(v%2==0 for v in a)
    assert Counter(map(abs,a))=={0:6,2:8,4:2}
    r=[(v//2)%2 for v in a]
    assert sum(r)==8 and all(r[x]^r[y]^r[0]==r[x^y]for x,y in product(range(16),repeat=2))
    print("d",d,"even",a)
for e,f,w in product([-1,0,1],[-1,0,1],range(8)):
    a=1+2*(e+f)+4*w
    assert ((a*a-1)//8)%2==((e>0)+(f>0)+e*f+w)%2
print("PASS 72 modular identities")
X=range(64)
A=[[x>>i&1 for x in X]for i in range(6)]
unit=[1]*64
base=[F(x&15)^((x>>4)&(x>>5))for x in X]
bad=[(x&15)==8 and bool(x&16)for x in X]
H=[base[x]^bad[x]for x in X]
assert sum(bad)==2
lines=['model Hyper { case 64 }','read one = '+array(unit)]
for i,col in enumerate(A):lines+=['read b%d = '%i+array(col)]
lines+=['read a = other(b0,b2)','read b = other(b1,b2)','read c = other(b0,b)',
        'read g1 = change(other(one,a),other(one,b))','read g2 = change(c,other(g1,b3))',
        'read g3 = change(b3,other(other(g1,g2),c))','read g4 = change(b4,other(b5,g3))',
        'read result = other(other(c,g2),other(g3,g4))','read target = '+array(H),
        'read desired = '+array(base),'read point = '+array([int(x%16==8)for x in X]),
        'prove force(one,1,other(point,g3),0)','prove force(one,1,other(target,result),0)',
        'refute covers(result,desired)','refute derive([result],desired)',
        'prove force(point,0,other(result,desired),0)','prove force(point,1,other(result,desired),"free")']
vals,r=run(Path(sys.argv[1]),'Hyper','\n'.join(lines)+'\n')
assert vals['result']==H and r['cost']['checker']==4
print("PASS all 64 words, two unavoidable wrong rows when the h=0 answer is copied to h=1", [x for x in X if bad[x]])
def outputs(t):
    z=t&15
    L=lambda mask:dots(t,mask)
    a,b,c,y,h=map(L,[5,6,7,8,16])
    i=(1^a)&(1^b)
    j=h&y
    allerr=c^j^(c&(i^j^y))
    noerr=L(11)^(((L(1)&L(8))^L(4))&((L(7)&L(26))^L(28)))
    return allerr,noerr
cases=[(x^y)+16*(1^dots(7,x))for x in G for y in G]
truth=[F(t&15)for t in cases]
assert len(set(cases))==25 and all(outputs(t)==(v,v) for t,v in zip(cases,truth))
for t in range(16):
    a,b=outputs(t)
    assert a==F(t)^(t==8) and b==F(t)
for L in ([5,6,16,8,7,8],[1,8,7,26,4,28]):
    assert len(set(tuple(dots(t,x)for x in L)for t in range(32)))==32
print("Two rank-five completions at h=0,1",[''.join(str(outputs(t)[j])for t in range(32))for j in [0,1]])
lines=['model Pair { case 36 }','read one = '+array([1]*36)]
for mask in [1,4,5,6,7,8,11,16,26,28]:
    lines+=['read t%d = '%mask+array([dots(mask,t)for t in cases])]
lines+=['read i = change(other(one,t5),other(one,t6))','read j = change(t16,t8)',
        'read k = change(t7,other(other(i,j),t8))','read first = other(t7,other(j,k))',
        'read m = change(t1,t8)','read n = change(t7,t26)',
        'read p = change(other(m,t4),other(n,t28))','read second = other(t11,p)',
        'read target = '+array(truth),'read miss = other(t7,k)',
        'prove force(one,1,other(first,target),0)','prove force(one,1,other(second,target),0)',
        'prove derive([first],target)','prove derive([second],target)',
        'refute derive([miss],target)','refute covers(miss,target)']
vals,r=run(Path(sys.argv[1]),'Pair','\n'.join(lines)+'\n')
assert vals['first']==vals['second']==truth and r['cost']['checker']==6
print("Two three-product controls agree on all 36 label pairs over 25 attained words")
def mask_sum(mask):
    return [3<<(2*i) for i in range(4) if mask>>i&1]
def wedge2(A,B):
    R=set()
    for x,y in product(A,B):
        if not x&y:R.symmetric_difference_update({x|y})
    return R
n=0
for a,b in product(range(16),repeat=2):
    W=wedge2(mask_sum(a),mask_sum(b))
    common=255
    for w in W:common&=w
    for f in range(256):
        lhs=not wedge2([1<<i for i in range(8) if f>>i&1], W)
        assert lhs==(not (f&~common))
        n+=1
print("PASS unrestricted coordinate wedges",n)
def sym(a,b):
    return dots(((a&85)<<1)^((a&170)>>1),b)
D=(124,176)
assert sym(*D)
V=[x for x in range(256) if not any(sym(x,d) for d in D)]
def project(mask,v):
    return v & sum(mask_sum(mask))
def poly(v):
    return (v&(v>>1)&85).bit_count()&1
def deg(func):
    basis=[]
    space=[0]
    for x in V:
        if x not in space:
            basis.append(x)
            space.extend([x^y for y in space])
    assert len(basis)==6
    tab=list(map(func,space))
    for i in range(6):
        for j in range(64):
            if j>>i&1:tab[j]^=tab[j^(1<<i)]
    return max(k.bit_count()for k,x in enumerate(tab) if x)
def product_at(v,d):
    return poly(project(6,v^d))&poly(project(8,v^d))
ds=[deg(lambda v:product_at(v,d)^product_at(v,0))for d in D]
assert deg(lambda v:product_at(v,0))<=3 and max(ds)==3
print("PASS quartic cancels on V, cubic variation degrees",ds)

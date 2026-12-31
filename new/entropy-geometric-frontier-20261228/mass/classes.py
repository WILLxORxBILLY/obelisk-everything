"""Control witnesses for the balanced product classification. No floating-point rank."""
import runpy
from pathlib import Path
globals().update({k:x for k,x in runpy.run_path(str(Path(__file__).with_name('mass.py'))).items() if not k.startswith('_')})
def rank(cols):
    basis={}
    for a in cols:
        while a:
            j=a.bit_length()
            if j not in basis:basis[j]=a;break
            a^=basis[j]
    return len(basis)
def packs(a):
    return sum(x<<i for i,x in enumerate(a))
def spaces(bits,L):
    p=[packs(bits[j:]+bits[:j])for j in I]
    ds=[(x^(x>>256))&((1<<256)-1) for x in p]
    assert rank(p)==L and rank(ds)==L-256
    assert all(all(x>>i&1==(x>>(i%cell)&1)for i in range(256))for x in ds)
    # Projected evaluation signatures and residue-code separation.
    assert len({tuple((z>>i)&1 for z in ds)for i in range(256)})==cell
    print('binary rank',L,'difference dimension',rank(ds),'classes',cell)
for cell,bits,L in ((4,[(1-x)//2 for x in f],259),(16,s,265)):
    spaces(bits,L)
R8=range(8)
def predicted(d,e,split,orient):
    # Integer directions before common scaling.
    return [sum(inv(parity(a&c))*orient[i]for i,c in d.items() if not split(i))+
        sum(inv(parity(a&c))*orient[i]for i,c in e.items() if split(i))for a in R8]
def check(d,e,split,reverse=0):
    fixed=[i for i in range(256)if not split(i)]
    signs=[inv(parity(i&reverse))for i in range(256)]
    for j,i in enumerate(fixed):signs[i]=inv((j+reverse)%2)
    assert not sum(signs[i] for i in fixed)
    p=predicted(d,e,split,signs)
    assert sum(p)==0
    return Q(sum(x*x for x in p),8)
unit=Q(1,4096)
D={i:i+1 for i in range(7)}
def recover(d,e):
    table=[]
    for a in R8:
        x=[inv(parity(a&d[i])) if i in d else 0 for i in range(256)]
        y=[inv(parity(a&e[i])) if i in e else 0 for i in range(256)]
        z=[Q(1,512)+(x[i]-Q(sum(x),256)+j*y[i])*unit/2 for j in (1,-1) for i in range(256)]
        assert min(z)>0 and sum(z)==1
        table.append(z)
    assert all(sum(t[i]for t in table)==Q(1,64)for i in I)
    return table
table=recover(D,D)
a=A/(1-7*unit*unit)
assert R(a,B,0,7*unit*unit)==0 and a+B<1
for j in I:
    mask=lambda i:(j>>(i%8)&1)^((i>>3)&(j>>8))
    assert check(D,D,mask,j)==7
    m=[sum(t[i]*f[(i+j)%512] for i in I)for t in table]
    assert sum(m)==0 and sum(x*x for x in m)/8==7*unit**2
print('Seven independent directions, 512 split patterns and all four-slide delays passed')
d={0:1};e={4:1}
table=recover(d,e)
assert all(check(d,e,lambda i:parity((i%4)&j)^(j>>2))==1 for j in R8)
assert check(d,e,lambda i:i>>2&1)==4
assert check(d,e,lambda i:(i>>2&1)^1)==0
print('Pair 0 vs 4 hidden at four residues, squared lengths 4 or 0 on the larger bank')
# Sorted address counterexample: an extra column makes a nonzero cross term.
X=[1,-1,1,-1,1,-1,1,-1]
Y=[1,1,-1,-1,1,1,-1,-1]
def dot(x,y):return sum(Q(k*m,1024+k+m)for k,m in zip(x,y))
assert dot(sorted(X),sorted(Y))>0
for j in range(1,100):
    a=Q(j,100)
    b=(1-a)*Q(5,8)
    for e0 in (Q(0),Q(1,3),Q(1)):
        z=(R(a,b,e0,e0**2)+R(a,b,-e0,e0**2))/2
        assert z==R(a,b)+(64*a-6*(a+b*b)*a*(1-a)+12*a*a*b*b)*e0**2+3*a*a*(1-a)**2*e0**4
print('PASS')

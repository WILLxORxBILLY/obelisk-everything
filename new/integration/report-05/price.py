"""Directed endpoints for the tangent test. All eigenvalue operations use certified Arb balls."""
from flint import arb as R, arb_mat as Mat, ctx
import json,sys
from pathlib import Path
ctx.prec=240
ix=range(4)
def mat(f): return Mat([[f(i,j) for j in ix] for i in ix])
def tensor(A,B):return mat(lambda i,j:A[i//2,j//2]*B[i%2,j%2])
perm=[0,2,1,3]
def flip(A):return mat(lambda i,j:A[perm[i],perm[j]])
I=mat(lambda i,j:int(i==j))
b=Mat([[5,1],[1,5]])/10
d=Mat([[4,0],[0,-4]])/10
A=tensor(b+d,b)
B=tensor(b,b)
m=(A+flip(A))/2
def roots(Z):
    x=Z.eig(multiple=True,algorithm='rump')
    assert all(y.imag.contains(0) for y in x)
    return sorted((y.real for y in x),key=lambda v:float(v))
def trlog(Z):
    x=roots(Z)
    assert all(t>0 for t in x)
    return sum(t*t.log() for t in x)
# Rational input, specified in units 10^-8.
offset=[1662659,20070815,2960138]
x,y,z=offset
T=B+Mat([[0,x,-x,0],[x,y,0,z],[-x,0,-y,-z],[0,z,-z,0]])/10**8
a=roots(T)
assert all(t>0 for t in a) and all(a[i+1]>a[i] for i in range(3))
P=[]
for i in ix:
    f=I
    for j in ix:
        if j!=i:f=f*(T-I*a[j])/(a[i]-a[j])
    P.append(f)
logT=I*0
G=I*0
for i in ix:
    logT+=P[i]*a[i].log()
    for j in ix:
        L=1/a[i] if i==j else (a[i].log()-a[j].log())/(a[i]-a[j])
        G+=P[i]*A*P[j]*L
plus=(G+flip(G))/2
minus=(G-flip(G))/2
assert (G*T).trace().contains(1)
odd=max(sum(abs(minus[i,j]) for j in ix) for i in ix)
assert odd<R('0.000001')
spec=roots(plus)
assert spec[0]>R('0.1889') and spec[-1]<R('1.8128')
log2=R(2).log()
raw=(trlog(A)-(A*logT).trace())/log2
base=(trlog(m)-trlog(B))/log2
c=(trlog(A)-(A*logT).trace()+1-(plus*B).trace()-R('0.000001'))/log2
assert c>R('0.2707184') and base>R('0.27042209')
slope=R('1.6239')/log2
assert slope<R('2.343')
U=R('0.270541306944')
lower=R('0.2707184')
ordinary=R('0.27042209')
allmin=(lower-U)/R('2.343')
twomin=(2*lower+2*ordinary-4*U)/R('2.343')
assert allmin>R('.0000755') and twomin>R('.0000493')
fmax=(U-ordinary)/(lower-ordinary)
scale=10**12
def br(x):
    k=int((x*scale).mid().floor().unique_fmpz())
    assert x*scale>k-1 and x*scale<k+2
    return [k-1,k+2]
out=dict(scale=scale,offset=offset,denominator=10**8,spectrum=list(map(br,a)),gradient=[[br(G[i,j]) for j in ix] for i in ix],
    evenSpectrum=list(map(br,spec)),oddBound='0.000001',tangent=br(raw),corrected=br(c),ordinary=br(base),slope=br(slope),
    minMean=br(allmin),minPairSum=br(twomin),maxZeroFraction=br(fmax))
src=json.dumps(out,indent=1,sort_keys=True)+'\n'
path=Path('certificates/price.json')
if '--write' in sys.argv:path.write_text(src)
assert src==path.read_text()
print('Certified selector tangent and disturbance tests',br(c),br(allmin),br(twomin),br(fmax))

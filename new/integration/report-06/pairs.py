"""Directed entropy bounds for paired origin decisions."""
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
l2=R(2).log()
def h(p):return -(p*p.log()+(1-p)*(1-p).log())/l2
def ent(t):return h((1+t)/2)
def S(mat):return -trlog(mat)/l2
base=S(B)-S(m)
delta=S(B)-S(A)
joint=S(m)-S(A)
adj=ent(R(5).sqrt()/5)+ent(R(1)/5)-S(m)
U=R("0.270541306944")
def bounds(x):
    scale=10**12
    i=int((x*scale).mid().floor().unique_fmpz())
    assert i-1<x*scale and x*scale<i+2
    return [i-1,i+2]
cases={}
for name,requests,mixture in [
    ('edge',delta/2,adj),('edgeFlip',joint,adj),
    ('diagonal',delta,base),('diagonalFlip',joint,base)]:
    gap=requests-mixture-2*(U-base)
    assert 0<gap and gap<1
    lo,hi=1,500000
    while hi-lo>1:
        mid=(lo+hi)//2
        if h(R(mid)/10**6)<gap:lo=mid
        else:hi=mid
    assert h(R(lo)/10**6)<gap and h(R(hi)/10**6)>gap
    cases[name]=dict(rows=bounds(requests),output=bounds(mixture),gap=bounds(gap),ppm=lo,
                     h=bounds(h(R(lo)/10**6)),reuse=bounds(1+base+(requests-mixture)/2))
    print(name,cases[name])
data=dict(scale=10**12,base=bounds(base),cases=cases)
path=Path("certificates/pairs.json")
src=json.dumps(data,indent=1,sort_keys=True)+'\n'
if "--write" in sys.argv:path.write_text(src)
assert path.read_text()==src

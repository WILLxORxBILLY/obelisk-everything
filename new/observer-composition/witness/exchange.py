"""Exact interchange and reuse of the actual two compiled words. Integer adapter explicit."""
from fractions import Fraction as F
import json,sys,struct
from pathlib import Path
import experiment as e
sys.path.insert(0,'peer')
import pair,emit,machine
from sympy import Matrix,diag,Rational
d=json.loads(Path("peer/six.json").read_text())
w=pair.Walk().build()
assert w.report()['sha256']==json.loads(Path('peer/peerLedger.json').read_text())['sha256']
assert pair.check_algebra()==e.data(e.M)==d['integer_rows']
assert d['column_ab']==list(map(list,e.E)) and d['row_ti']==[[j//5+1,j%5] for j in e.J]
scale=diag(*d['tick_denominators'])
assert Matrix(d['physical_inverse']).applyfunc(Rational)==e.M.inv()*scale
cmd=list(struct.iter_unpack('<HHB',Path('fold.bin').read_bytes()))
def evalgate(x,t,s,b):
 if b==0 or machine.hit(x[t],x[s]):x[t]^=x[s]
def unpack(L):
 assert all(v in (0,1) for v in L)
 return sum(v<<i for i,v in enumerate(L))
def read1(z):
 x=[0]+[1<<j for j in range(8)]
 for j,v in zip(e.J,z):
  p,q=e.sig(j);x.extend([2*(int(v)%7),p+8*q])
 x.extend([0]*(1424-len(x)));old=x[:]
 for k,c in enumerate(cmd,1):
  evalgate(x,*c)
  if k==28455:
   assert x[203]==1
   y=[unpack(x[i:i+3]) for i in range(204,234,3)]
   assert all(0<=v<7 for v in y)
 assert x==old
 return Matrix(y)
def read2(z):
 # Caller holds integer samples through both passes. Compute using actual first output.
 v=read1(z)
 rem=Matrix(z)-e.M*v
 assert all(t%7==0 for t in rem)
 u=read1(rem/7)
 return [(int(x)+24)%49-24 for x in v+7*u]
def taps(x,ref=0):
 # Read the compiled recipient tape's retained rails, then verify its undo.
 plan=emit.load();a=[0]+[1<<i for i in range(8)]+[1,3,3,ref]+[0]*407+x
 a.extend([0]*(w.high-len(a)));old=a[:]
 for op in plan:evalgate(a,*op)
 for k,op in enumerate(w.cmd,1):
  evalgate(a,*op)
  if k==retain:
   z=tuple(unpack(a[i:i+n]) for i,n in zip(pair.DATA,pair.WIDTH))
 for op in reversed(plan):evalgate(a,*op)
 assert a==old
 return Matrix(z)
retain=w.report()['cuts']['retain']
base=taps(pair.BASE)
for a,b in pair.CUT:
 for sign in (-1,1):
  x=pair.perturb(a,b,sign)
  if min(x)<0:continue
  z=taps(x)-base
  assert list(read1(z))==[q%7 for q in pair.expected_prefix(x,pair.BASE)]
z=taps(pair.I,1)-taps(pair.II,1)
assert read2(z)==pair.expected_prefix(pair.I,pair.II)
print("Blueprint 15 live rails through Observer 38 tape, all attainable unit perturbations and I / II. Undo passed.")
signed=d['signed_test']
assert read2(2*scale*Matrix(list(map(Rational,signed['y']))))==[2*i for i in range(1,11)]
for j,c in enumerate(d['six_bin_controls']):
 z=2*scale*Matrix(list(map(Rational,c['installed'])))
 assert list(read1(z))==[int(k==j) for k in range(10)]
for c in d['six_bin_controls']+[d['original_I_II'],d['last_four']]:
 n=c['n']
 for side in ('aligned','crossed'):
  a,b=c['a'],c['b']
  pts=[(a,b),(a+1,b+1)] if side=='aligned' else [(a,b+1),(a+1,b)]
  x=Matrix.zeros(n,n)
  for i,j in pts:x[i,j]+=1;x[j,i]+=1
  L=Matrix.zeros(n,n)
  for i in range(n-1):L[i,i+1]=L[i+1,i]=1;L[i,i]-=1;L[i+1,i+1]-=1
  for row in c[side]:
   assert [F(sum(x[:i,:i]))/4 for i in range(1,n)]==list(map(F,row))
   x=x+(L*x+x*L)/4
print("Official 1..10 exact via two passes, all ten half-mass columns via one, twelve positive traces verified.")

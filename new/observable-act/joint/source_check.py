"""Verify pinned text identity and small exact examples. No major conjecture is an input."""
import hashlib,subprocess,math,os,json
from pathlib import Path
from fractions import Fraction as Q
from itertools import product
from derive import save
base=os.environ.get('MATH')
pin='a2bbc6fd79ca59f967fa6599169d1e688ca75185'
refs=json.load(open('sources.json')) if not base else {}
if base:
 for pattern,i,j in [('Vacuum*I-Failure*/build/main.tex',3383,3401),('Robust*IV-*/build/main.tex',1216,1234),('Tidal*/build/main.tex',399,423),('The-arith*/I/paper.tex',1029,1046)]:
  p,=Path(base,'preprints').glob(pattern);f=str(p.relative_to(base))
  blob=subprocess.check_output(['git','-C',base,'show',pin+':'+f])
  assert p.read_bytes()==blob
  refs[f]=dict(pin=pin,sha256=hashlib.sha256(blob).hexdigest(),lines=[i,j],excerpt=blob.decode().splitlines()[i-1:j])
 if Path('sources.json').exists():assert refs==json.load(open('sources.json'))
 else:save('../sources.json',refs)
# Arithmetic I: direct minors, congruence, norm, tensor witnesses
assert 1*16-4*4==0 and 1*0-4*4==-16 and 1+16+16==33<64
for k in range(1,65):assert (16-0)*1**(k-1)==16
# Newton III: Gaussian integer powers. Reflections leave XY and norm invariant.
def moment(x,y,z,m):
 a,b=1,0
 for _ in range(m):a,b=a*x-b*y,a*y+b*x
 # squared norm and numerator uniquely determine the term
 return (a,b,x*x+y*y+z*z)
for t,m in product(range(-3,4),range(2,13)):
 assert len({(moment(3,t,4*i,m),moment(t,4,3*j,m)) for i,j in product([-1,1],repeat=2)})==1
for i,j in product([-1,1],repeat=2):
 assert Q(moment(3,4*i,0,2)[1],5**5)==Q(i*24,3125)
 assert Q(2*moment(4,3*j,0,2)[1],5**5)==Q(j*48,3125)
# Fluid IV: independent exact finite tail identity for the two allowed limiting ratios.
for n in range(3,21):
 for r in [Q(1,2*n),Q(2,n)]:
  for p in (1,2):
   assert sum(r**(p*j) for j in range(40))+r**(40*p)/(1-r**p)==1/(1-r**p)
assert sorted(4*a+2*b+c for a,b,c in product(range(2),repeat=3))==list(range(8))
print('Four source excerpts, minor and projection checks, finite tails, eight codes. Full-paper proofs not assumed.')

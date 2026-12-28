"""Check the finite boundaries and the final sources against replay digests."""
import hashlib, re, sys
from math import comb
from fractions import Fraction as Q
from itertools import product
from pathlib import Path

if not __debug__:
    raise RuntimeError("Use assertions")
root=Path(__file__).resolve().parent
print('Python',sys.version.split()[0])
print('k, minimum mass denominator test at self, mean, lower size, upper class count')
for k,a,b in [(4,0,4),(8,4,16),(9,1,9),(12,4,16)]:
    test=[((k-2*d)**2-a)*((k-2*d)**2-b) for d in range(k+1)]
    assert min(test)>=0
    mean=Q(sum(comb(k,d)*x for d,x in enumerate(test)),2**k)
    assert mean==3*k*k-2*k-(a+b)*k+a*b
    size=(test[0]+mean-1)//mean
    print(k,test[0],mean,size,2**k//size)
res=[]
for m in range(287,339):
    for a in range(m+1):
        for f in range(1,min(m-286,m-a)+1):
            if (m-a-f)%2 or 64*f>3*m: continue
            if 3*(a*a+m*f)**2==64*f*m**3:
                res.append((m,a,f,(m-a-f)//2))
assert res==[(294,252,8,17)]
print('Shell results M,A,F,B',res)
# Every Boolean output on a local triple compatible with all singleton and pair tests.
accepted=[]
for f in product(range(2),repeat=8):
    if all(sum((-1)**((i&mask).bit_count()) for i in range(8) if f[i])==0
           for mask in range(1,7)):
        accepted.append(''.join(map(str,f)))
assert accepted==['00000000','01101001','10010110','11111111']
print('3-sign local outputs among 256',accepted)
# Full alternating F18 frame with six positive pairs. For each nonzero
# target choose a unit vector that sees it, then check the pulled-back probe.
def pair(x,y):
    return (((x & 0x555)<<1 | (x & 0xaaa)>>1) & y).bit_count()%2
def turn(actor,x):
    return x^actor if pair(actor,x) else x
for y in range(1,4096):
    e=next(1<<j for j in range(12) if pair(1<<j,y))
    assert turn(y^e,e)==y
    assert all(pair(e,turn(y^e,1<<i))==pair(y,1<<i) for i in range(12))
print('4095 nontrivial F18 targets checked on all basis inputs')
for u,a,b in [(Q(4,147),Q(269,294),Q(17,294)),
              (Q(12,961),Q(1631,1922),Q(267,1922))]:
    assert u+a+b==1
    d=a-b
    t=d*d+u
    assert 64*u==3*t*t and 0<t<=1
    print('Shell law',u,a,b,'d,t',d,t,'mass per raw curved, aligned, mixed',u/4096,a/269,b/17)
log=(root/'lean.log').read_text()
sources=list(root.rglob('*.lean'))
assert len(sources)==7 and log.count('exit 0\n')==15 and 'sorryAx' not in log and 'error:' not in log
log0=(root/'native.log').read_text()
assert log0.endswith('PASS\n') and log0.count('.j_')==43 and 'sorryAx' not in log0
for file in sources+list(root.glob('*.obl')):
    digest=hashlib.sha256(file.read_bytes()).hexdigest()
    assert digest in (log if file.suffix=='.lean' else log0),file
decls=re.findall(r"^'(PacketLoss|PacketPrior|PacketSupport|PacketWeights|PacketTransport|OneTurn)\.",log,re.M)
for axioms in re.findall(r'depends on axioms: \[([^]]*)\]',log+'\n'+log0):
    assert set(axioms.split(', ')) <= {'Classical.choice','Quot.sound','propext'}
print('Study input digests match, 15 compiles,',len(decls),'new Lean dependency reports, 43 adapted native judgments')
print('PASS')

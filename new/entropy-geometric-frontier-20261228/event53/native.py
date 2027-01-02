"""Native masks, executed edges and refusal tests on each local projection."""
import json,sys
from pathlib import Path
from functools import reduce
sys.path.insert(0,str(Path.cwd()))
from build import p,q,B
D=json.load(open('build.json'));assert __debug__
def op(name,*seq):return reduce(lambda a,b:f'{name}({a},{b})',seq)
def xor(*seq):return op('other',*seq)
def mul(*seq):return op('change',*seq)
def c(x):return 'k'+str(x)
def cmp(x,s):return f'compare({c(x)},{s})'
def bits(n,arr):return 'read '+n+' = ['+','.join(str(int(x))for x in arr)+']\n'
def case(n,arr):return 'case '+n+' = ['+','.join(arr)+']\n'
def rd(n,v):return 'read '+n+' = '+v+'\n'
def eq(x,y):return f'prove force(zero,0,other({x},{y}),0)\n'
def start(n):
 s=Path('Latch.obl').read_text().split('g = produce')[0].replace('model Latch','model '+n)
 # Reconstruct all charged masks from positive pairs, and other masks by XOR.
 for t,parents in D['grades'].items():
  a=int(t)
  s+=c(a)+' = '+(('produce('+c(parents[0])+','+c(parents[1])+')')if parents else 'p'+str(a.bit_length()-1))+'\n'
 for x in range(1,256):
  if not q(x):s+=c(x)+' = '+xor(*[c(1<<i)for i in range(8)if x>>i&1])+'\n'
 return s
def save(n,s):
 Path(n+'.obl').write_text(s)
 print(n,sum(t.startswith(('prove','refute'))for t in s.splitlines()),'judgments',len(s),'source bytes',s.count('change('),'change occurrences')
for typ,n in enumerate(['Bundle','Pairs','Flex']):
 g=D['templates'][typ];s=start(n);code=dict(g['code']);states=list(code.values())
 s+=case('here',map(c,states))+bits('one',[1]*len(code))+rd('zero','other(one,one)')
 probes=['obs'+str(j)for j in range(8)]
 for j,b in enumerate(probes):s+=rd(b,cmp(1<<j,'here'))
 # For the adaptive case, synthesize decoding columns by equality with the row
 # using the actual nonsingular chart. Table membership is also tested by derive.
 if typ==2:
  for m,x in code.items():
   s+=rd('e'+str(m),mul(*[a if p(1<<i,x)else xor('one',a)for i,a in enumerate(probes)]))
 for j,k in enumerate(g['dual']):
  truth='want'+str(j);b='b'+str(j)
  s+=bits(truth,[m>>j&1 for m in code])
  if k:
   f=cmp(k,'here');f=xor('one',f) if p(k,1)else f
  else:f=xor(*['e'+str(m)for m in code if m>>j&1])
  s+=rd(b,f)+eq(b,truth)
  s+='prove derive(['+','.join(probes)+'],'+truth+')\n'
 for j,r in enumerate(g['dependencies']):
  # Every candidate, including refusal. Missing cross-register parents are
  # tested by the global guard, outside these local action projections.
  src=[m for m in code if m&r==r and not(m>>j&1)]
  dest={m:m|1<<j if m in src else m for m in code}
  a='a'+str(j);u='out'+str(j);permit='allow'+str(j)
  s+=rd(permit,mul(xor('one','b'+str(j)),*['b'+str(l)for l in range(len(g['dual'])) if r>>l&1]))
  s+=bits(a,[m in src for m in code])+eq(permit,a)
  calls=[]
  for m,t in dest.items():
   x,y=code[m],code[t]
   calls.append(f'turn({c(x^y)},{c(x)})' if x!=y else c(x))
  s+=case(u,calls)
  for k in range(8):
   z='goal'+str(j)+'p'+str(k)
   s+=bits(z,[p(1<<k,code[t])for t in dest.values()])
   s+=eq(cmp(1<<k,u),z)
  if typ==2:
   for k in range(8):
    z='select'+str(j)+'p'+str(k)
    s+=bits(z,[(code[t]^code[m])>>k&1 for m,t in dest.items()])
    # Compile each bit of the commanded mask, with 0 meaning refusal.
    s+=eq(xor('zero',*['e'+str(m) for m,t in dest.items()if (code[t]^code[m])>>k&1]),z)
  else:
   actor=g['actors'][j]
   s+=eq(mul(permit,cmp(actor,'here')),permit)
   s+=eq(mul(permit,cmp(actor,u)),permit)
   s+=eq(xor(cmp(g['dual'][j],'here'),cmp(g['dual'][j],u)),permit)
 save(n,s)
# Visible permission masks of the six-vertex high component.
n='Future'
s=start(n);masks=[m for m,r in D['frontier']if m<64];E=dict(D['frontier'])
for j in range(6):s+=bits('r'+str(j),[E[m]>>j&1 for m in masks])
s+=bits('plus',[m&1 and not(m&8) for m in masks])+bits('minus',[m&8 and not(m&1)for m in masks])
s+=rd('zero','other(r0,r0)')+bits('one',[1]*len(masks))
s+=rd('pending',xor('one',mul(*[xor('one','r'+str(j))for j in [1,2,3]])))
s+=eq('plus','change(other(one,r0),pending)')+eq('minus','change(r0,other(one,pending))')
for j in range(4):
 z=','.join('r'+str(k)for k in range(6)if k!=j)
 s+=f'refute covers([{z}],plus)\n'
s+='prove derive([r0,r1,r2,r3],plus)\nprove derive([r0,r1,r2,r3],minus)\n'
save(n,s)

"""All 255 questions through the same rotating stock and 120-step program.
Bounds for squared radii are rounded OUTWARD on an integer lattice. No branch
uses a rounded tie. Stop with an error if a bound cannot certify a comparison."""
from pathlib import Path
import sys,json
sys.dont_write_bytecode=True
sys.path.insert(0,'.')
from rail import *
from charge import B as compare, q
assert __debug__
PANEL=json.loads(Path('panel.json').read_text())
word=json.JSONDecoder().raw_decode(Path('peer.log').read_text())[0]['optimal'][1]['word'].split()
assert len(word)==19
D=1<<384
def enc(x):return int(x*D),-int(-(x*D)//1)
def fmt(s):return [str(x)for x in s]
def run(x,y,probe=False):
 i,l=x;j,z=y
 k=phase(i,j)
 if k<0:return x,-1
 g=ratio[i%2]
 a=g.numerator*l[0]*z[0];b=g.numerator*l[1]*z[1]
 n=g.denominator*D
 if probe:
  assert 64*a>16*n*D and b<16*n*D
  return (k,(a//(16*n),-(-b//(16*n)))),2
 s=next(i for i in range(3)if b<=n*D*4**i)
 n*=4**s
 assert 4*a>n*D
 lo=a//n;hi=-(-b//n)
 assert D//4<lo<=hi<=D
 return (k,(lo,hi)),s
initial,_,_=stock()
bank=[(i,enc(r(u[0])))for i,u in enumerate(initial)]
states=[bank[3*compare(d,PANEL['short'][0])]for d in range(256)]
def wordtest():
 for x in [0,3]:
  for y in [0,3]:
   for length,k in [(6,0),(19,1),(27,2)]:
    row=json.JSONDecoder().raw_decode(Path('peer.log').read_text())[0]['optimal'][k]
    for bit in (0,3):
     p=bit;u=initial[bit];hits=0
     for name in row['word'].split():
      j={'X':x,'Y':y}.get(name)
      if j is None:j=int(name)
      v,_=compose(u,initial[j])
      if v:p=(p-1)%6;hits+=1;u=v
     assert p==bit^(3 if (k==0 or k==1 and x or k==2 and x and y) else 0)
     assert hits==row['table'][2*((x//3 if k else 0)+(2*(y//3)if k==2 else 0))+bit//3]['hits']
wordtest()
print('Exact K on each encoded target/control input of same-slot words of lengths 6,19,27')
H=F(99,100)
assert H**2*F(199,200)**2>F(27,28) and F(201,200)**2*F(27,28)<H**2
traces=[[]for _ in range(256)];banks=[];events=[0,0,0,0];hits=0
for t,(x,a) in enumerate(zip(PANEL['short'],PANEL['actors'])):
 nxt=[];bs=[];switch=[]
 for i in range(6):
  v,s=run(bank[(i+1)%6],bank[i-1])
  nxt.append(v);bs.append(fmt(bank[i][1]));switch.append(s)
 banks.append([bs,switch])
 for d in range(1,256):
  old=states[d];i,u=old
  assert i==3*compare(d,x)
  out=[run(old,bank[j],True)for j in (4,1)]
  assert [h[1]for h in out]==([2,-1]if i==0 else[-1,2])
  y=compare(d,a);v=old;branches=''
  for m in word:
   v,s=run(v,bank[3*y if m=='X'else int(m)])
   events[s+1]+=1
   branches+='.' if s<0 else str(s)
  assert v[0]==3*compare(d,x^a)
  assert branches.count('.')==19-(6+3*y)
  traces[d].append([i,y,branches,fmt(u),fmt(out[i//3][0][1])])
  states[d]=v
 bank=nxt
for d,z in enumerate(traces[1:],1):
 assert sum(1 if x[0]==0 else -1 for x in z)==8*(2*q(d)-1)
print('120 stock updates, 255 questions evaluated separately, CNOT attempts by refusal/offset 0/1/2',events)
print('All 30600 two-probe signed readings match the actual pre-state and have exactly one live output')
# Preserve full interval records for three representative questions. All branch traces and initial states suffice for replay.
store('bridge',dict(bits=384,word=word,banks=banks,examples={i:traces[i]for i in [1,3,255]},counts=events,
 signals=[''.join('+'if x[0]==0 else '-'for x in z) for z in traces[1:]]))

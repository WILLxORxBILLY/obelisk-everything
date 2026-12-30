"""Universal Boolean check of the native gate DAG after abstracting its fixture columns.
Use reduced ordered binary decision diagrams and independent finite packet data."""
from pathlib import Path
from functools import cache
from collections import Counter
from fractions import Fraction as Q

import re,hashlib,contextlib,io,runpy,csv

if not __debug__:raise RuntimeError('Assertions needed')
here=Path(__file__).resolve().parent
src=here/'GatePacket.obl'
print(src.name, hashlib.sha256(src.read_bytes()).hexdigest())
# Equal subtrees collapse, otherwise a canonical node is keyed by the earliest
# remaining variable and the two ordered child IDs.
wires=[c+str(j) for j in reversed(range(9)) for c in 'iab']+[
       c+str(j) for j in range(9) for c in 'xuy']
n=len(wires)
assert n==54 and len(set(wires))==n
nodes=[(n,0,0),(n,1,1)]
@cache
def mk(s,a,b):
    if a==b:return a
    assert 0<=s<min(nodes[a][0],nodes[b][0])
    nodes.append((s,a,b))
    return len(nodes)-1
@cache
def op(name,a,b):
    assert name in ('other','change','or')
    t=min(nodes[a][0],nodes[b][0])
    if t==n:
        return {'other':a^b,'change':a&b,'or':a|b}[name]
    u,v=nodes[a][1:] if nodes[a][0]==t else (a,a)
    x,y=nodes[b][1:] if nodes[b][0]==t else (b,b)
    return mk(t,op(name,u,x),op(name,v,y))
def neg(a):return op('other',a,1)
def every(args):
    v=1
    for a in args:v=op('change',v,a)
    return v
def some(args):
    v=0
    for a in args:v=op('or',v,a)
    return v
def mux(c,a,b):
    return some([every([c,a]),every([neg(c),b])])
@cache
def count(start,root):
    k,l,r=nodes[root]
    assert k>=start
    if root<2:return root<<(n-start)
    return (count(k+1,l)+count(k+1,r))<<(k-start)

def parse(s,w):
    # No evaluation of commands as Python. Only grammar over named Boolean columns.
    def expr(i):
        m=re.compile('[a-zA-Z][a-zA-Z0-9]*').match(s,i)
        token=m.group()
        j=m.end()
        if token not in ('other','change'):
            return w[token],j
        assert s[j]=='('
        x,j=expr(j+1)
        assert s[j]==','
        y,j=expr(j+1)
        assert s[j]==')'
        return op(token,x,y),j+1
    v,j=expr(0)
    assert j==len(s)
    return v

def apply(args):
    w={}
    for ln in src.read_text().splitlines():
        if ln.startswith(('#','model ','prove ','refute ')):continue
        key,s=re.fullmatch(r'read (\w+) = (.+)',ln).groups()
        assert key not in w
        if s.startswith('['):
            assert re.fullmatch(r'\[[01](,[01]){15}\]',s)
            if key=='one':
                assert '0' not in s
                w[key]=1
            else:w[key]=args[key]
        else:w[key]=parse(s,w)
    return w,{key:w['out'+key] for key in wires}

def code(w,prefix,val):
    return every(w[prefix+str(k)] if val>>k&1 else neg(w[prefix+str(k)]) for k in range(9))
def region(w,prefix,lo,hi):
    return some(code(w,prefix,z) for z in range(lo,hi))

inputs={c:mk(t,0,1) for t,c in enumerate(wires)}
w,out=apply(inputs)
v,back=apply(out)
assert back==inputs
equal=every(some([every([inputs['i'+str(k)],inputs['a'+str(k)]]),
                  every([neg(inputs['i'+str(k)]),neg(inputs['a'+str(k)])])]) for k in range(9))
assert w['hit']==equal==v['hit']
assert w['clean']==v['clean']==0
assert count(0,equal)==2**45
# specification is a controlled exchange of whole words, with the new address
# on the first guest. No operator from words.py is used to derive expectations.
for c,d in zip('iabxuy','bbiyux'):
    for j in map(str,range(9)):
        assert out[c+j]==mux(equal,inputs[d+j],inputs[c+j])
print('All',2**54,'binary inputs. Exact controlled map and self-inverse on all 54 bits.')
def actual(w):
    return every([*(region(w,c,0,294) for c in 'iab'),
                  *(some([region(w,c,286,294),code(w,d,0)]) for c,d in [('i','x'),('b','y')])])
def negative(w,i,x):
    return some([region(w,i,269,286),every([region(w,i,286,294),w[x+'0']])])
domain=actual(inputs)
assert actual(out)==domain
assert count(0,domain)==4382*4382*294*512
assert count(0,every([domain,equal]))==4382*4382*512
assert every([domain,w['before']])==every([domain,negative(inputs,'i','x')])
assert every([domain,w['payload']])==every([domain,equal,negative(inputs,'a','u')])
assert every([domain,w['temp']])==every([domain,mux(every([equal,region(inputs,'i',286,294)]),
    inputs['u0'],inputs['x0'])])
assert w['restored']==inputs['x0']
assert every([domain,neg(equal),w['scratch']])==0
print('Valid packet states',count(0,domain),'hits',count(0,every([domain,equal])),
      'all replies and rank validity checked.')
# Negative controls. One naive map overwrites the held rank. One leaves the
# guest records unswapped. A padless flat cannot store an incoming nonzero rank.
assert every([domain,equal,op('other',inputs['x0'],inputs['y0'])])!=0
assert every([domain,equal,op('other',inputs['a0'],inputs['b0'])])!=0
bare=lambda w:some([region(w,'a',286,294),code(w,'u',0)])
broken=every([domain,bare(inputs),neg(bare(out))])
assert count(0,broken)==8*286*512*511
assert every([domain,neg(bare(inputs)),bare(out)])!=0
print('Unpadded packet map fails on',count(0,broken),'hit inputs with nonzero first-guest rank.')

with contextlib.redirect_stdout(io.StringIO()):
    original=runpy.run_path(str(here.parent/'intrinsic'/'packet'/'check.py'))
assert Counter(original['classification'].values())=={(0,0):269,(0,1):17,(1,0):1}
def address(x):return 286+sum(v<<j for j,v in enumerate(original['view'](x)))
def rank(x):return (x.bit_count()&1) | ((x&63)<<1) | ((x>>10&3)<<7)
codes={(address(x),rank(x)):x for x in range(4096)}
assert len(codes)==4096 and all(286<=i<294 and 0<=r<512 for i,r in codes)
assert all(codes[i,r^1]==(x^512) for (i,r),x in codes.items())
print('Matched original 287 histories, 4096 active words, rank bit 0 = sign, c0 reverses it.')
# Groupwise exact check on all previous packet laws. For arbitrary input word
# x at i, refresh each y at j with probability p_i p_j/n_j.
def size(i):return 512 if i>=286 else 1
laws={}
with (here.parent/'reciprocal'/'atlas'/'records.csv').open() as file:
    for row in csv.DictReader(file):
        i=int(row['record'])
        laws.setdefault(row['law'],{})[i]=Q(row['name_mass'])
        assert Q(row['raw_mass'])==laws[row['law']][i]/size(i)
for name,p in laws.items():
    assert set(p)==set(range(294)) and sum(p.values())==1
    g=Counter((p[i],size(i)) for i in p)
    for pi,ni in g:
        assert 1-pi+sum(n*nj*(pi*pj/nj) for (pj,nj),n in g.items())==1
        for pj,nj in g:
            assert Q(1,294*ni)*(pi*pj/nj)==Q(1,294*nj)*(pj*pi/ni)
            # Hit path probability per microstate equals that on the reverse.
            assert Q(1,294*ni)*(pi/512)*(pj/nj)==Q(1,294*nj)*(pj/512)*(pi/ni)
    print(name,'stationary, all raw edges balanced by class, gap ≥',min(p.values()))
assert len(laws)==7
# One proposal per tick plus a fixed 1/2 gate. W is recovered at p=(1/2,1/2)
# and fails immediately off calibration. Two fresh guests attain the target.
for t in (Q(1,2),Q(1,3),Q(1,7)):
    p=(t,1-t)
    for i in (0,1):
        for j in (0,1):
            goal=(1-p[i])*int(i==j)+p[i]*p[j]
            assert ((Q(i==j,2)+p[j]/2)==goal)==(t==Q(1,2))
            both=sum(x*y for a,x in enumerate(p) for b,y in enumerate(p)
                     if (b if a==i else i)==j)
            assert both==goal
    print('t',t,'two-tick alternating path, target',(t*(1-t))**2,
          'one proposal plus fair gate',t*(1-t)/4)
# Matrix degree barrier through 512 hidden states and several even block lengths.
for m in range(1,513):
    for d in (2,4,10,18):
        for bound in (d,2*d-1):
            assert max(j*bound+(m-j)*2*d for j in range(1,m+1))<m*2*d
print('Degree separation sampled for 1 to 512 hidden states at d = 2,4,10,18')
print('PASS')

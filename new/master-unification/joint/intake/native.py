"""Reissue actual force banks and reconstruct the five-turn packet. No archive script execution."""
import sys, os, re, json, tempfile, itertools
from pathlib import Path
from hashlib import sha256
from subprocess import run, check_output
assert __debug__
os.environ.update(GIT_NO_LAZY_FETCH="1", GIT_NO_REPLACE_OBJECTS="1")
reader = Path(sys.argv[1]).resolve()
emit = sys.argv[2:] == ["--write"]
count = 0

def source(pin):
    return check_output(['git','cat-file','blob',pin]).decode()

def test(name, s, local=False):
    global count
    if local:
        if emit:
            Path(name).write_text(s)
        assert Path(name).read_text()==s
    inverse = re.sub('^(prove|refute) ',lambda m:'prove ' if m[1]=='refute' else 'refute ',s,flags=re.M)
    with tempfile.TemporaryDirectory() as d:
        p = Path(d)/name
        out = []
        for i,src in enumerate([s,inverse]):
            p.write_text(src)
            a,b = [run([reader,'run',p],capture_output=True) for _ in range(2)]
            assert (a.stdout,a.stderr,a.returncode)==(b.stdout,b.stderr,b.returncode)
            assert a.returncode==2*i,(name,a.stderr[:180],a.stdout[-160:])
            v=json.loads(a.stdout)
            assert v['payload']['input']['source_sha256']==sha256(src.encode()).hexdigest()
            r=v['payload']['result']
            assert r['judgments'] and all(j['satisfied']!=i for j in r['judgments'])
            out.append(r)
        n=len(out[0]['judgments'])
        assert len(out[1]['judgments'])==n
        count+=n
        print(name,n,'original and opposite twice',sha256(s.encode()).hexdigest())
        return out[0]

base=Path('../../selection/data/ClosureE.obl').read_text().split('read m1 =')[0]
s=base+'s0 = p102\n'
for j in range(1,6):
    t=f's{j-1}'
    for i,a in enumerate([53,162,83,196,39]):
        u=f'w{j}g{i}' if i<4 else f's{j}'
        s+=f'{u} = turn(h{a},{t})\n'
        t=u
s+='''f2 = turn(h39,s1)
f3 = turn(h39,f2)
case odd = [s1,s3,s5,f3]
read alarm = compare(p255,odd)
read once = [1,0,0,0]
read isThreePackets = [0,1,0,0]

refute covers(alarm,once)
prove covers(alarm,isThreePackets)
prove force(alarm,0,once,"free")
prove force(alarm,1,once,0)
'''
for i in range(8):
    s+=f'read e{i} = compare(p{2**i},odd)\n'
s+='refute covers([e0,e1,e2,e3,e4,e5,e6,e7],once)\n'
s+='case raw = [s1,f3]\nread target = [1,0]\n'
for i in range(8):
    s+=f'read d{i} = compare(p{2**i},raw)\n'
s+='refute covers([d0,d1,d2,d3,d4,d5,d6,d7],target)\n'
v=test('PacketE.obl',s,True)
a=v['values']
z=[a['s'+str(i)]['coord'] for i in range(1,6)]+[a['f3']['coord']]
assert z[::2]==[65,214,65] and z[-1]==65 and a['alarm']==[0,1,0,0]
assert v['judgments'][-1]['evidence']['collision']==[0,1]
print('packet grades',z,'full-profile collision',v['judgments'][-1]['evidence']['collision'])
for p in ('fd0a9e3b272fa7429f1f02ad6ad11f101a16f4a4:canonical/fixture/guarded.obl',
          'e72b6cd627a6641ad6dbcc9324063ad1559b811a:new/force-geometry-claim/native/occurrence-babble.obl',
          'e72b6cd627a6641ad6dbcc9324063ad1559b811a:new/force-geometry-claim/native/twins-geometry.obl',
          'e76da6c9593dbd30141918ca8a35d957b09b7799:new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler/C76-E-characters.obl'):
    r=test(p.split('/')[-1],source(p))
c=r['values']
labels=[[j^c['raw_'+k][0] for j in c['raw_'+k]] for k in 'xyza']
assert [sum(d<<i for i,d in enumerate(col)) for col in zip(*labels)]==list(range(16))
# Emit one representative of every four-operand fibre from returned native C76 labels.
from collections import Counter
from fractions import Fraction as Fr
from math import comb
X,Y,central,A=labels
read=[X,X,Y,A]
tuples=list(itertools.product(range(16),repeat=4))
def case(t):
    return sum(row[j]<<i for i,(row,j) in enumerate(zip(read,t)))
counts=Counter(map(case,tuples))
assert counts==Counter({j:4096 for j in range(16)})
t=[tuple(row.index((j>>i)&1) for i,row in enumerate(read)) for j in range(16)]
assert list(map(case,t))==list(range(16))
s='model Four { case 16 }\n'
for i,row in enumerate(read):
    s+=f'read x{i} = '+str([row[entry[i]] for entry in t])+'\n'
s+='''read F = change(change(x0,x1),change(x2,x3))
read parity = other(other(x0,x1),other(x2,x3))
prove derive([x0,x1,x2,x3],F)
prove force(parity,1,F,0)
prove force(parity,0,F,"free")
'''
for i in range(4):
    keep=','.join('x'+str(j) for j in range(4) if i!=j)
    s+=f'refute covers([{keep}],F)\nprove covers([{keep},parity],F)\n'
r=test('Four.obl',s,True)
assert r['values']['F']==15*[0]+[1]
for i in range(4):
    assert r['judgments'][3+2*i]['evidence']['collision']==[15-(1<<i),15]
P=[1-2*x for x in r['values']['parity']]
assert P[15]==1 and sum(P)==0
# All weak compositions of one half into four contact errors plus unused mass on a 1/16 mesh.
cases=0
for E in itertools.product(range(9),repeat=4):
    if sum(E)>8:continue
    for sign in (-1,1):
        # Entries are in 128ths. Each meter string begins with mass 8.
        transfer=[[0]*16 for _ in range(16)]
        for z in range(16):
            transfer[z][z]=8
            if P[z]==-sign:
                for i,e in enumerate(E):
                    transfer[z][z^1<<i]=e
                    transfer[z][z]-=e
        assert all(sum(x)==8 and min(x)>=0 for x in transfer)
        actual=list(map(sum,zip(*transfer)))
        assert actual==[8+sign*p*sum(E) for p in P]
        for i in range(4):
            assert all(actual[z]+actual[z^(1<<i)]==16 for z in range(16))
            assert sum(transfer[z][z^(1<<i)] for z in range(16))==8*E[i]
        cases+=1
assert cases==2*comb(12,4)
print('65536 four-action cases, four missing-bit collisions,',cases,'couplings PASS')
def tv(j,D,a):
    p=Fr(j,D)
    return 2*a*p*(1-p)/(1-a+2*a*p)
for a in [Fr(0),Fr(1,8),Fr(1,2),Fr(1)]:
    for D in [4,16,256]:
        j=max(range(1,D),key=lambda i:tv(i,D,a))
        w=[1+a]*j+[1-a]*(D-j)
        assert sum(abs(t/sum(w)-Fr(1,D)) for t in w)/2==tv(j,D,a)
        if D==256:print('amplitude',a,'maximizer',j,'Bell distance',tv(j,D,a))
    for signs in itertools.product([-1,1],repeat=4):
        if abs(sum(signs))==4:continue
        w=[1+a*s for s in signs]
        assert sum(abs(t/sum(w)-Fr(1,4)) for t in w)/2==tv(signs.count(1),4,a)
print('native judgments',count,'twice each polarity')
# Enumerate all one-tuple deterministic selectors on a collapsed parity bit
# and endpoint amplitudes on D=4, with a mixed reversible recoder.
from itertools import permutations, product
def variation(r):
    return sum(abs(Fr(x)/sum(r)-Fr(1,len(r))) for x in r)/2
def mixed(u,perm):
    return [2*u[i]+u[perm[i]] for i in range(len(u))]
def bound(w,a,d):
    return (2*a*w)/(d*(1-a)+2*a*w)
tables=0
for perm in permutations(range(4)):
    for a in [Fr(1,8),Fr(1,2),Fr(1)]:
        # Independent exhaustive tests allow three amplitude values per b.
        empirical=max(variation(mixed(v,perm)) for sig in product((-1,0,1),repeat=4)
                      for x in (0,1) for y in (0,1)
                      if sum(v:=[x*(1+a*t)+y*(1-a*t) for t in sig])>0)
        formula=max(bound(sum(L),a,4)*variation(mixed(L,perm)) for L in product((0,1),repeat=4) if sum(L))
        assert empirical==formula,(perm,a,empirical,formula)
        tables+=1
print(tables,'small mixed recoder prices PASS')
# Trigger disclosure only on a single address via a one-bit disagreement.
# Both actual and reported marginal tables stay uniform separately.
for j in range(4):
    for i in range(4):
        accept=[]
        for b in range(4):
            words=[(z,z^((b==j and slot==0)<<i)) for slot in range(100) for z in range(16)]
            assert all(Counter(u)==Counter({x:100 for x in range(16)}) for u in zip(*words))
            accept.append(sum(x!=y for x,y in words))
        assert accept[j]==16 and variation(accept)==Fr(3,4)
print('two-table disclosure at 1/100 and D=4 PASS')

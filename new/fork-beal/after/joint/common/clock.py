"""Final peer update and clock-free movement audit. Never assume an intermediate timestamp."""
from hashlib import sha256
import json,sys,subprocess
from pathlib import Path
from itertools import permutations,product,combinations
from collections import defaultdict
from math import factorial,comb
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
from census import X,V,G,d,tag,turn,lin,plus,dot,save
repo=Path(sys.argv[1]).resolve()
F='4213c766338d5a9e14a47b7abbe84c59995be0d9'
L='4d772de29baea65a637f0432278551658c2b4906'
def fetch(pin,file):
    b=subprocess.check_output(['git','-C',repo,'show',pin+':'+file])
    print(pin,sha256(b).hexdigest(),file)
    return b.decode()
shared=fetch(F,'framework-20261223/SHARED.md')
assert 'Common_7_Order' in shared
p='framework-20261223/checks/turok/obl'
names=subprocess.check_output(['git','-C',repo,'ls-tree','--name-only',F+':'+p]).decode().splitlines()
assert not any(s.startswith('Common_7') for s in names)
source=fetch(F,p+'/Common_1_Source.obl')
for name in ('ManyQuestions.lean','many_checks.py'):
    b=fetch(L,'obl-20261223/checks/'+name)
    if name.endswith('.lean'):assert 'theorem record_edges' in b
    else:
        assert 'import itertools, random' in b
        r=subprocess.run([sys.executable,'-IB','-'],input=b,text=True,capture_output=True,check=True)
        assert 'False' not in r.stdout and 'edges with mixes' in r.stdout
        print(r.stdout.strip())

def analyze_common():
    cols={l.split()[1]:json.loads(l.split(' = ')[1])for l in source.splitlines() if l.startswith('read ')}
    groups=defaultdict(set);ends=defaultdict(set);traces=set()
    for j,actions in enumerate(product(range(4),repeat=2)):
        x=2;slots=[];states=[]
        for k,a in enumerate(actions,1):
            key=str(k)
            n=((x&1)&(a>>1))^((x>>1)&(a&1))
            x^=n*a
            assert x==cols['st'+key+'_hi'][j]*2+cols['st'+key+'_lo'][j] and n==cols['moved'+key][j]
            slots.append(n*a);states.append(x)
        word=tuple(filter(bool,slots));traces.add(tuple(slots))
        ends[word].add((x,len(word)))
        groups[word].add(tuple(states))
    assert len(groups)==7 and len(traces)==9 and max(map(len,ends.values()))==1 and max(map(len,groups.values()))==2
    print('Independent Common_1 audit: 16 histories, 9 slot traces, 7 ordered effective traces, up to 2 intermediate paths')
analyze_common()
sets=[r['word']for r in json.loads((here/'bill.json').read_text())['optima']]
assert len(sets)==6 and all(len(set(a)&set(b))==1 for a,b in combinations(sets,2))
assert all(sum(a in B for B in sets)==2 for a in set(sum(sets,[])))
def paths(x,B):
    slots=[];v=x
    for a in B:
        u=turn(a,v);slots.append(v^u);v=u
    return tuple(slots),tuple(filter(bool,slots)),v
def collision(L):
    return [(u,v)for u,v in combinations(V,2)if L[u]==L[v]]
for B in sets:
    assert collision([paths(x,B)[1]for x in V])==[(i,i^51) for i in V if i<i^51]
base=sets[0]
coord={lin(base,j):j for j in range(32)}
assert len(coord)==32 and all(dot(coord[a],31)==1 for B in sets for a in B)
def balanced_pair(r):
    first=coord[r[0]] if r else 0
    whole=coord[plus(r)]
    parity=dot(31,whole)
    gate=(first&15)*(1^parity)  # four bit products
    last=dot(31,first)^parity^dot(15,gate)
    a=lin(base,gate|(last<<4))
    return a,a^plus(r)
summary={};count=0
for x in V:
    groups=defaultdict(list)
    for B in sets:
        for w in permutations(B):
            slots,r,y=paths(x,w)
            assert y==d[x]+64*tag[x] and plus(r)==x^y and dot(576,plus(r))==dot(51,x)
            z=y
            for a in reversed(r):
                u=turn(a,z);assert z^u==a;z=u
            assert z==x
            condensed=() if not r else (plus(r),) if len(r)%2 else (r[0],plus(r[1:]))
            z=y
            for a in condensed:
                u=turn(a,z);assert z^u==a;z=u
            assert z==x and dot(lin(G,y),y^x)==len(r)%2
            a,b=balanced_pair(r)
            assert tuple(filter(bool,[a,b]))==condensed and turn(b,turn(a,y))==x
            groups[r].append((slots,w));count+=1
    for r,values in groups.items():
        k=len(r)
        s=len({v for v,w in values});b=len({tuple(sorted(w))for v,w in values})
        assert s==comb(5,k) and len(values)==b*factorial(5)//factorial(k)
        assert b==[6,2,1,1,1,1][k]
        row=dict(k=k,slots=s,room=(s-1).bit_length(),sets=b,words=len(values),reverse=0 if not k else 2-k%2)
        assert summary.setdefault(k,row)==row
assert count==720*64 and set(summary)==set(range(6))
gaps=[]
for x in X:
    slots,r,y=paths(x,sets[0])
    assert paths(x,sets[0][::-1])==(slots[::-1],r[::-1],y)
    gaps.append([int(r!=r[::-1]),int(tuple(map(bool,slots))!=tuple(map(bool,slots[::-1]))),int(slots!=slots[::-1])])
changes=list(map(sum,zip(*gaps)))
assert changes==[430,384,480]
for i in range(6):print(summary[i])
print('Four-product return router: two issued slots on every packed movement record including the blank')
print('Reversal on 512 phases: unclocked actor words, hit bitstrings, clocked actor words',changes)
print('PASS',count,'orders on distinct inputs, every shortened and condensed inverse and displacement')
save(str(here/'clock.json'),dict(rows=[summary[k]for k in range(6)],changes=changes))

"""Independent exhaustive check. No dependency on generator or evaluator."""
from pathlib import Path
import json, hashlib, csv
from itertools import combinations
here=Path(__file__).resolve().parent
contract=json.loads((here/'contract.json').read_text())
H=contract['cases']
assert len(set(H))==len(H)==44
def pairing(x,y):
    return sum(1 for i in range(8) for j in range(8) if x>>i&1 and y>>j&1 and contract['form'][i]>>j&1)%2
V=dict(zip('ABCDE',(36,96,67,99,100)))
def trace(h):
    assert sorted(h)==list('AABBCCDDE') and h[4]=='E'
    grades=[128]
    for a in h:
        hit=pairing(grades[-1],V[a])
        assert hit==(a!='E')
        grades.append(grades[-1]^(V[a]*hit))
    assert grades[-1]==128
    return grades
X=[trace(h) for h in H]
# Fold the sign by passing each new hit through higher ordered residents.
def parity(h):
    v=0
    counts=dict.fromkeys('ABCD',0)
    for a in h:
        if a!='E':
            v+=sum(counts[b]*pairing(V[a],V[b]) for b in counts if b>a)
            counts[a]+=1
    return v%2
Y=list(map(parity,H))
assert Y.count(1)==16
with (here/'bank.csv').open() as f:
    for i,r in enumerate(csv.DictReader(f)):
        assert r['word']==H[i] and int(r['negative'])==Y[i]
        assert X[i][1:]==[int(r['grade'+str(t)]) for t in range(1,10)]
        a,b,c,d=[int(r[z]) for z in ['r2AB','r3AC','r6AC','r7AB']]
        assert Y[i]==a^b^c^d^((a^d)&b&c)
# Generate every scalar test, all stages, all 256 binary anchor grades.
# Complementary columns implement the same partition, so collapse them.
def cuts(menu):
    result=set()
    for t in range(10):
        for p in menu:
            v=tuple(pairing(p,x[t])^pairing(p,X[0][t]) for x in X)
            if any(v):result.add(v)
    return result
single=cuts(V.values())
linear=cuts(range(256))
assert linear==cuts([V[a]^V[b] for a,b in combinations('ABCDE',2)]+list(V.values()))
print('Distinct nonconstant cuts. Installed:',len(single),'All fixed anchors:',len(linear))
def brute(columns,labels,n):
    pairs=[(i,j) for i,j in combinations(range(44),2) if labels[i]!=labels[j]]
    blind=[sum(1<<k for k,(i,j) in enumerate(pairs) if col[i]==col[j]) for col in columns]
    # AND of masks is nonzero exactly when some target-conflicting pair survives.
    def count(k,remaining,start):
        if k==1:return sum(not (remaining&m) for m in blind[start:])
        return sum(count(k-1,remaining&blind[i],i+1) for i in range(start,len(blind)-k+1))
    bysize=[count(k,(1<<len(pairs))-1,0) for k in range(1,n+1)]
    print('Successful subsets, sizes 1 through',n,':',bysize)
    assert not any(bysize[:-1]) and bysize[-1]>0
for menu,ns in [(single,(6,8)),(linear,(4,7))]:
    for labels,n in zip((Y,H),ns):brute(menu,labels,n)
data=json.loads((here/'native.json').read_text())['payload']
assert hashlib.sha256((here/'ReturnSign.obl').read_bytes()).hexdigest()==data['input']['source_sha256']
assert data['result']['all_satisfied'] and len(data['result']['judgments'])==21 and all(j['satisfied'] for j in data['result']['judgments'])
print('PASS. Four exact minima, formula, 44 cases and native receipt.')

# Check the communication matrix and its parallel powers for k=1..5.
def cell(a,b,c,d):return (-1)**(a^b^c^d^((a^d)&b&c))
M=[tuple(cell(i>>1,i%2,j>>1,j%2) for j in range(4)) for i in range(4)]
assert len(set((r['r2AB'],r['r3AC'],r['r6AC'],r['r7AB']) for r in csv.DictReader((here/'bank.csv').open())))==16
W={(1,)}
for k in range(1,6):
    W={tuple(x*y for x in u for y in v) for u in W for v in M}
    assert len(W)==2*3**k-2**k
    print('Joint sign messages for',k,'copies:',len(W))

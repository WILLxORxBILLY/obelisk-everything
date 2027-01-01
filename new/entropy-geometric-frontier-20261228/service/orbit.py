"""Original packet signed masks, maximal uniform fibre and reversible test."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from pathlib import Path
from itertools import product
import json
assert __debug__
P=json.loads(Path("phase.json").read_text())["laws"]["raw"]["routes"]
C=Counter(P)
sign=lambda v:(-1)**v.bit_count()
beta=lambda v:sign(v&11) # packed bits 0,1,2,3 for physical positions 0,1,4,5
mask=lambda v:(v&3)+4*(v&12)
def spectrum(c):
    return {mask(a):sum(n*sign(a&x)for x,n in c.items())for a in range(16)if sum(n*sign(a&x)for x,n in c.items())}
M=Counter({x:32+3*beta(x)for x in range(16)})
assert all(M[x]*2==C[x]+C[x^3] for x in C)
assert spectrum(C)=={0:512,33:16,35:48,49:32}
assert spectrum(M)=={0:512,35:48}
groups=defaultdict(list)
for i in range(16):groups[C[i]].append(i)
assert [n for n,g in groups.items() if len({sign(x)for x in g})>1]==[32]
assert len(groups[32])==4
def periods(c):return [j for j in range(16) if all(c[i]==c[i^j]for i in range(16))]
assert periods(C)==[0,9] and periods(M)==[i for i in range(16)if beta(i)==1]
print('Original',spectrum(C),'balanced',spectrum(M),'translation groups',periods(C),periods(M))
def view(a,name):
    assert all(x^y in (0,3)for x,y in zip(P,a))
    c=Counter(a);e=sum(x!=y for x,y in zip(P,a))
    rows={}
    for k,r in {'row':lambda x,y:y%4,'receipt':lambda x,y:(y%4,int(x!=y)),
                'flag':lambda x,y:int(x!=y),'old':lambda x,y:x%4,
                'mask':lambda x,y:sign(y%4),'sign':lambda x,y:sign(y),
                'beta':lambda x,y:beta(y),'bundle':lambda x,y:(beta(y),int(x!=y))}.items():
        d=defaultdict(Counter)
        for x,y in zip(P,a):d[r(x,y)][y]+=1
        pairs=[[str(k),sum(n for v,n in cell.items()if sign(v)==1),sum(n for v,n in cell.items()if sign(v)==-1)]for k,cell in sorted(d.items())]
        U=sum(F(p*q,128*(p+q))for _,p,q in pairs)
        collision=sum(F(sum(x*x for x in cell.values()),512*sum(cell.values()))for cell in d.values())
        rows[k]=dict(cells=pairs,U=str(U),loss=str(1-collision))
    print(name,e,'beta U / loss',rows['beta'],'bundle U / loss',rows['bundle'])
    if c==M:
        assert rows['row']['U']=='1' and rows['beta']['loss']=='7/8'
        assert F(rows['bundle']['loss'])<=F(R['beta']['loss'])<F(7,8)
    assert sum(c.values())==512
    return dict(routes=a,edits=e,**rows)
R=view(P,'raw')
out={'raw':R}
for name in ['orbit','safe','rotor']:
    seen=Counter();a=[];state=0
    for x in P:
        b=C[x]-M[x];seen[x]+=1
        u=max(0,b)+int(name=='safe' and abs(b)==1)
        if name=='rotor':
            e=state>>x&1;state^=1<<x
        else:e=int(seen[x]<=u)
        a.append(x^(e*3))
    assert state==0 and Counter(a)==M
    if name=='rotor':
        for x,y in reversed(list(zip(P,a))):
            e=int(x!=y);w=y^(3*e);state^=1<<w
            assert w==x and state>>w&1==e
        assert state==0
    out[name]=view(a,name)
assert [v['edits']for v in out.values()]==[0,16,24,256]
assert out['safe']['bundle']['U']==out['rotor']['bundle']['U']=='1'
assert out['rotor']['bundle']['loss']==R['beta']['loss']
assert out['orbit']['bundle']['U']!='1'
# Independent feasible frontier via convolution over pairs at fixed beta.
for b in [-1,1]:
    S={(0,0)}
    for x in range(16):
        if x>(x^3) or beta(x)!=b:continue
        a=C[x];t=C[x^3];q=M[x]
        avail=[i+j for i in range(a+1)for j in range(t+1)if a-i+j==q]
        assert min(avail)==abs(a-q)
        S={(l+v,r+sign(x)*v)for l,r in S for v in avail}
    assert min(l for l,r in S)==8 and min(l for l,r in S if not r)==12
    print('per mask-35 cell',b,'min changes',min(S),'for fairness with edit',min(s for s in S if not s[1]))
# Exact all-state inverse test per input axis, independent of unused bit coordinates.
for x,s in product(range(16),range(2)):
    y=x^(3*s);e=s;final=1-s
    assert y^(3*e)==x and 1-final==s==e
Path("orbit.json").write_text(json.dumps(out,separators=(',',':'))+'\n')

# Every permutation of one private bit and one route bit on the 0,3 pair.
# An explicit cycle violating equalization at exactly 19:16 is sufficient.
from itertools import permutations
def periodic(machine,word):
    state=0
    steps=[];seen={}
    while state not in seen:
        seen[state]=len(steps)
        seq=[]
        for x in word:
            state,y=divmod(machine[2*state+x],2);seq.append(y)
        steps.append(sum(seq))
    a=steps[seen[state]:]
    return (sum(a),35*len(a))
examples=[[0]*19+[1]*16,[0,1]*16+[0]*3,[1]*16+[0]*19]
examples.extend([u+v for u in examples for v in examples])
for m in permutations(range(4)):
    assert any(2*n!=d for n,d in [periodic(m,u) for u in examples])
print('All 24 two-state reversible binary machines fail a 19:16 periodic test')

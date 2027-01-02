"""Actual native sensor trajectories, incidence deletions, exact acquisition laws."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
from fractions import Fraction as F
from itertools import product
from math import comb,factorial
from collections import Counter
pin='3f829359d497667de3b06548daf57ab3d700f28b:new/master-unification/reset/data/'
V=range(16)
def old(name):
    src=Path('../../reset/data/'+name+'.obl').read_text()
    assert src==sp.check_output(['git','show',pin+name+'.obl']).decode()
    return test(name,src)
plan=json.loads(Path('../../reset/data/plan.json').read_text())
r=old('Restore')
for t in 'EU':
    h=old('Cycle'+t)
    codes=[sum(h['flip'+str(j)][x]<<j for j in range(4)) for x in range(256)]
    assert [codes[a^b] for a,b in plan['actors']]==list(V)
    # Ask for all directed suffix transfers, given an actual old and wanted label.
    pairs=list(product(V,repeat=2))
    src='model Transfer'+t+' { case 256 }\n'
    features=[]
    for j in range(4):
        src+='read a%d = '%j+line(r['bit'+str(j)][i] for i,k in pairs)+'\n'
        src+='read b%d = '%j+line(r['bit'+str(j)][k] for i,k in pairs)+'\n'
        src+=f'read c{j} = other(a{j},b{j})\n'
        features.append('c'+str(j))
    src+='read step = '+line(codes[plan['selected'][i^k]] for i,k in pairs)+'\n'
    src+='prove covers('+line(features)+',step)\n'
    for z in features:src+='refute covers('+line(x for x in features if x!=z)+',step)\n'
    v=test('Transfer'+t,src)
    assert all((i^v['step'][j])==k for j,(i,k) in enumerate(pairs))
    assert [sum(v[x][j]<<b for b,x in enumerate(features)) for j in range(16)]==list(V)
    print(t,'directed controls',len(pairs))
# Use ordered attained labels as vertices. Each edge has its own return symbol.
edges=[(i,i+1) for i in v['step'][:15]]
inc=[(i,z) for z,e in enumerate(edges) for i in e]
# A path support, then each one missing incidence. Slack outputs can be private.
def connected(pairs):
    reached={0}
    for k in V:
        obs={z for i,z in pairs if i in reached}
        reached.update(i for i,z in pairs if z in obs)
    return int(len(reached)==16)
def bank(name,inc,goal):
    rows=[inc]+[inc[:i]+inc[i+1:] for i in range(len(inc))]
    src=f'model {name} {{ case {len(rows)} }}\n'
    names=[]
    for i,e in enumerate(inc):
        n='seen'+str(i)
        src+='read '+n+' = '+line(int(e in row) for row in rows)+'\n'
        names.append(n)
    values=list(map(goal,rows))
    assert values==[1]+[0]*len(inc)
    src+='read goal = '+line(values)+'\n'
    for size in range(2,len(names)+1):
        src+=f'read joint{size} = change('+('seen0' if size==2 else 'joint'+str(size-1))+','+names[size-1]+')\n'
    src+=f'prove covers(joint{len(names)},goal)\nprove force(seen0,1,goal,"free")\n'
    src+='prove covers('+line(names)+',goal)\n'
    for n in names:src+='refute covers('+line(k for k in names if k!=n)+',goal)\n'
    val=test(name,src)
    assert val['goal']==val['joint'+str(len(inc))]
bank('Path',inc,connected)
bank('Common',[(y,0) for y in V],lambda r:int(len(set(y for y,z in r))==16))
save('audit',receipts)
# d=16, lower bound p=1/4 per named incident record given the row.
p=F(1,4)
def cdf(n,k):
    return sum((-1)**i*comb(k,i)*(1-i*p/16)**n for i in range(k+1))
def percentile(C):
    a,b=0,4096
    while b-a>1:
        m=(a+b)//2
        if C(m)>=F(19,20):b=m
        else:a=m
    assert C(b-1)<F(19,20)<=C(b)
    return b
# Active worst path via positive geometric waits. Numerators over 4^n.
def active():
    a=[1]+[0]*30
    for n in range(1,4097):
        b=[0]*31
        for k,t in enumerate(a):
            r=2 if k<14 else 1 if k<30 else 0
            b[k]+=(4-r)*t
            if r:b[k+1]+=r*t
        assert sum(b)==4**n
        a=b
        if 20*a[-1]>=19*4**n:return n
print('passive 95% path,common',percentile(lambda n:cdf(n,30)),percentile(lambda n:cdf(n,16)))
print('active known path 95%',active())
for k in [16,30]:
    H=sum(F(1,i) for i in range(1,k+1))
    assert H==sum((-1)**(i+1)*F(comb(k,i),i) for i in range(1,k+1))
    print('mean contacts passive',k,16*H/p)
# Exact cut margin and dW/4 integer-scaled posterior matrix on the path.
weights=[[0]*31 for i in V]
for i,z in inc:weights[i][z]+=1
for i in V:weights[i][15+i]=4-sum(weights[i])
columns=list(zip(*weights))
W=[[sum(F(c[i]*c[j],4*sum(c)) for c in columns) for j in V] for i in V]
for i,j in product(V,repeat=2):
    L=(1+(0<i<15)) if i==j else -int(abs(i-j)==1)
    assert W[i][j]==int(i==j)-F(L,8)
cut=Counter()
for m in range(1,32768):
    D=sum(bool(m>>i&1)!=bool(m>>j&1) for i,j in edges)
    cut[D]+=1
assert cut=={k:comb(15,k) for k in range(1,16)}
assert sum(min(c) for c in columns)==0
print('32767 cuts, 15 extremal bridges, no complete branch, scaled posterior path PASS')
# Exact validity and tightness at the branch null. Integer laws as weights.
for w in product(range(1,5),repeat=3):
    q=w.index(min(w))
    for fail in product(range(3),repeat=3):
        if sum(fail)<2:continue
        mass=sum(w)
        for lam in [F(1,3),F(1)]:
            ev=sum(F(t,2*mass)*((2-f)*(1+lam*(i==q))+f*(1+lam*((i==q)-1)))
                for i,(t,f) in enumerate(zip(w,fail)))
            assert ev<=1
            if fail[q]==2 and sum(fail)==2:assert ev==1
print('branch e-factor inequalities PASS')
# Direct substitution search, without invoking the cut formulas in the search.
# Histories: each of 3 labels appears twice. Replace arbitrary outcomes by
# any of 2 observed or 3 private symbols. Private replacements suffice:
# splitting an output cannot create a path or a full column.
def brute(hist):
    def disconnected(h): # 3 vertices disconnected iff an isolated singleton
        return any(all(h[i]!=h[j] for i in range(6) if i//2==row
                       for j in range(6) if j//2!=row) for row in range(3))
    def incomplete(h):
        return not (set(h[:2]) & set(h[2:4]) & set(h[4:]))
    distance=[6,6]
    for mask in range(64):
        new=[2+i//2 if mask>>i&1 else t for i,t in enumerate(hist)]
        for j,bad in enumerate([disconnected,incomplete]):
            if bad(new):distance[j]=min(distance[j],mask.bit_count())
    cols=[[hist[2*i:2*i+2].count(z) for i in range(3)] for z in [0,1]]
    assert distance==[min(sum(min(c[i],sum(c)-c[i]) for c in cols)
                          for i in range(3)),sum(min(c) for c in cols)]
for h in product(range(2),repeat=6):brute(h)
print('64 histories x 64 private replacement masks PASS')
# Two rows, one symbol and binary scores yield four outcomes per contact.
# Explore six calls or until crossing. At each node the adversary
# sees prior observations and chooses either a deterministic failed row
# or balanced scores. The absolute e-statistic is recomputed after every call.
def anytime(hist,depth,lam):
    vals=[]
    for i in [0,1]:
        s=hist.count((i,1))
        f=hist.count((1-i,0))
        vals.append((1+lam)**s*(1-lam)**f)
    if min(vals)>=4:return F(1)
    if not depth:return F(0)
    # Null polytope vertices. The midpoint added for a randomized score control.
    a={(i,b):anytime(hist+[(i,b)],depth-1,lam) for i,b in product(range(2),repeat=2)}
    return max(sum((a[i,1]*p+a[i,0]*(2-p))/4 for i,p in enumerate(score))
               for score in [(0,0),(0,2),(2,0),(1,1)])
pr=anytime([],6,F(1))
assert 0 < pr <= F(1,4)
print('anytime adaptive two-row null maximum, 6 calls at threshold 4',pr)

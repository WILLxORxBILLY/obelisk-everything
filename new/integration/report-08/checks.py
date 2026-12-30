"""Report 08. Finite cross-checks, no network. Rebuild fixed data with --write."""
import os,sys,json,math,subprocess,re
from fractions import Fraction as Q
from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
from sympy import Matrix,diag,eye,Rational,chebyshevt
from flint import arb,ctx
ctx.prec=156
def export(k,data):
    s=json.dumps(data,sort_keys=True,separators=(',',':'),ensure_ascii=False)+'\n'
    f=Path('certificates/'+k+'.json')
    if '--write' in sys.argv:f.write_text(s)
    assert f.read_text()==s,k
def frac(x):return str(Q(x))
words="model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute".split()
a=json.loads(subprocess.check_output([os.environ['B'],'dict']))['payload']['result']
assert [e['token'] for e in a['entries']]==words and a['word_count']==len(set(words))==32
assert [e['token'] for e in a['entries'] if e['paid_change_cost']]==['change','branch','compose']
assert re.findall(r'^\| \*\*\d\d\*\* \| \x60([a-z_]+)\x60',Path('09-dictionary.md').read_text(),re.M)==words
export('dictionary',a['entries'])
print('32 dictionary rows and 3 flagged prices agree with executable')
bits=[0,1]
def allowed(actions,i):return bool(actions>>i&1)
def cover_test(masks):
    # brute message assignment versus set cover; each message chooses one of 3 actions
    for k in range(1,4):
        if any(all(any(allowed(mask,t) for t in plan) for mask in masks) for plan in combinations(range(3),k)):return k
def coloring(masks):
    for k in range(1,4):
        for msg in product(range(k),repeat=len(masks)):
            ok=[7]*k
            for i,x in enumerate(msg):ok[x]&=masks[i]
            if min(ok):return k
counts=Counter()
for row in product(range(1,8),repeat=4):
    v=cover_test(row)
    assert coloring(row)==v
    counts[v]+=1
tri=[6,5,3]
assert cover_test(tri)==2 and all(cover_test(pair)==1 for pair in combinations(tri,2))
# Arbitrary causal adversary: initial input i; sees emitted prefix; chooses a
# continuation by one of four maps. Compare complete transcript replay and key consistency.
links=0
for targets in product(bits,repeat=6):
    t=lambda i,j:targets[2+2*i+j]
    for visibility in product(bits,repeat=2):
        # first action always blind, second may have private type and/or recall
        key=lambda x,y,z:(x if visibility[0] else 0,y if visibility[1] else 0,z)
        required=[(key(i,targets[i],j),t(i,j)) for i,j in product(bits,repeat=2)]
        ok=targets[0]==targets[1] and len(set(required))==len(dict(required))
        brute=False
        for h,g0,g1 in product(bits,repeat=3):
            # If the type is visible, independently permit its second table.
            for f in (list(product(bits,repeat=2)) if visibility[0] else [(g0,g1)]):
                if all((h,((g0,g1),f)[i][opp[h]])==(targets[i],t(i,opp[targets[i]]))
                       for i in bits for opp in product(bits,repeat=2)):brute=True
        assert ok==brute
        links+=1
plans=[]
for a,b,c,d in product(bits,repeat=4):
    flags=[int(([a,b][x]^[c,d][y])==(x&y)) for x,y in product(bits,repeat=2)]
    plans.append(dict(local=[a,b,c,d],win=flags))
assert max(sum(p['win']) for p in plans)==3
mix=[next(i for i,p in enumerate(plans) if p['win'][j]==0 and sum(p['win'])==3) for j in range(4)]
assert [sum(plans[i]['win'][j] for i in mix) for j in range(4)]==[3]*4
# Rows of the dual game, exact primal and dual optima. Unit oscillation and common box.
target=[Q(1,4),Q(3,4)]
ends=[[0,Q(3,4)],[Q(1,4),Q(1,2)]]
loss=[[target[i]-b[i] for i in bits] for b in ends]
assert all(sum(row)/2==Q(1,8) for row in loss+list(zip(*loss)))
box=[[Q(1,3)*(1-i)+Q(2,3)*b[i] for i in bits] for b in ends+[target]]
assert box[-1]==[Q(1,2)]*2
assert all(sum(row)/2==Q(5,12) for row in box[:-1]+list(zip(*box[:-1])))
# incidence joins versus premature hiding
lost=empty=diagonals=0
for m,n in product(range(16),repeat=2):
    l={(x,p) for x,p in product(bits,repeat=2) if allowed(m,2*x+p)}
    r={(y,p) for y,p in product(bits,repeat=2) if allowed(n,2*y+p)}
    ground={(x,y) for x,p in l for y,q in r if p==q}
    outer={(x,y) for x,p in l for y,q in r}
    assert ground<=outer
    lost+=ground!=outer
    empty+=bool(outer) and not ground
    diagonals+=ground in ({(0,0),(1,1)},{(0,1),(1,0)})
assert (lost,empty,diagonals)==(94,18,4)
export('games',dict(plans=plans,mix=mix,classes=dict(counts),links=links,join=[lost,empty,diagonals],box=[[frac(v) for v in z] for z in box]))
print('2401 repair tables,',links,'adaptive tests, 16 private plans, box 1/12 vs 1/8, 256 joins')
def supports(n):
    # Directly enumerate observation assignments to points of a single cycle.
    return [k for k in range(1,n+1) if all(len({j%n for j in range(i,math.lcm(n,k),k)} & {0,1})<=1 for i in range(k))]
def bracket(x):
    d=10**12
    w=math.floor(float(x)*d)
    assert arb(w-1)<x*d<arb(w+2)
    return [w-1,w+2]
clocks=[]
for n in [3,5,7,11,13,17,19,23,29,31]:
    assert supports(n)==[n]
    a=arb.pi()/n
    c=a.cos()
    p=c/(1+c)
    eps=(1-(a/2).cos())/2
    # certificate both chord endpoints and centered three-frequency law
    assert (p+(1-p)*((n-1)*a).cos()).contains(0)
    assert all((a*j).cos()>(a/2).sin() for j in range(1,(n-1)//2))
    assert (((n-1)*a/2).cos()-(a/2).sin()).contains(0)
    clocks.append(dict(n=n,p=bracket(p),error=bracket(eps)))
def residues(n,k,h):
    w=math.lcm(n,k)
    return all((a-b)%k for a in range(0,w,n) for b in range(h,w,n))
tests=0
for n in range(2,22):
    for k in range(1,26):
        for h in range(1,n):
            assert residues(n,k,h)==bool(h%math.gcd(n,k))
            tests+=1
assert not any(all(any(residues(6,k,h) for k in z) for h in (2,3)) for l in (1,2) for z in combinations([1,2,3,4],l) if sum(z)<5)
assert [sum(residues(6,k,h) for k in (2,3)) for h in (2,3)]==[1,1]
# Exhaust first product support on Z3 x Z5. Nonempty fibres need >=3.
poss=[]
for mask in range(1,1<<15):
    if all(sum(allowed(mask,5*i+j) for j in range(5)) not in (1,2) for i in range(3)) and all(sum(allowed(mask,5*i+j) for i in range(3)) not in (1,2) for j in range(5)):poss.append(mask.bit_count())
assert min(poss)==9
export('clocks',dict(rows=clocks,scale=10**12,product=min(poss),residues=tests))
print(tests,'literal orbit checks, 32767 supports on 3 x 5, 10 prime enclosures')
def kernel(rows):
    p=[Rational(v,w) for v,w in [(x[1],sum(y[1] for y in rows)) for x in rows]]
    m=[Rational(x[0]) for x in rows]
    n=len(p)
    cells=[(i,s,p[i]*(1+s*m[i])/2) for i in range(n) for s in [-1,1] if 1+s*m[i]!=0]
    P=Matrix([[w/p[i] if i==j else 0 for j,t,w in cells] for i,s,v in cells])
    T=diag(*[s for i,s,v in cells])
    W=diag(*[v for i,s,v in cells])
    I=eye(len(cells))
    e=Matrix([1]*len(cells))
    A=P*T*P
    L=(I-P)*T*P
    D=P-A*A
    assert W*D==L.T*W*L
    b=[sum(pp*(1-x*x)*x**j for x,pp in zip(m,p)) for j in range(7)]
    assert b==[(e.T*W*D*A**j*e)[0] for j in range(7)]
    c=[sum(pp*chebyshevt(j,x) for x,pp in zip(m,p)) for j in range(13)]
    assert c==[(e.T*W*((2*P-I)*T)**j*e)[0] for j in range(13)] and c[4]==1-8*b[2]
    rank=[Matrix(k,k,lambda i,j:c[abs(i-j)]).rank() for k in range(1,8)]
    return dict(b=list(map(str,b)),c=list(map(str,c)),D=D.rank(),hankel=Matrix(4,4,lambda i,j:b[i+j]).rank(),toeplitz=rank)
r=kernel([(1,269),(-1,17),(0,8)])
assert (r['b'][0],r['toeplitz'][-1],r['hankel'])==('4/147',4,1)
# Re-expand grouped rows in the actual packet.
raw=Counter()
for i in range(4096):
    raw[(tuple(sum(i>>k&1 for k in (j,j+3,j+6))%2 for j in range(3)),(i>>9).bit_count()%2)]+=1
assert len(raw)==16 and set(raw.values())=={256}
r['D']=len(raw)//2
r['labels']=269+17+len(raw)
assert r['labels']==302 and 286*512+sum(raw.values())==150528
D={'counted':r,'sameFourth':kernel([(1,1),(-1,1)]),'asymmetric':kernel([(-1,1),(0,2),('1/2',4),(1,1)]),'negative':kernel([('-1/2',1),('-1/3',1),('1/3',1)])}
assert Q(D['negative']['b'][1])<0
export('defect',D)
print('4096 packet rows, 16 mixed cells, 4 direct matrix models, D=L*L, 52 returns')
# Rational power transfer words and explicit verification of the clock lift
powers=[]
for u in range(1,32):
    for v in range(1,32):
        if math.gcd(u,v)!=1:continue
        x,y=u,v
        word=''
        while x!=y:
            if x>y:x-=y;word='J'+word
            else:y-=x;word='F'+word
        a=Q(1); graph=3
        for op in 'F'+word:
            if op=='F':a=a/(1+a);graph=2+4*graph
            else:a=1/(2-a);graph=6+2*graph
        assert a==Q(u,u+v)
        powers.append([u,u+v,'F'+word,str(graph)])
lift=0
for P in range(1,10):
    for l in [2,4,6]:
        for i in range(15):
            t=i if i<2 else i%l+l*P*3
            assert t%P==(i%l)%P and t%2==i%2
            for gaps in product(range(5),repeat=3):
                v,w=i,t
                for j in gaps:
                    delta=(v+j)%l+l*P-v%l if j else 0
                    assert (delta==0)==(j==0) and delta%2==j%2 and delta>=0
                    v+=j;w+=delta
                    assert w%P==(v%l)%P
                lift+=1
export('paths',dict(powers=powers,lifts=lift))
print(len(powers),'rational exponent derivations,',lift,'four-read lifts')

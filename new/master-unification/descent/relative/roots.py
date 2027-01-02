"""The extremal scalar roots of the third class. Give obelisk-lang as argument."""
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import json,re,subprocess,sys
assert __debug__
def run(path,negative=False):
    def once():
        p=subprocess.run([sys.argv[1],'run',str(path)],capture_output=True)
        assert p.returncode==2*negative,(p.returncode,p.stdout[-400:],p.stderr[:400])
        return p.stdout
    first=once()
    assert first==once()
    y=json.loads(first)['payload']['result']
    assert all(j['satisfied']!=negative for j in y['judgments'])
    print(path,len(y['judgments']),'verdicts twice, exit',2*negative)
    return y['values']
def out(path,text):
    if '--write' in sys.argv: Path(path).write_text(text)
    assert Path(path).read_text()==text,path
qpath=Path('../../quaternion')
p=qpath/'peers'
orig=run(p/'Panel.obl')
run(p/'Opposite.obl',True)
G=sorted(int(k[3:]) for k in orig if k.startswith('col'))
assert len(G)==120
S=sorted(set(range(1,256))-set(G))
A=[1<<i for i in range(8)]
rows=[sum(t*orig[f'col{k}'][G.index(t)] for t in A) for k in A]
def eta(x,y):
    return ((x&y).bit_count()+sum((r&y&((1<<i)-1)).bit_count() for i,r in enumerate(rows) if x>>i&1))%2
eta0=[[eta(x,y) for y in range(256)] for x in range(256)]
def B(x,y):return eta0[x][y]^eta0[y][x]
assert all(orig[f'col{x}']==[B(x,y) for y in G] for x in G)
assert G==[x for x in range(256) if eta0[x][x]]
def orth(*basis):return [x for x in range(256) if all(not B(x,y) for y in basis)]
def span(*args):
    L={0}
    for a in args:L|={x^a for x in L}
    return L
def hp(W):
    return next((x,y) for x in W if x in S for y in W if y in S and B(x,y))
pairs=[]
for _ in range(4):pairs.append(hp(orth(*(t for pair in pairs for t in pair))))
print('hyperbolic coordinates',pairs)
xy=[(sum(B(x,b)<<i for i,(a,b) in enumerate(pairs)),sum(B(x,a)<<i for i,(a,b) in enumerate(pairs))) for x in range(256)]
assert all((a&b).bit_count()%2==(x in G) for x,(a,b) in enumerate(xy))
def e(x,y):return xy[x][0]&xy[y][1]
def E(x,y):return e(x,y).bit_count()&1
tau=[sum((eta0[a][b]^E(a,b)) for a,b in combinations(A,2) if x&a and x&b)%2 for x in range(256)]
assert all(E(x,y)==eta0[x][y]^tau[x]^tau[y]^tau[x^y] for x,y in product(range(256),repeat=2))
def mul(x,y):return x^y^(eta0[x&255][y&255]<<8)
def cross(x,y):return sum(((x>>i)&1)*((y>>(i+1)).bit_count()) for i in range(3))%2
def gamma(g,h,k):
    x,y,z=g&255,h&255,k&255
    f=(xy[x][0]&xy[y][0]&xy[z][1]).bit_count()
    h0=((g>>8)^tau[x])*E(y,z) ^ (e(x,z)&e(y,y)).bit_count()
    h0 ^= cross(e(x^y,z),e(x,y)) ^ cross(e(x,y^z),e(y,z))
    return (f+2*h0)%4
def dg(g,h,k,l):
    return (gamma(h,k,l)-gamma(mul(g,h),k,l)+gamma(g,mul(h,k),l)-gamma(g,h,mul(k,l))+gamma(g,h,k))%4
assert all(dg(*w)==0 for w in product(A+[256],repeat=4))
assert all(gamma(x,x,x)==(2*int((a&b).bit_count()==2)) for x,(a,b) in enumerate(xy) if x in S)
def cyclic(x,f):return sum(f(x,t,x) for t in [0,x,mul(x,x),mul(mul(x,x),x)])%4
assert all(cyclic(x,gamma)==2 for x in G+[x+256 for x in G])
print('coboundary 9^4, central gauge 256^2, charged cyclic sums 240 PASS')
# Invert the native chart to target an orthogonal split and set 135 scalar conditions.
a,b=next((i,j) for i in G for j in G if B(i,j))
u,v=hp(orth(a,b))
LA=span(a,b,u,v); LC=set(orth(*LA))
def as5(L):return tuple(sorted(L.intersection(S)))
base=(as5(LA),as5(LC))
print('first mixed span',a,b,u,v,'singular cells',base)
C=list(combinations(range(8),1))+list(combinations(range(8),2))+list(combinations(range(8),3))
def ev(x):
    return sum(1<<j for j,I in enumerate(C) if all(x>>i&1 for i in I))
def eliminate(eqs):
    piv={}
    for r,y in eqs:
        while r:
            i=r.bit_length()-1
            if i not in piv:piv[i]=(r,y);break
            h,k=piv[i];r^=h;y^=k
        else: assert not y
    mask=0
    for i,(r,y) in sorted(piv.items()):
        if (mask&r).bit_count()%2!=y:mask|=1<<i
    return len(piv),mask
target=set(base[0]+base[1])
rank,mask=eliminate((ev(x),int(x in target)^(gamma(x,x,x)//2)) for x in S)
assert rank==83
terms=[I+(I[-1],)*(3-len(I)) for j,I in enumerate(C) if mask>>j&1]
def alpha(g,h,k):
    return (gamma(g,h,k)+2*sum((g>>i)&(h>>j)&(k>>l)&1 for i,j,l in terms))%4
assert {x for x in S if alpha(x,x,x)}==target
assert {x for x in S if alpha(x+256,x+256,x+256)}==target
print('singular cubic rank',rank,'correction terms',len(terms))
print('correction triples',terms)
chain=json.loads((qpath/'data/machine.json').read_text())['cycle']
def probe(a,b,f):
    xs=[0,a,b,mul(a,b)]
    xs+=[x^256 for x in xs]
    return sum(s*f(xs[i],xs[j],xs[k]) for s,i,j,k in chain)%4
for L in (LA,LC):
    occ=Counter(probe(a^r,b^s,alpha) for a,b in product(L.intersection(G),repeat=2) if B(a,b) for r,s in product((0,256),repeat=2))
    print('cell',as5(L),'cycle quarters',sorted(occ.items()))
assert set(probe(a,b,alpha) for a,b in product(G,repeat=2) if B(a,b))=={1,3}
# Recover every ordered split by native turns.
def step(x,a):return x^(a*B(x,a))
def act(P,a):return tuple(tuple(sorted(step(x,a) for x in part)) for part in P)
Q=[base];seen=set(Q);words={base:[]}
for P in Q:
    for a in A:
        R=act(P,a)
        if R not in seen:
            seen.add(R);Q.append(R);words[R]=words[P]+[a]
assert len(seen)==24192 and base[::-1] in seen
print('ordered splits',len(seen),'swap word',words[base[::-1]])
splits={tuple(sorted(P)) for P in Q}
assert len(splits)==12096
supports={sum(1<<x for x in s+t) for s,t in splits}
assert len(supports)==len(splits)
panels={tuple(sorted(i^j for i in (0,)+s for j in (0,)+t)) for s,t in splits}
assert len(panels)==len(splits)
print('panels',len(panels),'intersections',sorted(Counter(len(target.intersection(s+t)) for s,t in splits).items()))
five=[]
def cl(seed,E0):
    if len(seed)==5:
        if seed[0]^seed[1]^seed[2]^seed[3]^seed[4]==0:five.append(seed)
        return
    for i,x in enumerate(E0):cl(seed+(x,),[y for y in E0[i+1:] if B(x,y)])
cl((),S)
assert len(five)==24192
for L in five:
    L2=as5(set(orth(*L)))
    assert (L,L2) in seen
print('dependent singular five-cliques',len(five))
out('witness.json',json.dumps(dict(pairs=pairs,base=base,terms=terms,swap=words[base[::-1]]),indent=1)+'\n')
differences={i^j for i in target for j in set(S)-target}
print('admissible kernel elements',sorted(set(range(256))-differences))
assert set(range(256))-differences == (LA&set(G)) | (LC&set(G)) | {x^y for x in base[0] for y in base[1]} | {0}
a,b=1,2
R=[i for i in G if not B(a,i) and not B(b,i)]
U=[]
for i in R:
    if i not in span(*U):U.append(i)
assert U==[27,29,39,46,64,128]
def make(op,L):
    if len(L)==1:return L[0]
    j=len(L)//2
    return f'{op}('+make(op,L[:j])+','+make(op,L[j:])+')'
def other(L):return make('other',L)
def vec(L):return '['+','.join(map(str,L))+']'
def read(x):return other(['b'+str(i) for i in range(8) if x>>i&1])
inputs=[(x,next(i for i in G if x^i in G)) for x in S]
m=(p/'Panel.obl').read_text().split('case grades')[0]
m+='case left = '+vec(['p'+str(i) for x,i in inputs])+'\ncase right = '+vec(['p'+str(i^x) for x,i in inputs])+'\n'
for i,z in enumerate(A):m+=f'read b{i} = other(compare(p{z},left),compare(p{z},right))\n'
for i,x in enumerate(A):
    y=next(t for t in G if all(B(t,z)==(z==x) for z in A))
    m+=f'read x{i} = '+read(y)+'\n'
for i,(x,y) in enumerate(pairs):m+=f'read t{i} = change('+read(x)+','+read(y)+')\n'
m+='read raw = '+other([f'change(t{i},t{j})' for i,j in combinations(range(4),2)])+'\n'
m+='read correction = '+other([make('change',['x'+str(i) for i in I]) for I in terms])+'\n'
m+='read leaked = other(raw,correction)\n'
for y in U:m+=f'read r{y} = other(compare(p{y},left),compare(p{y},right))\n'
L=['r'+str(y) for y in U]
m+='prove covers('+vec(L)+',leaked)\nprove derive('+vec(L)+',leaked)\n'
for k in L:m+='refute covers('+vec([r for r in L if r!=k])+',leaked)\n'
for flag in (False,True):
    path='Reverse.obl' if flag else 'Reader.obl'
    s=m
    if flag:s=re.sub('(?m)^(prove|refute) ',lambda z:'prove ' if z[1]=='refute' else 'refute ',m)
    out(path,s)
    val=run(path,flag)
    assert val['leaked']==[int(x in target) for x in S]
print('six-probe native read',U,'PASS')
# Scalar completion theorem. Keep normalized line coordinates independent of the choice of lift.
def canonrow(T):return sum(1<<i for i,x in enumerate(S) if x in T)
def independent(L):
    P={};chosen=[]
    for j,h in enumerate(L):
        while h:
            k=h.bit_length()-1
            if k not in P:
                P[k]=h;chosen.append(j);break
            h^=P[k]
    return chosen
space={frozenset({0})}
sizes=[]
for _ in range(4):
    space={L|frozenset(t^x for t in L) for L in space for x in S if x not in L and all(not B(t,x) for t in L)}
    sizes.append(len(space))
assert sizes==[135,1575,2025,270]
tests=sorted(canonrow(L) for L in space)
six=canonrow(span(*(t for pair in pairs[:3] for t in pair)))
basis=independent(tests+[six])
assert len(basis)==52 and basis[-1]==270 and six.bit_count()==35
allc=[ev(x) for x in S]
reads=[S[j] for j in independent(allc)]
assert len(reads)==83
quarter=canonrow({x for x in S if gamma(x,x,x)})
mono=[sum(1<<i for i,h in enumerate(allc) if h>>j&1) for j in range(len(C))]
assert len(independent(mono+[quarter]))==84
assert all((w&quarter).bit_count()%2==0 for w in tests)
assert (six&quarter).bit_count()%2==1
assert all((w&r).bit_count()%2==0 for r in mono for w in tests+[six])
assert max((len(target.intersection(s+t)) for s,t in splits if set(s+t)!=target))==4
assert eliminate((ev(x),int(x in target)^(gamma(x,x,x)//2)) for x in reads)[0]==83
out('completion.json',json.dumps(dict(singular=reads,quaternion=[1,2],base35=[x for i,x in enumerate(S) if six>>i&1],
    maximal_counts=sizes,rank=51,extended_rank=52,relative_dimension=83,total_dimension=84,
    ordered_minima=24192,minimum_homogeneous_distance=12),indent=1)+'\n')
import exchange
exchange.check(LA,LC,G,A,B,eta0,words,base,step,orth,hp,probe,out,json)

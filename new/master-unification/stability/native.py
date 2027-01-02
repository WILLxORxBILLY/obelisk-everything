"""Issue the moving basis, find rank collisions and synthesize guarded private commands."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product,permutations,combinations
from collections import Counter
import numpy as np
def panel(name,src):
    # No presumed covers. Read the collision or proof back, then certify and invert.
    p=dst/(name+'-probe.obl');p.write_text(src)
    def call():return sp.run([exe,'run',p],capture_output=True)
    r=call();s=call()
    assert r.returncode==s.returncode and r.stdout==s.stdout and r.returncode in (0,2)
    js=json.loads(r.stdout)['payload']['result']['judgments']
    it=iter(js)
    def checked(m):
        j=next(it)
        if j['satisfied']:return 'prove '
        assert j['verdict']=='refuted'
        return 'refute '
    src=re.sub('^prove ',checked,src,flags=re.M)
    assert next(it,None)==None
    out=test(name,src)
    return out,js

pin='41571466d918317f49a88803018160c29530c177:new/quaternionic-descent/'
test('MemoryCut',sp.check_output(['git','show',pin+'memory_cut.obl']).decode())
test('Occurrence',Path('../continuity/data/occurrence.obl').read_text())
V=range(16)
stock={}
for k in 'EU':
    v=test('Cycle'+k,Path('../reset/data/Cycle'+k+'.obl').read_text())
    src=Path('../returning/data/Effect'+k+'.obl').read_text()
    t=test('Effect'+k,src)
    bank=sorted([1<<i for i in range(8)]+[t[n]['coord'] for n in t if n.startswith('made')])
    assert all(t[f'effect{i}']==v[f'flip{i}'] for i in range(4))
    stock[k]={x:sum(t[f'effect{i}'][x]<<i for i in range(4)) for x in bank}
assert set(stock['E'])==set(stock['U'])
single={}
for x,b in stock['E'].items():
    if b==stock['U'][x]:single.setdefault(b,x)
print('one squared action',single)

src='model Ranks { case 16 }\n'
for i in range(4):src+=f'read b{i} = '+line((x>>i)&1 for x in V)+'\n'
def xor(L):return functools.reduce(lambda a,b:f'other({a},{b})',L)
for j in V[1:]:
    src+=f'read g{j} = '+xor(f'b{i}' for i in range(4) if j>>i&1)+'\n'
    src+=f'prove force(g{j},0,g{j},0)\nprove force(g{j},1,g{j},1)\n'
for i in V[1:]:
    src+=f'read cut{i} = '+line(int(x>=16-i) for x in V)+'\n'
    for j in V[1:]:src+=f'prove covers(g{j},cut{i})\n'
R,js=panel('Ranks',src)
found=[(i,j) for (i,j),s in zip(product(V[1:],repeat=2),js[30:]) if s['satisfied']]
assert found==[(8,8)]
labels=R['g'+str(found[0][1])]
count=Counter()
for i in range(65536):
    y=[(i>>t)&1 for t in V]
    cost=min(sum(x!=a[g] for x,g in zip(y,labels)) for a in product([0,1],repeat=2))
    count[sum(y),cost]+=1
rank=[min(c for (r,c) in count if r==i) for i in range(17)]
print('prefix covers and rank losses',found,rank)
assert rank==[min(i,abs(8-i),16-i) for i in range(17)]
print('least unresolved neighbors',[js[30+(i-1)*15+7]['evidence']['collision'] for i in (7,9)])
save('ranks',dict(loss=rank,census=sorted([i,j,c] for (i,j),c in count.items())))

base=test('Prior',Path('../returning/data/Mask1.obl').read_text())
def dual(name,values):
    # A restriction is safe iff the comparisons against relative translations force zero.
    src='model '+name+' { case 16 }\nread zero = '+line(int(i==0) for i in V)+'\n'
    for j in range(4):src+=f'read c{j} = '+line((x>>j)&1 for x in V)+'\n'
    for j in V:
        term=xor(f'c{i}' for i in range(4) if j>>i&1) if j else 'other(c0,c0)'
        src+=f'read v{j} = '+term+'\n'
    for L in values:
        cols=list(dict.fromkeys(f'v{x^L[0]}' for x in L))
        src+='prove covers('+line(cols)+',zero)\n'
    _,js=panel(name,src)
    return [None if s['satisfied'] else s['evidence']['collision'][1] for s in js]
def fibers(T):
    return [[T[x] for x in range(len(T)) if (x&u).bit_count()%2==a] for u in range(1,len(T)) for a in (0,1)]
old=[sum(base[f'u{i}'][x]<<i for i in range(4)) for x in range(8)]
twins=dual('PriorCuts',fibers(old))
assert all(twins)
print('three-seed least hidden characters',twins)
src='model Guard { case 16 }\n'
for i in range(4):src+=f'read x{i} = '+line(x>>i&1 for x in V)+'\n'
for i,(u,v) in enumerate(product((0,1),(2,3))):
    src+=f'read z{i} = change(x{u},x{v})\nprove force(z{i},1,x{u},1)\n'
for j in V[1:]:
    src+=f'read p{j} = '+xor(f'x{i}' for i in range(4) if j>>i&1)+'\n'
r=test('Products',src)
Q=np.array([sum(r[f'z{i}'][x]<<i for i in range(4)) for x in V])
H=np.array([[1]*16]+[[1-2*a for a in r[f'p{j}']] for j in V[1:]],np.int16)
lin=np.arange(65536,dtype=np.int32)[:,None]
b=np.arange(16)[None,:]
T=np.bitwise_xor.reduce(np.array([((lin>>(4*j))&15)*((b>>j)&1) for j in range(4)]))^Q
ok=np.ones(len(lin),bool)
for j in V[1:]:
    f=np.abs(H[j,T]@H)
    ok &= f[:,0]+f[:,1:].max(axis=1)<=8
choices=np.flatnonzero(ok)
L=int(choices[0]);M=T[L].tolist()
print('linear wirings',len(choices),'first',L,'rows',M)
assert len(choices)==3648 and len(set(M))==13
for i in range(4):
    src+=f'read m{i} = '+xor([f'z{i}']+[f'x{j}' for j in range(4) if L>>(4*j+i)&1])+'\n'
    src+=f'read out{i} = '+line(j>>i&1 for j in M)+'\nprove covers(m'+str(i)+',out'+str(i)+')\n'
for j in V[1:]:
    src+=f'read q{j} = '+xor(f'm{i}' for i in range(4) if j>>i&1)+'\n'
    for u in V[1:]:
        src+=f'prove force(p{u},0,q{j},"free")\nprove force(p{u},1,q{j},"free")\n'
v=test('Guard',src)
assert [sum(v[f'm{i}'][x]<<i for i in range(4)) for x in V]==M
assert dual('GuardCuts',fibers(M))==[None]*30
for i in range(4):
    m=[a^(v[f'z{i}'][x]<<i) for x,a in enumerate(M)]
    assert any(dual('Drop'+str(i),fibers(m)))
pool=sorted(single)
B=next(B for B in combinations(pool,6) if len({x^y for x,y in product(B,repeat=2)})==16)
actors=[single[i] for i in B]
issued=[next([single[x],single[y]] for x,y in product(B,repeat=2) if x^y==t) for t in M]
for k,c in stock.items():
    src='model Address'+k+' { case 16 }\n'
    for j in range(4):
        for b in (0,1):
            src+=f'read a{b}p{j} = '+line((c[w[b]]>>j)&1 for w in issued)+'\n'
        src+=f'read emit{j} = other(a0p{j},a1p{j})\nread req{j} = '+line((m>>j)&1 for m in M)+'\n'
        src+=f'prove covers(emit{j},req{j})\n'
    z=test('Address'+k,src)
    assert [sum(z[f'emit{j}'][x]<<j for j in range(4)) for x in V]==M
W=[[sum((-1)**v[f'q{j}'][x] for x in V if v[f'p{u}'][x]==a) for j in V[1:]] for u in V[1:] for a in (0,1)]
assert all(max(map(abs,row))==4 for row in W)
print('six installed grades',actors,'two actions per seed, worst restricted Walsh 4 in every slice')
save('guard',dict(actors=actors,commands=issued,rows=M,linear=L,walsh=W,twins=twins))
save('native',receipts)

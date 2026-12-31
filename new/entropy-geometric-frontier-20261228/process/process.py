"""Process 37. No empirical sampler. Enumerate actual fibres and all linearly public records."""
from pathlib import Path
from collections import Counter,defaultdict
from itertools import combinations
from fractions import Fraction as Q
import csv,json,runpy
if not __debug__:raise RuntimeError
g=runpy.run_path('congruence.py')
d,D,h,L=g['d'],g['D'],g['h'],g['linear']
X,T,H,Y=d['X'],d['t'],d['h'],d['tags']
O=json.loads(Path('../marked/descent.json').read_text())
R=range(64)
def bit(x,y):return (x&y).bit_count()%2
def hit(x):return bit(L(d['B'],63),x)
assert L(d['B'],63)==60
rows=list(csv.DictReader(open('../marked/packet.csv')))
assert len(rows)==4382
assert [a for a in R if all(bit(a,x)==bit(a,D[x]) for x in R)]==[0,51]
assert set(X)==set(R) and all(h(x)==k for x,k in zip(X,H))
assert sum(H)==sum(T)==256
assert all((T[j]+T[(j+4)%512]+T[(j+6)%512]+T[(j+10)%512])%2==H[j] for j in range(512))
for r in rows:
    a=int(r['name'])
    if a<286:
        assert r['phase']=='' and int(r['original'])==int(r['four_slide'])==1-2*(a>=269)
    else:
        j=int(r['phase'])
        assert (int(r['X6']),int(r['four_slide']),int(r['original']),int(r['raw_rank']))==(X[j],(-1)**H[j],(-1)**T[j],d['raw'][j])
# Positive closure certificate for the two 9-bit fields
words={(int(r['name'])+1,int(r['raw_rank'])):int(r['weight']) for r in rows}
assert len(words)==4382 and all((a,p)in words for a in range(287,295) for p in range(512))
def rank(A):
    piv={}
    for a in A:
        while a:
            i=a.bit_length()
            if i in piv:a^=piv[i]
            else:piv[i]=a;break
    return len(piv)
seeds=list(range(287,295))
trans=[p for p in range(512)if any(bit(a,p)for a in seeds)]
assert rank(seeds)>=2 and rank(range(1,295))==9
assert all(rank(p for p in trans if bit(a,p))==9 for a in range(1,295))
# Produce one witness for every unseen nonzero name using two nonzero full sheets
names=set(range(1,295))
while len(names)<511:
    old=len(names)
    names.update({a^b for a,b in combinations(names,2)})
    assert len(names)>old
assert len({p for a in names for p in range(512)if bit(a,p)})==511
induced=Counter((a,p if a>286 else 0)for a in range(1,295) for p in range(512))
assert induced==words
print('18-dimensional certificate, initial pure translations',len(trans),'accepted',sum(induced.values()),'refused',2**18-1-sum(induced.values()))
laws={'phase':d['counts'],'all':[int(i>0)for i in R],'hit':[hit(i)for i in R],'silent':[int(i>0 and not hit(i))for i in R]}
def cells(f,w):
    q=defaultdict(lambda:[0,0])
    for x,n in enumerate(w):
        if n:q[f[x]][h(x)]+=n
    return list(q.values())
def ok(C):
    a=sum(x for x,y in C);b=sum(y for x,y in C)
    return all(x*b==a*y for x,y in C)
def U(C):return sum(Q(4*x*y,x+y)for x,y in C)/sum(x+y for x,y in C)
print('laws',[(k,cells([0]*64,w)) for k,w in laws.items()])
A=[]
for j,r in enumerate(O['records']):
    f=r['labels']
    assert all(f[D[x]]==r['action'][f[x]]for x in R)
    e={k:cells(f,v)for k,v in laws.items()}
    A.append(e)
    assert ok(e['phase'])
    if max(f):
        assert not ok(e['all'])
        assert len({(f[X[i-1]],f[X[i]])for i in range(512)})==len(set(f))**2
print('D partitions preserving parent conditional entropy among the old 18', {k:sum(ok(e[k])for e in A)for k in laws})
print('D labels preserving both hit and silence',sum(ok(e['silent'])and ok(e['hit'])for e in A))
print('Record 10, counts and U',A[9],{k:str(U(v))for k,v in A[9].items()})

Z=list(csv.DictReader(open('../marked/spaces.csv')))
ranks=[[0]*8 for i in range(7)]
for z in Z:
    basis=[int(i)for i in z['basis'].split()]
    f=[sum(bit(x,a)<<j for j,a in enumerate(basis))for x in R]
    n=len(basis)
    assert int(z['rank'])==rank(basis)==n
    def test(k):
        tags=defaultdict(Counter)
        for x,v in enumerate(laws[k]):
            if v:tags[f[x]][Y[x]]+=v
        return all(len(set(c.values()))==1 for c in tags.values())
    kernel=[x for x in R if f[x]==0]
    pure=len({Y[x]for x in kernel})==1
    inj=len({Y[x]for x in kernel})==len(kernel)
    assert test('all')==(pure or inj)
    assert test('hit')
    ds=len(set(zip(f,[f[y]for y in D])))==len(set(f))
    flags=[True,test('phase'),test('all'),pure,test('hit'),ok(cells(f,laws['phase'])),ok(cells(f,laws['hit'])),ds]
    ranks[n]=[p+v for p,v in zip(ranks[n],flags)]
assert len(Z)==2825 and sum(r[1]for r in ranks)==10
print('Linear totals [all,tag phase,tag 63,tag fixed,tag hit,fair phase,fair hit,descend]',list(map(sum,zip(*ranks))))
print('by rank',ranks)
lag=[]
for j in range(10):
    m=1<<j
    C=[[[len(v[i::m])-sum(v[i::m]),sum(v[i::m])]for i in range(m)]for v in [T,H]]
    assert ok(C[0])==(m<=32) and ok(C[1])==(m==1)
    if m==2:assert C[1]==[[118,138],[138,118]] and U(C[1])==1-Q(25,4096)
    lag.append([str(U(c)) for c in C])
print('U vs cyclic quotient',lag)
u=Q(4,147);depth=Q(6,7)
assert depth**2+u==Q(16,21) and 3*(depth**2+u)**2==64*u
cut=u*(1-Q(25,4096))
assert 3*(depth**2+cut)**2>64*cut
print('Parity gap in U',u-cut,'new U',cut,'crossing residual',3*(depth**2+cut)**2-64*cut)
Path('audit.json').write_text(json.dumps(dict(laws=laws,lag=lag,ranks=ranks,records=A),separators=(',',':'))+'\n')
assert all(h(i)==bit(3,i^D[i])for i in R)
witness=[]
for flag in [0,1]:
    for j,x in enumerate(X):
        if h(x)!=flag:continue
        if rank([e for t,e in witness]+[x^D[x]])>len(witness):witness.append((j,x^D[x]))
    assert len(witness)==4+flag
print('Minimal difference-span test, phase and increment',witness)
print('First 4 positive, last negative. Mask 3 of increment discloses mask 51 on every input.')

"""Generate the three panels by a cyclic orbit search, then compile real signed words."""
from itertools import combinations,product
from collections import Counter
import numpy as np
from bridge import run,save,write
N=1<<14
def fold(x):return x^32767 if x>16383 else x
def rot(x):return fold(((x<<1)&(32767-1057)) | ((x>>4)&1057))
def b(x,y):return ((x&y).bit_count()^x.bit_count()*y.bit_count())%2
def q(x):return x.bit_count()*(x.bit_count()+1)//2%2
def orb(x):
    L=[]
    for _ in range(5):L.append(x);x=rot(x)
    assert x==L[0]
    return tuple(L)
def d(a):return tuple(sorted(i^j for i,j in combinations(a,2)))
valid=[]
for x in range(1,N):
    L=orb(x)
    if x==min(L) and q(x) and all(b(x,y) for y in L[1:]):valid.append(L)
def syst():
    f={a:set()for a in valid}
    for a,c in combinations(valid,2):
        if all(b(a[0],y) for y in c):f[a].add(c)
    for a in valid:
        for c in sorted(f[a]):
            for e in sorted(f[a]&f[c]):yield (0,)+a+c+e
base=(0,)+tuple(1<<i for i in range(14))+(16383,)
u=np.array(d(base))
D={d(s):s for s in syst() if set(d(s)).isdisjoint(u)}
v=np.array(list(D))
rd=np.array([sorted({min(orb(int(i))) for i in k})for k in D])
assert rd.shape==(len(D),24)
# Every trial counts collisions exactly, one per orbit of candidate differences.
best=100000;steps=[];opt=None
for j,row in enumerate(v):
    hits=np.zeros(N,dtype=np.bool_)
    hits[(u[:,None]^row).ravel()]=True;hits[row]=True
    errors=hits[rd].sum(axis=1)
    if errors.min()<best:
        best=int(errors.min());steps.append([j,best])
        opt=[base,D[tuple(row)],D[tuple(v[errors.argmin()])]]
    if not best:break
assert not best
def split(W):
    if len(W)==1:return []
    x=next(x for x in W if x and not q(x))
    y=next(y for y in W if not q(y) and b(x,y))
    return [(x,y)]+split([z for z in W if b(x,z)==b(y,z)==0])
basis=split(range(N))
def label(x):
    return tuple(sum(b(x,p[k])<<j for j,p in enumerate(basis)) for k in (1,0))
P=[[label(x)for x in s] for s in opt]
low=[fold(sum((i>>j&1)<<(i-1)for i in range(1,16)))for j in (0,1)]
def tag(i):
    g=base[i]^(low[0]*(i>>2&1))^(low[1]*(i>>3&1))
    x,z=label(g)
    return (x+((i&3)<<7),z+((i>>2)<<7))
P.append([tag(i)for i in range(16)])
def packet(A):
    return [x^y^z for x,y,z in product(*A)]
good=packet(opt);bad=packet(opt[:2]+[opt[0]])
assert len(set(good))==4096
assert all(g in range(N) for g in good)
# The triple's pair differences cover every seven-qubit Pauli direction.
whole={i^j^k for i,j,k in product(*[list(d(a)) + [0] for a in opt])}
assert len(whole)==N
def emit(name,src):
    txt='\n'.join(src)+'\n';save(name+'.obl',txt)
    return run(name,txt)
ledger=[]
def word(x,n):return 'word("'+''.join(x[i] for i in range(n))+'")'
for t,pp in enumerate(P):
    n=7 if t<3 else 9
    s=['model Panel'+str(t)+' { case 1 }']
    for i,(x,z)in enumerate(pp):
        a=word(['IX'[x>>j&1]for j in range(n)],n)
        c=word(['IZ'[z>>j&1]for j in range(n)],n)
        s.append(f'word r{i} = enact({a},{c})')
        if i:s+=[f'read s{i} = [enact(enact(r{i},r{i}),"sign")]',f'prove force([0],0,s{i},1)']
    for x,y in combinations(range(1,16),2):
        k=f'c{x}_{y}'
        s+=[f'word {k} = enact(enact(r{x},r{y}),enact(r{x},"inv"),enact(r{y},"inv"))',
            f'read t{k} = [enact({k},"sign")]',f'prove force([0],0,t{k},1)']
    info,log=emit('Panel'+str(t),s);ledger.append(log)
    for j,(x,z)in enumerate(pp):
        w=info['values'][f'r{j}']
        assert int(w['x'][::-1],2)==x and int(w['z'][::-1],2)==z and w['phase']==0
def fmt(row):return '['+','.join(map(str,row))+']'
# Native recomputation from binary reads by other. Ordered cases (i,j,k).
S=['model Crossing { case 4096 }']
for j in range(14):
    for i,t in enumerate('abc'):
        S.append('read '+t+str(j)+' = '+fmt(opt[i][(h>>(8-4*i))&15]>>j&1 for h in range(4096)))
    S+=[f'read f{j} = other(other(a{j},b{j}),c{j})']
S+=['read target = '+fmt(range(4096)),'read failed = '+fmt(bad),'read firstbit = '+fmt((x>>8)&1 for x in range(4096)),
    'refute covers(failed,target)','prove force(failed,0,firstbit,"free")',
    'prove covers('+fmt(f'f{i}'for i in range(14))+',target)']
info,log=emit('Crossing',S);ledger.append(log)
assert all(info['values']['f'+str(i)]==[x>>i&1 for x in good]for i in range(14))
evidence=info['judgments'][0]['evidence']
hist=Counter(Counter(bad).values())
print('cyclic search',len(valid),len(D),steps,'unique',len(set(good)),'bad fibres',hist,'least twin',evidence.get('collision'))
write('triple',dict(axes=basis,low=low,letters=opt,pauli=P,valid=len(valid),lists=len(D),steps=steps,
                     defect=hist,twin=evidence,ledger=ledger))

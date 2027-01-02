"""Construct the paired case bank directly by trace. Derive the read menu in .obl."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product
import numpy as np
from math import sqrt
from fractions import Fraction as Q
plan=json.loads((dst/'schedule.json').read_text())
for rows in plan['B']:
    def hit(x,y):return sum((v&y).bit_count() for i,v in enumerate(rows) if x>>i&1)%2
    assert hit(96,3)==1 and hit(96,99)==1
# Active factor after the verified E/U anticommuting turn. Trace explicitly
# against all hot/relative words, using only small integer Gaussian entries.
A=np.diag([1,-1]);B=np.array([[0,1],[1,0]]);Y=1j*A@B
words=[(sum((x==2)<<j for j,x in enumerate(w)),functools.reduce(np.kron,([A,B,Y][x] for x in w)))
       for w in product(range(3),repeat=3)]
indices=[i for i in range(8) if i.bit_count()%2==0]
def panel(u,v,gamma):
    M=np.zeros((8,8),dtype=complex)
    for i,z in zip(indices,gamma):
        j=7-i
        M[i,i],M[j,j]=5+u,5-u
        M[i,j],M[j,i]=v*z,v*z.conjugate()
    assert M.trace()==40
    result=[0]*8
    for f,m in words:
        a=np.trace(M@m)
        assert a.imag==0 and a.real==int(a.real)
        result[f]+=int(a.real)**2
    return result
cases=[];states=list(product([0,1,-1,1j,-1j],repeat=4))
for z in states:
    scale=int(sum(z).real);k=int(sum(z).imag)**2
    target=16-4*sum(int((a*a.conjugate()).real) for a in z)
    sums=[a+b for a,b in zip(panel(3,4,z),panel(-4,3,z))]
    assert all(x%100==0 for x in sums)
    bins=[x//100 for x in sums]
    assert bins[0]==16+scale**2 and bins[7]==k
    cases.append((scale+4,*bins[1:],sum(bins[1:7]),target))
print('625 disk assignments x two 8-dimensional density matrices x 27 raw correlations PASS')
# Query sufficiency before assuming a compression rule.
columns=['gain']+['bin'+str(i) for i in range(1,8)]+['inside','escape']
def model(name,cases):
    return f'model {name} {{ case {len(cases)} }}\n'+''.join('read '+a+' = '+line(b)+'\n' for a,b in zip(columns,zip(*cases)))
src=model('Sectors',cases)+'read clean = '+line(int(r[-1]==0) for r in cases)+'\nprove force(gain,4,clean,"free")\n'
def deletion(cols,bank):
    s=''
    for k in [None,*cols]:
        menu=[c for c in cols if k!=c]
        def key(r):return tuple(r[columns.index(c)] for c in menu)
        least=next(((i,j) for i,r in enumerate(bank) for j in range(i+1,len(bank))
                    if r[-1]!=bank[j][-1] and key(r)==key(bank[j])),None)
        assert bool(k)==bool(least)
        if least:print('omit',k,'least collision',least,'escape',*[bank[i][-1] for i in least])
        s+=('refute' if k else 'prove')+' covers('+line(menu)+',escape)\n'
    return s
src+=deletion(columns[:8],cases)
test('Sectors',src)
test('Compress',model('Compress',cases)+deletion(['gain','bin7','inside'],cases))
assert all((r[0]-4)**2+sum(r[1:8])+r[-1]==16 for r in cases)
save('sectors',receipts)
# Exact sufficiency tests of the length threshold on integer grids,
# independent of the proof's interval construction.
count=0
for N in (2,4,16,64):
    for Q4 in range(4*N+1):
        q=Q(Q4,4)
        for r4 in (0,1,2,4,5,7,9,4*N):
            r=Q(r4,4)
            if r*r>N*q:continue
            for l4 in range(r4,min(4*N,44)+1):
                l=Q(l4,4)
                m=min(1,(l+r)/2)
                left=l;hi=0
                for _ in range(N):
                    a=min(m,left);hi+=a*a;left-=a
                    if left==0:break
                assert left==0
                k=int(q)
                test1=(l>=k and (l-k)**2>=q-k and l*l+r*r>=2*q)
                assert (hi>=q)==test1
                count+=1
print(count,'rational cap comparisons PASS')
# Same complex mean and mean squared magnitude, distinct optimal correctable fidelities.
assert 1+1+0+0==4*Q(1,2) and 2**2 < 4**2*Q(1,2)
print('four-sector ambiguity at zero mean and q=1/2 PASS')
# A rare matching-tag gate under the broad audit, a certain spectator flip at work.
for rows in plan['B']:
    def hit(x,y):return sum((v&y).bit_count() for i,v in enumerate(rows) if x>>i&1)%2
    assert hit(6,96)==hit(6,99)==hit(54,96)==hit(54,99)==0 and hit(6,54)==1
for n in (3,5,7,9):
    N=2**(n-1);signs=range(2*N)
    tag=lambda i:i if i.bit_count()%2==0 else i^(2*N-1)
    for t in set(map(tag,signs)):
        # unnormalized partial trace of the delivery matrix on the one-bit spectator
        assert sum(tag(j)==t for j in signs)==2
        assert Q(sum(tag(j)!=t for j in signs),2*N)==1-Q(1,N)
    assert all(tag(i)==tag(i^(2*N-1)) for i in signs)
    print('n',n,'tag-conditioned delivery, broad defect',1-(1-Q(1,N))**2,'work flip 1')
# Blank setting. Generate the least linear wide test fixing 0 and 96.
for ch,rows in zip('EU',plan['B']):
    def hit(x,y):return sum((v&y).bit_count() for i,v in enumerate(rows) if x>>i&1)%2
    src=(dst/('Source'+ch+'.obl')).read_text().split('read r1 =')[0]
    pool=[x for x in range(256) if not hit(96,x)]
    span={0};gens=[]
    for t in pool:
        if t in span:continue
        gens.append(t)
        span.update([x^t for x in span])
    assert len(gens)==7
    src+='read legal = '+line(int(x in (0,96)) for x in range(256))+'\n'
    src+='read aa = compare(p96,bank)\nread bb = compare(p99,bank)\n'
    names=['sk'+str(i) for i in gens]
    for name,i in zip(names,gens):src+=f'read {name} = compare(p{i},bank)\n'
    src+='refute covers([aa,bb],legal)\nprove covers('+line(names)+',legal)\n'
    for a in names:src+='refute covers('+line(v for v in names if v!=a)+',legal)\n'
    vals=test('Blank'+ch,src)
    assert all(vals[k][0]==vals[k][6] for k in ('aa','bb'))
    assert any(vals[k][0]!=vals[k][6] for k in names)
    print(ch,'minimal linear blank menu',gens)
save('sectors',receipts)
# Exact rejection of the matching-tag switch by summing the calibrated grade paths.
for ch,motion in enumerate(plan['motion']):
    assert sum(t[96]!=96 for t in motion)==2
    for n in (3,5,7,9):
        N=1<<(n-1)
        failed=0
        for t in motion:
            for pattern in product((0,96),repeat=n):
                if pattern.count(96)%2:continue
                for x in (0,6):
                    if any(t[y^x] not in (0,96) for y in pattern):failed+=1
        e=Q(failed,8*N*N)
        assert e==Q(1,N)+Q(N-1,4*N*N)
        if n>=5:assert 8*e<=1
        print('EU'[ch],'n',n,'switch rejection',e)

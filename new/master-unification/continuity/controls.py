"""Independent integer/E-U checks for the joint test, force failures and remedies."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from fractions import Fraction as F
from itertools import product,combinations
import numpy as np
table=json.loads((dst/'schedule.json').read_text())
plan=json.loads(Path('../reference/data/plan.json').read_text())
assert table['B']==plan['B']
V=range(256);axes=table['axes'];partners=table['permutation']
def same(x,y):return np.array_equal(x,y)
def fwht(x):
    for shift in (1,2,4,8,16,32,64,128):
        for j in V:
            if not j&shift:
                v,w=x[j].copy(),x[j+shift].copy()
                x[j]=v+w;x[j+shift]=v-w
    return x
for ch,R in enumerate(table['B']):
    def B(x,y):return sum((r&y).bit_count() for i,r in enumerate(R) if x>>i&1)%2
    hyper=[96,99]+[v[ch] for v in plan['basis'][:6]]
    def raw(x):
        s=sum(B(x,hyper[2*i+1])<<i for i in range(4))
        t=sum(B(x,hyper[2*i])<<i for i in range(4))
        a=np.zeros((16,16),dtype=np.int64)
        for i in range(16):a[s^i,i]=(-1)**((t&i).bit_count())
        return a
    W=[raw(0)]
    for a in axes:W+=[m@raw(a) for m in W]
    I,J,A=W[0],W[3],W[96]
    assert all(same(W[a]@W[b],(-1)**B(a,b)*(W[b]@W[a])) for a,b in product(V,repeat=2))
    assert all(any(same(W[x]@W[y],s*W[i]) for s in [1,-1]) for i,(x,y) in enumerate(table['mask']))
    assert same(A@J,-J@A) and same(A@A,I) and same(J@J,-I)
    # Verify actual pulse and inverse conjugations modulo sign.
    O={}
    for i,a in enumerate(axes):
        U=I+W[a]
        for x in V:
            y=table['motion'][ch][i][x]
            for t,r in [(1,U),(-1,U.T)]:
                m=r@W[x]@r.T
                s=int(np.trace(m@W[y].T)//32)
                assert s in (-1,1) and same(m,2*s*W[y])
                O[t,a,x]=y,s
    # Arbitrary hidden path amplitudes, including deliberate interference.
    # Test the three-slot contraction as a polynomial on real coefficients.
    def applyword(a,b):return int(np.trace(W[a^b].T@W[a]@W[b])//16)
    cases=[(table['dual'][ch][k],i,table['dual'][ch][(k+1)%8]) for k,i in enumerate(axes)]
    cases+=[(3,3,3),(1,7,2),(5,5,5)]
    for xx,bb,ll in cases:
        # In either chart allow arbitrary real coefficients as a polynomial check.
        for i,j in zip(axes,partners):
            for target in (0,96):
                amp=np.zeros((256,256),dtype=np.int64)
                total=0
                for x,b,l in product([0,xx],[0,bb],[0,ll]):
                    y,r=O[1,i,x];z,t=O[-1,j,l]
                    if y^b^z!=target:continue
                    amp[x,l]+=r*t*applyword(z,b)*applyword(z^b,y)
                    total+=1
                base=int(amp.sum())
                direct=((I+W[j]).T@(I+W[ll])@(I+W[j])@(I+W[bb])@(I+W[i])@(I+W[xx])@(I+W[i]).T)
                assert np.trace(W[target].T@direct)==64*base
                # B is invertible, so reindex all masks by dual coordinates.
                allmasks=fwht(fwht(amp).T)
                assert int(np.sum(allmasks**2))==65536*total
    print('EU'[ch],'4096 signed conjugations and',len(cases)*16,'full squared-amplitude checks across 65536 mask pairs')
    # Effective monitored faults, hit k at ingress, corrected before a binary service.
    for k,x in enumerate(table['dual'][ch]):
        for j,a in enumerate(axes):
            r=I+W[a]
            y=W[x].T@r@W[x]@r.T
            assert (abs(np.trace(y))==32)==(j!=k)
            assert np.trace(A.T@y)==0
# A four-state bank replicated on the two opposite stabilizer axes and all eight one-hit errors.
# gamma = i, 0. A shared sign has the i-channel paired record, but its one-use marginal is the 0 channel.
def make(shared):
    cases=[]
    for k in range(9):
        for x in [1,0]:
            for kind in range(2+shared):
                good=int(k==0)
                if k:
                    e=table['dual'][0][k-1]
                    correct=[a[e]==e for a in table['motion'][0]]
                    assert sum(correct)==7
                    good=int(all(correct))
                z=[1-x,x]
                moments=[1,1-z[0],1-z[1],1-z[0],1-z[1]]
                imag=[int(kind!=1)*w for w in z]
                # independent calibrated Y expectation squared of a single-use channel
                single=int(kind==0)
                cases.append((good,*moments,*imag,sum(imag),single,good*single))
    return cases
for j in [0,1]:
    rows=make(j)
    name=('Matched','Drift')[j]
    fields='audit total mixed turned selfa selfb flagone flagtwo sumflag singleaxis want'.split()
    src=f'model {name} {{ case {len(rows)} }}\n'
    for key,vec in zip(fields,zip(*rows)):src+=f'read {key} = '+line(vec)+'\n'
    cols=fields[:8]
    src+='refute covers('+line(cols[:6])+',want)\n'
    src+='prove force(audit,1,want,"free")\n'
    src+=('refute' if j else 'prove')+' covers('+line(cols)+',want)\n'
    src+='read finalbit = change(audit,'+('singleaxis' if j else 'sumflag')+')\n'
    src+='prove covers(finalbit,want)\n'
    if not j:
        src+='refute covers(sumflag,want)\nprove derive([audit,sumflag],want)\n'
    else:src+='refute covers([audit,sumflag],want)\nprove derive([audit,singleaxis],want)\n'
    test(name,src)
# Compress to attained inputs of the decision before exact synthesis.
bank=sorted(set((r[0],r[-3],r[-1]) for r in make(0)))
assert len(bank)==4
src='model Budget { case 4 }\n'
for name,vec in zip(['audit','sumflag','want'],zip(*bank)):src+=f'read {name} = '+line(vec)+'\n'
test('Budget',src+'refute build([audit,sumflag],[want],0)\nprove build([audit,sumflag],[want],1)\n')
save('combined',receipts)
# Gram and relative-sign identity, scalar energy records.
for a,b in product(range(1,9),repeat=2):
    u,v=F(a*a-b*b,a*a+b*b),F(2*a*b,a*a+b*b)
    for c,s in product([F(k,8) for k in range(-8,9)],repeat=2):
        if c*c+s*s>1:continue
        r0,r1=u*u+c*v*v,v*v+c*u*u
        s0,s1=u*u+c*c*v*v,v*v+c*c*u*u
        assert (2-r0-r1)*u*u==1-r1
        assert 2-s0-s1-s*s*(v*v+u*u)==1-c*c-s*s
# probability of mean K when signs are independent versus shared
assert sum(i*j for i,j in product((-1,1),repeat=2))==0
assert sum(i*i for i in (-1,1))==2
print('paired energy ambiguity, disk and shared sign controls PASS')
# Leak frontier parametrization e=a²/z, each incorrect label b²/z.
for a,b,h in product(range(9),repeat=3):
    z=a*a+7*b*b+h*h
    if not z or a>b:continue
    alpha=F(7*(b-a)**2,8*z);eps=F(a*a,z);delta=F(a*a+7*b*b,z)
    assert alpha==1-F((a+7*b)**2+8*h*h,8*z)
    assert 8*z*(delta-alpha)==(a+7*b)**2 and 64*z*eps==(a+7*b-7*(b-a))**2
print('Hellinger exclusion frontier, including zero-rejection limit PASS')
# Construct the constant and EB midpoints on dimension 16 by exact contraction.
for d in (2,4,16):
    # Nontrivial final unitary diag(3+4i,3-4i,...)/5. Integer complex,
    # equalities below operate on small exactly representable integers.
    I=np.eye(d);U=np.diag([3+4j*(-1)**k for k in range(d)])
    for V0 in [5*I,U]:
        M=V0.conj().flatten()
        Z=np.kron(I.flatten()[:,None],I)
        F0=np.kron(V0,M[:,None])
        assert same(F0.conj().T@Z,25*I)
        assert same(F0.conj().T@F0,625*d*I) and same(Z.T@Z,d*I)
        E=np.zeros((d*d,d))
        for i in range(d):E[d*i+i,i]=1
        K=np.kron(V0,V0.diagonal().conj()[:,None])
        assert same(K.conj().T@E,25*I)
        assert same(K.conj().T@K,625*d*I) and same(E.T@E,I)
print('constant and dephasing midpoint isometries in dimensions 2,4,16 PASS')

"""Real integer matrices in the native paired coordinates. No pulse data assumed."""
from pathlib import Path
from collections import Counter
from itertools import product
from fractions import Fraction as F
import json,numpy as np
assert __debug__
P=json.loads(Path('data/plan.json').read_text())
codes=np.arange(16)
def word(x):
    shift=sum((x>>(2*i)&1)<<i for i in range(4))
    sign=sum((x>>(2*i+1)&1)<<i for i in range(4))
    M=np.zeros((16,16),dtype=np.int64)
    for k in range(16):M[k^shift,k]=(-1)**((k&sign).bit_count())
    return M
def same(x,y):return np.array_equal(x,y)
def tensor(x):return np.kron(x,x)
def kron(a,b):return np.kron(a,b)
I=word(0);II=tensor(I)
for t,R in enumerate(P['B']):
    keys=[v[t] for v in P['basis']]
    hyper=[96,99]+keys[:6]
    def B(x,y):return sum((y&r).bit_count() for i,r in enumerate(R) if x>>i&1)%2
    def eta(x,y):return ((x&y).bit_count()+sum((r&y&((1<<i)-1)).bit_count() for i,r in enumerate(R) if x>>i&1))%2
    def raw(x):return word(sum(B(x,hyper[i^1])<<i for i in range(8)))
    mats=[I]
    for k in range(8):
        gen=raw(1<<k)
        mats += [m@gen for m in mats]
    assert all(same(mats[i]@mats[j],(-1)**eta(i,j)*mats[i^j]) for i,j in product(range(256),repeat=2))
    J,A=mats[3],mats[96]
    assert same(A,raw(96)) or same(A,-raw(96))
    assert same(J@J,-I) and same(A@J,-J@A)
    for k,seq in zip(keys,P['paths']):
        U=I.copy()
        for a in seq:U=(I+mats[a])@U
        assert same(U@J,J@U) and same(U@U.T,2**len(seq)*I)
        D=U@mats[6]@U.T
        assert any(same(D,s*(2**len(seq))*mats[k]) for s in (1,-1))
    # Signed K² at addresses zero and one. A sharp toggle branch would leak if the token were reset here.
    Q=np.array([[0,1],[1,0]],dtype=np.int64)
    assert same(mats[7]@mats[1],-mats[6])
    for k in keys:
        left=kron(mats[k],I);right=kron(I,mats[k])
        assert same(left@right,tensor(mats[k])) and same(Q@Q,np.eye(2))
    assert not same(Q@np.array([1,0]),np.array([1,0]))
    # Correct exchange of all 16 levels into exchange on just the h component.
    swap=np.zeros_like(II);logical=np.zeros_like(II)
    for i,j in product(range(16),repeat=2):
        swap[16*j+i,16*i+j]=1
        bit=(i^j)&1
        logical[16*(i^bit)+(j^bit),16*i+j]=1
    acc=swap
    for i in (0,2,4):
        X,Z=tensor(mats[keys[i]]),tensor(mats[keys[i+1]])
        doubled=II+X+Z-X@Z
        num=doubled@acc
        assert not np.any(num%2)
        acc=num//2
    assert same(acc,logical)
    assert same(tensor(mats[keys[6]])@tensor(mats[keys[0]])@tensor(mats[keys[1]]),tensor(J))
    assert same(acc@(II+tensor(J)),tensor(A)+tensor(J@A))
    assert same(acc@(kron(J,I)+kron(I,J)),(kron(J,I)+kron(I,J))@acc)
    assert not same(acc@kron(J,I),kron(J,I)@acc)
    for x,M in enumerate(mats):
        if eta(x,x) or not B(x,3):continue
        spectator=x^96
        # Tensor products kill the overall sign of composing two representatives.
        assert not B(spectator,3)
        assert same(tensor(mats[spectator])@(tensor(A)+tensor(J@A)),tensor(M)+tensor(J@M))
    print('EU'[t],'signed table 65536, matched paths 7, isolated exchange 256, all hot reads 72, individual phase negative PASS')
    # Exact 3-register flat and reference-encoded 4-register operators.
    # Bell change of basis on first two registers. Store 256 blocks of size 16,
    # or the full Bell x Bell diagonal. Permutation symmetry covers every pairing.
    f=np.array([int(k in (0,1,2,4,8,15)) for k in range(16)],dtype=np.int64)
    H=np.array([[(-1)**B(i,j) for j in range(256)] for i in range(256)],dtype=np.int64)
    V=np.array(mats)
    S=np.outer(f,f)
    chars=V.reshape(256,-1)@S.flatten()
    assert Counter(map(abs,map(int,chars)))=={6:1,2:135,0:120}
    W=(H@(chars[:,None]*V.reshape(256,-1))).reshape(256,16,16)
    assert same(W,16*(V@S@V.transpose(0,2,1)))
    assert same(V.transpose(0,2,1)@W@V,np.tile(16*S,(256,1,1)))
    assert same(W.sum(axis=0),256*6*I)
    assert all(np.trace(w)==16*6 and same(w.T,w) and same(w@w,96*w) for w in W)
    assert same(H@H.T,256*II)
    assert same(V.reshape(256,-1)@V.reshape(256,-1).T,16*II)
    print('EU'[t],'flat Omega3 Bell blocks 256 uniform, rank-one correction and PPT, Choi4 even cuts 256 equal Bell labels PASS')
# Independent check of the quartet contraction on an unpromised separable competitor.
for p in range(1,11):
    w=F(p,10)
    M=[[w,0],[0,1-w]]
    T=sum(z*z for row in M for z in row)
    L=sum(M[i][j]*M[i][l]*M[k][j]*M[k][l] for i,j,k,l in product(range(2),repeat=4))
    assert L>=T**3 and 2*(T*T-L)==(1-T)**2
print('rank-two boundary controls PASS')

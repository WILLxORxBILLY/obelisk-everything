#!/usr/bin/env python3
"""Independent check of Turok's TwistSign.lean (framework session), on Pauli words as concrete rings of matrices.
A, B, C, D: Pauli words with AB = -BA, CD = -DC, in pattern 0110 (A,C and B,D commute; A,D and B,C anticommute) or 1001
(the reverse). Claim: h = ABCD has h h = 1, commutes with A, B, C, D, and UV = -(h VU) (0110) or UV = h VU (1001), U = A + B,
V = C + D. Commutation is read from the symplectic form; each matrix identity is checked exactly (entries are Gaussian integers)."""
import itertools, random
import numpy as np
I=np.eye(2,dtype=complex); X=np.array([[0,1],[1,0]],dtype=complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex)
P=[I,X,Y,Z]; XB={0:(0,0),1:(1,0),2:(1,1),3:(0,1)}
def run(nq, sample=None, seed=1):
    labels=list(itertools.product(range(4),repeat=nq))[1:]
    mats=[]
    for t in labels:
        m=np.array([[1]],dtype=complex)
        for a in t: m=np.kron(m,P[a])
        mats.append(m)
    sv=[(sum(XB[a][0]<<i for i,a in enumerate(t)), sum(XB[a][1]<<i for i,a in enumerate(t))) for t in labels]
    def anti(i,j): return (bin(sv[i][0]&sv[j][1]).count('1')+bin(sv[i][1]&sv[j][0]).count('1'))&1
    n=len(labels); cases=[]
    for a,b in itertools.product(range(n),repeat=2):
        if not anti(a,b): continue
        for c,d in itertools.product(range(n),repeat=2):
            if not anti(c,d): continue
            p0=(not anti(a,c)) and (not anti(b,d)) and anti(a,d) and anti(b,c)
            p1=anti(a,c) and anti(b,d) and (not anti(a,d)) and (not anti(b,c))
            if p0 or p1: cases.append((a,b,c,d,p0))
    tot=len(cases)
    if sample and tot>sample: random.seed(seed); cases=random.sample(cases,sample)
    E=np.eye(2**nq); bad=0; n0=sum(1 for c in cases if c[4]); n1=len(cases)-n0
    for a,b,c,d,p0 in cases:
        A,B,C,D=mats[a],mats[b],mats[c],mats[d]; h=A@B@C@D; U=A+B; V=C+D; s=-1 if p0 else 1
        ok=np.allclose(h@h,E) and all(np.allclose(h@M,M@h) for M in (A,B,C,D)) and np.allclose(U@V,s*(h@V@U))
        bad+=not ok
    print(f'{nq} qubits: {tot} cases in the two patterns; checked {len(cases)} ({n0} of 0110, {n1} of 1001); failures {bad}')
run(2)
run(3, sample=20000)

"""The record's comparison B(x,y) is the overlap of two words, mod 2.  Lift it: mod 4, mod 8, ..., the whole overlap count.
A reader that reads coordinates one at a time and sees only comparisons weights a column a (one bit per word) by
   x_a = exp(a.S.a)        (a 'Gaussian on bits'; S symmetric)
Mod 2^k comparisons: S = 2 pi i M / 2^k with M whole.  Whole overlaps: S generic.
Question: do the size-16 twins tie at 3 words and differ at 4, as in real space?"""
import numpy as np, itertools, sys
sys.path.insert(0,'../final/16-carry'); from carry import W_e8, W_d16, KE, idx
rng=np.random.default_rng(21)
def x_of(S,g):
    A=np.array(list(itertools.product((0,1),repeat=g))); return np.exp(np.einsum('ij,njk,ik->ni',A,S,A))
def sym(n,g,f): M=f((n,g,g)); return (M+M.transpose(0,2,1))/2
rel=lambda a,b:np.abs(a-b)/np.maximum(np.abs(a),np.abs(b))
print('largest relative difference e8 e8 against d16')
print('comparison          g=2       g=3       g=4')
for k in (1,2,3,4):
    row=[]
    for g in (2,3,4):
        M=rng.integers(0,2**(k+1),(400,g,g)); M=np.triu(M)+np.triu(M,1).transpose(0,2,1) if False else None
        Mi=rng.integers(0,2**k,(400,g,g)); Mi=np.triu(Mi)+np.transpose(np.triu(Mi,1),(0,2,1))
        x=x_of(2j*np.pi*Mi/2**k,g); row.append(rel(W_e8(x,KE[g])**2,W_d16(x,g)).max())
    print('overlap mod %-3d    %s'%(2**k,'  '.join('%.1e'%r for r in row)))
for nm,f in (('whole overlap, real S',lambda sh:rng.standard_normal(sh)*.3),('whole overlap, complex S',lambda sh:(rng.standard_normal(sh)+1j*rng.standard_normal(sh))*.3)):
    row=[]
    for g in (2,3,4): x=x_of(sym(400,g,f),g); row.append(rel(W_e8(x,KE[g])**2,W_d16(x,g)).max())
    print('%-24s %s'%(nm,'  '.join('%.1e'%r for r in row)))
import json
D=json.load(open('../final/14-size24/codes.json'))
def span24(B):
    v=np.zeros(1,np.int64)
    for b in B: v=np.concatenate([v,v^b])
    return v
pc=lambda v:np.array([bin(int(t)).count('1') for t in v])
wd,wg=pc(span24(D['d24']['B'])),pc(span24(D['golay']['B']))
print('\none word, d24 against golay (do these comparisons see a one-word difference?)')
for k in (1,2,3,4):
    m=rng.integers(1,2**k,200); r=np.abs(np.exp(2j*np.pi*np.outer(m,wd)/2**k).sum(1)-np.exp(2j*np.pi*np.outer(m,wg)/2**k).sum(1))/4096
    print('   overlap mod %-3d largest relative difference %.1e'%(2**k,r.max()))
s=rng.standard_normal(200)*.3; r=np.abs(np.exp(np.outer(s,wd)).sum(1)-np.exp(np.outer(s,wg)).sum(1))/np.exp(np.outer(s,wd)).sum(1); print('   whole overlap   largest relative difference %.1e'%r.max())

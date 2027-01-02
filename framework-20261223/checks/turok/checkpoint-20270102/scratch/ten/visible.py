"""Exact visible coordinates.  V = span of the triple-count differences (codes minus the first code of the new pair), over Q.
M (class counts -> stage-2 tables) is known only mod p, through the fingerprints.  Choose 10 basis vectors of V whose
fingerprints are independent (pivots); every other basis vector's fingerprint is a combination of the pivots' mod p, and
rational reconstruction gives that combination exactly.  Hidden directions K = b_j - sum c_jk b_k.  Visible coordinates of
a code = its pivot coordinates after removing K.  Check: the reconstructed relations hold mod p at all 96 numbers."""
import json
from fractions import Fraction as F
p=(1<<61)-1
rows=[json.loads(l) for l in open('fps.jsonl')]; C=json.load(open('classes.json'))
keys=sorted(set().union(*C)); X=[[c.get(k,0) for k in keys] for c in C]; Y=[r['fp'] for r in rows]
ref=0; D=[[a-b for a,b in zip(x,X[ref])] for x in X]; DY=[[(a-b)%p for a,b in zip(y,Y[ref])] for y in Y]
def ratrec(a):
    a%=p; r0,r1,s0,s1=p,a,0,1
    import math; B=math.isqrt(p//2)
    while r1>B: q=r0//r1; r0,r1,s0,s1=r1,r0-q*r1,s1,s0-q*s1
    if abs(s1)>B: raise ValueError
    return F(r1,s1)
# exact basis of V among the differences (Gaussian elimination over Q, keep original vectors)
basis=[]; red=[]
for i,v in enumerate(D):
    w=[F(x) for x in v]
    for piv,b in red:
        if w[piv]: c=w[piv]/b[piv]; w=[x-c*y for x,y in zip(w,b)]
    nz=next((j for j,x in enumerate(w) if x),None)
    if nz is not None: red.append((nz,w)); basis.append(i)
print('dimension of V (triple counts): %d'%len(basis))
# fingerprints of basis vectors; pivots mod p
def solve_modp(cols,target):  # target = sum x_k cols[k] mod p, cols independent
    n=len(cols); m=len(target); A=[[cols[k][r] for k in range(n)]+[target[r]] for r in range(m)]; row=0; where=[-1]*n
    for c in range(n):
        piv=next((r for r in range(row,m) if A[r][c]%p),None)
        if piv is None: continue
        A[row],A[piv]=A[piv],A[row]; inv=pow(A[row][c],p-2,p); A[row]=[x*inv%p for x in A[row]]
        for r in range(m):
            if r!=row and A[r][c]: f=A[r][c]; A[r]=[(x-f*y)%p for x,y in zip(A[r],A[row])]
        where[c]=row; row+=1
    if any(A[r][n]%p for r in range(row,m)): return None
    return [A[where[c]][n] if where[c]>=0 else 0 for c in range(n)]
piv=[]; hid=[]
for i in basis:
    if not piv or solve_modp([DY[j] for j in piv],DY[i]) is None: piv.append(i)
    else: hid.append(i)
print('visible (pivot) directions: %d; hidden: %d'%(len(piv),len(hid)))
K=[]
for i in hid:
    c=[ratrec(x) for x in solve_modp([DY[j] for j in piv],DY[i])]
    k=[F(x) for x in D[i]]
    for cj,j in zip(c,piv): k=[a-cj*b for a,b in zip(k,D[j])]
    K.append(k)
    chk=[(sum(int(cj.numerator)*pow(cj.denominator,p-2,p)*DY[j][r] for cj,j in zip(c,piv))-DY[i][r])%p for r in range(len(DY[i]))]
    assert not any(chk), 'reconstruction failed'
print('hidden directions reconstructed exactly; largest denominator %d, largest numerator %d'%(max(x.denominator for k in K for x in k),max(abs(x.numerator) for k in K for x in k)))
json.dump({'keys':keys,'ref':ref,'piv':piv,'K':[[str(x) for x in k] for k in K]},open('visible.json','w'))

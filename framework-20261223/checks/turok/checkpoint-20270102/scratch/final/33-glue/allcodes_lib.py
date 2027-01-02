"""Is the hiding forced for every pair of codes?  Only the weight-4 words matter at stage 1.
For a code: its weight-4 words; their one- and two-word data (A4 = number, P2 = ordered pairs sharing 2 places);
the signed three-word count S(code) = sum over ordered triples of weight-4 words of the sign-sum factor of their overlap class
(section 7v), as an exact polynomial in P, Q, R.  Do codes with the same (A4, P2) always have the same S?"""
import numpy as np, itertools, json, sympy as sp, sys
P,Q,R=sp.symbols('P Q R'); J=P*Q*R+P/(Q*R)+Q/(P*R)+R/(P*Q); a,b,c=P+1/P,Q+1/Q,R+1/R
def words4(basis,n):
    W=np.zeros(1,dtype=np.int64)
    for v in basis: W=np.concatenate([W,W^v])
    wt=np.array([bin(int(x)).count('1') for x in W]); return [set(i for i in range(n) if int(w)>>i&1) for w in W[wt==4]],wt
def data(ws):
    A4=len(ws); P2=sum(1 for x in ws for y in ws if len(x&y)==2); cl={}
    for x in ws:
        for y in ws:
            oxy=len(x&y)
            for z in ws:
                k=(oxy,len(x&z),len(y&z),len(x&y&z)); cl[k]=cl.get(k,0)+1
    return A4,P2,cl
def S(cl):                       # exact signed three-word count, overlaps (o12,o13,o23,t) of three weight-4 words
    tot=0
    for (o12,o13,o23,t),n in cl.items():
        nz=12-o12-o13-o23+t; tot+=n*2**nz*a**(o12-t)*b**(o13-t)*c**(o23-t)*J**t
    return sp.expand(sp.together(tot))

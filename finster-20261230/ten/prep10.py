"""exact change of basis for the cell checker side.c and the bound for its rounding error"""
import json,sys; from fractions import Fraction as F; from math import comb; from q2 import *
def inv(A):
    n=len(A); M=[list(map(F,r))+[F(int(i==j)) for j in range(n)] for i,r in enumerate(A)]
    for c in range(n):
        p=next(i for i in range(c,n) if M[i][c]); M[c],M[p]=M[p],M[c]; d=M[c][c]; M[c]=[x/d for x in M[c]]
        for i in range(n):
            if i!=c and M[i][c]: f=M[i][c]; M[i]=[x-f*y for x,y in zip(M[i],M[c])]
    return [r[n:] for r in M]
from math import cos,pi
def nodes(m): # rational points near the Chebyshev points, symmetric
    t=[F(round((1-cos(pi*(2*i+1)/(2*m+2)))/2*2**20),2**20) for i in range((m+1)//2)]; return t+([F(1,2)] if m%2==0 else [])+[1-x for x in reversed(t)]
BEn=lambda t:inv([[comb(len(t)-1,j)*x**j*(1-x)**(len(t)-1-j) for j in range(len(t))] for x in t])
def mono(co,m): # power coefficients -> Bernstein coefficients of degree m
    return [sum(co[j]*F(comb(i,j),comb(m,j)) for j in range(min(i,len(co)-1)+1)) for i in range(m+1)]
def prep(cert,out,RL=.08,SBAR=.615,SLOW=1.35):
    C=json.load(open(cert)) if isinstance(cert,str) else cert; O='ABCDEFGR'; B={}
    for n in O:
        fs,ent=C['K'][n]; m=max(2*a+i for a,i in fs); aH=max(a for a,i in fs); Q=[]
        for a,i in fs:
            p=[F(0)]*i+[F(1)]
            for _ in range(a): p=[(p[k] if k<len(p) else F(0))-(p[k-2] if k>=2 else F(0)) for k in range(len(p)+2)]
            bw=mono(p,m); bh=mono([F(0)]*a+[F(1)],aH); Q.append([x*y for y in bh for x in bw])
        N=len(Q[0]); M=[[Q2(0)]*len(fs) for _ in fs]
        for p,q,a,b in ent: M[p][q]=M[q][p]=Q2(F(a),F(b))
        T=[[sum((M[i][j]*Q[j][c] for j in range(len(fs)) if Q[j][c]),Q2(0)) for c in range(N)] for i in range(len(fs))]
        Z=[[float(sum((T[i][c]*Q[i][r] for i in range(len(fs)) if Q[i][r]),Q2(0))) for c in range(N)] for r in range(N)]; B[n]=(m,aH,Z)
    deg={n:B[n][0] for n in O}; MW=max(max(deg[n] for n in 'ABC')+2,max(deg['D'],deg['E'])+2,deg['F']+1,deg['G'],deg['R']+2); tw,t3=nodes(MW),nodes(3); bi,bs=BEn(tw),BEn(t3); na=max(sum(map(abs,r)) for r in bi); nb=max(sum(map(abs,r)) for r in bs); fac=float(na**2*nb**3)
    S={n:max(abs(v) for r in B[n][2] for v in r) for n in O}      # basis functions are >= 0 with sum 1
    # rounding: every form at a node has error <= 115 u S[n] (Bernstein values 20, two sums of <= 48 terms), every product of factors <= 25 u more, conversion sums <= 40 u ; total <= 200 u * mag(S1) * fac
    u=2.**-53; c0=S['F']+S['G']+S['R']/4; TOL=200*u*fac; AT=200*u*float(na**2*nb**2)*(2*S['A']+S['B']+S['C']+S['D']+S['E']+S['F']+S['R'])
    if out:
        with open(out,'w') as h:
            h.write(f'{MW} {TOL!r} {AT!r} {RL!r} {SBAR!r} {SLOW!r}\n'+' '.join(repr(S[n]) for n in O)+'\n'+' '.join(repr(float(x)) for x in tw)+'\n'+' '.join(repr(float(x)) for x in t3)+'\n'); [h.write(' '.join(repr(float(x)) for x in r)+'\n') for M_ in (bi,bs) for r in M_]
            for n in O: m,aH,Z=B[n]; h.write(f'{m} {aH}\n'+'\n'.join(' '.join(map(repr,r)) for r in Z)+'\n')
    return MW,TOL,AT,fac,{n:round(v,3) for n,v in S.items()}
if __name__=='__main__': print(prep(sys.argv[1],sys.argv[2]))

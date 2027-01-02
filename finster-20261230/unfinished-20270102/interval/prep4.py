import json,sys
from fractions import Fraction as F
from math import comb
def inv(A):
    n=len(A); M=[list(map(F,r))+[F(int(i==j)) for j in range(n)] for i,r in enumerate(A)]
    for c in range(n):
        p=next(i for i in range(c,n) if M[i][c]); M[c],M[p]=M[p],M[c]; d=M[c][c]; M[c]=[x/d for x in M[c]]
        for i in range(n):
            if i!=c and M[i][c]: f=M[i][c]; M[i]=[x-f*y for x,y in zip(M[i],M[c])]
    return [r[n:] for r in M]
BE=lambda m:inv([[comb(m,j)*F(i,m)**j*(1-F(i,m))**(m-j) for j in range(m+1)] for i in range(m+1)])
def prep(cert,out):
    C=json.load(open(cert)) if isinstance(cert,str) else cert; den=C['den']; O=['A','B','C','D','E','F','G','R']; pw={n:max(f[2] for f in C['K'][n][0]) for n in O}; MW=max(pw['A']+3,pw['B']+3,pw['C']+3,pw['D']+2,pw['E']+2,pw['F']+1,pw['G'],pw['R']+4,2*pw['A']+1); bi,bs=BE(MW),BE(3); fac=max(sum(map(abs,r)) for r in bi)**2*max(sum(map(abs,r)) for r in bs)
    ZB={}
    for n in O:
        fs,M=C['K'][n]; m=pw[n]; Q=[[(F(1) if (f[0],f[1])==(0,0) or (f[0],f[1])==((1,0) if l==1 else (0,1) if l==2 else None) else F(0))*F(comb(i,f[2]),comb(m,f[2])) for l in range(3) for i in range(m+1)] for f in fs]
        N=len(Q[0]); T=[[sum(F(M[i][j],den)*Q[j][c] for j in range(len(fs)) if M[i][j]) for c in range(N)] for i in range(len(fs))]; ZB[n]=[[sum(Q[i][r]*T[i][c] for i in range(len(fs)) if Q[i][r]) for c in range(N)] for r in range(N)]
    S={n:max(abs(v) for r in ZB[n] for v in r) for n in O}
    # crude bound of all terms in absolute value: S<=2, |E|-bound<=30, planes <= 40 (r0>=.03), corrections <= 60
    u=F(1,2**53)*600; p2=2+2*(2*S['A']+S['B'])+S['D']+S['E']; p3=S['A']+S['B']+S['C']; phi=4+8*S['A']+4*S['D']+3*S['F']+S['G']+(p2+p3)*40+S['R']*900+60+300; TOL=u*phi*fac+F(1,10**7); AT=u*(2*S['A']+S['B']+S['C']+S['D']+S['E'])*fac+F(1,10**8)
    with open(out,'w') as h:
        h.write(f'{MW} {float(TOL)*1.01!r} {float(AT)*1.01!r}\n'); [h.write(' '.join(repr(float(x)) for x in r)+'\n') for M in (bi,bs) for r in M]
        for n in O: h.write(f'{pw[n]+1}\n'+'\n'.join(' '.join(repr(float(x)) for x in r) for r in ZB[n])+'\n')
    return MW,float(TOL),float(AT),float(fac),{n:float(x) for n,x in S.items()}

"""exact kernel -> coefficient file for bulk.c : powers of (w - 1/2), exact change of basis"""
import json,sys; from math import comb; from q2 import *
def prep(fn,out,loc):
    C=json.load(open(fn)); big=0
    with open(out,'w') as h:
        h.write('%r %r %r %r %r\n'%(tuple(loc)+(float(F(C['kappa'])),)))
        for n in 'ABCDEFGR':
            fs=[tuple(f) for f in C['K'][n][0]]; ix={f:i for i,f in enumerate(fs)}; m=len(fs); M=[[Q2(0)]*m for _ in range(m)]
            for p,q,a,b in C['K'][n][1]: M[p][q]=M[q][p]=Q2(F(a),F(b))
            T=[[F(0)]*m for _ in range(m)]   # f_i = sum_j T[i][j] g_j , w^i = sum comb(i,k) (1/2)^(i-k) (w-1/2)^k
            for i,(a,b,e) in enumerate(fs):
                for k in range(e+1): T[i][ix[(a,b,k)]]=F(comb(e,k),2**(e-k))
            R=[[sum((M[i][j]*T[j][c] for j in range(m) if T[j][c]),Q2(0)) for c in range(m)] for i in range(m)]; Z=[[sum((R[i][c]*T[i][r] for i in range(m) if T[i][r]),Q2(0)) for c in range(m)] for r in range(m)]; Z=[[float(x) for x in r] for r in Z]; big=max(big,max(abs(x) for r in Z for x in r))
            h.write('%d\n'%m+'\n'.join('%d %d %d'%f for f in fs)+'\n'+'\n'.join(' '.join(map(repr,r)) for r in Z)+'\n')
    return big
if __name__=='__main__': print('largest coefficient',prep(sys.argv[1],sys.argv[2],tuple(map(float,sys.argv[3:7])) if len(sys.argv)>3 else (0.,0.,0.,9.)))

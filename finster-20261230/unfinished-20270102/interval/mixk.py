"""exact mixture of two kernels: python3 mixk.py a.json b.json kappa out.json   (K and L are linear in kappa, so the mixture is a valid kernel at the mixed price)"""
import sys,json; from fractions import Fraction as F
A,B=[json.load(open(f)) for f in sys.argv[1:3]]; k=F(sys.argv[3]); a,b=F(A['kappa']),F(B['kappa']); t=(k-a)/(b-a); assert 0<=t<=1; C=dict(A); C['kappa']=str(k); C['V']=str(F(16,5)+F(144,5)*k); C['K']={}
for n in A['K']:
    fa,ma=A['K'][n][0],A['K'][n][1]; fb,mb=B['K'][n][0],B['K'][n][1]; fs=list(fa)+[x for x in fb if x not in fa]; M={}
    for f,m,w in ((fa,ma,1-t),(fb,mb,t)):
        for i,j,x,y in m:
            p,q=fs.index(f[i]),fs.index(f[j])
            if p>q: p,q=q,p
            u=M.setdefault((p,q),[F(0),F(0)]); u[0]+=w*F(x); u[1]+=w*F(y)
    C['K'][n]=[fs,[[p,q,str(u[0]),str(u[1])] for (p,q),u in sorted(M.items())]]+list(A['K'][n][2:])
json.dump(C,open(sys.argv[4],'w')); print('mixed: t =',t,' sizes',{n:len(C['K'][n][0]) for n in C['K']})

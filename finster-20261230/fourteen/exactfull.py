"""Exact checks in Q(sqrt2) for a kernel on ALL points. functions (2 xi)^a dl^b w^i ; tr X^3 = 3 dl xi.
linear(FS): K touches L at the three word relations with zero slope in w, xi, dl ; levels 0 and 20 kill the word direction.   pos: K - V is a positive kernel."""
import sys,json,time; from q2 import *
from forcedcheck import INV
KAP=F(1,8); V=F(16,5)+F(144,5)*KAP
def setk(k):
    global KAP,V; KAP=F(k); V=F(16,5)+F(144,5)*KAP   # the value of the ten words at this kappa
one=lambda k,l:[(l,{(k,(),0):F(1)},{(k,(),0):F(1)},F(1))]
SRC={'A':INV['h3'],'B':INV['s21'],'C':INV['e3'],'D':INV['h2'],'E':INV['e2'],'F':one('X','15'),'G':one('1','0'),'R':one('E','15')}
def ex(f,g): return [(('1',g[0]+1,g[1]+1,g[2]+p),x*F(3,2)) if kd=='tau' else ((kd,g[0],g[1],g[2]+p),x) for (kd,_,p),x in f.items()]
def entries(n,fa,fb):
    for lev,f,g,c in SRC[n]:
        for r,x in ex(f,fa):
            for s,y in ex(g,fb): yield lev,r,s,x*y*c
def linear(FS):
    eq=[]; rows={}; half=F(1,2); v=lambda r:(W0**r[3] if (r[1]==0 and r[2]==0) else Q2(0))
    for n,fs in FS.items():
        for p in range(len(fs)):
            for q in range(p,len(fs)):
                for a,b in ([(p,q)] if p==q else [(p,q),(q,p)]):
                    for lev,r,s,x in entries(n,fs[a],fs[b]):
                        if lev in('0','20'):
                            for rr,ss in ((r,s),(s,r)):
                                vv=v(ss)
                                if not vv.zero(): d=rows.setdefault((lev,rr),{}); d[(n,p,q)]=d.get((n,p,q),Q2(0))+vv*(x*half)
    for k,d in rows.items(): eq.append((d,(W0**2*(V/16) if k==('0',('1',0,0,2)) else Q2(0)),'level %s row %s'%k))
    f0=lambda g:(W0**g[2] if g[0]==0 and g[1]==0 else Q2(0)); fw=lambda g:(W0**(g[2]-1)*g[2] if (g[0]==0 and g[1]==0 and g[2]) else Q2(0)); fx=lambda g:(W0**g[2]*2 if (g[0]==1 and g[1]==0) else Q2(0)); fd=lambda g:(W0**g[2] if (g[0]==0 and g[1]==1) else Q2(0))
    for name,sg in (('other',1),('opposite',-1),('same',1)):
        if name!='same': S=Q2(half); e2=Q2(F(3,32)); e3=Q2(F(1,128)); dS=-W0; de2=S*dS*F(3,4); de3=S*S*dS*F(3,16)
        else: S=Q2(F(3,2)); e2=Q2(F(19,32)); e3=Q2(F(3,128)); dS=W0; de2=S*W0*half-W0*F(1,8); de3=(W0*F(-3,8)+W0*F(1,16))*F(1,4)
        inv={'A':(S**3-S*e2*2+e3)*sg,'B':(S*e2-e3)*sg,'C':e3*sg,'D':S*S-e2,'E':e2,'F':S*sg-half,'G':Q2(1)}
        din={'A':(S*S*dS*3-dS*e2*2-S*de2*2+de3)*sg,'B':(dS*e2+S*de2-de3)*sg,'C':de3*sg,'D':S*dS*2-de2,'E':de2,'F':dS*sg-W0,'G':Q2(0)}
        L=S*S*(F(3,4)+KAP)-e2*2; dL=S*dS*(F(3,2)+2*KAP)-de2*2; c0,cw,cx,cd={},{},{},{}
        for n in inv:
            fs=FS[n]
            for p in range(len(fs)):
                for q in range(p,len(fs)):
                    m=1 if p==q else 2; a,b=fs[p],fs[q]; x=f0(a)*f0(b); sym=lambda g:(g(a)*f0(b)+g(b)*f0(a))*half
                    for d,val in ((c0,x*inv[n]*m),(cw,(sym(fw)*inv[n]+x*din[n])*m),(cx,sym(fx)*inv[n]*m),(cd,sym(fd)*inv[n]*m)):
                        if not val.zero(): d[(n,p,q)]=val
        eq+=[(c0,L,name+' value'),(cw,dL,name+' slope w'),(cx,Q2(0),name+' slope xi'),(cd,Q2(0),name+' slope dl')]
    return [e for e in eq if e[0] or not e[1].zero()]
def blocks(K,FS):
    BL={}
    for n,fs in FS.items():
        M=K[n]
        for i,fa in enumerate(fs):
            for j,fb in enumerate(fs):
                m=M.get((min(i,j),max(i,j)))
                if m is None or m.zero(): continue
                for lev,r,s,x in entries(n,fa,fb): d=BL.setdefault(lev,{}); d[(r,s)]=d.get((r,s),Q2(0))+m*(x/2); d[(s,r)]=d.get((s,r),Q2(0))+m*(x/2)
    k=('1',0,0,2); BL['0'][(k,k)]=BL['0'].get((k,k),Q2(0))-V/16; return BL
def pos(BL,say=print):
    """exact null direction; positivity of the rest by interval LDL in 90-digit arithmetic (mpmath iv)"""
    from mpmath import iv,mp; iv.dps=90; r2=iv.sqrt(iv.mpf(2)); I=lambda q:iv.mpf(q.a.numerator)/q.a.denominator+r2*(iv.mpf(q.b.numerator)/q.b.denominator); ok=True
    for lev in sorted(BL,key=int):
        d=BL[lev]; rows=sorted({r for (r,s),v in d.items() if not v.zero()}); note=''
        if lev in('0','20'):
            v={r:(W0**r[3] if r[1]==0 and r[2]==0 else Q2(0)) for r in rows}; z=all(sum((d[(r,s)]*v[s] for s in rows if (r,s) in d and not v[s].zero()),Q2(0)).zero() for r in rows); ok&=z; drop=next(r for r in rows if not v[r].zero()); rows=[r for r in rows if r!=drop]; note='  kills the word direction exactly: %s'%z
        n=len(rows); A=[[I(d[(r,s)]) if (r,s) in d else iv.mpf(0) for s in rows] for r in rows]; g=True; mn=None
        for p in range(n):
            piv=A[p][p]
            if not piv.a>0: g=False; mn=float(piv.a); break
            x=float(piv.a); mn=x if mn is None else min(mn,x)
            for i in range(p+1,n):
                f=A[i][p]/piv; Ai=A[i]; Ap=A[p]
                for j in range(p+1,i+1): Ai[j]=Ai[j]-f*Ap[j]
            for i in range(p+1,n):
                for j in range(i+1,n): A[i][j]=A[j][i]
        ok&=g; say('level %3s size %2d positive definite: %s (least pivot %.1e)%s'%(lev,n,g,mn,note),flush=True)
    return ok
def fromjson(fn):
    C=json.load(open(fn)); setk(C['kappa']); assert F(C['V'])==V; FS={n:[tuple(f) for f in C['K'][n][0]] for n in C['K']}; K={n:{(p,q):Q2(F(a),F(b)) for p,q,a,b in C['K'][n][1]} for n in FS}; return C,FS,K
def snap(P,den,out):
    """numerical kernel (pickle of full3.py) -> exact kernel"""
    import numpy as np, scipy.linalg as sl; from ipm3 import smat; t0=time.time(); FS={n:[tuple(f) for f in P['F'][n]] for n in P['F']}; Z={}
    for n in FS:
        o,q=P['sz'][n]; M=P['Q'][n]@smat(P['z'][o:o+q*(q+1)//2],q)@P['Q'][n].T
        for p in range(len(FS[n])):
            for r in range(p,len(FS[n])): Z[(n,p,r)]=float(M[p,r])
    eq=linear(FS); keys=list(Z); idx={k:t for t,k in enumerate(keys)}; A=np.zeros((len(eq),len(keys))); b=np.array([float(e[1]) for e in eq])
    for i,(d,_,_) in enumerate(eq):
        for k,v in d.items(): A[i,idx[k]]=float(v)
    zz=np.array(list(Z.values())); print('constraints',len(eq),'residual of the numerical kernel %.1e'%np.abs(A@zz-b).max(),flush=True)
    _,R,pc=sl.qr(A,pivoting=True,mode='economic'); dg=np.abs(np.diag(R)); rk=(dg>1e-9*dg[0]).sum(); cols=[keys[c] for c in pc[:rk]]; _,R2,pr=sl.qr(A[:,pc[:rk]].T,pivoting=True,mode='economic'); rows=list(pr[:rk]); X={k:Q2(F(round(v*den),den)) for k,v in Z.items()}; cs=set(cols); M=[]
    for i in rows:
        d,r,_=eq[i]; rhs=r
        for k,v in d.items():
            if k not in cs: rhs=rhs-v*X[k]
        M.append([d.get(k,Q2(0)) for k in cols]+[rhs])
    n=rk
    for c in range(n):
        p=max((i for i in range(c,n) if not M[i][c].zero()),key=lambda i:abs(float(M[i][c]))); M[c],M[p]=M[p],M[c]; iv_=M[c][c].inv(); M[c]=[x*iv_ if not x.zero() else x for x in M[c]]
        for i in range(n):
            if i!=c and not M[i][c].zero(): f=M[i][c]; M[i]=[x-f*y if not y.zero() else x for x,y in zip(M[i],M[c])]
    for c,k in enumerate(cols): X[k]=M[c][n]
    print('rank',rk,'largest change of a solved entry %.1e'%max(abs(float(X[k])-Z[k]) for k in cols),'t %.0f'%(time.time()-t0),flush=True); bad=[nm for d,r,nm in eq if not (sum((v*X[k] for k,v in d.items()),Q2(0))-r).zero()]; print('all constraints exact:',not bad,bad[:3],flush=True)
    K={n:{(p,q):X[(n,p,q)] for (m,p,q) in X if m==n} for n in FS}; ok=pos(blocks(K,FS)); print('exact positivity',ok,'t %.0f'%(time.time()-t0)); json.dump(dict(kappa=str(KAP),V=str(V),family='all',K={n:[FS[n],[[p,q,str(v.a),str(v.b)] for (p,q),v in K[n].items()]] for n in FS}),open(out,'w')); return ok
if __name__=='__main__': import pickle; snap(pickle.load(open(sys.argv[1],'rb')),int(float(sys.argv[2])),sys.argv[3])

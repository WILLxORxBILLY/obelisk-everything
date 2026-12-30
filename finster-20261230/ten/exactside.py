"""Exact checks in Q(sqrt2): the kernel touches L at the words with zero slope, kills the word direction in levels 0 and 20, and K - V is a positive kernel."""
import sys,json,time; from q2 import *
from forcedcheck import INV
V=F(34,5)
def one(k,lev): return [(lev,{(k,(),0):F(1)},{(k,(),0):F(1)},F(1))]
SRC={'A':INV['h3'],'B':INV['s21'],'C':INV['e3'],'D':INV['h2'],'E':INV['e2'],'F':one('X','15'),'G':one('1','0'),'R':one('E','15')}
def entries(n,fa,fb):
    """entries (level,row,col,coefficient) that the product f_a(x) f_b(y) * invariant n adds. rows (kind,a,i): kind * h^a w^i. tau = 0 on this family"""
    for lev,f,g,c in SRC[n]:
        for (kd,_,p),x in f.items():
            for (ke,_,q),y in g.items():
                if 'tau' in (kd,ke): continue
                yield lev,(kd,fa[0],fa[1]+p),(ke,fb[0],fb[1]+q),x*y*c
def linear(FS):
    """exact linear constraints on the upper-triangular entries: list of (dict index->Q2, rhs Q2, name)"""
    eq=[]; rows={}; r2=Q2(0,1); half=F(1,2)
    v=lambda r:(W0**r[2] if r[1]==0 else Q2(0))
    for n,fs in FS.items():
        for p in range(len(fs)):
            for q in range(p,len(fs)):
                for a,b in ([(p,q)] if p==q else [(p,q),(q,p)]):
                    for lev,r,s,x in entries(n,fs[a],fs[b]):
                        if lev in('0','20'):
                            for (rr,ss) in ((r,s),(s,r)):
                                vv=v(ss)
                                if not vv.zero(): d=rows.setdefault((lev,rr),{}); d[(n,p,q)]=d.get((n,p,q),Q2(0))+vv*(x*half)
    for k,d in rows.items(): eq.append((d,(W0**2*(V/16) if k==('0',('1',0,2)) else Q2(0)),'level %s row %s'%k))
    # contacts
    S,sg=None,None
    f=lambda g:(W0**g[1] if g[0]==0 else Q2(0)); fw=lambda g:((W0**(g[1]-1)*g[1]) if (g[0]==0 and g[1]) else Q2(0)); fh=lambda g:(W0**g[1]*half if g[0]==1 else Q2(0))
    for name,sg in (('other',1),('opposite',-1),('same',1)):
        if name!='same': S=Q2(half); e2=Q2(F(3,32)); e3=Q2(F(1,128)); dS=-W0; de2=S*dS*F(3,4); de3=S*S*dS*F(3,16)
        else: S=Q2(F(3,2)); e2=Q2(F(19,32)); e3=Q2(F(3,128)); dS=W0; de2=S*W0*half-W0*F(1,8); de3=(W0*F(-3,8)+W0*F(1,16))*F(1,4)
        inv={'A':(S**3-S*e2*2+e3)*sg,'B':(S*e2-e3)*sg,'C':e3*sg,'D':S*S-e2,'E':e2,'F':S*sg-half,'G':Q2(1)}
        din={'A':(S*S*dS*3-dS*e2*2-S*de2*2+de3)*sg,'B':(dS*e2+S*de2-de3)*sg,'C':de3*sg,'D':S*dS*2-de2,'E':de2,'F':dS*sg-W0,'G':Q2(0)}
        L=S*S*F(7,8)-e2*2; dL=S*dS*F(7,4)-de2*2
        c0,cw,ch={},{},{}
        for n in inv:
            fs=FS[n]
            for p in range(len(fs)):
                for q in range(p,len(fs)):
                    m=1 if p==q else 2; a,b=fs[p],fs[q]; x=f(a)*f(b)
                    y=(fw(a)*f(b)+fw(b)*f(a))*half; h=(fh(a)*f(b)+fh(b)*f(a))*half
                    for d,val in ((c0,x*inv[n]*m),(cw,(y*inv[n]+x*din[n])*m),(ch,h*inv[n]*m)):
                        if not val.zero(): d[(n,p,q)]=val
        eq+=[(c0,L,name+' value'),(cw,dL,name+' slope w'),(ch,Q2(0),name+' slope H')]
    return eq
def blocks(K,FS):
    BL={}
    for n,fs in FS.items():
        M=K[n]
        for i,fa in enumerate(fs):
            for j,fb in enumerate(fs):
                m=M[(min(i,j),max(i,j))]
                if m.zero(): continue
                for lev,r,s,x in entries(n,fa,fb): d=BL.setdefault(lev,{}); d[(r,s)]=d.get((r,s),Q2(0))+m*(x/2); d[(s,r)]=d.get((s,r),Q2(0))+m*(x/2)
    k=('1',0,2); BL['0'][(k,k)]=BL['0'].get((k,k),Q2(0))-V/16; return BL
def pos(BL,say=print):
    ok=True
    for lev in sorted(BL,key=int):
        d=BL[lev]; rows=sorted({r for (r,s),v in d.items() if not v.zero()}); note=''
        if lev in('0','20'):
            v={r:(W0**r[2] if r[1]==0 else Q2(0)) for r in rows}; z=all(sum((d.get((r,s),Q2(0))*v[s] for s in rows),Q2(0)).zero() for r in rows); ok&=z; drop=next(r for r in rows if not v[r].zero()); rows=[r for r in rows if r!=drop]; note='  kills the word direction exactly: %s; checked on the other rows'%z
        n=len(rows); A=[[d.get((r,s),Q2(0)) for s in rows] for r in rows]; g=True; mn=None
        for p in range(n):
            if A[p][p].sign()<=0: g=False; mn=float(A[p][p]); break
            x=float(A[p][p]); mn=x if mn is None else min(mn,x); iv=A[p][p].inv()
            for i in range(p+1,n):
                if not A[i][p].zero():
                    f=A[i][p]*iv
                    for j in range(i,n): A[i][j]=A[i][j]-f*A[p][j]
            for i in range(p+1,n):
                for j in range(p+1,i): A[i][j]=A[j][i]
        ok&=g; say('level %3s size %2d positive definite: %s (least pivot %.1e)%s'%(lev,n,g,mn,note),flush=True)
    return ok
def fromjson(fn):
    C=json.load(open(fn)); FS={n:[tuple(f) for f in C['K'][n][0]] for n in C['K']}; K={n:{(p,q):Q2(F(a),F(b)) for p,q,a,b in C['K'][n][1]} for n in FS}; return C,FS,K

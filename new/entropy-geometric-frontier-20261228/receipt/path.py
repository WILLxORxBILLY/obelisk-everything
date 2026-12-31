"""Filtration, signed and terminal-square martingales on all weighted words."""
from pathlib import Path
import runpy
from collections import defaultdict
from math import log2,log
R=runpy.run_path(str(Path(__file__).resolve().with_name("equilibrium.py")))
globals().update({k:v for k,v in R.items() if not k.startswith('_')})
N=150528
names=['Start','Name','Action','Address','Delay','Answer','Receipt']
modes=['Script','Quiet','Mark kept','Choice','Exact']
def fields(k,i,w,mode):
    c=Z[i]
    if mode=='Script':
        # Private reads from restored input. Issue sign toggle along first or second
        # axis. Fix an address, advance, report its membership, then reveal mask.
        op=b[(i+1)%512];addr=k^(b[(i+3)%512]<<op)
        j=2+3*b[(i+7)%512]
        response=int((k^(b[i]<<op))==addr) ^ b[(i+j)%512]
        return (op,addr,j,response,E[i])
    if mode=='Choice':return (c,k,0,1,0)
    if mode=='Exact':return (0,k,0,b[i],0)
    return (0,k,0,c,E[i] if mode=='Mark kept' else 0)
def data(mode):
    ret={}
    for k in range(286):ret[k]=(512,1-2*int(k>=269),(k,-1,-1,-1,-1,-1))
    for i,w in enumerate(W):
        for k in range(8):
            ret[286+k*512+w]=(1,1-2*b[i],(286+k,)+fields(k,i,w,mode))
    assert sorted(ret)==list(range(4382))
    return list(zip(*map(ret.get,sorted(ret))))
def analyze(mode):
    weights,x,keys=data(mode)
    def expectation(v):return sum(i*j for i,j in zip(v,weights))/N
    def conditional(k,Y):
        A=defaultdict(int);B=defaultdict(int)
        for w,row,yy in zip(weights,keys,Y):
            A[row[:k]]+=w;B[row[:k]]+=w*yy
        return A,{key:Q(B[key],w)for key,w in A.items()}
    _,end=conditional(6,x)
    final=[end[r]**2 for r in keys]
    t0=Q(1+d*d,2)
    out=[];tree=[]
    for k,name in enumerate(names):
        A,M=conditional(k,x);_,F=conditional(k,final)
        def avg(v):return sum(Q(w,N)*v(r) for r,w in A.items())
        q=avg(lambda r:M[r]**2)
        J=avg(lambda r:f(F[r]));C=avg(lambda r:g(M[r]));S=f(1+d*d-q)
        H=avg(lambda r:-log2(A[r]/N))
        assert all(M[r]**2<=F[r]<=1 for r in A)
        assert avg(lambda r:F[r])==expectation(final)
        V=avg(lambda r:(M[r]-d)**2)
        assert q==V+d*d
        B=Zvar=Q(0);jensen=info=0.
        if k:
            B=avg(lambda r:(M[r]-oldM[r[:-1]])**2)
            Zvar=avg(lambda r:(F[r]-oldF[r[:-1]])**2)
            jensen=out[-1]['J']-J;info=out[-1]['C']-C
            assert B==out[-1]['U']-(1-q)
            assert (B==0)==(abs(info)<1e-12)
            assert (Zvar==0)==(abs(jensen)<1e-12)
        out.append(dict(name=name,cells=len(A),U=1-q,V=V,C=C,H=H,S=S,I=g(d)-C,J=J,gain=B,zgain=Zvar,jensen=jensen,info=info))
        tree.append([dict(key=r,m=M[r],z=F[r],units=A[r])for r in A if r and r[0]==286])
        oldF,oldM=F,M
    assert sum(r['gain']for r in out)==out[-1]['V']
    var=sum(r['zgain']for r in out)
    assert var==avg(lambda r:(M[r]**2-q)**2)
    radial=2*f(t0)-f(q)-f(2*t0-q)
    gap=2*f(t0)-C-S
    assert abs(gap-radial-sum(r["jensen"] for r in out))<1e-12
    assert gap+1e-12>=float((2*(q-t0)**2+var)/12)/log(2)
    assert out[1]['U']==a
    if mode in ('Quiet','Choice'):
        assert 1-q==a*(1-u*u)
        assert out[2 if mode=='Choice' else 5]['gain']==a*u*u
    if mode in ('Exact','Mark kept'):assert q==1
    print(mode,'active cells',len(tree[-1]),'final U',1-q,'S+C %.12f'%(S+C))
    return dict(mode=mode,stages=out,tree=tree,commands=[keys[286+i][1:]for i in W],radial=radial,gap=gap)
paths=list(map(analyze,modes))
assert paths[1]['stages'][-1]['C']==paths[3]['stages'][-1]['C']
D=[sum(b[i]!=b[(i+j)%512] for i in I) for j in I]
gaps=[Q(2,9)*Q(n,256)**2 for n in D]
assert gaps.count(0)==1 and gaps[1]==Q(961,4608) and max(gaps)==Q(22201,73728)
assert sum(gaps)/512==Q(16481,73728)
save('path',dict(paths=paths,dist=D,lag=gaps))
print('All gains, terminal-square dispersion and entropy budgets agree')

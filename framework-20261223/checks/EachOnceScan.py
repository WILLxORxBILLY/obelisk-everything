"""Does light's own count follow from "each way counts once"? (CHAIN step 666.) Agent-written, Jan 2, 2027.
Light on a closed net of 8 places in each of four directions, one angle on each link, F what is left over round a square. In step 590 each square had the weight exp(k cos F), and k had to be put in: free from about 1.01 on. Here no k is put in. In each round a square is left alone, or a lump goes round it forth, or back. Each of these ways counts once, and they turn by 1, by F and by minus F. Compare each way with each way (step 454): the weight is the square of the sum.
  A: left alone, forth or back : (1 + 2 cos F)^2
  B: left alone or done, one way round only : 2 + 2 cos F
  C: B for each of the two ways round, one after the other : (2 + 2 cos F)^2
For each, what one link more costs at 2 and at 3 links between two charges, as in step 590: nearly the same at both if charges are held, a third if they are free. Beside it exp(k cos F) at k = 0.9 and 1.1. And the mean of cos F. Each run is done twice, from all angles near 0 and from angles by lot. 600 rounds are not enough for some starts by lot; with the word long there are 6000.
And the same for the light of names of two alike (steps 582 and 586): U is what is left over round a square, and a its first number, so U and U back together are 2 a. Ways A, B and C with a in the place of cos F. The mean of a, and which k of step 586 has the same mean, by runs with exp(4 k a) at k = 0.3, 0.4, 0.5 and 0.6.
And is it the zero of B at half a turn that sets charges free (the framework session's question)? 1 + 2 b cos F with b below 1/2 has no zero; b is how much going round once counts beside being left alone. For exp(k cos F) at the edge, k = 1.01, it is 0.45.
The lots are fixed, but a processor of another kind may round otherwise and then draw others. The numbers then differ by about what is given as stray."""
import math, os, sys
for x in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'): os.environ[x]='1'
from multiprocessing import Pool
import numpy as np
L=8; rl=lambda p,d,s=1: np.roll(p,-s,d)
W={'A':lambda F:(1+2*np.cos(F))**2,'B':lambda F:2+2*np.cos(F),'C':lambda F:(2+2*np.cos(F))**2}
for b in (.42,.45,.48): W['1 + %s cos F'%(2*b)]=lambda F,b=b: 1+2*b*np.cos(F)
def run(x):
    nm,seed,N,hot=x; w=W[nm] if nm in W else (lambda F,k=float(nm): np.exp(k*np.cos(F))); rng=np.random.default_rng(seed); A=(math.pi if hot else .1)*(2*rng.random((4,)+(L,)*4)-1); par=np.indices((L,)*4).sum(0)%2==0; rows=[]; size=1.2; took=[]
    def sides(d): return [(rl(A[e],d)-rl(A[d],e)-A[e]) for e in range(4) if e!=d]+[(-rl(rl(A[e],e,-1),d)-rl(A[d],e,-1)+rl(A[e],e,-1)) for e in range(4) if e!=d]
    for t in range(N):
        for d in range(4):
            for m in (par,~par):
                S=sides(d); old=np.prod([w(A[d]+s) for s in S],0)
                for h in range(4):
                    B=A[d]+(size*(2*rng.random(A[d].shape)-1) if h<3 else 2*np.pi*rng.random(A[d].shape)); new=np.prod([w(B+s) for s in S],0); ok=m&(rng.random(A[d].shape)*old<new); A[d]=np.where(ok,B,A[d]); old=np.where(ok,new,old)
                    if h==0: took.append(ok[m].mean())
        if t<N//5 and t%10==9: size=min(3.1,max(.1,size*(1.1 if np.mean(took[-80:])>.5 else .9)))
        if t>=N//5 and t%2==0:
            line=[[A[d]] for d in range(4)]; R={}
            for d in range(4):
                for r in range(1,3): line[d].append(line[d][-1]+rl(A[d],d,r))
            for a,b in ((1,1),(1,2),(2,2),(2,3),(3,3)): R[a,b]=np.mean([np.cos(line[d][a-1]+rl(line[e][b-1],d,a)-rl(line[d][a-1],e,b)-line[e][b-1]).mean() for d in range(4) for e in range(4) if d!=e and (a!=b or d<e)])
            rows.append(R)
    def f(rs): V={x:np.mean([r[x] for r in rs]) for x in rs[0]}; c=[-math.log(max(V[r,r]*V[r-1,r-1]/V[r-1,r]**2,1e-9)) for r in (2,3)]; return [V[1,1]]+c
    n=len(rows)//10; J=np.array([f(rows[:i*n]+rows[(i+1)*n:]) for i in range(10)]); return f(rows),np.sqrt(9*J.var(0))
def mul(p,q): a,b,c,d=p; e,f,g,h=q; return np.array([a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e])
con=lambda p: p*np.array([1,-1,-1,-1]).reshape((4,)+(1,)*(p.ndim-1)); up=lambda p,d,s=1: np.roll(p,-s,d+1)
WN={'A':lambda a:(1+2*a)**2,'B':lambda a:2+2*a,'C':lambda a:(2+2*a)**2}
def names(x):
    nm,seed,N,hot=x; w=WN[nm] if nm in WN else (lambda a,k=float(nm): np.exp(4*k*a)); rng=np.random.default_rng(seed); M=6; U=np.zeros((4,4)+(M,)*4); U[:,0]=1; par=np.indices((M,)*4).sum(0)%2==0; out=[]
    if hot: U=rng.normal(size=U.shape); U/=np.sqrt((U**2).sum(1,keepdims=True))
    def sides(d):
        r=[]
        for e in range(4):
            if e!=d: y=up(U[e],e,-1); r+=[mul(mul(up(U[e],d),con(up(U[d],e))),con(U[e])),mul(mul(con(up(y,d)),con(up(U[d],e,-1))),y)]
        return r
    for t in range(N):
        for d in range(4):
            for m in (par,~par):
                S=sides(d); a=lambda V: np.prod([w((V*con(s)).sum(0)) for s in S],0); old=a(U[d])
                for h in range(4):
                    Q=rng.normal(size=U[d].shape)*(.5 if h<3 else 1); Q[0]+=1 if h<3 else 0; Q/=np.sqrt((Q**2).sum(0)); B=mul(Q,U[d]); new=a(B); ok=m&(rng.random(new.shape)*old<new); U[d]=np.where(ok,B,U[d]); old=np.where(ok,new,old)
        if t>=N//4 and t%2==0: out.append(np.mean([(mul(U[d],up(U[e],d))*mul(U[e],up(U[d],e))).sum(0).mean() for d in range(4) for e in range(d)]))
    n=len(out)//10; J=[np.mean(out[i*n:(i+1)*n]) for i in range(10)]; return float(np.mean(out)),float(np.std(J)/3)
def job(x): return run(x[1:]) if x[0]=='angle' else names(x[1:])
if __name__=='__main__':
    if sys.argv[1:]==['long']: # the log EachOnceLong.log: starts by lot need long, for what goes round the whole closed net gets stuck
        J=[('B',201,6000,1),('C',202,6000,1),('A',203,6000,1),('B',204,6000,0)]
        with Pool(4) as p: R=p.map(run,J,chunksize=1)
        for j,(c,e) in zip(J,R): print('one angle,',j[0],', start','by lot' if j[3] else 'near 0',', 6000 rounds : mean of cos F',round(c[0],4),'; one link more costs at 2 and 3 links',[round(x,4) for x in c[1:]],'give or take',[round(float(x),4) for x in e[1:]],'; the second over the first',round(c[2]/c[1],2))
        sys.exit()
    N=int(sys.argv[1]) if len(sys.argv)>1 else 600; J=[('angle',a,101+2*i+h,N,h) for i,a in enumerate(('A','B','C','0.9','1.1')) for h in (0,1)]+[('angle','1 + %s cos F'%(2*b),141+i,N,0) for i,b in enumerate((.42,.45,.48))]+[('names',a,121+2*i+h,N//3,h) for i,a in enumerate(('A','B','C','0.3','0.4','0.5','0.6')) for h in (0,1)]
    with Pool(4) as p: R=dict(zip([(j[0],j[1],j[4]) for j in J],p.map(job,J,chunksize=1)))
    for nm in ('A','B','C','0.9','1.1'):
        for h in (0,1): c,e=R['angle',nm,h]; print('one angle,',nm if nm in W else 'exp(%s cos F)'%nm,', start','by lot' if h else 'near 0',': mean of cos F',round(c[0],3),'; one link more costs at 2 and 3 links',[round(x,3) for x in c[1:]],'give or take',[round(float(x),3) for x in e[1:]],'; the second over the first',round(c[2]/c[1],2))
    for b in (.42,.45,.48): c,e=R['angle','1 + %s cos F'%(2*b),0]; print('one angle, 1 + %s cos F, b = %s : one link more costs at 2 and 3 links'%(2*b,b),[round(x,3) for x in c[1:]],'give or take',[round(float(x),3) for x in e[1:]],'; the second over the first',round(c[2]/c[1],2))
    ks=(.3,.4,.5,.6); v=[(R['names',str(k),0][0]+R['names',str(k),1][0])/2 for k in ks]; print('names, exp(4 k a) : mean of a for k = 0.3, 0.4, 0.5, 0.6',[round(x,3) for x in v])
    for nm in ('A','B','C'): a,b=R['names',nm,0],R['names',nm,1]; m=(a[0]+b[0])/2; print('names,',nm,': mean of a from near 0 and by lot',round(a[0],3),round(b[0],3),'give or take',round(max(a[1],b[1]),3),'; the same mean as k =',round(float(np.interp(m,v,ks)),2) if v[0]<=m<=v[-1] else ('below 0.3' if m<v[0] else 'above 0.6'))

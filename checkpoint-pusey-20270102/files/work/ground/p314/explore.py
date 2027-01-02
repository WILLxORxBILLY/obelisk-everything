import sys, itertools, math, time; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q, PassingScan as P
from sym import autos
def setup(J,st):
    F=Q.frame(J,st); B=F[0]; n=len(st); R=len(B); G=autos(B,st)
    # each renaming as a map on all meanings
    base=[]; span={0:()}
    for i,x in enumerate(st):
        if x not in span:
            base.append(i)
            for g,c in list(span.items()): span[g^x]=c+(i,)
    gm=np.zeros((len(G),256),dtype=np.uint8)
    for a,f in enumerate(G):
        for g,c in span.items():
            z=0
            for i in c: z^=st[f[i]]
            gm[a][g]=z
        assert all(gm[a][st[i]]==st[f[i]] for i in range(n)) and all(B[gm[a][x]][gm[a][y]]==B[x][y] for x in range(0,R,3) for y in range(R) if x in span and y in span)
    ix={f:i for i,f in enumerate(G)}; mul=np.array([[ix[tuple(h[g[i]] for i in range(n))] for g in G] for h in G]); return F,G,gm,mul
def line(J,st,N0,cap=None):
    """the line of orbits: things that a renaming carries into one another stand side by side and take their turn together. Returns the meanings in order, and where the turns of the orbits begin"""
    F,Gr,gm,mul=setup(J,st); B=F[0]; Bi=np.zeros((256,256),dtype=bool); Bi[:len(B),:len(B)]=B==1; g_=len(Gr); n=len(st); top=int(N0*N0*1.0)+5000*g_+2000000
    s=np.zeros(top,dtype=np.uint8); act=np.full((g_,N0+4*g_*50),-1,dtype=np.int32); order=[]; seen=set()
    for i in range(n):
        if i in seen: continue
        o=sorted({f[i] for f in Gr}); order+=o; seen|=set(o)
    pos={x:k for k,x in enumerate(order)}; s[:n]=[st[i] for i in order]; N=n
    for a,f in enumerate(Gr):
        for i in range(n): act[a][pos[i]]=pos[f[i]]
    lim=act.shape[1]; k=0; stages=[]; made=[n]; rnd=[0]*n
    while k<N0:
        O=sorted(set(act[:,k].tolist())); assert O==list(range(k,k+len(O))),(k,O[:5]); stages.append(k); e=len(O); stab=[a for a in range(g_) if act[a][k]==k]
        old=np.nonzero(Bi[s[k]][s[:k]])[0]; inn=[j for j in O if j!=k and Bi[s[k]][s[j]]]
        if len(stab)==1:
            m=s[old]^s[k]; col=gm[:,m]; two=np.repeat(col,2,axis=1).T.reshape(-1); w=len(two)
            if N<lim:
                c=min(2*len(old),-(-(lim-N)//g_)); idx=(N+np.arange(c)[None,:]*g_+np.arange(g_)[:,None])          # thing number (g, column)
                for h in range(g_): act[h][np.minimum(idx,lim-1).reshape(-1)[(idx<lim).reshape(-1)]]=(idx[mul[h]])[idx<lim]
            s[N:N+w]=two; N+=w
            for j in inn:
                col=gm[:,s[j]^s[k]]; 
                if N<lim:
                    idx=N+np.arange(g_)
                    for h in range(g_): act[h][idx[idx<lim]]=idx[mul[h]][idx<lim]
                s[N:N+g_]=col; N+=g_
        else:
            done=set()
            for j in list(old)+inn:
                j=int(j)
                for x0,y0 in ((k,j),(j,k)) if j<k else ((k,j),):
                    if (x0,y0) in done: continue
                    prs=[]; 
                    for a in range(g_):
                        q=(int(act[a][x0]),int(act[a][y0]))
                        if q not in prs: prs.append(q)
                    done|=set(prs); ps={q:N+i for i,q in enumerate(prs)}
                    for q,i in ps.items():
                        s[i]=s[q[0]]^s[q[1]]
                        if i<lim:
                            for a in range(g_): act[a][i]=ps[int(act[a][q[0]]),int(act[a][q[1]])]
                    N+=len(prs)
        k+=e; made.append(N)
    return s[:N],stages+[k],made,F,Gr
if __name__=='__main__':
    for nm,J,st,_ in Q.STARTS[1:]:
        t=time.time(); s,sg,made,F,Gr=line(J,st,1500); B,X,K,ix,A,h,lam,T=F; n=sg[-1]; c=np.bincount(s[:n],minlength=256)[X]; print(nm,'renamings',len(Gr),'turns',n,'things',len(s),'as many as all acts make:',len(st)+int(c@A@c)==len(s),'largest group that acts together',max(np.diff(sg)),'first groups',[int(x) for x in np.diff(sg)[:8]],round(time.time()-t,1))
        # meeting places: sets of old things such that any two meanings have one of them other to both
        full=lambda R:bool((((A[:,R]@A[:,R].T)>0)).all()); rounds=[len(st)]; 
        while rounds[-1]<len(s) and len(rounds)<4:
            c=np.bincount(s[:rounds[-1]],minlength=256)[X]; rounds.append(len(st)+int(c@A@c))
        for r in range(len(rounds)-1):
            a,b=rounds[r],min(rounds[r+1],len(s)); R=[ix[x] for x in s[a:b]]; print('    things of round',r+1,':',b-a,'different meanings',len(set(R)),'of',K,'; any two meanings have one of them other to both:',full(sorted(set(R))))

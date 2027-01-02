"""What a mass is, in things and acts (CHAIN step 374). Needs LawCountScan.py, NewtonScan.py and BendNewsScan.py beside it. Agent-written, Jan 2, 2027.
The net of four directions of step 366, three of space and one of beats. A thing that goes by the way w in one beat goes along the link (w, 1). The news of a crowd: each thing pulls by one on the square of each link that it goes along. Whole numbers, no metric.
1. Crowds on a closed grid of space, 30 beats: each place where two things or more meet sends them on by lot, so that their number and the sum of their ways stay. Is the news balanced at each place and beat (no move of a point is noticed)? And if at one place in the run one way is changed without that?
2. The law: with one sign turned, S = diag(1, 1, 1, -1): of the ten families of slices in step 366 those with x, y or z held fast, each once, less the one with time held fast. Are the bodies of 3 balanced?
3. Bodies, each given by its links over one round: (a) a thing at rest; (b) a pair to and fro along x, its two things turned back by the link between them, which takes a pull of -2; (c) the same as four things, in x and y; (d) a pair that goes, one round of 2 beats moves it on by 1, and a pull of -1 on the link between its things; (e) a thing at full speed along x, along -x, along y. N: things, P: sum of ways for one beat. The pull between two bodies: the news of the one on the lengths that answer the news of the other, for long waves that see both as standing or going evenly, times k^2. Compared with Einstein's form 2 (T.T') - T T', T = the sum of pull times link times link, products with S turned over."""
import os, sys, itertools, math, numpy as np
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LawCountScan as LC
def slices():
    V3,p3,no3,rows3=LC.conditions(3); v=np.linalg.svd(LC.dense(rows3,len(no3)).astype(float))[2][-1]; v/=abs(v[abs(v)>1e-9]).min(); w=np.round(v).astype(int); V,pairs,no,_=LC.conditions(4); out={}
    for i,j in [(i,None) for i in range(4)]+[(i,j) for i in range(4) for j in range(i+1,4)]:
        up=lambda x:tuple(x[:i]+(0,)+x[i:]) if j is None else tuple(x[:j]+(x[i],)+x[j:]); q=np.zeros(len(no))
        for a,b,o in p3: q[no[LC.key(V.index(up(V3[a])),V.index(up(V3[b])),up(o))]]=w[no3[LC.key(a,b,o)]]
        out[i,j]=q
    return V,pairs,no,out
V,pairs,no,SL=slices(); ID={v:i for i,v in enumerate(V)}; c=SL[0,None]+SL[1,None]+SL[2,None]-SL[3,None]; PA=[(a,b,np.array(o),c[no[LC.key(a,b,o)]]) for a,b,o in pairs]
def H(k):
    M=np.zeros((15,15),complex)
    for a,b,o,x in PA: M[a,b]+=x*np.exp(1j*(o@k))
    return M
def split(x,b):
    """a pull on any link from the point x, as pulls on links of the net. A way against the grid is the second diagonal of a flat square with the corners y, y + e, y + e + t, y + t: to first order the changes of the squares of the two diagonals add up to those of the four sides. So a pull of one on it does the same as one on each side and minus one on the first diagonal"""
    b=tuple(b)
    if b in ID: return [(ID[b],x,1)]
    m=tuple(-y for y in b)
    if m in ID: return [(ID[m],tuple(np.add(x,b)),1)]
    e=tuple(max(-y,0) for y in b); t=tuple(max(y,0) for y in b); y=tuple(np.subtract(x,e)); return [(ID[e],y,1),(ID[t],x,1),(ID[e],tuple(np.add(y,t)),1),(ID[t],y,1),(ID[tuple(np.add(e,t))],y,-1)]
def wave(body,period,k):
    """the news of a body that is repeated for ever, moved on by 'period' each round"""
    t=np.zeros(15,complex)
    for x,b,p in body:
        for i,y,q in split(x,b): t[i]+=p*q*np.exp(-1j*(np.array(y)@k))
    return t
ex,ey,ez,et=np.eye(4,dtype=int); ad=lambda *a:tuple(int(x) for x in sum(a))
def table(body): return sum(p*np.outer(b,b) for x,b,p in body)
def bodies():
    o=0*ex; B={}
    B['a thing at rest']=([(ad(o),ad(et),1)],et)
    B['a pair to and fro along x']=([(ad(o),ad(ex,et),1),(ad(ex),ad(-ex,et),1)]+[(ad(o),ad(ex),-2)],et)                       # the same again after one beat, with the two things changed over
    B['four things, in x and y']=(B['a pair to and fro along x'][0]+[(ad(ez),ad(ey,et),1),(ad(ez,ey),ad(-ey,et),1),(ad(ez),ad(ey),-2)],et)
    g=[(ad(o),ad(ex,et),1),(ad(ex),ad(et),1),(ad(ex,et),ad(et),1),(ad(ex,et),ad(ex,et),1),(ad(o),ad(ex),-1)]; B['a pair that goes on by 1 in 2 beats']=(g,ad(ex,et,et))
    for n,w in (('full speed along x',ex),('full speed along -x',-ex),('full speed along y',ey)): B[n]=([(ad(o),ad(w,et),1)],ad(w,et))
    return B
def balanced(body,period):
    """at each point, over all rounds: pulls times links outward add up to nothing"""
    s={}; p=np.array(period)
    def put(x,v):
        x=np.array(x); n=int(np.floor(x[3]/p[3])); y=tuple(int(z) for z in x-n*p); s[y]=s.get(y,0)+v
    for x,b,q in body: put(x,q*np.array(b)); put(np.add(x,b),-q*np.array(b))
    return all(not np.any(v) for v in s.values())
def crowd(seed,spoil):
    rng=np.random.default_rng(seed); L=6; W=[ad(s*e) for e in (ex,ey,ez) for s in (1,-1)]+[(0,0,0,0)]; at=[(tuple(int(x) for x in rng.integers(0,L,3)),W[rng.integers(7)]) for _ in range(150)]; s={}; meet=0
    for t in range(30):
        pl={}
        for x,w in at: pl.setdefault(x,[]).append(w)
        nxt=[]
        for x,ws in pl.items():
            if len(ws)>1:
                for _ in range(40):
                    u=[W[i] for i in rng.integers(7,size=len(ws))]
                    if np.array_equal(np.sum(u,0),np.sum(ws,0)): meet+=u!=ws; ws=u; break
            if spoil and t==15 and x==min(pl): ws=[W[0] if ws[0]!=W[0] else W[2]]+ws[1:]
            for w in ws: d=np.array(w)+et; y=tuple((np.array(x)+w[:3])%L); s[x+(t,)]=s.get(x+(t,),0)+d; s[y+(t+1,)]=s.get(y+(t+1,),0)-d; nxt.append((y,w))
        at=nxt
    return len(at),meet,sum(bool(np.any(v)) for (a,b,c_,t),v in s.items() if 0<t<30)
if __name__=='__main__':
    print('1. crowds: (things, acts that changed ways, places and beats where the news is not balanced)',[crowd(i,False) for i in range(3)],'; with one act spoiled',[crowd(i,True) for i in range(3)])
    B=bodies(); ok={n:balanced(*b) for n,b in B.items()}; print('2. balanced at each point:',ok)
    inv=np.diag([1,1,1,-1.]); rng=np.random.default_rng(4); res=[]
    for m,n in itertools.combinations_with_replacement(B,2):
        (b1,p1),(b2,p2)=B[m],B[n]; A=np.array([p1,p2],float); u,s,vt=np.linalg.svd(A); free=vt[int((s>1e-9).sum()):]; v=[]
        for _ in range(4):
            k=free.T@rng.normal(size=len(free)); k*=.01/np.linalg.norm(k); kk=k@inv@k; t1,t2=wave(b1,p1,k),wave(b2,p2,k); h=H(k); u,s,w=np.linalg.svd(h); keep=s>1e-7*s[0]; l=w.conj().T[:,keep]@((u.conj().T[keep]@t1)/s[keep]); v.append(((t2.conj()@l)*kk).real/(p1[3]*p2[3]))
        T1,T2=table(b1)/p1[3],table(b2)/p2[3]; e=2*np.trace(T1@inv@T2@inv)-np.trace(T1@inv)*np.trace(T2@inv); res.append((m,n,float(np.mean(v)),float(np.std(v)),e))
    f=res[0][2]/res[0][4]; print('3. bodies: N, P, N^2 - P^2'); 
    for n,(b,p) in B.items(): T=table(b)/p[3]; print('  ',n,':',T[3,3],T[3,:3].tolist(),T[3,3]**2-float(T[3,:3]@T[3,:3]),'; pulls inside add up to nothing in space:',bool(abs(T[:3,:3]-np.outer(T[3,:3],T[3,:3])/T[3,3]).max()<1e-9))
    print('   pull between two bodies, a thing at rest with a thing at rest being 1: (worked out from the net, Einstein)')
    for m,n,a,d,e in res: print('  ',m,'|',n,':',round(a/f,3)+0.,round(e,3)+0.,'' if d<2e-3*max(abs(a),abs(f)) else 'not the same for all waves')
    print('   all',len(res),'agree to 1 in 1,000:',all(abs(a/f-e)<1e-3*max(1,abs(e)) for _,_,a,_,e in res))

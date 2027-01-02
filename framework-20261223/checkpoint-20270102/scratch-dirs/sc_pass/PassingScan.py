"""Passing it on (CHAIN step 310). Needs LineScan.py beside it. Agent-written, Jan 1, 2027. No chance.
First come, first served (step 294): things stand in a line, and each in turn meets all that stand before it and are other to it. Here the order inside a turn is chosen so that every act shares a maker with the act just before it: the last partner of one thing is the first partner of the next, or the next begins with the thing itself.
1. For each start: an order of the start things for which this breaks least, tried over all acts of the first 3,000 turns. Where it breaks once: a search of all orders of the start and all orders inside its turns shows that round two can not be linked to round one in such a line. 2. The certificate of step 294 for these lines: a pass is near enough to even, so EvenOnTheWay.lean (turns_rule) gives every share even at every later moment.
3. The rule that only makes each thing meet the others in the order of the line, and nothing else waits. Then the first thing may meet all at the beginning of a round, before anyone else acts: the shares right after."""
import os, sys, math, itertools, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q
def turns(J,st,rows,keep=0,allow=0):
    """the line s; whether the path broke; the acts of the first `keep` turns. Turn n: thing n with its partners"""
    F=Q.frame(J,st); B=F[0]; Bi=np.zeros((256,256),dtype=bool); Bi[:len(B),:len(B)]=B==1; top=int(rows*rows*.9)+2000; s=np.zeros(top,dtype=np.uint8); N=len(st); s[:N]=st; first=None; acts=[]; n=0; breaks=[]
    while n<rows:
        o=np.nonzero(Bi[s[n]][s[:n]])[0]
        if len(o)==0: n+=1; continue
        k=n+1
        while k<N and not Bi[s[k]][s[:k]].any(): k+=1
        last=nxt=None; end=N if k>=N else None           # the next thing may be one that this very turn makes
        sk=s[k] if k<N else None
        if sk is None: return None
        head=s[:min(n,4000)]; c=np.nonzero(Bi[s[n]][head]&Bi[sk][head])[0]; c=c[c!=first] if len(o)>1 else c
        if len(c): last=nxt=int(c[0])
        elif Bi[s[n]][sk]: nxt=n
        else: breaks.append((n,k))                          # the path breaks between turn n and turn k
        if len(breaks)>allow: return None
        row=o[(o!=(-1 if first is None else first))&(o!=(-1 if last is None else last))]
        row=np.concatenate([[first] if first is not None else [],row,[last] if last is not None and last!=first else []]).astype(np.int64); assert len(row)==len(o)
        if n<keep: acts+= [(n,int(j)) for j in row]
        m=np.repeat(s[row]^s[n],2); s[N:N+len(m)]=m; N+=len(m); first=nxt; n+=1
    return s[:N],acts,F,breaks
def near(s,N0,F,T0):
    """the certificate of LineScan.line, for a given line whose first N0 turns are done"""
    B,X,K,ix,A,h,lam,T=F; M0=len(s); c=np.bincount(s[:N0],minlength=256)[X].astype(np.int64); assert T0+int(c@A.astype(np.int64)@c)==M0; grid=[N0]
    while grid[-1]<M0: grid.append(min(M0,grid[-1]+max(1,grid[-1]//6000)))
    Cs=[c]
    for a,b in zip(grid,grid[1:]): c=c+np.bincount(s[a:b],minlength=256)[X]; Cs.append(c)
    G=np.array(grid,dtype=float); p=np.array(Cs).T/G; r2=math.sqrt(2); u=r2*np.append(np.diff(G),0)/G; size=G.copy(); En=Q.enough(K,h,lam); out=[]
    for j in range(12):
        d=np.sqrt(((p-1/K)**2).sum(0)); W=float((d+u).max()); out.append(round(W,4))
        if En and W*(1+1e-9)+En[3]/size.min()<=En[0]: return j,out
        H=np.array([2*(p[x]*p[y]).sum(0) for x,y in T]); S=H.sum(0); q=H/S; sg=A@p; sb=sg-sg.mean(0); dF=(2*sg.max(0)+math.sqrt(h)*u)*u; dS=(2*np.sqrt((sb*sb).sum(0))+lam*u)*u; Sl=S-dS
        if (Sl<=0).any(): return None,out
        u=((dF+np.sqrt((q*q).sum(0))*dS)/Sl+r2*(2*size+2+T0)/(Sl*size*size))*(1+1e-9)+1e-13; size=np.minimum(Sl*size*size,1e150); p=q
    return None,out
def linked(J,st):
    """can any order of the start things, and of the acts inside their turns, give a path through round one and on into the first turn of round two?"""
    B=Q.frame(J,st)[0]; tried=0
    for o in itertools.permutations(st):
        rows=[[(n,j) for j in range(n) if B[o[n]][o[j]]] for n in range(len(o))]; rows=[x for x in rows if x]
        def go(i,path):
            nonlocal tried
            if i==len(rows):
                tried+=1; f=o[path[0][0]]^o[path[0][1]]                 # the first thing made has the next turn
                return any(B[f][o[x]] for x in path[-1]) or len(path)==1
            for q in itertools.permutations(rows[i]):
                if path and not set(path[-1])&set(q[0]): continue
                if go(i+1,path+list(q)): return True
            return False
        if go(0,[]): return True,tried
    return False,tried
def one(a):
    nm,J,st,_=a
    for allow in (0,1,2):
        o=next((o for o in itertools.permutations(st) if turns(J,list(o),60,0,allow)),None)
        if o: break
    s,acts,F,br=turns(J,list(o),3000,3000,allow); bad=sum(1 for x,y in zip(acts,acts[1:]) if not set(x)&set(y)); B=F[0]; want=int(sum((B[s[n]][s[:n]]==1).sum() for n in range(3000))); N0=9000; s,_,_,b2=turns(J,list(o),N0,0,allow); j,out=near(s,N0,F,len(st)); lk=linked(J,st) if allow else None
    return nm,': start in the order',o,'; acts in 3,000 turns',len(acts),', all there are',len(acts)==want and len(set(acts))==want,'; neighbours without a common maker',bad,', at turns',br,'; in 9,000 turns the breaks are',b2,('; can round two be linked to round one at all: '+str(lk[0])+', ways tried '+str(lk[1])) if lk else '','; furthest from even, pass by pass',out,'; near enough in pass',j,'; the first acts',[(n,m) for n,m in acts[:9]]
def star(a):
    nm,J,st,_=a; s,X,cuts=None,None,None; B,X,K,ix,A,h,lam,T=Q.frame(J,st); c=np.array([1. if x in st else 0. for x in X]); new=c; old=c*0; w=ix[st[0]]; out=[]
    for r in range(8):
        al=old+new; t=al.sum(); nw=np.array([al[ix[x^st[0]]] if B[st[0]][x] else 0. for x in X])*2; z=(al+nw)/(t+nw.sum()); ot=A[w]==1; out.append((round(float(z[ot].mean()*K),3),round(float(z[~ot].mean()*K),3))); mk=np.array([2*(al[x]*al[y]).sum() for x,y in T]); start=np.array([1. if x in st else 0. for x in X]); nxt=start+mk; old,new=al,nxt-al
        if nxt.sum()>1e140: break
    return nm,': mean share of the meanings that the first thing is other to, and of the rest, times K, right after it has met all, at the start of rounds 1, 2, ...:',out,'; if all were even:',round(3*K/(K+2*h),3),round(K/(K+2*h),3)
if __name__=='__main__':
    with Pool(3) as P:
        print('1 and 2. passing it on')
        for o in P.imap(one,Q.STARTS[1:]): print('  ',*o,flush=True)
    print('3. each thing meets the others in the order of the line, nothing else waits')
    for a in Q.STARTS[1:]: print('  ',*star(a))

import sys; sys.path.insert(0,'/home/user/obelisk-everything/framework-20261223/checks'); sys.dont_write_bytecode=True
import numpy as np, LineScan as Q
def chain(J,st,rows):
    """first come, first served, but inside each thing's turn the order is chosen so that every act shares a maker with the one before it"""
    B,X,K,ix,A,h,lam,T=Q.frame(J,st); Bi=B==1; s=list(st); acts=[]; first=None; n=0; fails=[]
    while n<rows:
        o=[j for j in range(n) if Bi[s[j]][s[n]]]
        if not o: n+=1; continue
        k=n+1
        while k<len(s) and not any(Bi[s[j]][s[k]] for j in range(k)): k+=1
        if first is not None and first not in o: fails.append(n); first=None
        # the next row k: link by a common partner, or by n itself
        last=None; nf=None
        if k<len(s):
            c=[j for j in o if Bi[s[j]][s[k]] and (j!=first or len(o)==1)]
            if c: last=c[0]; nf=c[0]
            elif Bi[s[n]][s[k]]: nf=n
            else: fails.append((n,k))
        row=([first] if first is not None else [])+[j for j in o if j not in (first,last)]+([last] if last is not None and last!=first else [])
        for j in row: acts.append((n,j)); s+= [s[n]^s[j]]*2
        first=nf; n+=1
    bad=sum(1 for a,b in zip(acts,acts[1:]) if not set(a)&set(b)); return s,acts,fails,bad
for nm,J,st,_ in Q.STARTS: s,a,f,b=chain(J,st,400); print(nm,'acts',len(a),'fails',f,'neighbours that share no maker',b,a[:9])

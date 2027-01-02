# start x, y, z where z means x + y. Words kept in letters x, y, z (z is its own letter). When do two things that mean the same have opposite WORDS (same letters, opposite sign), and is that the same as "no table"?
from itertools import product
order=(0,1,2); B={(0,1),(1,0),(0,2),(2,0),(1,2),(2,1)}     # letters all other to each other
mean=(1,2,3)
def mul(u,v,sq):
    s=u[0]^v[0]
    for j in range(3):
        if v[1]>>j&1: s^=sum(1 for i in range(j+1,3) if u[1]>>i&1 and (i,j) in B)&1
        if u[1]>>j&1 and v[1]>>j&1: s^=sq
    return s,u[1]^v[1]
def m(u): 
    r=0
    for i in range(3):
        if u[1]>>i&1: r^=mean[i]
    return r
other=lambda a,b: a!=b and a and b
for sq in (0,1):
    seen=set(); tot=w_free=table=both=0
    def go(h,T,left):
        global tot,w_free,table,both
        k=frozenset(h)
        if k in seen: return
        seen.add(k); tot+=1
        d={}; wf=all(d.setdefault(t[0][1],t[0][0])==t[0][0] for t in T)        # no two with the same letters and opposite signs
        # letter tables: one sign for each set of letters that is there. meaning tables: one sign for each meaning, free signs for start items
        b=lambda p,q:((p>>1&1&q)+sq*((p&q&1)+(p>>1&q>>1&1)))&1
        def fits(z0):
            t={1:0,2:0,3:z0}
            return all(t[m(u[0])]^t[m(v[0])]^b(m(u[0]),m(v[0]))==t[m(u[0])^m(v[0])] for u,v in h)
        mt=fits(0) or fits(1)
        w_free+=wf; table+=mt; both+=wf and mt
        if left:
            for u in T:
                for v in T:
                    if other(m(u[0]),m(v[0])) and (u,v) not in k: go(h+((u,v),),T+((mul(u[0],v[0],sq),(u[1],v[1])),),left-1)
    go((),tuple(((0,1<<i),i) for i in range(3)),3)
    print('squares','-1' if sq else '+1','| sets of up to 3 acts',tot,'| no two with the same letters and opposite signs',w_free,'| a table by meaning fits',table,'| both',both)

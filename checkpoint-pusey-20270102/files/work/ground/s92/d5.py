import importlib.util
sp=importlib.util.spec_from_file_location('w','/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/WhatElseIsRead.py'); w=importlib.util.module_from_spec(sp); sp.loader.exec_module(w)
B,Bv,q,ch,pl,ix=w.frame(7,[(0,1)],[1,1]+[0]*5); C=w.names(ch,pl,ix)
# turns: any set of charged items that makes all turns gives the same count; take the basis x, y and x + each silent one
g=[1,2]+[1|1<<i for i in range(2,7)]; C2=dict(C)
import types
print('d = 5:',len(pl),'planes; extra bits',w.singles_none.__call__(ch if len(pl)<600 else ch,pl,ix,B,C) if False else None)
def sn(gens):
    C=dict(C2)
    for h in sorted(C):
        for k in C:
            if k!=h and C[k]>>h&1: C[k]^=C[h]
    piv=sum(1<<h for h in C)
    def red(v):
        x=v&piv
        while x: v^=C[x.bit_length()-1]; x=v&piv
        return v
    perm=[[ix[tuple(sorted((v^a if B(v,a) else v) for v in P))] for P in pl] for a in gens]; m=len(pl); D={}; rk=0
    for i in range(m): rk+=w.ins(D,sum(red((1<<i)^(1<<p[i]))<<(j*m) for j,p in enumerate(perm)))
    return m-rk-len(C)
print('extra bits for d = 5:',sn(g),'(predicted 25)')

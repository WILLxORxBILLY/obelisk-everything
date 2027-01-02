"""Fibre test with all nine working positions untyped. Signs including dependency."""
from fork import *
def canon(F):
    h=[row(F,u)for u in F];U=range(len(F))
    a=[0]*len(F)
    while True:
        sig=[(a[i],tuple(sorted(a[j]for j in U if hit(h[i],j))))for i in U]
        b=[sorted(set(sig)).index(k)for k in sig]
        if b==a:break
        a=b
    m,=[m for m in range(1,1<<len(F))if all(not parity(m,v)for v in h)]
    G={}
    for p in cross(*(permutations([i for i in U if a[i]==j])for j in range(max(a)+1))):
        r=sum(p,())
        code=tuple(sum(hit(h[i],j)<<k for k,j in enumerate(r))for i in r)
        grade,s=reduce(mul,[F[i]for i in r if hit(m,i)])
        assert not grade and s in (0,2**256-1)
        G.setdefault((code,bool(s)),[]).append(r)
    return min(G),G[min(G)],m.bit_count()
def seq(t,bank):
    L,A,R,x,y,u,v=prepare(t)
    data=json.load(open(('fork' if bank else 'orbit')+'.json'))[t]
    F=A[:]
    if bank:
        yield A+[x,y],7,0
        yield A[1:]+[u,x,y],1,6
        F=A[1:]+[v]
    for d in data['open']+data['work']:
        i,e=d['actor'],d['owner']
        yield F+[x,y],i,e+7
        if e:y=hot((F+[x])[i],y)
        else:x=hot(F[i],x)
def test(bank,sign):
    store={};bad=[];selfbad=0;counts=Counter()
    for t in D:
        for n,(F,a,b) in enumerate(seq(t,bank)):
            code,R,m=canon(F)
            if not sign:
                code=code[0]
                # Keep all labelings attaining the same bare code.
                H=[row(F,z)for z in F]
                R=bare(H,code)
            counts[m]+=1
            I={(r.index(a),r.index(b))for r in R}
            selfbad+=len(I)>1
            z=store.setdefault(code,(t,n,I))
            if len(I)>1 or I!=z[2]:bad.append((t,n,I,z))
    print('fork' if bank else'ring','signed' if sign else'bare',len(store),'classes, arity',sorted(counts.items()),'conflicts',len(bad),'internal',selfbad,'first',bad[:1])
    return len(bad)
def bare(H,K):
    def rec(p):
        i=len(p)
        if i==len(H):yield p;return
        for j,h in enumerate(H):
            if j not in p and h.bit_count()==K[i].bit_count()and all(hit(h,a)==hit(K[i],b) for b,a in enumerate(p)):
                yield from rec(p+[j])
    return list(rec([]))
if __name__=='__main__':
    for b in range(2):
        for s in range(2):test(b,s)

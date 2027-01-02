"""Step 136, second road. On every kind of linked start up to five items: a rule b on the charged meanings that are made, with real values, kept by every turn up to names.
How many such rules are there beyond names? Linear algebra modulo the prime 1000003, in place of the fractions. Python standard library only. Agent-written, Dec 30, 2026."""
import importlib.util,os,sys
sys.dont_write_bytecode=True
sp=importlib.util.spec_from_file_location('E',os.path.join(os.path.dirname(os.path.abspath(__file__)),'EveryStart.py')); E=importlib.util.module_from_spec(sp); sp.loader.exec_module(E)
MOD=2
def rank(rows):
    piv={}; 
    for r in rows:
        r=dict(r)
        while r:
            k=max(r)
            if k in piv:
                f=r[k]; q=piv[k]
                for i,x in q.items():
                    y=(r.get(i,0)-f*x)%MOD
                    if y: r[i]=y
                    else: r.pop(i,None)
            else:
                inv=pow(r[k],-1,MOD); piv[k]={i:x*inv%MOD for i,x in r.items()}; break
    return len(piv)
def extra(P,B,n):
    pr=[(p,r) for p in P for r in P if B(p,r)]; ix={x:i for i,x in enumerate(pr)}; N=len(pr)
    nm=[]
    for v in P:
        r={}
        for (p,q),i in ix.items():
            x=(p==v)+(q==v)-((p^q)==v)
            if x: r[i]=x%MOD
        nm.append(r)
    dn=rank(nm)
    # unknown b (N) and for each start turn a names c_a (|P|): b(Tp,Tr) - b(p,r) - names c_a = 0
    G=[1<<i for i in range(n)]; eq=[]
    for g,a in enumerate(G):
        T=lambda v: v^a if B(v,a) else v
        for (p,q),i in ix.items():
            r={}
            def ad(k,x): 
                y=(r.get(k,0)+x)%MOD
                if y: r[k]=y
                else: r.pop(k,None)
            ad(ix[(T(p),T(q))],1); ad(i,-1); o=N+g*len(P); pos={v:j for j,v in enumerate(P)}
            ad(o+pos[p],-1); ad(o+pos[q],-1); ad(o+pos[p^q],1); eq.append(r)
    tot=N+len(G)*len(P); ker=tot-rank(eq)
    # solutions with b = 0: names c_a that are 0
    zero=len(G)*(len(P)-dn)
    return N,dn,ker-zero-dn
for n in (2,3,4,5):
    for g,_ in E.kinds(n,E.starts(n)):
        B=E.Bn(list(g),n); P=E.made(n,B)
        if len(P)>20: continue
        N,dn,x=extra(P,B,n); print(n,'start items,',len(P),'meanings,',N,'ordered other pairs: rules beyond names',x,flush=True)

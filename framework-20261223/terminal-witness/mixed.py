"""Do the mixed runs test every write of the gate? Each place carries the list, by twos, of the acts that stand in its past."""
import sys, collections
sys.path.insert(0,sys.argv[1]); from whole import search,pairs; from entry import B,H,HS,BANK,rels
def tests(tag,p1,p2,tar):
    """run p1, then p2 backwards (its born places may be named the other way). A child may be closed as soon as it is no longer needed, also before the last hit. Right after the last hit: the most writes of the gate that one closed product of what is still held tests; its size; how many children are still open"""
    best=None; z=list(BANK[tag])
    for t,i,j in p2:
        if t=='birth': z.append(z[i]^z[j])
        else: z[j]^=z[i]
    v=list(BANK[tag]); m=[0]*8; ev=0; G=0
    for t,i,j in p1:
        e=1<<ev; ev+=1
        if t=='birth': v.append(v[i]^v[j]); m.append(m[i]^m[j]^e)
        else: v[j]^=v[i]; m[j]^=m[i]^e
        if t=='gate': G|=e
    for sw in ({},{8:9,9:8}) if len(v)==10 else ({},):
        f=lambda x:sw.get(x,x)
        if [z[f(i)] for i in range(len(z))]!=v: continue
        w,mm,g,e2=list(v),list(m),G,ev; live=[True]*len(w); born=len(w)-1; q=p2[::-1]; last=max(k for k,a in enumerate(q) if a[0]=='gate')
        for t,i,j in q[:last+1]:
            i,j=f(i),f(j); e=1<<e2; e2+=1
            if t=='birth':
                k=f(born); born-=1; assert w[k]==w[i]^w[j]; live[k]=False; continue
            w[j]^=w[i]; mm[j]^=mm[i]^e
            if t=='gate': g|=e
        ix=[i for i in range(len(w)) if live[i]]; rs=rels([w[i] for i in ix])
        for c in range(1,1<<len(rs)):
            r=0
            for b in range(len(rs)):
                if c>>b&1: r^=rs[b]
            t=0
            for k,i in enumerate(ix):
                if r>>k&1: t^=mm[i]
            n=((t&g).bit_count(),-r.bit_count(),len(ix)-8)
            if best is None or n>best: best=n
    return best
def order(tag,p):
    """which axis makes each hit of the gate"""
    v=list(BANK[tag]); o=[]
    for t,i,j in p:
        if t=='gate': o.append(H.index(v[i]))
        if t=='birth': v.append(v[i]^v[j])
        else: v[j]^=v[i]
    return tuple(o)
def job(a):
    tag,strict=a; W=collections.defaultdict(set); D={n:search((tag,n,2,'ten',strict)+((1,) if n==10 else ()))[2] for n in (10,11)}; D[11]={k:[p] for k,p in D[11].items()}; out=[]
    for a_,b_ in ((10,10),(10,11),(11,11)):
        by=collections.defaultdict(list)
        for (v,t,u),ps in D[b_].items(): by[v,t].append((u,ps))
        c=collections.Counter(); ex=None
        for (v,t,u),ps in D[a_].items():
            for w,t2 in {(v,t),(v[:8]+v[:7:-1],{8:9,9:8}.get(t,t))}:
                for u2,ps2 in by.get((w,t2),()):
                    if sorted(x+y for x,y in zip(u,u2))==[0,2,2,2,2]:
                        for p in ps:
                            for p2 in ps2:
                                s=tests(tag,p,p2,t); w=order(tag,p)+order(tag,p2)[::-1]; sg=sum(1 for x in range(8) for y in range(x+1,8) if w[x]>w[y])&1; c[s[0] if s else 0,'minus' if sg else 'plus']+=1; W[a_+b_].add(w)
                                if s and s[0]==8 and ex is None: ex=(p,p2,v,t,'things multiplied',-s[1],'children still open',s[2])
        out.append((tag,'strict' if strict else 'broad',a_+b_,'all paths' if a_+b_==20 else 'one path for each end of the long half','(writes that one closed product tests, sign of the word) and how many runs:',sorted(c.items(),key=str),'different words of the gate:',len(W[a_+b_]),ex or ''))
    return out
if __name__=='__main__':
    from multiprocessing import Pool
    with Pool(4) as P:
        for o in P.imap(job,[(g,s) for g in 'EU' for s in (1,0)]): [print(*x) for x in o]

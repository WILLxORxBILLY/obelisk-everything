"""May the gate itself be mixed with the opening? Every run is cut at the refusal. Before it: from the eight to the moment when five true axes stand in five places besides the target, the target has had four hits by axes, and the axis that is refused is silent to it and has not hit. What comes after the refusal, read backwards, is such a run too, ending in the same bank. So the fewest actions of a whole run = the least sum of two such halves that end in one bank and together use each of the other four axes twice.
strict: each half hits with four different axes. broad: only the sum is asked for (the 44).
ten: when the first hit of the gate comes, the target stands in a relation. pinned: and it is 128. nine: no such demand, one birth."""
import sys, time, collections
from multiprocessing import Pool
sys.path.insert(0,sys.argv[1] if len(sys.argv)>1 else '.')
from entry import B,H,HS,BANK,support
def search(a):
    tag,total,births,kind,strict=a[:5]; every=len(a)>5; nodes=0; ends={}; seen=set()     # every: keep all paths, not one for each end
    def go(v,left,b,s,tar,used,path):
        nonlocal nodes
        nodes+=1; have=HS&set(x for i,x in enumerate(v) if i!=tar); need=5-len(have); k=sum(used)
        if need==0 and k==4 and any(not B[H[q]][v[tar]] and not used[q] for q in range(5)): ends.setdefault((v,tar,used),[]).append(path) if every else ends.setdefault((v,tar,used),path); return
        waste=left-need-(4-k)
        if waste<0 or left==0: return
        key=(v,left,b,s,tar,used)
        if not every and key in seen: return
        seen.add(key); n=len(v); sup=support(v) if s else 0
        for j in ([tar] if tar is not None else range(n)):
            if k==4: break
            if tar is None and kind!='nine' and not (support(v)>>j&1 and (kind=='ten' or v[j]==128)): continue
            for i in range(n):
                if i!=j and v[i] in HS and B[v[i]][v[j]]:
                    q=H.index(v[i]); 
                    if used[q]>=(1 if strict else 2): continue
                    go(v[:j]+(v[j]^v[i],)+v[j+1:],left-1,b,s,j,used[:q]+(used[q]+1,)+used[q+1:],path+(('gate',i,j),))
        for i in range(n):
            for j in range(n):
                if i==j: continue
                z=v[i]^v[j]; new=z in HS and z not in have
                if not new and waste<1: continue
                if B[v[i]][v[j]]:
                    if j!=tar: go(v[:j]+(z,)+v[j+1:],left-1,b,s,tar,used,path+(('hit',i,j),))
                    if b and i<j: go(v+(z,),left-1,b-1,s,tar,used,path+(('birth',i,j),))
                elif s and z and j!=tar and sup>>j&1: go(v[:j]+(z,)+v[j+1:],left-1,b,s-1,tar,used,path+(('silent',i,j),))
    go(BANK[tag],total,births,1,None,(0,)*5,()); return a,nodes,ends
def pairs(e1,e2):
    """two halves that end in one bank (the two born places may be named either way) and use each of four axes twice"""
    out=0; ex=None; by=collections.defaultdict(list)
    for (v,t,u),p in e2.items(): by[v,t].append((u,p))
    for (v,t,u),p in e1.items():
        for w,t2 in ((v,t),(v[:8]+v[:7:-1],{8:9,9:8}.get(t,t)) if len(v)==10 else (v,t)):
            for u2,p2 in by.get((w,t2),()):
                s=sorted(a+b for a,b in zip(u,u2))
                if s==[0,2,2,2,2]: out+=1; ex=ex or (p,p2,v,t)
    return out,ex
if __name__=='__main__':
    t=time.time(); jobs=[(g,n,b,k,st) for g in 'EU' for st in (1,0) for b,k,ns in ((1,'nine',(10,11)),(2,'ten',(10,11)),(2,'pinned',(11,))) for n in ns]
    with Pool(4) as P: res={r[0]:r for r in P.imap(search,jobs)}
    for a,(_,nodes,ends) in res.items(): print(*a[:4],'strict' if a[4] else 'broad',nodes,'ends',len(ends),next(iter(ends.items()),None) if a[4] and a[1]==11 else '')
    for g in 'EU':
        for st in (1,0):
            for b,k in ((1,'nine'),(2,'ten')):
                e10,e11=res[g,10,b,k,st][2],res[g,11,b,k,st][2]
                print(g,'strict' if st else 'broad',k,'whole runs of 20:',pairs(e10,e10)[0],'; of 21:',pairs(e10,e11)[0],'; of 22:',pairs(e11,e11)[0], pairs(e10,e10)[1] or pairs(e10,e11)[1] or '')
    print(round(time.time()-t,1),'s',file=sys.stderr)

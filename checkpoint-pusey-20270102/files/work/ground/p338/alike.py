import sys, itertools, time; sys.dont_write_bytecode=True
import LineScan as Q; from collections import Counter, defaultdict
J,st=Q.J4,[1,2,4,8,5]; B=Q.frame(J,st)[0]
def classes(count,top,start=1):
    """all things of each count up to top; count: from those of the two makers"""
    mean=list(st); mk=[None]*5; past=[frozenset()]*5; c=[start]*5; by=defaultdict(list); by[start]=list(range(5)); idm={}
    for n in range(start+1,top+1):
        new=[(u,v) for a in sorted(by) for b in sorted(by) if count(a,b)==n for u in by[a] for v in by[b] if B[mean[u]][mean[v]]]
        for u,v in new: t=len(mean); mean.append(mean[u]^mean[v]); mk.append((u,v)); past.append(past[u]|past[v]|{t}); c.append(n); by[n].append(t); idm[u,v]=t
    return mean,mk,past,by,idm
def byacts(top):
    mean=list(st); mk=[None]*5; past=[frozenset()]*5; by=defaultdict(list); by[0]=list(range(5)); idm={}
    for n in range(1,top+1):
        new=[(u,v) for a in range(n) for b in range(n) for u in by[a] for v in by[b] if B[mean[u]][mean[v]] and len(past[u]|past[v])==n-1]
        for u,v in new: t=len(mean); mean.append(mean[u]^mean[v]); mk.append((u,v)); past.append(past[u]|past[v]|{t}); by[n].append(t); idm[u,v]=t
    return mean,mk,past,by,idm
def look(name,w,n):
    mean,mk,past,by,idm=w; T=by[n]
    nest=lambda i,j:any(x in past[y] for x in (idm.get(i),idm.get(i[::-1])) for y in j)          # link i stands inside an end of link j
    tab=defaultdict(Counter)
    for t in T:
        p=past[t]; s=[(l,(idm.get(l) in p)-(idm.get(l[::-1]) in p)) for l in {tuple(sorted(mk[x])) for x in p}]; s=sorted((l,v) for l,v in s if v)
        for k in (1,2,3):
            for S in itertools.combinations(s,k): tab[tuple(l for l,_ in S)][tuple(v for _,v in S)]+=1
    r={False:[0,0],True:[0,0]}
    for S,c in tab.items(): q=any(nest(i,j) for i in S for j in S if i!=j); r[q][0]+=1; r[q][1]+=not(len(c)==2**len(S) and len(set(c.values()))==1)
    print(name,n,': things',len(T),'; sets with no link inside another:',r[False][0],'uneven',r[False][1],'; sets with one inside another:',r[True][0],'uneven',r[True][1],flush=True)
t=time.time()
for name,w,n in (('depth',classes(lambda a,b:max(a,b)+1,3,0),3),('size',classes(lambda a,b:a+b,5),4),('size',classes(lambda a,b:a+b,5),5),('acts',byacts(4),4),('first maker once, second twice',classes(lambda a,b:a+2*b,9),7),('first maker once, second twice',classes(lambda a,b:a+2*b,9),9)): look(name,w,n)
print(round(time.time()-t,1))

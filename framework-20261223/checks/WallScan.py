"""Does a large net fall into small worlds by itself? (CHAIN step 638.) Agent-written, Jan 2, 2027. The Ellis session's test on step 626: let links change, each time only if there are more ways, and begin with the large net.
The net of six plain links, closed, with the signs of a winning ring, as in step 634. All numbers are changes of the logarithm of the number of ways of the whole net.
1. All changes of two links: take a link from the first place, in each of the three directions, and any other link, and join the four ends in both other ways, with all signs. The net looks alike from each place, so these are all there are. Is there one with more ways?
2. Changes of three links at once, close by: the first link, and two others whose ends are at most two links from it. All ways to pass the ends round, all signs.
3. And a large change: cut out a block of b by b by b places. Join each row of links straight across the gap, with the signs of a winning ring, and turn one at a time if that is better. Make of the places that were cut out worlds with the most ways there are, log(7) / 2 for each. Is that more in all, and for which b?
4. How high is the wall on the way? A block of 4 by 4 by 4 places that is closed on itself is a world with the most ways. Get there one row at a time, each time the row that loses least."""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from RolledUpScan import places
TOP=math.log(7)/2
def many(I,old,new,signs): # old: links taken away (a, b, count); new: (a, b); all signs at once. Gives the greatest change
    p=sorted({x for l in old+[(a,b,0) for a,b in new] for x in l[:2]}); ix={x:i for i,x in enumerate(p)}; n=len(p); D=np.zeros((len(signs),n,n))
    for a,b,v in old: D[:,ix[a],ix[b]]-=v; D[:,ix[b],ix[a]]+=v
    for k,(a,b) in enumerate(new): D[:,ix[a],ix[b]]+=signs[:,k]; D[:,ix[b],ix[a]]-=signs[:,k]
    return float(np.linalg.det(np.eye(n)+I[np.ix_(p,p)]@D).max())
S2=np.array(list(itertools.product((1,-1),repeat=2))); S3=np.array(list(itertools.product((1,-1),repeat=3)))
def cut(n,b):
    A=places((n,)*3); N=n**3; X=np.array(list(itertools.product(range(n),repeat=3))); ins=(X<b).all(1); at=lambda v: int(v[0]*n*n+v[1]*n+v[2]); B=A.copy(); B[ins]=0; B[:,ins]=0; new=[]
    for i in range(3):
        for u in itertools.product(range(b),repeat=2): v=list(u); v.insert(i,b); w=list(u); w.insert(i,n-1); o=list(u); o.insert(i,0); new.append((at(w),at(v),A[at(w),at(o)]*(-1)**(b//2)))
    keep=np.nonzero(~ins)[0]; ix=-np.ones(N,int); ix[keep]=np.arange(len(keep)); C=B[np.ix_(keep,keep)]; sg=[v for _,_,v in new]; new=[(ix[p],ix[q]) for p,q,_ in new]
    for (p,q),v in zip(new,sg): C[p,q]+=v; C[q,p]-=v # the sign of the row, turned if the row gets two places shorter, by the rule of step 478
    assert (abs(C).sum(1)==6).all()
    f=lambda C: np.linalg.slogdet(np.eye(len(C))+C)[1]; I=np.linalg.inv(np.eye(len(C))+C); more=True
    while more: # turn one sign of the new links at a time, as long as that gives more
        more=False
        for p,q in new:
            v=C[p,q]; J=I[np.ix_([p,q],[p,q])]; d=np.linalg.det(np.eye(2)+J@np.array([[0,-2*v],[2*v,0]]))
            if d>1+1e-9: # turn it, and bring the inverse up to date: two rows and columns
                E=np.array([[0,-2*v],[2*v,0]]); I=I-I[:,[p,q]]@np.linalg.solve(np.eye(2)+E@J,E@I[[p,q]]); C[p,q]=-v; C[q,p]=v; more=True
    return f(C)+b**3*TOP-f(A),f(C),len(new)
def path(n,b): # the same block, one row after the other: cut the row where it goes in and where it comes out, join the two outer ends and the two inner ends. At each step take the row, and the signs, with the least loss
    A=places((n,)*3); I=np.linalg.inv(np.eye(n**3)+A); at=lambda v: int(v[0]*n*n+v[1]*n+v[2]); rows=[]; total=0; way=[0.]
    for i in range(3):
        for u in itertools.product(range(b),repeat=2): rows.append([at(u[:i]+(x,)+u[i:]) for x in (n-1,0,b-1,b)])
    def step(r): # out, in, in, out
        D=np.zeros((4,4,4)); a,c,d,e=r
        for k,(x,y) in enumerate(S2):
            for p,q,v in ((0,1,-A[a,c]),(2,3,-A[d,e]),(0,3,x),(2,1,y)): D[k,p,q]+=v; D[k,q,p]-=v
        w=np.linalg.det(np.eye(4)+I[np.ix_(r,r)]@D); k=int(np.argmax(w)); return float(w[k]),D[k]
    while rows:
        best=max(((step(r),r) for r in rows),key=lambda z:z[0][0]); (w,D),r=best; J=I[np.ix_(r,r)]; I=I-I[:,r]@np.linalg.solve(np.eye(4)+D@J,D@I[r]); A[np.ix_(r,r)]+=D; rows.remove(r); total+=math.log(w); way.append(total)
    return way
if __name__=='__main__':
    n=6; A=places((n,)*3); N=len(A); I=np.linalg.inv(np.eye(N)+A); L=[tuple(int(v) for v in x) for x in np.argwhere(np.triu(A)!=0)]; first=[(0,n*n),(0,n),(0,1)]; best=0; tried=0
    for a,b in first:
        for c,d in L:
            for c1,d1 in ((c,d),(d,c)):
                if len({a,b,c1,d1})==4 and not A[a,c1] and not A[b,d1]: tried+=1; best=max(best,many(I,[(a,b,A[a,b]),(c1,d1,A[c1,d1])],[(a,c1),(b,d1)],S2))
    print('1. changes of two links, all kinds :',tried,', the best one changes the logarithm by',round(math.log(best),3))
    a,b=first[0]; Z={a,b}
    for _ in range(2): Z|={int(j) for i in list(Z) for j in np.nonzero(A[i])[0]}
    near=[l for l in L if l[0] in Z and l[1] in Z and l!=(a,b)]; best=0; tried=0; rng=np.random.default_rng(19); pairs=[(x,y) for i,x in enumerate(near) for y in near[i+1:]]
    if len(pairs)>6000: pairs=[pairs[i] for i in rng.choice(len(pairs),6000,replace=False)]
    for x,y in pairs:
        for (c,d),(e,f) in itertools.product((x,x[::-1]),(y,y[::-1])):
            if len({a,b,c,d,e,f})<6: continue
            for new in (((a,d),(c,f),(e,b)),((a,c),(d,e),(f,b))):
                if any(A[p,q] for p,q in new): continue
                tried+=1; best=max(best,many(I,[(a,b,A[a,b]),(c,d,A[c,d]),(e,f,A[e,f])],list(new),S3))
    print('2. changes of three links, close by : links near',len(near),', tried',tried,', the best one changes the logarithm by',round(math.log(best),3))
    for n,bs in ((10,(2,4)),(12,(2,4)),(14,(2,4,6))):
        for b in bs: d,_,m=cut(n,b); g=b**3*(TOP-.9354); print('3. closed net of',n,': a block of',b,'by',b,'by',b,'cut out,',m,'rows joined across : in all',round(d,2),'; gain of the block',round(g,2),', so the scar costs about',round(g-d,2),', for each joined row',round((g-d)/m,3))
    for n in (10,12): w=path(n,4); k=int(np.argmin(w)); print('4. closed net of',n,': the block of 4 by 4 by 4 closed on itself, row by row : after 1, 2, 4, 8, 16, 24, 32, 40 and 48 rows',[round(w[i],2) for i in (1,2,4,8,16,24,32,40,48)],'; lowest',round(w[k],2),'after',k,'rows')

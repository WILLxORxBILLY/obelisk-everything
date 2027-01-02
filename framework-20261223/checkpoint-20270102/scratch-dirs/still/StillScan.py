"""A body that stands still (CHAIN step 262). Agent-written, Dec 31, 2026.
The law of step 258: links turn what is at their two ends, if the parts along the link add up to nothing; then each thing goes one link.
1. Heaps of nine things at chance on a place and its six neighbours, 60 beats. What falls apart into groups (things within 3 links), not all one way: how many of which size and speed (the mean way), in links a beat. Rows of links always in one order; the order turning round from beat to beat; an order by chance at each beat, and by chance whether the even or the odd links go first. What is slower than 0.8 is run on by itself for 300 beats more.
2. The one that stands still, and its turned and mirrored forms, in each order of the rows. 3. What one thing does that hits it. 4. How long it lasts in a crowd. 5. For four bodies: how often a thing is turned in a beat, and the parts of the ways along the links at their far ends, for each thing and beat, beside 1 - v^2 (SlowActs.lean). 6. Are there others at rest? All starts of two to six things on a place and its six neighbours. 7. What each body needs of the order."""
import numpy as np, itertools, collections
from multiprocessing import Pool
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0)            # way i along link j: +1, -1, or silent
T=[[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]
for j in range(3):                                            # the turn by w=W[j]: a goes to a - (a.w) w
    for i in range(6): assert W[T[j][i]]==(W[i][0]-sg(i,j)*W[j][0],W[i][1]-sg(i,j)*W[j][1])
def links(st,order=(0,1,2)):
    for j in order:
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st:
                k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return st
go=lambda st:{(x+W[i][0],y+W[i][1],i) for x,y,i in st}
width=lambda st:max(sq(a[0]-b[0],a[1]-b[1]) for a in st for b in st)**.5
def groups(s,r2=4):
    L=sorted(s); g=list(range(len(L)))
    for a in range(len(L)):
        for b in range(a):
            if sq(L[a][0]-L[b][0],L[a][1]-L[b][1])<=r2: p,q=g[a],g[b]; g=[q if z==p else z for z in g]
    return [ {L[a] for a in range(len(L)) if g[a]==z} for z in set(g)]
WX=np.array([w[0] for w in W]); WY=np.array([w[1] for w in W]); SG=np.array([[sg(i,j) for i in range(6)] for j in range(3)]); TT=np.array(T)
ORD=list(itertools.permutations((0,1,2)))
def every(s,far=5,most=400):
    """does s stay together whatever order the rows take at each beat? all states it can come to, up to a move by an even number of places"""
    def key(s): a=min(s); x,y=a[0]-a[0]%2,a[1]-a[1]%2; return frozenset((p-x,q-y,i) for p,q,i in s)
    seen={key(s)}; todo=[key(s)]
    while todo:
        z=set(todo.pop())
        for o in ORD:
            t=go(links(z,o))
            if width(t)>far: return None
            k=key(t)
            if k not in seen:
                seen.add(k); todo.append(k)
                if len(seen)>most: return None
    return len(seen)
cells=[(x,y,i) for x,y in [(0,0)]+W for i in range(6)]
def lk(st,order,F):
    for j in order:
        for par in (F[j],1-F[j]):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st: k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return st
def stay(x,y,i,seq,B,far=6,F=(0,0,0)):
    """which of these states are no wider than far after each of B beats, the rows in the orders seq by turns"""
    keep=np.arange(len(x))
    for t in range(B):
        for j in seq[t%len(seq)]:
            for par in (F[j],1-F[j]):
                e=((y if j==2 else x)-par)%2!=0; k=(x-e*W[j][0])*1000+(y-e*W[j][1]); s=((k[:,:,None]==k[:,None,:])*SG[j][i][:,None,:]).sum(2); i=np.where(s==0,TT[j][i],i)
        x=x+WX[i]; y=y+WY[i]; dx=x[:,:,None]-x[:,None,:]; dy=y[:,:,None]-y[:,None,:]; ok=(dx*dx-dx*dy+dy*dy).max((1,2))<=far*far; x,y,i,keep=x[ok],y[ok],i[ok],keep[ok]
    return keep
def part(a):
    n,first,seqs=a; q=np.array(list(itertools.combinations(range(first+1,42),n-1)),np.int64)
    if not len(q): return [[] for _ in seqs]
    q=np.column_stack([np.full(len(q),first),q]); C=np.array(cells); i=C[q,2]; z=(WX[i].sum(1)==0)&(WY[i].sum(1)==0); q=q[z]; R=[]
    for s in seqs:
        r=[]
        for a in range(0,len(q),20000):
            b=q[a:a+20000]; r+=[tuple(z) for z in b[stay(C[b,0],C[b,1],C[b,2],s,36)]]
        R.append(r)
    return R
def heaps(a):
    law,seed,N=a; n=9; rng=np.random.default_rng([262,law,seed]); pl=np.array([(0,0)]+W); q=np.argsort(rng.random((N,42)),1)[:,:n]; x=pl[q//6,0]; y=pl[q//6,1]; i=q%6
    for t in range(60):
        o=[(0,1,2),[(0,1,2),(1,2,0),(2,0,1)][t%3],tuple(rng.permutation(3))][law]; f=int(rng.integers(2)) if law==2 else 0
        for j in o:
            for par in (f,1-f):
                e=((y if j==2 else x)-par)%2!=0; k=(x-e*W[j][0])*1000+(y-e*W[j][1]); s=((k[:,:,None]==k[:,None,:])*SG[j][i][:,None,:]).sum(2); i=np.where(s==0,TT[j][i],i)
        x=x+WX[i]; y=y+WY[i]
    dx=x[:,:,None]-x[:,None,:]; dy=y[:,:,None]-y[:,None,:]; near=dx*dx-dx*dy+dy*dy<=9; lab=np.tile(np.arange(n),(N,1))
    for _ in range(n): lab=np.where(near,lab[:,None,:],n).min(2)
    same=lab[:,:,None]==lab[:,None,:]; k=same.sum(2); X=(same*WX[i][:,None,:]).sum(2); Y=(same*WY[i][:,None,:]).sum(2); mix=(same&(i[:,:,None]!=i[:,None,:])).any(2); v=np.sqrt(X*X-X*Y+Y*Y)/k; first=lab==np.arange(n)
    c=collections.Counter(zip(k[mix&first].tolist(),np.round(v[mix&first],3).tolist())); slow=[{(int(x[a,z]),int(y[a,z]),int(i[a,z])) for z in np.flatnonzero(lab[a]==b)} for a,b in np.argwhere(mix&first&(v<.8))]; return c,slow
L=24
def counted(st):
    """one beat of links; how many things are turned, and the parts of the ways along the links at their far ends"""
    m=far=0
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list); N=set()
            for z in st: b=(z[0],z[1]) if (z[c]-par)%2==0 else (z[0]-W[j][0],z[1]-W[j][1]); at[b].append(z)
            for b,g in at.items():
                t=sum(sg(z[2],j) for z in g)==0
                if t: m+=sum(sg(z[2],j)!=0 for z in g); far+=sum(sg(z[2],j) for z in g if (z[0],z[1])!=b)
                N|={(z[0],z[1],T[j][z[2]]) if t else z for z in g}
            st=N
    return st,m,far
def beatd(D):
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for z in D: g=(z[0],z[1]) if z[c]%2==par else ((z[0]-W[j][0])%L,(z[1]-W[j][1])%L); at[g].append(z)
            N=set()
            for g in at.values():
                turn=sum(sg(z[2],j) for z in g)==0
                N|={(z[0],z[1],T[j][z[2]]) if turn else z for z in g}
            D=N
    return {((x+W[i][0])%L,(y+W[i][1])%L,i) for (x,y,i) in D}
if __name__=='__main__':
    with Pool() as pool:
        for law,nm,B in ((0,'one order',40),(1,'an order that turns round',20),(2,'an order by chance',20)):
            R=pool.map(heaps,[(law,b,10000) for b in range(B)]); c=sum((z[0] for z in R),collections.Counter()); slow=[s for z in R for s in z[1]]
            print('1. %s, %d heaps: groups by (how many, speed): %s'%(nm,B*10000,', '.join('(%d, %.3f) %d'%(*k,v) for k,v in sorted(c.items()))))
            if slow and law==0:
                ok=0
                for s in slow:
                    t=s
                    for n in range(300): t=go(links(t))
                    ok+=t==s
                p=min(slow[0]); print('   slower than 0.8: %d, the same at the same place 300 beats later: %d; the first: %s'%(len(slow),ok,sorted((x-p[0],y-p[1],i) for x,y,i in slow[0])))
    s0={(0,0,0),(0,0,1),(0,-1,5),(-1,-1,3),(-1,-1,4),(-1,0,2)}
    print('2. the same after one beat:',go(links(s0))==s0,'; at the four kinds of place, by even and odd:',all((lambda s:go(links(s))==s)({(x+a,y+b,i) for x,y,i in s0}) for a in (0,1) for b in (0,1)))
    for o in itertools.permutations((0,1,2)):
        t=s0; n=0
        while n<200 and width(t)<=6: t=go(links(t,o)); n+=1
        print('   order of the rows',o,': stays' if t==s0 else ': wider than 6 links after %d beats'%n)
    rot=lambda s:{(x-y,x,(i+1)%6) for x,y,i in s}; mir=lambda s:{(y,x,(2-i)%6) for x,y,i in s}; R=[]
    for o in itertools.permutations((0,1,2)):
        n=[]
        for m in (0,1):
            z=mir(s0) if m else s0
            for a in range(6): n.append(sum((lambda q:go(links(q,o))==q)({(x+a,y+b,i) for x,y,i in z}) for a in (0,1) for b in (0,1))); z=rot(z)
        R.append(n)
    print('   turned by 60 degrees and mirrored it has 12 forms; how many stand still, by order of the rows:',[sum(k==4 for k in n) for n in R],'; each form for just one order:',all(sum(n[f]==4 for n in R)==1 for f in range(12)),'; as it is and turned, and mirrored:',[(sum(k==4 for k in n[:6]),sum(k==4 for k in n[6:])) for n in R])
    c=collections.Counter()
    for i in range(6):
        for x in range(-14,15):
            for y in range(-14,15):
                if not (100<=sq(x,y)<=121): continue
                # does it come near?
                near=min(sq(x+n*W[i][0]-p[0],y+n*W[i][1]-p[1]) for n in range(25) for p in s0)
                if near>1: continue
                s=set(s0)|{(x,y,i)}
                for n in range(60): s=go(links(s))
                G=groups(s); body=[g for g in G if len(g)==6 and sum(W[z[2]][0] for z in g)==0 and sum(W[z[2]][1] for z in g)==0]
                k=tuple(sorted((len(g),round(sq(sum(W[z[2]][0] for z in g),sum(W[z[2]][1] for z in g))**.5/len(g),2)) for g in G))
                kind='body stays at its place' if body and s0<=s else 'body stays, moved' if body else 'breaks into '+str(k); c[kind]+=1
    print('3. one thing sent at it, passing within a link of it if it went straight on, %d ways to do so:'%sum(c.values()),'; '.join('%d %s'%(v,k) for k,v in c.most_common()))
    rng=np.random.default_rng(3)
    b={(x+8,y+8,i) for x,y,i in s0}
    for d in (.003,.01,.03):
        lives=[]
        for run in range(60):
            D={(x,y,i) for x in range(L) for y in range(L) for i in range(6) if rng.random()<d and sq(x-8,y-8)>9}|b; t=0; gone=0
            while t<600:
                D=beatd(D); t+=1
                gone=0 if b<=D else gone+1
                if gone>=12: break
            lives.append(t-gone if gone>=12 else 600)
        print('4. in a crowd with things for each place %.3f, 60 runs of 600 beats at most: the body gone after %d beats in the middle one, %d in the last'%(6*d,np.median(lives),max(lives)))
    for nm,s in (('two',{(0,0,0),(0,0,1)}),('three',{(0,0,0),(0,0,1),(0,1,1)}),('five',{(0,0,0),(0,1,0),(0,1,1),(0,-1,0),(0,-1,1)}),('six at rest',{(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)})):
        n=len(s); v2=sq(sum(W[z[2]][0] for z in s),sum(W[z[2]][1] for z in s))/n**2; m=f=0; t=s
        for b in range(120): t,a,e=counted(t); t=go(t); m+=a; f+=e
        print('5. '+nm+': speed %.3f, turned %.4f times for each thing and beat, 2(1-v^2) = %.4f; far parts %.4f, 1-v^2 = %.4f'%(v2**.5,m/120/n,2*(1-v2),f/120/n,1-v2))
    seqs=[[ORD[0]],[(0,1,2),(1,2,0),(2,0,1)],[(0,1,2),(2,0,1),(1,2,0)],[(0,1,2),(2,1,0)],ORD,[(0,1,2),(1,2,0),(2,0,1),(2,1,0),(1,0,2),(0,2,1)]]
    with Pool() as pool: R=[(n,pool.map(part,[(n,f,seqs) for f in range(42)],1)) for n in (2,3,4,5,6)]
    for k,nm in enumerate(('one order','three orders by turns','the same the other way','there and back','all six by turns','all six in another round')):
        st={n:[z for r in q for z in r[k]] for n,q in R}; print('6. all starts on 7 places whose ways add up to nothing, %s: how many stay within 6 links for 36 beats, by how many things: %s%s'%(nm,{n:len(z) for n,z in st.items()},'; of these the body at rest, at one of its places: %d; whatever the order at each beat: %d'%(sum(any({(x-a,y-b,i) for x,y,i in s0}=={cells[c] for c in z} for a in (0,1,-1) for b in (0,1,-1)) for z in st[6]),sum(every({cells[c] for c in z}) is not None for n in st for z in st[n])) if k==0 else ''))
    rng=np.random.default_rng(0)
    for nm,s in (('two',{(0,0,0),(0,0,1)}),('three',{(0,0,0),(0,0,1),(0,1,1)}),('five',{(0,0,0),(0,1,0),(0,1,1),(0,-1,0),(0,-1,1)}),('six at rest',{(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)})):
        R=[]
        for rows,half in ((0,0),(1,0),(0,1),(1,1)):
            h=0
            for q in range(40):
                t=s
                for b in range(150):
                    t=go(lk(t,rng.permutation(3) if rows else (0,1,2),rng.integers(0,2,3) if half else (0,0,0)))
                    if width(t)>6: break
                else: h+=1
            R.append(h)
        k=every(s); print('7. %s: of 40 runs of 150 beats it holds in: always one order %d, the rows in an order by chance %d, by chance which links of a row go first %d, both by chance %d. States it can come to if the rows take any order: %s'%(nm,*R,k if k else 'without end'))

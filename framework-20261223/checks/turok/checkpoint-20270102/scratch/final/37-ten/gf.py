"""Three vectors at stage 2 (x.x <= 8), parts in which all three vectors hold a nonzero code word:
signed weight-4 word (length^2 2), signed weight-8 word (length^2 4), weight-4 word with one +-2 outside it (length^2 4).
For three code words the count depends only on the sizes of the regions of their Venn diagram and on where the 2s sit.
The whole table is a polynomial in P, Q, R (exponents = the three inner products x.y); it is evaluated exactly mod a prime
at random points.  A nonzero value proves a difference; zero at k points means equal, except with chance < (deg/p)^k."""
import numpy as np, itertools, random
p=(1<<61)-1
TAB=np.array([bin(i).count('1') for i in range(256)],np.uint8)
def pc(a): return TAB[np.ascontiguousarray(a,dtype=np.uint64).view(np.uint8)].reshape(a.shape+(8,)).sum(-1).astype(np.int64)
REG=[a for a in itertools.product((0,1),repeat=3)]
def triple_classes(W):        # ordered triples of words (array of uint64), key (w1,w2,w3,o12,o13,o23,t)
    w=pc(W); O=pc(W[:,None]&W[None]); H={}
    for i in range(len(W)):
        T=pc((W[i]&W)[:,None]&W[None])
        k=((((((w[i]*17+w[:,None])*17+w[None])*17+O[i][:,None])*17+O[i][None])*17+O)*17+T).ravel()
        u,c=np.unique(k,return_counts=True)
        for a,b in zip(u.tolist(),c.tolist()): H[a]=H.get(a,0)+b
    out={}
    for k,v in H.items():
        d=[]
        for _ in range(7): d.append(k%17); k//=17
        t,o23,o13,o12,w3,w2,w1=d; out[(w1,w2,w3,o12,o13,o23,t)]=v
    return out
def regions(key,N):
    w1,w2,w3,o12,o13,o23,t=key
    n={(1,1,1):t,(1,1,0):o12-t,(1,0,1):o13-t,(0,1,1):o23-t,(1,0,0):w1-o12-o13+t,(0,1,0):w2-o12-o23+t,(0,0,1):w3-o13-o23+t}
    n[(0,0,0)]=N-sum(n.values()); assert min(n.values())>=0; return n
def g(a,group,pt):            # sum over signs at one place: a = which words hold it, group = slots with a 2 here
    P,Q,R=pt; tot=0; slots=[j for j in range(3) if a[j] or j in group]
    for sg in itertools.product((-1,1),repeat=len(slots)):
        x=[0,0,0]
        for j,s in zip(slots,sg): x[j]=s*(2 if j in group else 1)
        tot+=pow(P,x[0]*x[1],p)*pow(Q,x[0]*x[2],p)*pow(R,x[1]*x[2],p)
    return tot%p
def set_partitions(s):
    s=list(s)
    if not s: yield []; return
    first,rest=s[0],s[1:]
    for part in set_partitions(rest):
        for i in range(len(part)): yield part[:i]+[[first]+part[i]]+part[i+1:]
        yield [[first]]+part
def value(n,marked,pt):       # marked: slots whose vector has one 2 outside its word
    total=0
    for assign in itertools.product(*[[a for a in REG if a[j]==0 and n[a]>0] for j in marked]):
        byreg={}
        for j,a in zip(marked,assign): byreg.setdefault(a,[]).append(j)
        prod=1
        for a in REG:
            js=byreg.get(a,[])
            if not js: prod=prod*pow(g(a,(),pt),n[a],p)%p; continue
            s=0
            for part in set_partitions(js):
                k=len(part)
                if k>n[a]: continue
                ff=1
                for i in range(k): ff*=n[a]-i
                term=ff*pow(g(a,(),pt),n[a]-k,p)
                for grp in part: term=term*g(a,tuple(grp),pt)%p
                s+=term
            prod=prod*(s%p)%p
        total+=prod
    return total%p
def tables(C,N,pt):          # {(len1,len2,len3): value} for the word-only parts
    out={}
    for key,cnt in C.items():
        n=regions(key,N); w=key[:3]
        choices=[[(0,2)] if wj==8 else [(0,1),(1,2)] for wj in w]          # (marked?, length^2): weight 8 -> signed; weight 4 -> signed or with a 2
        for ch in itertools.product(*choices):
            marked=[j for j in range(3) if w[j]==4 and ch[j][0]]
            lens=tuple(4 if (w[j]==8 or ch[j][0]) else 2 for j in range(3))
            out[lens]=(out.get(lens,0)+cnt*value(n,marked,pt))%p
    return out
def words(B,N):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=pc(D); return D[(w==4)|(w==8)]

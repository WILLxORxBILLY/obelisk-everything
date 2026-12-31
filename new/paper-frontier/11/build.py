from math import comb
from functools import lru_cache
import sys,time
from pathlib import Path
import lzma
sys.path.insert(0,str(Path(__file__).resolve().parent))
from tree import *
@lru_cache(None)
def vol(n,t):return sum(comb(n,i)for i in range(t+1))
@lru_cache(None)
def cap(k,c):
 # upper capacity for spent words, exact unconstrained splits through depth 9
 if not any(c): return 2**k
 w=2**k-sum(v*vol(k,i+1)for i,v in enumerate(c))
 if w<0:return -1
 if k==0:return 0
 if k>9:return w
 best=-1
 for part in it.product(*(range(n+1)for n in c)):
    other=tuple(a-b for a,b in zip(c,part))
    if part>other:continue
    def side(a,b):return cap(k-1,tuple(x+y for x,y in zip(a,b[1:]+(0,))))-b[0]
    x=side(part,other)
    if x>=0 and (y:=side(other,part))>=0:best=max(best,x+y)
    if best==w:return w
 return best
def run(r,t):
 B=banks(r);T=list(tests(r));M=matrix(r,B,T)
 k=next(k for k in range(1,30)if vol(k,t)*len(B)<=2**k)
 print('start',r,t,k,flush=True)
 hist=Counter()
 seen={}
 start=time.time()
 def visit(C,k):
    if len(C)<=1:return -1-C[0][0] if C else -1
    key=(tuple(C),k)
    if key in seen:return seen[key]
    w=sum(vol(k,l)for i,l in C)
    if w>2**k:return None
    A,U=zip(*C)
    if k<=9 and cap(k,tuple(U.count(j)for j in range(1,t+1)))<U.count(0):return None
    v=np.array([comb(k-1,l)for l in U],dtype=np.int32)
    for L in sorted({48,min(512,len(T)),len(T)}):
        V=M[A,:L]
        scores=abs((v @ V.astype(np.int32))*2-v.sum())
        for j0 in np.argsort(scores,kind='stable')[:min(48,L)]:
            j=int(j0)
            if scores[j]>2**k-w:break
            z=[]
            for d in range(2):
                S=[(i,l-(b!=d))for (i,l),b in zip(C,V[:,j].tolist()) if l>0 or b==d]
                a=visit(S,k-1)
                if a is None:break
                z.append(a)
            if len(z)==2:
                node=(j,*z);seen[key]=node
                hist[k]+=1
                if len(seen)%50000==0:print('progress',len(seen),round(time.time()-start),flush=True)
                return node
    seen[key]=None;return None
 R=visit([(i,t)for i in range(len(B))],k)
 print(bool(R),len(seen),hist,flush=True)
 assert R
 return R

if __name__=='__main__':
 r,t=map(int,sys.argv[1:])
 assert r in [6,8] and t in [1,2]
 b=json.dumps(run(r,t),separators=(',',':')).encode()
 print("bytes",len(b))
 out=Path(f"{r}/code{t}.xz")
 if out.exists():assert lzma.decompress(out.read_bytes())==b
 else:out.write_bytes(lzma.compress(b))

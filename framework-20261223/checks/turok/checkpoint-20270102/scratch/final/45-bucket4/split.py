"""Pairs (u, v) of weight-8 words with |u & v| = 4, by orbit size f under the swap group, and by the glue classes of u and v.
Per code: counts by f (mod 16, mod 8), and for f < 16 the class types (d10, d8, d8 kinds; number of nonzero d4 kinds; |free|)."""
import json, numpy as np, collections
from orbits16 import span, blocks_of
def run(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4]); A=D[w==8]
    O=np.bitwise_count(A[:,None]&A[None]); I,J=np.nonzero(O==4)
    blocks=sorted(bl,key=lambda b:(b[0],b[1])); free=[p for p in range(48) if all(p not in b[1] for b in blocks)]
    bit=lambda p:((A>>np.uint64(p))&np.uint64(1)).astype(np.int64)
    kind={}; logf=np.zeros(len(I),np.int64); d4nz=np.zeros(len(A),np.int64)
    for name,places,pairs in blocks:
        if name=='d4':
            x=[bit(q) for q in places]; s=sum(x); nz=(s!=0)&(s!=4); d4nz+=nz
            pat=sum(x[k]<<k for k in range(4)); els=[(0,1,2,3),(1,0,3,2),(2,3,0,1),(3,2,1,0)]
            fixes=np.array([[all(((y>>k)&1)==((y>>e[k])&1) for k in range(4)) for e in els] for y in range(16)])
            st=(fixes[pat[I]]&fixes[pat[J]]).sum(1); logf+=np.log2(4//st).astype(np.int64)
        else:
            k=len(pairs); even=np.all(np.stack([bit(p)==bit(q) for p,q in pairs]),axis=0)
            npairs=sum(bit(p)&bit(q) for p,q in pairs); snd=sum(bit(q) for p,q in pairs)
            kd=np.where(even,np.where(npairs%2==0,0,1),np.where(snd%2==0,2,3)); kind.setdefault(name,[]).append(kd)
            logf+=np.where((~even)[I]|(~even)[J],k-1,0)
    f=2**logf; fr=sum(bit(p) for p in free)
    byf=collections.Counter(f.tolist())
    names=lambda i:(['E0','E1','X0','X1'][kind['d10'][0][i]],)+tuple(['E0','E1','X0','X1'][kd[i]] for kd in kind['d8'])+(int(d4nz[i]),int(fr[i]))
    small=collections.Counter((names(i),names(j),int(fv)) for i,j,fv in zip(I,J,f) if fv<16)
    return int(len(I)),byf,small
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:20]
    with ProcessPoolExecutor(4) as ex: res=list(ex.map(run,codes))
    for t,byf,small in res[:6]:
        print('t = %d (mod 16: %d); pairs by orbit size f: %s'%(t,t%16,{k:(v, v%16) for k,v in sorted(byf.items())}))
    agg=collections.Counter(); 
    for _,_,s in res: agg.update(s)
    print('kinds of small-orbit pairs (u kind, v kind, f), with how many codes show them:')
    seen=collections.Counter(k for _,_,s in res for k in s)
    for k,n in sorted(seen.items(),key=lambda x:-agg[x[0]])[:14]: print('   %s  in %d codes, total pairs %d, mod 16 per code: %s'%(k,n,agg[k],sorted({s.get(k,0)%16 for _,_,s in res})))

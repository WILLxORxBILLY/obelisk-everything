"""For one code: the glue-class pairs (g, h) of the small-orbit pairs (f < 16), with counts by f; and the even classes."""
import json, numpy as np, collections, sys
from orbits16 import span, blocks_of
from split import run as _r
def detail(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4]); A=D[w==8]
    blocks=sorted(bl,key=lambda b:(b[0],b[1])); free=[p for p in range(48) if all(p not in b[1] for b in blocks)]
    bit=lambda X,p:((X>>np.uint64(p))&np.uint64(1)).astype(np.int64)
    def classes(X):
        cols=[]
        for name,places,pairs in blocks:
            if name=='d4':
                x=[bit(X,q) for q in places]; s=sum(x); cols.append(np.where((s==0)|(s==4),0,np.where(x[0]==x[1],1,np.where(x[0]==x[2],2,3))))
            else:
                even=np.all(np.stack([bit(X,p)==bit(X,q) for p,q in pairs]),axis=0); npairs=sum(bit(X,p)&bit(X,q) for p,q in pairs); snd=sum(bit(X,q) for p,q in pairs)
                cols.append(np.where(even,np.where(npairs%2==0,0,1),np.where(snd%2==0,2,3)))
        fr=sum(bit(X,p)<<i for i,p in enumerate(free)); key=np.zeros(len(X),np.int64)
        for c in cols: key=key*4+c
        return key*64+fr, cols
    key,cols=classes(A)
    O=np.bitwise_count(A[:,None]&A[None]); I,J=np.nonzero(O==4)
    names=[b[0] for b in blocks]
    def label(k):
        fr=k%64; k//=64; cl=[]
        for _ in blocks: cl.append(k%4); k//=4
        cl=cl[::-1]; return ''.join((['E0','E1','X0','X1'][c] if n!='d4' else str(c))+' ' for n,c in zip(names,cl))+'f%02x'%fr
    _,byf,_=_r(B)
    # orbit size per pair (reuse split logic quickly)
    import split
    res=collections.Counter()
    # recompute f
    logf=np.zeros(len(I),np.int64)
    for name,places,pairs in blocks:
        if name=='d4':
            x=[bit(A,q) for q in places]; pat=sum(x[k]<<k for k in range(4)); els=[(0,1,2,3),(1,0,3,2),(2,3,0,1),(3,2,1,0)]
            fixes=np.array([[all(((y>>k)&1)==((y>>e[k])&1) for k in range(4)) for e in els] for y in range(16)])
            st=(fixes[pat[I]]&fixes[pat[J]]).sum(1); logf+=np.log2(4//st).astype(np.int64)
        else:
            even=np.all(np.stack([bit(A,p)==bit(A,q) for p,q in pairs]),axis=0); logf+=np.where((~even)[I]|(~even)[J],len(pairs)-1,0)
    f=2**logf
    for i,j,fv in zip(I,J,f):
        if fv<16: res[(label(int(key[i])),label(int(key[j])),int(fv))]+=1
    print('blocks:',names)
    for k,v in sorted(res.items()): print('  %s | %s | f=%d : %d (mod 16: %d)'%(k[0],k[1],k[2],v,v%16))
codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10']
detail(codes[int(sys.argv[1]) if len(sys.argv)>1 else 0])

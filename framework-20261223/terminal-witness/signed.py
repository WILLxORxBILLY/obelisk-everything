"""The original eight to the gate and back, with signs. Agent-written, Jan 1, 2027 (chain step 298). Own code, whole numbers, no chance.
A signed thing is (grade, sign). Products of the eight residents are taken in order; each resident squares to -1. A hit: x_j becomes x_j times x_i. Undone: x_j times x_i undone. A silent write is lifted the same way (supplied)."""
import sys, itertools, collections, json, time
from multiprocessing import Pool
sys.path.insert(0,sys.argv[1] if len(sys.argv)>1 else '.')
from entry import B,H,HS,BANK,rels,support
par=lambda x:x.bit_count()&1
def table(tag,chi=1):
    R=BANK[tag]; co=[0]*256; hi=[0]*256; row=[sum((B[R[i]][R[j]] if i>j else chi if i==j else 0)<<j for j in range(8)) for i in range(8)]
    for m in range(256):
        g=0
        for i in range(8): g^=R[i]*(m>>i&1); hi[m]^=row[i]*(m>>i&1)
        co[g]=m
    return [[par(hi[co[a]]&co[b]) for b in range(256)] for a in range(256)]
C={(t,c):table(t,c) for t in 'EU' for c in (0,1)}
def mul(c,x,y): return x[0]^y[0],x[1]^y[1]^c[x[0]][y[0]]
def inv(c,x): return x[0],x[1]^c[x[0]][x[0]]
def words(X,ax):
    """all closed words: each of a,b,c,d twice, all hits, e silent after four"""
    a,b,cc,d,e=ax; out=[]
    def go(g,w,left):
        if len(w)==4 and B[e][g]: return
        if len(w)==8: out.append(w); return
        for i in range(4):
            if left[i] and B[ax[i]][g]: go(g^ax[i],w+(i,),left[:i]+(left[i]-1,)+left[i+1:])
    go(X,(),(2,2,2,2)); return out
RUN={ # separated: birth, silent, five hits; then the witness 128 times 36. shared: birth, silent, birth (the axis 99 from 67 and 32, 32 kept), four hits
 ('E','apart'):([('b',0,1),('s',6,8),('h',8,5),('h',0,1),('h',5,1),('h',1,2),('h',2,6),('b',7,6)],7,(6,1,8,5,2)),
 ('U','apart'):([('b',0,1),('s',6,8),('h',8,5),('h',5,3),('h',3,6),('h',0,1),('h',5,1),('b',7,6)],7,(6,1,8,5,3)),
 ('E','shared'):([('b',0,1),('s',6,8),('b',8,5),('h',0,1),('h',9,1),('h',1,2),('h',2,6)],5,(8,1,9,6,2)),
 ('U','shared'):([('b',0,1),('s',6,8),('b',8,5),('h',9,3),('h',3,6),('h',0,1),('h',9,1)],5,(8,1,9,6,3))}
def act(c,v,k,back=False):
    t,i,j=k
    if t=='b':
        if not back: assert B[v[i][0]][v[j][0]]; v.append(mul(c,v[i],v[j])); return True
        w=v.pop(); return w==mul(c,v[i],v[j])
    assert B[v[i][0]][v[j][0]]==(t=='h'); v[j]=mul(c,v[j],inv(c,v[i]) if back else v[i]); return True
def full(a):
    key,part=a; tag,kind=key; path,T,ax=RUN[key]; c=C[tag,1]; cnt=collections.Counter(); v0=[(g,0) for g in BANK[tag]]; v=list(v0)
    for k in path: act(c,v,k)
    X=v[T][0]; A=[v[i][0] for i in ax]; assert set(A)==HS and [B[h][X] for h in A]==[1,0,1,0,0]; ws=words(X,A); assert len(ws)==44
    strict=[w for w in ws if len(set(w[:4]))==4]; assert len(strict)==16; cnt['places']=len(v)
    for n,w in enumerate(ws):
        if n%4!=part: continue
        turned=sum(1 for i in range(8) for j in range(i+1,8) if w[i]>w[j])&1
        for signs in range(512):
            v=[(g,signs>>i&1) for i,g in enumerate(BANK[tag])]; start=list(v); first=signs>>8&1
            for q,k in enumerate(path):
                act(c,v,k)
                if q==0 and first: v[-1]=(v[-1][0],v[-1][1]^1)      # the first junction may be born with either sign: nobody is told which
            keep=list(v)
            for fault in (0,1):
                v=list(keep)
                for q,i in enumerate(w):
                    if q==4: assert not B[v[ax[4]][0]][v[T][0]]
                    assert B[v[ax[i]][0]][v[T][0]]; v[T]=mul(c,v[T],v[ax[i]])
                v[T]=(v[T][0],v[T][1]^fault); theta=v[T][1]^keep[T][1]; assert v[T][0]==keep[T][0] and theta==turned^fault and all(v[i]==keep[i] for i in range(len(v)) if i!=T)
                # the one reading: the child undone, times what its two parents make now
                i,j=next((i,j) for t,i,j in path if t=='b' and T in (i,j)); W=len(v)-1; r=mul(c,inv(c,v[W]),mul(c,v[i],v[j])); assert r[0]==0; cnt['reading right']+=r[1]==theta
                if r[1]:                                            # turn a minus back: two hits by a held charged thing that is other to the target
                    u=next(u for u in range(len(v)) if u!=T and B[v[u][0]][X] and c[v[u][0]][v[u][0]]); v[T]=mul(c,mul(c,v[T],v[u]),v[u]); cnt['turned back']+=1
                assert v==keep; ok=True
                for q in range(len(path)-1,-1,-1):
                    if q==0 and first: v[-1]=(v[-1][0],v[-1][1]^1)
                    ok&=act(c,v,path[q],True)
                assert ok and v==start; cnt['all eight back with their signs, both births closed']+=1
    return key,len(path),X,A,cnt
if __name__=='__main__':
    t=time.time(); tot={}
    with Pool(4) as P:
        for key,n,X,A,cnt in P.imap(full,[(k,p) for k in RUN for p in range(4)]): tot.setdefault(key,[n,X,A,collections.Counter()])[3].update(cnt)
    print('1. whole signed runs: 44 histories, 256 signs of the eight, either sign of the first child, last write true or false')
    for k,(n,X,A,cnt) in tot.items(): cnt['places']//=4; print('  ',*k,': actions of the opening',n,', whole run',2*n+8,', target',X,', axes',A,dict(cnt))
    print(round(time.time()-t,1),file=sys.stderr)

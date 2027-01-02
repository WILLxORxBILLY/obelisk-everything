"""From a list of glue codes (lines: A8, orbit size, classes), build each code as words of length 48, check it (doubly even,
self-dual, weight-4 words exactly the named blocks), recompute A8 and compute t (ordered pairs of weight-8 words sharing 4
places)."""
import sys, numpy as np, itertools, json
from classify3 import Pattern, E7C, E7D
def layout(name):
    blocks=name.split('+'); nf=48-sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks); P=Pattern(blocks,nf)
    offs=[]; off=0
    for b in blocks:
        n=7 if b=='e7' else 8 if b=='e8' else int(b[1:]); offs.append((b,off,n)); off+=n
    return P,offs,off
L7=[{0,1,3},{1,2,4},{2,3,5},{3,4,6},{4,5,0},{5,6,1},{6,0,2}]
def block_words(offs):
    ws=[]
    for b,o,n in offs:
        if b=='e7': ws+=[sum(1<<(o+i) for i in set(range(7))-l) for l in L7]
        elif b=='e8':
            for t in range(8):
                for A in itertools.combinations(range(1,8),2): ws.append(sum(1<<(o+(x^t)) for x in {0,A[0],A[1],A[0]^A[1]}))
        else:
            k=n//2; ws+=[sum(1<<(o+x) for x in (2*i,2*i+1,2*j,2*j+1)) for i,j in itertools.combinations(range(k),2)]
    return sorted(set(ws))
def rep_word(P,offs,foff,c):
    w=0; ps,s=P.parts(c); fi=0
    for b,o,n in offs:
        if b=='e8': continue
        kd=ps[fi][1]; fi+=1
        if b=='e7': w|=(0 if kd==0 else 127)<<o; continue
        k=n//2
        if kd==1: w|=3<<o
        elif kd==2: w|=sum(1<<(o+2*i) for i in range(k))
        elif kd==3: w|=sum(1<<(o+2*i) for i in range(k-1))|(1<<(o+2*(k-1)+1))
    for i in range(P.nf):
        if (s>>i)&1: w|=1<<(foff+i)
    return w
def span(B):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    return D
def check(name,classes):
    P,offs,foff=layout(name); T=block_words(offs)
    basis=[]; piv={}
    for c in classes:
        v=c
        while v and (h:=v.bit_length()) in piv: v^=piv[h]
        if v: piv[v.bit_length()]=v; basis.append(c)
    gens=T+[rep_word(P,offs,foff,c) for c in basis]
    rb={}
    for g in gens:
        v=g
        while v and (h:=v.bit_length()) in rb: v^=rb[h]
        if v: rb[v.bit_length()]=v
    D=span(list(rb.values())); w=np.bitwise_count(D)
    ok=len(rb)==24 and not (w%4).any() and sorted(int(x) for x in D[w==4])==T
    W=D[w==8]; t=0
    for i in range(0,len(W),2000): t+=int((np.bitwise_count(W[i:i+2000,None]&W[None])==4).sum())
    return ok,len(W),t
if __name__=='__main__':
    name,fn=sys.argv[1],sys.argv[2]
    for l in open(fn):
        x=l.split(); A8=int(x[0]); orb=int(x[1]); cls=list(map(int,x[2:]))
        ok,a8,t=check(name,cls)
        print(json.dumps({'A8_listed':A8,'orbit':orb,'valid':ok,'A8':a8,'t':t}),flush=True)

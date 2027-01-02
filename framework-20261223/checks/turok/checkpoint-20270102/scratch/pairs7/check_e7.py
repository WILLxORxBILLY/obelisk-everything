"""Check the e7 handling of classify3.py on real codes: read each real code's glue classes (same block layout as
build48.py), then model A8 and t against the direct counts."""
import json, numpy as np
from classify3 import Pattern, E7C, E7D
from bucket8 import kind_of
def classes_of(blocks,B):
    P=Pattern(blocks,48-sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks))
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    offs=[]; off=0
    for b in blocks:
        n=7 if b=='e7' else 8 if b=='e8' else int(b[1:]); offs.append((b,off,n)); off+=n
    vals=set()
    for x in D.tolist():
        v=0; fi=0
        for b,o,n in offs:
            part=(x>>o)&((1<<n)-1)
            if b=='e8': continue
            if b=='e7': kd=0 if part in E7C else (1 if part in E7D else None)
            else: kd=kind_of(part,n//2)
            assert kd is not None
            v|=kd<<P.fields[fi][1]; fi+=1
        v|=(x>>off)<<P.foff; vals.add(v)
    W=D[np.bitwise_count(D)==8]; t=int(sum((np.bitwise_count(W[i:i+2000,None]&W[None])==4).sum() for i in range(0,len(W),2000)))
    return P,vals,len(W),t
for l in open('pairs7.jsonl'):
    r=json.loads(l)
    if r['pattern']!='d4+d4+d8+e7+e7+e7+e7': continue
    P,C,A8,t=classes_of(r['pattern'].split('+'),r['basis'])
    mA8=sum(P.single(v).get(8,0) for v in C); mt=sum(P.joint(g,h) for g in C for h in C)
    print('glue classes %d; contains g1: %s; model (A8, t) = (%d, %d); direct (%d, %d); equal: %s'%(len(C),P.g1() in C,mA8,mt,A8,t,(mA8,mt)==(A8,t)))

"""Check exact tables against the mod-p fingerprints of fps.jsonl (all 120 codes) and against section 7t for the twins."""
import json, numpy as np, itertools
from exact import tables
from fp import PTS, PAT
p=(1<<61)-1
rows=[json.loads(l) for l in open('fps.jsonl')]; C=json.load(open('classes.json'))
def ev(T):
    out=[]
    for pt in PTS:
        acc={}
        for (l1,l2,l3,a,b,c),v in T.items(): acc[(l1,l2,l3)]=(acc.get((l1,l2,l3),0)+v*pow(pt[0],a,p)*pow(pt[1],b,p)*pow(pt[2],c,p))%p
        out+=[acc.get(k,0) for k in PAT]
    return out
ok=0; ex=[]
for r,c in zip(rows,C):
    T=tables({tuple(map(int,k.split(','))):v for k,v in c.items()},48); ok+=ev(T)==r['fp']; ex.append({','.join(map(str,k)):v for k,v in T.items()})
print('exact tables agree with the mod-p fingerprints: %d of %d codes'%(ok,len(rows)))
json.dump(ex,open('exact.json','w'))
from check16 import codes
from gf import words, triple_classes, pc
Bz=np.load('balance.npz'); kind_len={0:2,2:4,4:4}; good=True
for nm,W in codes.items():
    w=pc(W); T=tables(triple_classes(W[(w==4)|(w==8)]),16); ref={}
    for k1,k2,k3 in itertools.product((0,2,4),repeat=3):
        arr=Bz[nm][k1,k2,k3]
        for i,j,l in zip(*np.nonzero(arr)):
            key=(kind_len[k1],kind_len[k2],kind_len[k3],2*(int(i)-4),2*(int(j)-4),2*(int(l)-4)); ref[key]=ref.get(key,0)+int(arr[i,j,l])
    good&=(T=={k:v for k,v in ref.items() if v})
print('exact tables equal the section 7t tables for both twins: %s'%good)

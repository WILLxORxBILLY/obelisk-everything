"""Construct and verify uniform weighted covers by active triples only.
Rows are [x,y,z,twice_weight]. The total of twice_weight at each point is 2.
Divide each twice_weight by 2*s to obtain a probability, s=(4**m-1)/3.
"""
import json
from check import alternating as B, load, check

HALF=[
    [1,2,3], [1,6,7], [2,9,11], [3,13,14], [4,10,14],
    [4,11,15], [5,8,13], [5,9,12], [6,10,12], [7,8,15]
]

def extend(m, inactive):
    d=4**m
    check(inactive,m,0)
    f={0:0}
    for x,y,z in inactive:
        f[x]=y
        f[y]=z
        f[z]=x
    return [[d+x,2*d+f[x],3*d+(x^f[x]),2] for x in range(d)]

def check_cover(cover,m):
    s=(4**m-1)//3
    totals=[0]*(4**m)
    if len(cover)!=s+5: raise ValueError('size')
    for x,y,z,w in cover:
        if not (0<x<y<z<4**m and x^y==z and B(x,y)==1 and w in (1,2)):
            raise ValueError('invalid weighted line')
        for v in [x,y,z]:
            totals[v]+=w
    if totals!=[0]+[2]*(4**m-1):raise ValueError('unequal masses')
    print('PASS m=%d, %d active lines, %d unit lines, %d half lines'%(
        m,len(cover),sum(r[3]==2 for r in cover),sum(r[3]==1 for r in cover)))

def certificate():
    weights=[r+[1] for r in HALF]
    check_cover(weights,2)
    inactive4=[[1,4,5],[2,8,10],[3,12,15],[6,11,13],[7,9,14]]
    weights+=extend(2,inactive4)
    check_cover(weights,3)
    weights+=extend(3,load('W.json')['0'])
    check_cover(weights,4)
    return weights

if __name__=='__main__':
    with open('weighted.json','w') as f:
        json.dump(certificate(),f,indent=1)

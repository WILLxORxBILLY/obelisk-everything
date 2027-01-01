"""Exhaust the four F5 profiles, all record partitions and reusable directions."""
from pathlib import Path
import sys,itertools,json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'force-discovery'))
from discover import Core,classes,native,dump
if not __debug__:raise RuntimeError('assertions required')
H='model Origin {\n port [p,q]\n compare = [2,1]\n}\n'
def B(x,y):return ((x&1)&(y>>1))^((x>>1)&(y&1))
def main():
    V=range(4)
    R=sorted({tuple(classes(u)) for u in itertools.product(V,repeat=4)})
    assert len(R)==15
    valid=[];counts=[]
    for mask in range(8):
        A=[i for i in range(1,4) if mask>>(i-1)&1]
        ok=[r for r in R if all(not B(x,y) and all(r[x^a]==r[y^a] for a in A)
                      for x in V for y in V if r[x]==r[y])]
        counts.append(len(ok));valid.append(int(len(ok)==1))
        assert valid[-1]==int(mask.bit_count()>=2)
    src=H+''.join(f'read {a} = {[(i>>j)&1 for i in range(8)]}\n' for j,a in enumerate("uvw"))
    src+=f'read forced = {valid}\n'+'''read zero = other(u,u)
read both = change(u,v)
refute covers([u,v],forced)
refute covers([v,w],forced)
refute covers([w,u],forced)
prove force(zero,0,forced,"free")
prove force(both,1,forced,1)
prove covers([u,v,w],forced)
law = derive([u,v,w],forced)
prove derive([u,v,w],forced)
'''
    law=native('Fusion',src)['values']['law']['expr']
    core=Core()
    invalid=[(x,y) for x in V for y in V if x!=y]
    rows=[(x,y) for x,y in invalid if not B(x,y)]
    rec=core('directions',records=[0]*len(rows),targets=list(range(len(rows))),
             probes=[[B(x^i,y^i) for x,y in rows] for i in range(1,4)])
    # Ordered pairs cannot be distinguished by symmetric comparisons.
    assert not rec['repair']['sufficient']
    cols=[[B(x^i,y^i) for x,y in rows] for i in range(1,4)]
    r=core('separate',records=[0]*(len(rows)+1),targets=[0]+[1]*len(rows),
             probes=[[0]+p for p in cols])['repair']
    assert r['minimum']==2 and r['optimal_count']==3
    core.close()
    dump('result.json',dict(counts=counts,forced=valid,law=law,repair=r))
    print(counts,r['minimum'],r['optimal_count'])
if __name__=='__main__':main()

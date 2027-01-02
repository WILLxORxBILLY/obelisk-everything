"""The very same ring with the independent program register feeding back the data."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from ring import *
def load(z,feedback):
    k='H--';mem=[z&3,feedback,0];q=z>>2
    row=[]
    for i in [2,1,0]:
        row.append(tag('W',i%2,mem[i],q))
        (d,q),=[(a,b)for a,b in product(range(4),repeat=2)if logic(k[i],a,b)==(mem[i],q)]
    return row[::-1]
def inspect(z,feedback):
    k='H--';X=load(z,feedback);old=X.copy()
    hist=[];tr=[];seen=set()
    while tuple(X)not in seen:
        hist.append(z)
        assert X==[(t,p^(len(hist)%2==0),d,c) for t,p,d,c in load(z,feedback)]
        y=(A,C)[z>>3][z&7]
        z=y+8*((z>>3)^(feedback*(y>>2)))
        for _ in range(18):
            snap=tuple(X)
            assert snap not in seen
            seen.add(snap)
            i,u=step(k,X)
            tr.append([[ix[v]for v in snap],i,u])
    assert X==old
    return hist,tr
def main():
    for mode in (0,1):
        joint=set()
        for z in range(16):
            h,T=inspect(z,mode)
            joint.update(tuple(v)for v,i,u in T)
        assert len(joint)==576
        h,T=inspect(5,mode)
        print('feedback',mode,'physical period',len(T),'seams',h,'opcodes',''.join(str(z>>3)for z in h))
        if mode:assert h==[5,12,6,15,11,7,14,9,8]*2
    print('PASS all 16 processor + bus states at both relay settings')
if __name__=='__main__':main()

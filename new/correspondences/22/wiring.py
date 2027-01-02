from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from control import *
def partitions(n):
    if n==0:
        yield ()
        return
    bit=1<<(n-1)
    for p in partitions(n-1):
        yield p+(bit,)
        for i,x in enumerate(p):
            yield p[:i]+(x|bit,)+p[i+1:]
def can(p,a):
    return any(all(parity(x&y)==0 for x in p) for y in [a,1023^a])
def audit():
    n=0;hist=Counter()
    for p in partitions(10):
        n+=1
        r=10-len(p)-int(all(not parity(x) for x in p))
        B=[x for x in p if not parity(x)]
        yes=r==8 or (r==7 and any(x in (384,639)for x in B))
        for f in [F,G]:
            assert all(can(p,combine(a,f))for a in S)==yes
        if yes:hist[r,tuple(sorted(x.bit_count()for x in p))]+=1
    print(n,'partitions',sorted(hist.items()))
def path(p,s):
    positions=sorted(p.index(int(i)) for i in s)
    return [str(p[k])+str(p[k+1]) for a,b in zip(positions[::2],positions[1::2])for k in range(a,b)]
def bill(p):
    return [path(p,s)for s in ('02','04','01','05','36','56','35')]+[path(p,'0135')+['78']]
def main():
    audit()
    cost,p=min(((max(t),sum(t)),p) for p in permutations(range(7)) if (t:=list(map(len,bill(p)))))
    print('best path',cost,p,bill(p))
    assert cost==(3,13)
    rim=p+(7,8,9)
    links=[(1<<a)|(1<<b)for a,b in zip(rim,rim[1:]+rim[:1])]
    base=links[:6]+[links[7]]
    def image(edges):
        return {min(x,1023^x)for i in range(1<<len(edges))if (x:=combine(i,edges))>=0}
    assert len(image(base))==128
    for f in [F,G]:
        panel=[combine(a,f)for a in S]
        assert image(panel)==image(base)
        for a in S:
            w=next(i for i in range(128)if combine(i,base)==combine(a,f))
            assert w.bit_count()<=3
        assert all(not q0 for q0 in [parity(x&384)for x in base])
    for i in [6,8,9]:
        r=len(image(base+[links[i]]))
        assert r==(128 if i==9 else 256)
        print('add',rim[i],rim[(i+1)%10],r,'grades')
if __name__=='__main__':main()

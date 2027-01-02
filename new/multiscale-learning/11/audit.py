"""Independent Python check of control placement, useful challenges and failures."""
from machine import encode,decode,P
import csv,json,random
from native import grade,bil
def read():
    with open('pins.csv') as f:
        return [tuple(map(int,line)) for line in list(csv.reader(f))[1:]]
def track(seed,rows,defect=None):
    state=[(encode[v]>>i)&1 for v in seed for i in range(8)]
    hits=[];ports=[]
    for k in range(54):
        active=[]
        for r,a,b,c,x,y in rows:
            if k not in [x,y] or defect in [(r,'lift'),(r,k)]:continue
            if (state[a]%2 or defect==(r,'left')) and (state[b]%2 or defect==(r,'right')):
                active.append(c)
        for i in active:state[i]+=1
        hits.append(active)
        if (k+1)%18==0:
            ports.append([decode[sum((state[i+j]%2)<<j for j in range(8))] for i in (0,8,16)])
    return ports,hits
def ref(g):
    out=[]
    for i in range(3):
        g=grade(g,(i,(i+1)%3))
        out.append(list(g))
    return out
def main():
    rows=read()
    assert all(bil(x,y)==(j==i^1) for i,x in enumerate(P) for j,y in enumerate(P))
    assert len(set(encode))==256
    faults={(i,k) for i,a,b,c,x,y in rows for k in ['left','right','lift',x,y]}
    rng=random.Random(5448)
    tests=[];cases=[];remaining=sorted(faults,key=str)
    for _ in range(128):
        g=[rng.randrange(256) for _ in range(3)]
        e=ref(g)
        assert track(g,rows)[0]==e
        cases.append(g)
        tests.append({f for f in remaining if track(g,rows,f)[0]!=e})
        if len(set.union(*tests))==len(remaining):break
    selected=[]
    while faults:
        index=max(range(len(tests)),key=lambda j:len(tests[j]&faults))
        detects=tests[index]&faults
        assert detects
        selected.append([cases[index],ref(cases[index]),len(detects)])
        faults-=detects
    # Full pair challenge under both possible initial values of the borrowed position.
    bad=0
    for a in range(256):
        for b in range(256):
            d=bil(a,b)
            x,y=encode[a],encode[b]
            q=sum(((x>>i)&1)*((y>>(i^1))&1) for i in range(8))%2
            assert q==d
            for c in (0,1):
                z=y;u=c
                for _ in range(2):
                    u^=sum(((x>>i)&1)*((z>>(i^1))&1) for i in range(8))%2
                    z^=u*x
                assert u==c and decode[z]==(b^(a*d))
                bad+=decode[y^((q^c)*x)]!=(b^(a*d))
    # Loss from observing complete internal comparison record only
    triple_counts=[256*256*256-7*255*128*64]+[255*128*64]*7
    return dict(omissions=len(remaining),challenges=selected,one_block_wrong=bad,
                pair_and_borrow=131072,internal_fibers=triple_counts)
if __name__=='__main__':print(json.dumps(main(),indent=1))

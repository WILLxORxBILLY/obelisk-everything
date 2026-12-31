"""Four promised oracles from the installed positive population."""
import sys
sys.path.insert(0,'../../resident/native')
from echo import *
from itertools import product
F=[E,U,[1,2,8,11,31,47,52,59],[1,2,4,7,31,47,55,56]]
IDS=[0,75,656,800]
def D(x,y):return (x&y).bit_count()%2
def op(i,a,w):return total(v for v in F[i] if D(a,v)&D(w,v))
A=(57,17,[11])
B=(53,20,[7])
C=(22,59,[35])
S=(22,59,[15,35])

def chain(i,j,t):
    x,y,z=t
    a=op(i,x,y);r=op(j,x,a)
    assert all(q(I[k])for k in (x,y,*z))
    for w in (y,a):assert not b(I[x],I[w]) and not b(x,I[w])
    return dict(x=x,y=y,z=z,selector=I[x],firstLaunch=I[y],secondLaunch=I[a],
                readers=[I[u] for u in z],first=a,second=r,
                firstBits=[D(u,a)for u in z],secondBits=[D(u,r)for u in z])

if __name__=='__main__':
    from itertools import combinations
    for i in range(4):
        assert all(q(v) and v.bit_count()%2 for v in F[i])
        assert all(op(i,63,y)==y and op(i,y,y)==y for y in range(64))
        d=sum((op(i,a,op(i,a,y))!=op(i,a,y))for a,y in product(range(64),repeat=2))
        assert d==[0,0,1728,1728][i]
        hits=sum((op(i,a,op(i,a,y))!=op(i,a,y))for a in E for y in range(64))
        assert hits==0
        p=sum(1<<k for k,(x,y,z) in enumerate(combinations(E[:5],3)) if D(op(i,x,y),z))
        assert IDS[i]==p
    records={}
    for i,j in product(range(4),repeat=2):
        meta=[chain(i,j,t) for t in [A,B,C,S]]
        f,g,h,r=meta
        code=[[1,1],[0,0],[0,1],[1,0]]
        assert [f['firstBits'][0],g['firstBits'][0]]==code[i]
        assert [f['secondBits'][0],g['secondBits'][0]]==code[j]
        assert (r['firstBits']==r['secondBits'])==(i==j<2)
        assert r['firstBits']==[[1,1],[1,0],[0,1],[0,0]][i]
        if i>=2:assert h['firstBits']!=h['secondBits']
        records[str(i)+str(j)]=meta
    data=json.dumps(records,separators=(',',':'),sort_keys=True)+'\n'
    if '--record' in sys.argv:Path('chains.json').write_text(data)
    assert Path('chains.json').read_text()==data
    print('IDs, calibration, 27/64 mismatch rate on both excess lists and all 16 orderings verified.')

# Outside the four-product promise use exact abstract multiplication alone.
def wider():
    from itertools import combinations
    triples=[tuple(v)+(32,) for v in combinations(E[:5],3)]
    def multiply(code,x,y):
        return (x&y)^total(h for k,t in enumerate(triples) if code>>k&1
                        for r,s,h in permutations(t,3) if r&x and s&y)
    for tests,count in [([S],512),([A,B,C],384)]:
        accepted=[]
        for code in range(1024):
            u=[];v=[]
            for x,y,z in tests:
                m=multiply(code,x,y);n=multiply(code,x,m)
                u.extend(D(m,j) for j in z);v.extend(D(n,j) for j in z)
            if u==v:accepted.append(code)
        assert len(accepted)==count and set(accepted).intersection(IDS)=={0,75}
        print(len(accepted),'abstract calibrated stationary acceptances without the four-list restriction, including 32 frames.')
if __name__=='__main__':wider()

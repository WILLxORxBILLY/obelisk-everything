"""Report 19. Verify individual circuits, lower-bound certificates and menu join."""
from pathlib import Path
from itertools import combinations
from functools import lru_cache,reduce
from operator import xor
from collections import Counter
import json,sys,tempfile,subprocess
here=Path(__file__).resolve().parent
data=json.loads((here.parent/'origin.json').read_text())
records=data['records']
programs=json.loads((here/'circuits.json').read_text())
full=2**64-1
def dot(x,y):return (x&y).bit_count()&1
def col(i,b=1):
    return sum(dot(v,b)<<x for x,v in enumerate(records[i-1]['labels']))
def bitset(y):return [x for x in range(64) if y>>x&1]
axis=[sum((x>>j&1)<<x for x in range(64))for j in range(6)]
def span(A):
    V=[0]
    for x in A:V+=[x^v for v in V]
    return V
def ev(B,t):
    assert 0<=t<1<<len(B)
    return reduce(xor,(a for j,a in enumerate(B) if t>>j&1),0)
def wires(g):
    B=axis+[full]
    for a,b in g:B.append(ev(B,a)&ev(B,b))
    return B
def basis(B):
    p={}
    for v in B:
        while v:
            i=v.bit_length()-1
            if i not in p:p[i]=v;break
            v^=p[i]
    for i in sorted(p):
        for j in p:
            if j>i and p[j]>>i&1:p[j]^=p[i]
    return tuple(sorted(p.values()))
def anf(y):
    for j,A in enumerate(axis):y^=(y<<(1<<j))&A
    return y
def deg(y):return max((e.bit_count()for e in bitset(anf(y))),default=0)
def wal(y):return [64-2*(x^y).bit_count()for x in span(axis)]
def check():
    assert set(data['X'])==set(range(64)) and len(data['X'])==512
    assert set(programs)==set(map(str,range(1,18)))
    total=0;flipped=0;rows=[];Y=[]
    for i in range(1,18):
        p=programs[str(i)]
        g=p['gates'];out=p['out']
        B=wires(g)
        truth=[ev(B,m)for m in out]
        assert truth==[col(i,1<<j)for j in range(len(out))]
        labels=records[i-1]['labels']
        got=[sum(((y>>x)&1)<<j for j,y in enumerate(truth))for x in range(64)]
        assert got==labels
        assert all(got[x]==labels[x]for x in data['X'])
        for j in range(len(g)):
            R=g[:];R[j]=[0,0]
            assert any(ev(wires(R),m)!=y for m,y in zip(out,truth)),(i,j)
            flipped+=1
        total+=len(g)
        Y+=truth
        ds=list(map(deg,truth))
        lb=max(d-1 for d in ds)
        # Walsh divisibility of k-product circuits.
        lowbit=min(abs(w)&-abs(w)for y in truth for w in wal(y)if w)
        lb=max(lb,7-lowbit.bit_length())
        if i==11:lb=max(lb,5)
        if i==1:lb=max(lb,6)
        if i in [9,10,12,13,14,15]:lb=max(lb,6)
        assert lb<=len(g)
        rows.append(dict(id=i,lower=lb,upper=len(g),degrees=ds))
    assert len(basis(axis+Y))==6+11
    assert sum(row['lower']==row['upper']for row in rows)==12
    print('records: (id, lower, upper)',[(r['id'],r['lower'],r['upper'])for r in rows])
    print('total written products',total,'individual product omissions detected',flipped)
    print('joint output rank beyond affine',len(basis(axis+Y))-6)
    for i in [8,11]:
        w=wal(col(i))
        assert w[0]==-36 and max(map(abs,w[1:]))<36
        assert all(len({((col(i)>>x)^(col(i)>>(x^v)))&1 for x in range(64)})==2 for v in range(1,64))
        print('coarsening',i,sorted(Counter(map(abs,w)).items()))
    s=json.dumps(rows,indent=2)+'\n'
    if '--write' in sys.argv:(here/'bounds.json').write_text(s)
    assert s==(here/'bounds.json').read_text()

@lru_cache(None)
def shape(z):
    pts=bitset(z)
    assert len(pts)==14
    m=Counter(x^y for x in pts for y in pts)
    c,=[x for x in pts if sum(m[x^y]==6 for y in pts)==12]
    u,=[x for x in pts if sum(m[x^y]==2 for y in pts)==13]
    nodes=[x for x in pts if x not in (c,u)]
    g=[x for x in nodes if x==nodes[0] or m[nodes[0]^x]==6]
    t=[x for x in nodes if x not in g]
    assert len(g)==len(t)==6
    assert all((m[x^y]==6)==((x in g)==(y in g))for x,y in combinations(nodes,2))
    def triples(group):
        words=[v^c for v in group]
        rest=set(span(words))-set(words)-{0}
        d,=rest
        return [[d,x,y]for x in words for y in words if y not in (x,d^x)]
    A,B=triples(g),triples(t)
    assert len(A)==len(B)==24 and len(set(span(A[0]+B[0])))==64
    assert (u^c)==A[0][0]^B[0][0]
    return A,B,c
def maps(H,G):
    A,B,c=shape(H)
    U,V,d=shape(G)
    inv={x^c:i for i,x in enumerate(span(A[0]+B[0]))}
    for a in U:
        for b in V:
            for t in (a+b,b+a):
                P=span(t)
                p=[P[inv[x]]^d for x in range(64)]
                # p is affine and p^-1(G)=H. Encode the six coordinate forms.
                yield [((p[0]>>j&1)<<6)|sum(((p[1<<i]^p[0])>>j&1)<<i for i in range(6))for j in range(6)]
def aligned(lines):
    H=full^col(8)
    actions=list(maps(H,H));assert len(set(map(tuple,actions)))==1152
    seen=set();orbits=0
    for line in lines:
        G,out,*pairs=map(int,line.split())
        w=next(maps(H,G))
        g=[ev(w,x&63)^((x&~63)<<1) for x in pairs]
        B=wires(list(zip(*[iter(g)]*2)))
        k=basis(B)
        if k in seen:continue
        assert len(k)==11 and basis(B+[H])==k
        orbits+=1
        for p in actions:
            q=[ev(p,x&63)^(x&~63)for x in g]
            B=wires(list(zip(*[iter(q)]*2)))
            k=basis(B)
            if k not in seen:
                seen.add(k);yield q
    assert len(seen)==1066 and orbits==22
    print('automorphisms',len(actions),'wire-space orbits',orbits)
def three_parallel():
    H=col(1)
    assert H==col(17) and set(map(abs,wal(H)))=={8} and col(1,2).bit_count()==17
    lin=span(axis)
    def high(q):
        return sum(1<<i for i in bitset(anf(q))if i.bit_count()>=2)
    products={high(lin[i]&lin[j]):(i,j)for i,j in combinations(range(1,64),2)if j<(i^j)}
    assert len(products)==651
    h=high(H)
    for a,b in combinations(sorted(products),2):
        c=h^a^b
        if b<c and c in products:yield (*products[a],*products[b],*products[c])

def exhaust():
    if not __debug__:raise ValueError('Assertions required')
    with tempfile.TemporaryDirectory()as folder:
        exe=str(Path(folder)/'audit')
        subprocess.run(['g++','-std=c++17','-O3','-march=native','-Wall','-Werror',str(here/'screens.cpp'),'-o',exe],check=True)
        ins=' '.join(str(col(i))for i in [8,11,9,10])+'\n'
        r=subprocess.run([exe],input=ins,text=True,capture_output=True,check=True)
        print(r.stderr.strip())
        triples=list(three_parallel())
        assert len(triples)==1120
        one=' '.join(str(x)for x in [col(1),0,col(1,2),0])+'\n'+'\n'.join(' '.join(map(str,t))for t in triples)
        print(subprocess.run([exe,'one'],input=one,text=True,capture_output=True,check=True).stdout.strip())
        rows=[' '.join(map(str,a))for a in aligned(r.stdout.splitlines())]
        s=subprocess.run([exe,'extensions'],input=ins+'\n'.join(rows),text=True,capture_output=True,check=True)
        print(s.stdout.strip())
        subprocess.run(["g++","-std=c++17","-O3","-march=native","-Wall","-Werror",str(here/"joint.cpp"),"-o",exe],check=True)
        targets=" ".join(str(col(i,j))for i in range(1,18)for j in [1,2])
        result=subprocess.run([exe],input=targets,text=True,capture_output=True,check=True)
        print(result.stdout.strip())

if __name__=='__main__':
    check()
    exhaust()
    print('PASS')

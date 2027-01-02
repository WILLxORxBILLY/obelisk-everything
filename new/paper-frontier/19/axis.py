"""Reconstruct the genuine transitions and check every hypothesis in Axis.md."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'18'))
from arena import *
os.chdir(Path(__file__).resolve().parent)
assert __debug__
def lookup(A):
 return {parity(x):len(x) for n in range(3) for x in C(A,n)}
A0,C0=lookup(BB),lookup(HH)
kind={x^y:(a,b0)for x,a in A0.items()for y,b0 in C0.items()}
assert len(kind)==256
def actor(i):return E[i][0]^E[i][1]
active=set(range(len(E)))-dead
base={i for i,(t,u)in enumerate(E) if kind[t]==kind[u]==(2,2)}
grid={i for i in base if kind[actor(i)]!=(1,2)}
mixed=base-grid
assert (len(base),len(grid),len(mixed))==(1500,600,900)
def close(initial):
 used=set(initial)
 sizes=[]
 while True:
    new=set()
    for f in F:
        k={i for i,s in f}-used
        if len(k)==1:new|=k
    if not new:return used,sizes
    sizes.append(len(new));used.update(new)
def exterior(omitted):
 allowed={i for i in active if actor(i)not in omitted}
 start=base&allowed
 hit={t for i in start for t in E[i]}
 assert len(hit)==100
 branches=[]
 while len(hit)<135:
    i=next(i for i in sorted(allowed) if len(hit.intersection(E[i]))==1)
    hit.update(E[i]);branches.append(i)
 result,sizes=close(start|set(branches))
 assert result==allowed
 eq=[f for f in F if all(i in allowed for i,s in f)]
 rows=[sum(1<<i for i,s in f)for f in eq]
 cols=[sum(1<<i for i in allowed if t in E[i])for t in hit]
 cols.extend(sum(1<<i for i in allowed if actor(i)==x)for x in set(U)-omitted)
 n=len(allowed)-rank(rows)-134
 assert n==rank(cols)-134==62-len(omitted)
 return [len(allowed),len(eq),n,sizes,branches]
def pencil(i):
 return {i^h^k for h,k in C(HH,2)}
def check_slide():
 # Test all 900 internal bridges at their actual start grades, in both directions.
 total=0
 for e in mixed:
    for t in E[e]:
        i,j,k=next((x,y,z)for x in BB for y,z in C(HH,2)if x^y^z==actor(e))
        a,b=next((a,b)for a in A0 for b in C0 if a^b==t)
        assert A0[a]==C0[b]==2 and A0[a^i]==C0[b^j^k]==2
        for block,removed in [(BB,{i}),(HH,{j,k})]:
            for letters in C([x for x in block if x not in removed],3):
                tri=tuple(sorted(x^y for x,y in C(letters,2)))
                assert all(edge(x,actor(e))in Pset for x in tri)
                for v0 in (t,t^actor(e)):
                    assert v0 in paths[tri] and all(h in grid for h,s in paths[tri][v0])
                total+=1
 return total
def period():
 # The ten particle triangles carry all six free periods. Holes agree.
 G0=sorted(grid)
 tree0=tree([E[i]for i in G0])[0]
 Z0=upper([1<<G0[i]for i in tree0]+[sum(1<<i for i,s in f)for f in F if all(i in grid for i,s in f)])
 def reduce(x):
    for i in sorted(Z0,reverse=True):
        if x>>i&1:x^=Z0[i]
    return x
 def triads(A):
    d=[]
    for letters in C(A,3):
        a=tuple(sorted(x^y for x,y in C(letters,2)))
        l={reduce(sum(1<<i for i,s in f)) for f in paths[a].values() if all(i in grid for i,s in f)}
        assert len(l)==2
        d.append(sorted(l))
    return d
 # The two classes differ by the half-boundary. Killing this class identifies them.
 vectors=[]
 for A in [BB,HH]:
    d=triads(A)
    z,={x^y for x,y in d}
    c=collections.Counter()
    b0=HH if A==BB else BB
    hold=b0[0]^b0[1]
    pairs={x^y^hold for x,y in C(A,2)}
    for f in F:
        if all(set(E[i])<=pairs for i,s in f):
            for i,s in f:c[i]+=s
    assert len(c)==30 and reduce(sum(1<<i for i,u in c.items()if u))==z
    assert z
    v=[min(x,x^z) for x,y in d]
    assert rank(v)==6 and rank(v+[z])==7
    assert all(parity(x for x,t in zip(v,C(A,3))if i not in t)==0 for i in A)
    vectors+=v+[z]
 assert rank(vectors)==14
def calibration():
 a=[6,33,38,37,36];b=[9,18,115,143,231]
 def actors(A):return {x^y for x,y in C(A,2)}
 for x in [a,b,BB,HH]:
    assert not parity(x) and rank(x)==4 and all(not Q(v)for v in x)
    assert all(B[u][v]for u,v in C(x,2))
 assert all(not B[x][y]for x in a for y in b)
 # Unique linear extension in these ordered frames.
 R=elimination(a+b)
 phi=[parity((BB+HH)[i]for i in bits(decompose(R,v)))for v in range(256)]
 assert all(Q(phi[x])==Q(x)and all(B[phi[x]][phi[y]]==B[x][y]for y in range(256))for x in range(256))
 def census(a,b):
    m,n=actors(a),actors(b)
    return len(m&set(U)),len(n&set(U)),sum(edge(x,y)in Pset for x in m for y in n)
 return census(a,b),census(BB,HH),[phi[1<<i]for i in range(8)]
def test():
 print('peer, mounted, basis images',calibration())
 print('directed slides',check_slide())
 for i in BB:assert not any(edge(x,y)in Pset for x,y in C(pencil(i),2))
 for i in [None]+BB+list(C(BB,2)):
    d=exterior(set()if i is None else (set.union(*(pencil(j) for j in i)) if type(i)==tuple else pencil(i)))
    print('omission, active, faces, periods, parallel closure',i,*d[:4])
if __name__=='__main__':test();period()

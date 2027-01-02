"""Synthesize one global alternating comparison form. Verify the actual turn graph."""
import hashlib,sys,runpy
from pathlib import Path
d=runpy.run_path('trace.py')
globals().update({k:v for k,v in d.items() if not k.startswith('_')})
rows=[8,16,32,1,2,4]
def axis():
    n=len(rows);rows.append(0);return n
def setpair(u,v,b):
    if b:
        assert u!=v
        rows[u]|=1<<v;rows[v]|=1<<u
def clique(labels):
    C={v:axis()for v in labels}
    mask=sum(1<<i for i in C.values())
    for i in C.values():rows[i]=mask^(1<<i)
    return C
G=[clique(range(4))for _ in range(9)]
F=[clique(range(4))for _ in range(9)]
M=[axis()for _ in range(9)]
C=[clique(sites[i==0][0])for i in range(3)]
empty=[(1<<m)|(8<<(k%3))for k,m in enumerate(M)]
def linear(u,v):
    for i in range(6):setpair(u,i,pair(v,1<<i))
for k in range(9):
    for name,B in [('G',G[k]),('F',F[k])]:
        for t,(a,b)in enumerate(offsets(name,k%3)):
            linear(B[t],a)
            setpair(B[t],M[k],b^pair(a,8<<(k%3)))
for i in range(3):
    first=i==0
    tags,A,bit=sites[first]
    for s,u in C[i].items():
        ph,R,kind,b,j=tags[s]
        prev=sites[(i-1)%3==0][0]
        for y,v in C[i-1].items():
            mask=y[3] if y[1]=='idle'else 0
            z=bit(s,('prev',-1),(prev[y][0],mask))if kind in ('prev','const')else 0
            setpair(u,v,z)
        for l in range(3):
            k=3*i+l
            for t in range(4):
                setpair(u,G[k][t],gate(l in R,t))
                setpair(u,F[k][t],bit(s,('flag',l),t)if kind in ('flag','const')else 0)
            if kind=='z' and j==l:
                linear(u,b);setpair(u,M[k],pair(b,8<<l))
            if kind=='const':setpair(u,M[k],bit(s,('z',l),0))
N=len(rows)
assert N==3209
raw=b''.join(r.to_bytes((N+7)//8,'little')for r in rows)
if '--export'in sys.argv:Path('comparison.bin').write_bytes(raw)
print('dimension',N,'row bytes',len(raw)//N,'sha256',hashlib.sha256(raw).hexdigest())
def B(u,v):return dot(rows[u],v)
def applied(x,u,v):
    a=(1<<u)^(1<<v)
    return (1<<x)^(a if B(x,a)else 0)
def endpoints(group,u,v):
    # Truth of the natural hit guard, simultaneously on every tag of this register.
    mask=group[0]
    assert ((rows[u]^rows[v])&mask)==((1<<u)|(1<<v))
    assert applied(u,u,v)==1<<v and applied(v,u,v)==1<<u
    assert B(v,1<<u)and not B(v,1<<v)
def classmask(c):return [sum(1<<u for u in c.values())]
n=0;tests=0
for i in range(3):
    first=i==0
    tags,A,bit=sites[first];K=classmask(C[i])
    for s,r,key,val,y in A:
        u,v,w=C[i][s],C[i][r],C[i][y]
        endpoints(K,u,v);endpoints(K,v,w);n+=2
        if key[0]=='prev':
            prev=sites[(i-1)%3==0][0]
            ws=[(1<<x,(prev[t][0],t[3]if t[1]=='idle'else 0))for t,x in C[i-1].items()]
        else:
            k=i*3+key[1]
            ws=[(1<<x,t)for t,x in F[k].items()]if key[0]=='flag'else [(empty[k]^p,p)for p in [0]+L]
        for z,logical in ws:
            assert B(v,z)==1-val and B(u,z)==bit(s,key,logical)
            tests+=1
    for j in range(3):
        k=3*i+j
        for group in [G[k],F[k]]:
            for t in range(4):
                endpoints(classmask(group),group[t],group[(t+1)%4]);n+=1
        for s,u in C[i].items():
            for t in range(4):
                assert B(G[k][t],1<<u)==gate(j in tags[s][1],t)
        n+=1
        for p in L:
            h=pair(8<<j,p)
            for z in range(h+1):
                v=empty[k]^(z*p)
                assert dot(p,((v&7)<<3)|((v>>3)&7))==h
                for t in range(4):
                    assert B(G[k][t],v)==int(t in (0,3))^z
                    assert B(F[k][t],v)==int(t==0 and z or t==2 and not z)
assert n==3641
print('PASS all',n,'arms, controller witness cases',tests)

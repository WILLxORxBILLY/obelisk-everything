"""Rebuild the pooled frames and the full complex. Only binary and integer operations."""
from pathlib import Path
import sys,json
from itertools import combinations as C, product
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'13'))
from contact import B,A,apply,dot,span,frames,geometry,reduce,xor,Counter
assert __debug__
def b(n,x,y):return dot(apply(B[n],x),y)
def pass2(n,F,u,v):
    D=[x for x in F if b(n,x,u)]
    return [reduce(xor,D,0),reduce(xor,[x for x in D if b(n,x,v)],0)]
# A path with both outputs, checking the matching dimension certificate.
def path(n,j,extra=False):
    F=frames(n)[j]
    seed=[7,39,16 if n==6 else 64]+([3]if extra else [])
    stages=[(39,7)]+({
      (6,0):[(7,16)],(6,1):[(16,7)],
      (8,0):[(3,4),(3,13)],(8,1):[(7,10)]
    }[n,j])
    V=seed.copy();passes=[];dims=[]
    for u,v in stages:
        X=span(V)
        assert u in X and v in X and b(n,u,v)
        z=pass2(n,F,u,v)
        V+=z
        dims.append(len(span(V)).bit_length()-1)
        passes.append([u,v,*z])
    X=span(V)
    perp=[x for x in range(1,2**n)if not any(b(n,x,y)for y in X)]
    assert len(stages)-1==((dims[-1]-dims[0]+1)//2),(n,j,extra,dims)
    if perp:
        assert n==8 and j and not extra and perp==[142]
        assert apply(B[n],142)==142 and b(n,3,142)
        assert [t for t in F if b(n,t,142)]==[14,128]
        assert all(set(pass2(n,F,x,y))<=X for x in X for y in X)
        assert not any(b(n,t,142) for t in geometry(8)['rows'][1]['positive'])
    else:assert len(X)==1<<n
    return dict(n=n,j=j,seed=seed,passes=passes,dims=dims,perp=perp)
def time():
    bit=[dot(142,x)for x in A]
    age=[next(d for d in range(512)if bit[(i+d)%512])for i in range(512)]
    X=span([7,39,64,228,109])
    assert 7^228^109==142 and 10 in X
    Y=span([*X,*pass2(8,frames(8)[1],7,10)])
    assert len(Y)==128 and all((t in Y)==(not dot(142,t))for t in range(256))
    assert all((len(span([*Y,t]))==256)==bool(dot(142,t))for t in range(256))
    assert age.index(8)==221 and max(age)==8
    return dict(age=age,profiles=A,hist=sorted(Counter(age).items()))
def complex5(n,P):
    h=reduce(xor,P);H=[h]+[h^x for x in P]
    V=list(C(range(5),2))
    G=[H[i]^H[j]for i,j in V]
    assert len(set(H+G))==15 and 0 not in G+H and all(b(n,u,v)for u,v in C(H,2))
    assert all(b(n,G[i],G[j])==len(set(V[i])&set(V[j])) for i,j in C(range(10),2))
    def ix(i,j):return V.index(tuple(sorted([i,j])))
    def side(i,j):return E.index(tuple(sorted([i,j])))
    E=[[i,j]for i,j in C(range(10),2) if b(n,G[i],G[j])]
    E=list(map(tuple,E))
    actor=[G.index(G[i]^G[j])for i,j in E]
    faces=[];star=[[]for _ in G];tri=[]
    for i,j in V:
        a=ix(i,j)
        for k in sorted(set(range(5))-{i,j}):
            star[a].append([ix(i,k),ix(j,k)])
    for i,j,k in C(range(5),3):tri.append([ix(i,j),ix(j,k),ix(i,k)])
    for a,c in C(range(10),2):
        i,j=V[a];k,l=V[c]
        if len({i,j,k,l})<4:continue
        vs=[ix(i,k),ix(j,k),ix(j,l),ix(i,l)]
        edges=[side(x,y)for x,y in zip(vs,vs[1:]+vs[:1])]
        assert [actor[e]for e in edges]==[a,c,a,c]
        z=next(iter(set(range(5))-{i,j,k,l}))
        assert [(u,v)for u in star[a] for v in star[c]if all(b(n,G[x],G[y])for x in u for y in v)]==[([ix(i,z),ix(j,z)],[ix(k,z),ix(l,z)])]
        for d,o in ((a,c),(c,a)):
            # Only H can be the fixed complement within the span.
            assert {x for x in H+G if b(n,x,G[d]) and all(not b(n,x,G[m]) for m in range(10) if not set(V[m])&set(V[d]))}=={H[t]for t in V[d]}
        faces.append(dict(actors=[a,c],ring=vs,sides=edges,center=z))
    assert len(faces)==15 and len(E)==30 and all(sum(e in f['sides']for f in faces)==2 for e in range(30))
    links=[]
    for v in range(10):
        nodes=[e for e,t in enumerate(E)if v in t]
        pairs=[set(f['sides'])&set(nodes)for f in faces if v in f['ring']]
        walk=[nodes[0]]
        while True:
            a=next((min(t-{walk[-1]})for t in pairs if walk[-1]in t and not (t-{walk[-1]})&set(walk)),None)
            if a is None:break
            walk.append(a)
        assert len(walk)==6 and {walk[0],walk[-1]}in pairs
        links.append(walk)
    dual=[[i for i,f in enumerate(faces)if e in f['sides']]for e in range(30)]
    tree={0:None}
    for _ in faces:
        for e,t in enumerate(dual):
            i,j=t
            if (i in tree) != (j in tree):
                if j in tree:i,j=j,i
                tree[j]=(i,e)
    assert len(tree)==15
    def fix(s):
        p=[0]*30
        for j in reversed(list(tree)[1:]):
            i,e=tree[j];p[e]=s[j];s[i]^=s[j]
        assert not s[0]
        return p
    scalar=fix([0]+[1]*14)
    # First disjoint actor pair gets the two noncommuting involutions.
    aa,cc=faces[0]['actors']
    colors=[0 if 0 in e else 1 if 1 in e else 2 for e in V]
    for f in faces:
        a,c=f['actors']
        assert colors[a]!=colors[c]
        assert sum(scalar[e]for e in f['sides'])%2==int(f!=faces[0])
        # Two indices with edge signs. Return both hidden states with minus.
        for start in range(2):
            r,s=start,0
            for e in f['sides']:
                s^=scalar[e]^((actor[e]==cc)*r)
                r^=actor[e]==aa
            assert (r,s)==(start,1)
        for x,y in product(range(2),repeat=2):
            X,Y,s=x,y,0
            for e in f['sides']:
                k=colors[actor[e]]
                s^=[0,X,X^Y][k]
                X^=k==0;Y^=k==1
            assert (X,Y,s)==(x,y,1)
    # Exact shortest non-sign support, even for general abelian edge factors.
    def sense(f,e):
        r=f['ring'];j=f['sides'].index(e)
        return 1 if r[j]<r[(j+1)%4] else -1
    def orient(w):
        adj=[[]for f in faces]
        for e in w:
            i,j=dual[e];t=-sense(faces[i],e)*sense(faces[j],e)
            adj[i].append((j,t));adj[j].append((i,t))
        seen={}
        for i in range(15):
            if i in seen:continue
            stack=[i];seen[i]=1
            while stack:
                j=stack.pop()
                for l,t in adj[j]:
                    if l in seen:
                        if seen[l]!=seen[j]*t:return False
                    else:seen[l]=t*seen[j];stack.append(l)
        return True
    w=(0,4,10,24,29)
    assert all(orient(v)for v in C(range(30),4)) and not orient(w)
    def exponents(z):
        return [sum(sense(f,e)*z[e]for e in f['sides'])%4 for f in faces]
    q=[int(i in w)for i in range(30)]
    assert set(exponents(q))=={0,2}
    q=[(x+2*y)%4 for x,y in zip(q,fix([int(t==0)for t in exponents(q)]))]
    assert exponents(q)==[2]*15
    return dict(phase=q,P=P,H=H,V=V,G=G,E=E,actor=actor,F=faces,dual=dual,links=links,sign=scalar,colors=colors,tri=tri)
def main():
    chart=[complex5(n,geometry(n)['rows'][0]['parents'])for n in [6,8]]+[complex5(8,[3,35,4,68])]
    paths=[path(n,j,s)for n in [6,8]for j in [0,1]for s in ([False,True]if n==8 else [False])]
    return dict(chart=chart,paths=paths,tap=time())
if __name__=='__main__':print(json.dumps(main(),separators=(',',':')))

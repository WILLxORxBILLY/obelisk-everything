from search import B
import json
def aslines(V):
    return sorted(tuple(sorted(row)) for row in V)
def verify(V,a,n=8):
    assert sorted(v for t in V for v in t)==list(range(1,1<<n))
    assert all(x^y==z for x,y,z in V)
    assert sum(B(x,y) for x,y,z in V)==a
def orbit(j):
    return aslines({tuple(sorted((x,j(x),j(j(x))))) for x in range(1,256)})
def J0(x):
    lo=(x&51)<<2
    hi=(x&204)
    return (hi>>2)^hi^lo
def build(W):
    for k,v in W.items():verify(v,k,6)
    V={0:orbit(J0)}
    V[2]=V[0].copy()
    rows=[(x,J0(x),J0(J0(x))) for x in [1,2,3]]
    for t in aslines(rows): V[2].remove(t)
    V[2]=aslines(V[2]+aslines(zip(*rows)))
    for b in sorted(W):
        f={0:0}
        for x,y,z in W[b]:f[x]=y;f[y]=z;f[z]=x
        for a in sorted(W):
            k=64-3*b+a
            assert k>=4
            if k in V:continue
            V[k]=aslines(W[a]+[(64+x,128+f[x],192+(x^f[x])) for x in range(64)])
    assert sorted(V)==list(range(0,85,2))
    for k,v in V.items():verify(v,k)
    return {k:V[k] for k in sorted(V)}
if __name__=='__main__':
    V=build({int(k):v for k,v in json.load(open('W.json')).items()})
    with open('V.json','w') as f: json.dump(V,f)
    print(len(V),'witnesses')

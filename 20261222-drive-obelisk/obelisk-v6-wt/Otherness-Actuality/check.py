from pathlib import Path
from itertools import combinations,product
import json,subprocess
root=Path(__file__).resolve().parent
if not __debug__: raise RuntimeError('Use assertions')
def B(x,y):return bin((((x&5)<<1)|((x&10)>>1))&y).count('1')%2
steps=[]
for N in (4,16):
    V=range(N)
    edges=[(x,y) for x,y in combinations(V,2) if B(x,y)]
    triangles={tuple(sorted([x,y,x^y])) for x,y in edges}
    assert sorted(e for t in triangles for e in combinations(t,2))==edges
    best=len(edges)
    for mask in range(1<<(N-1)):
        cost=sum(1-(((mask>>x)^(mask>>y))&1) for x,y in edges)
        if cost<best:best,choice=cost,mask
    print(N,'states',len(edges),'positive edges',len(triangles),'disjoint edge triples, minimum exceptions',best,'optimal label mask',choice)
    assert best>=len(triangles)
    maxima=[0,0]
    for mask in range(1,1<<N):
        A=[x for x in V if mask>>x&1]
        for bit in [0,1]:
            C=[y for y in V if all(B(x,y)==bit for x in A)]
            maxima[bit]=max(maxima[bit],len(A)*len(C))
    assert maxima==[N,N//2]
    print('largest zero and one rectangles',maxima)
    # The observation contains the complete state labels, with the same
    # fixed comparison table in both worlds. Keep the flag hidden or reveal it.
    w=list(product(range(2),V,V))
    target=[f*B(x,y) for f,x,y in w]
    for flag in [False,True]:
        obs=[x*N+y+int(flag)*f*N*N for f,x,y in w]
        steps.append(dict(op='finite',input=dict(records=obs,targets=target)))
data=json.dumps(dict(steps=steps,outputs=list(range(4))))
(root/'cases.json').write_text(data)
result=subprocess.run([str(root.parent/'obelisk-core/obelisk'),'run'],input=data,text=True,capture_output=True,check=True)
(root/'core.json').write_text(result.stdout)
report=json.loads(result.stdout)
assert len(report['results'])==4
for i,row in enumerate(report['results']):
    v=row['value']['current']
    assert ('collision' in v)==(i%2==0)
    print('Core',i,'flag visible',bool(i%2),list(v),v.get('collision',''))
print('Receipt',report['sha256'])

"""Mechanism leads taken only from descriptions and abstract prose."""
from pathlib import Path
import sys,re,hashlib,csv
s=Path(sys.argv[1]).read_text()
rules={
 'invariant':r'invarian|symmetr|equivari|group action',
 'rank-spectrum':r'rank|spectrum|spectral|eigen|singular value',
 'precision':r'precision|valuation|divisib|adelic|height|congruence|arithmetic bound',
 'reduction':r'finite field|modulo|characteristic [p0-9]|reduction mod',
 'descent':r'descent|local.to.global|local.global|gluing|patching',
 'tensor':r'tensor|fusion|monoidal|multilinear|contraction|flattening',
 'convexity':r'convex|dual cone|polytope|polyhed|semidefinite|optimal transport',
 'entropy':r'entrop|mutual information|concentration|large deviation',
 'causality':r'causal|adaptiv|online|partial order|sequential',
 'reconstruction':r'reconstruct|recover|identifi|rigidity|inverse problem',
 'computation':r'lower bound|computational|algorithm|circuit|complexity|running time',
 'stochastic':r'game|stochastic|Markov|random walk|Brownian',
 'operators':r'operator|algebra of|von Neumann|C\*-algebra',
 'quantum':r'quantum|channel|entangl|qubit|Hamiltonian|unitary',
 'geometry':r'curvature|metric|manifold|geometric|Riemannian|differential form',
 'continuum':r'continuum|scaling limit|hydrodynamic|asymptotic|limiting law',
 'identities':r'identity|identities|exact formula|equality|isomorphism|bijection'}
priority=set(map(int,'382 116 104 113 114 126 108 112 135 274 284 208 204 205 265 269 280 229 236 327 332 101 148 151 152 329 339 062 140 276 277 283 378 389'.split()))
chunks=re.split(r'(?:<a name="family-\d+"></a>)?\*\*(\d{3})\. (.*?)\*\*',s)
out=[]
for id,name,body in zip(chunks[1::3],chunks[2::3],chunks[3::3]):
    links=re.findall(r'&emsp;\[.*?\]\((.*?)\)',body)
    prose=re.sub(r'&emsp;.*|<[^>]+>',' ',body)
    tags=','.join(k for k,r in rules.items() if re.search(r,prose,re.I))
    out.append((id,int(int(id) in priority),tags or 'unclassified',name,len(links),hashlib.sha256(body.encode()).hexdigest()))
print('families',len(out),'links',sum(x[4] for x in out),'priority',sum(x[1] for x in out))
assert len(set(x[0] for x in out))==len(out)==386 and sum(x[4] for x in out)==821 and sum(x[1] for x in out)==len(priority)
with open('catalogue.tsv','w') as f:
    w=csv.writer(f,delimiter='\t',lineterminator='\n')
    w.writerow(['id','priority','abstract leads','family','links','body sha256'])
    w.writerows(out)

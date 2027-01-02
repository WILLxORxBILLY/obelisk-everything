from orders import *
import os,subprocess
raw=''.join(' '.join(map(str,e+m))+'\n' for e,m in zip(edges,maps))
out=subprocess.check_output([os.getenv('TRACE','./trace')],input=raw.encode()).decode()
(data/'trace.txt').write_text(out)
print(out,end='')
o=json.loads((data/'orders.json').read_text())
z={int(k):v for k,v in o['symmetric'].items()if v};z[16]=o['total']-sum(z.values())
assert z=={int(r.split()[1]):int(r.split()[3])for r in out.splitlines() if 'orders' in r}
# Inclusion-exclusion over possible sources in an acyclic orientation.
# A specified independent source set fixes all its outgoing edges.
dep=[sum(1<<j for j in range(12)if word([i,j])!=word([j,i]))for i in range(12)]
valid=[True]+[all(not(x>>i&1 and x&r)for i,r in enumerate(dep))for x in range(1,4096)]
tot=[1]
for x in range(1,4096):
 k=0;j=x
 while j:
  if valid[j]:k+=tot[x^j]*(1 if weight(j)%2 else -1)
  j=(j-1)&x
 tot.append(k)
assert tot[-1]==710016==int(out.split()[1])
def relabel(p):
 return tuple(edges.index(sorted((p[a],p[b])))for a,b in edges)
perms=[relabel(p)for p in it.permutations(V)if all(g[p[i]]>>p[j]&1 for i,j in edges)]
assert len(perms)==48
for r in out.splitlines():
 if 'example' not in r:continue
 f=r.split()
 k,size,count=map(int,(f[1],f[3],f[5]))
 w=list(map(int,f[7:]));assert sorted(w)==list(range(12)) and count%size==0
 t=word(w);assert (t==K[k] if k in K else t not in K.values())
 def orient(u):return frozenset((a,b)for a,b in it.combinations(u,2)if dep[a]>>b&1)
 assert len({orient([p[j]for j in w])for p in perms})==size
print('Independent orientation count and orbit witnesses passed.')

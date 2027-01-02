"""Recompute the integer and routing checks in the archived three-returns proof."""
from ast import literal_eval
import hashlib,itertools,json,re
from pathlib import Path
import subprocess
root = Path(__file__).resolve().parents[2]
oid = 'e5f16ad757953bcf694b71e5ae425a990da4f609'
data = subprocess.check_output(['git','cat-file','blob',oid],cwd=root)
assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest() == oid
text = data.decode()
prefix,tail=text.split('namespace Third\n',1)
third,central=tail.split('namespace Central\n',1)
def array(src,name):
 match=re.search(r'^def '+re.escape(name)+r' : [^\n]+ := #?(\[.*\])$',src,re.M)
 if not match:raise ValueError(name)
 return literal_eval(match[1])
def dot(a,b):
 assert len(a)==len(b)
 return sum(x*y for x,y in zip(a,b))
def tag(j):
 return j//8%4>=2 and j%4==1
first,second=(array(prefix,n) for n in ('first','second'))
results={}
for name,part,coefs,lookup,expected,lim,l in [
 ('Third',third,'coeff','lookup',65770723737600,38,4),
 ('Third.Central',central,'weights','ids',64151281991680,47,8)]:
 weights,paths,totals,index=(array(part,n) for n in (coefs,'paths','totals',lookup))
 assert len(paths)==len(totals)==lim and len(index)==1024
 sums=[dot(weights,row) for row in paths]
 assert sums==totals
 assert all(0<=i<lim for i in index)
 values=[sums[i] for i in index]
 for t,j in itertools.product(range(2),range(512)):
  target=expected if not t and tag(j//8) and j%l==(1 if l==4 else 4) else 0
  observed=values[t*512+j]
  assert observed==target
  if name=='Third':
   row=(first,second)[t]
   factors=(array(part,'filter0'),array(part,'filter1'))[t]
   assert observed==(-125447700*row[j//8]*factors[j//8] if j%4==1 else 0)
 results[name]=dict(dot_products=lim,routing_cells=len(values),
      nonzero_by_mode=[sum(v!=0 for v in values[:512]),sum(v!=0 for v in values[512:])])
print(json.dumps(dict(git_blob=oid, independent_integer_checks=results),indent=2))

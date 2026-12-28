from study import *
import re,sqlite3
vals=read('Resume.json')['payload']['result']['values']
def lit(v):return str(sum(b<<i for i,b in enumerate(v)))
kinds={}
G=['import Init','set_option autoImplicit false','namespace Plane','set_option maxRecDepth 8192','set_option maxHeartbeats 2000000','-- '+sha('Resume.obl')]
names=[]
for l in P('Resume.obl').read_text().splitlines()[1:]:
 if l.startswith('prove'):
  k=re.search('other\\((\\w+),expected',l)[1];names.append(k)
  G.append(f'theorem check_{k} : t_{k} = t_expected{k} := by decide +kernel')
  continue
 k,r=l[5:].split(' = ')
 if r.startswith('['):e=lit(json.loads(r));kinds[k]='supplied'
 elif '(' not in r:e='t_'+r;kinds[k]='alias'
 else:
  typ,x,y=re.match(r'(\w+)\((\w+),(\w+)\)',r).groups()
  e=f't_{x} '+('^^^' if typ=='other' else '&&&')+f' t_{y}';kinds[k]=typ
 G.append(f'def t_{k} : BitVec 1024 := {e}')
for k in names:G.append('#print axioms check_'+k)
G.append('end Plane')
P('Planes.lean').write_text('\n'.join(G)+'\n')
print(collections.Counter(kinds.values()),len(names))

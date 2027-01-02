"""Recover every finite tree product from every earlier frontier of its ancestors."""
from swap import *
def main():
 d=json.loads((data/'tree.json').read_text())
 g=[json.loads((data/'swaps.json').read_text())['rows'][u]for u in E]
 for name in ['Ports','Full']:
  case=d[name];p={c:(x,y)for x,y,c in case['events']}
  tip=case['stages'][-1][-1]
  h=head(g)+['case U = '+vec(f'a{x}'for x in range(256)),'read z = '+vec([0]*256)]
  h += [f'read r{x} = compare(a{x},U)'for x in range(256)]
  ts=[];waves=[]
  for x in p:
   row=[x]
   while any(r in p for r in row):
    row=[w for r in row for w in p.get(r,[r])]
    assert len(set(row))==len(row) and reduce(int.__xor__,row)==x
    obs=[f'r{r}'for r in row]
    q=reduce(lambda a,b:f'other({a},{b})',obs)
    ts.append((True,f'force(z,0,other(r{x},{q}),0)'))
    if len(row)==2:
     ts.extend([(True,f'derive({vec(obs)},r{x})')]+[(False,f'covers([{o}],r{x})')for o in obs])
    if x==tip:waves.append(row)
  print(name,'tip',tip,'levels',len(waves),'last frontier',len(waves[-1]),'checks',len(ts))
  checks('Front'+name,h,ts)
  save('front'+name,dict(tip=tip,levels=waves))
if __name__=='__main__':main()

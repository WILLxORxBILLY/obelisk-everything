"""Rebuild each actor from the current two ends, verify assignments in Rust."""
from orders import *
from collective import pairing
def main():
 o=json.loads((data/'orders.json').read_text())
 for key,tag in [(2,'LiveSum'),(8,'LiveAntipode')]:
  w=list(reversed(o['examples'][str(key)]))
  assert sorted(w)==list(range(12))
  chart=I;proof=head(g);tests=[];frames=[]
  for k,e in enumerate(w+w):
   a,b=edges[e];s=add(term(chart[a]),term(chart[b]))
   proof.extend([f'case witness{k} = [{term(chart[b])}]',f'case d{k} = [{s}]'])
   tests.extend([(True,f'force(nil,0,compare({term(chart[a])},witness{k}),1)'),
                 (True,f'force(nil,0,compare({s},d{k}),0)')])
   nxt=prod(chart,bytes(maps[e]))
   assert nxt[a]==chart[b] and nxt[b]==chart[a] and pairing(nxt)==g and chart!=nxt
   for i in V:tests.append((True,equal(f'turn({s},{term(chart[i])})',term(nxt[i]))))
   frames.append(dict(edge=e,before=list(chart),actor=chart[a]^chart[b],after=list(nxt)))
   chart=nxt
   if k==11:assert chart==K[key]
  assert chart==I
  checks(tag,proof,tests);save(tag+'Steps',frames)
  print(tag,'24 hot current-edge exchanges. Verified 240 native judgements and reversals.')
if __name__=='__main__':main()

from inventory import *
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
G=P('../Grand150');F=P('../GrandFinal')
results=[]
def verify(p,r):
 b=p.read_bytes();assert sha(b)==r.get('source',r.get('hash',sha(b))),p
 _,digest=kernel.run(b.decode(),'.');assert digest==r['receipt'],p
 results.append(dict(path=str(p),source=sha(b),receipt=digest,tests=sum(l.strip().startswith(('prove ','refute '))for l in b.decode().splitlines())))
for name in ['traces','cases','return','compiled','groups','.']:
 for p in sorted((G/name).glob('*.obl')):
  if name in ('return','compiled','groups'):before=json.load(open(G/(name+'.json')))[int(p.stem)-1]
  else:before=json.load(open(G/'receipts'/(p.stem+'-'+(name if name!='.' else '')+'.json')))
  verify(p,before)
for r in json.load(open(G/'bond.json')):verify(P(r['path']),r)
for r in json.load(open(F/'receipts.json'))+json.load(open(F/'contact-receipts.json'))+[json.load(open(F/'pack.json'))]:verify(F/r['file'],r)
print(len(results),sum(x['tests']for x in results))
P('replay.json').write_text(json.dumps(results,indent=1))

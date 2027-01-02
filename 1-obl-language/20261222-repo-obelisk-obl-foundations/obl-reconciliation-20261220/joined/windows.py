from inventory import *
import itertools
r=json.loads((D/'../../ActiveObservatory/scope.json').read_bytes())
snapshot={str(H/a['path']):a for a in csv.DictReader(open(D/'inventory.tsv'),delimiter='\t')}
def calc(s):
 p,n,h=s;t=snapshot.get(p,{})
 if t.get('stream_sha')==h and int(t['records'])==n:return 'inventory'
 a=hashlib.sha256()
 for l in itertools.islice(read(Path(p)),n):a.update(l)
 return 'range' if a.hexdigest()==h else 'changed'
with open(D/'current.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['thread','segment','path','lines','sha','check'])
 for t in r['rows']:
  for i,s in enumerate(t['segments']):w.writerow([t['id'],i,*s,calc(s)])
print(r['cut'],len(r['rows']),collections.Counter(a['check'] for a in csv.DictReader(open(D/'current.tsv'),delimiter='\t')))

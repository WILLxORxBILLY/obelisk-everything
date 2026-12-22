from inventory import *
src={}
def add(d):
 k=d.get('hash')or d.get('source')or d.get('digest');assert k and d['receipt']
 tests=d.get('tests',d.get('checks'))
 assert src.setdefault(k,(d['receipt'],tests))==(d['receipt'],tests)
 return tests
res={}
for f in ['timeline','triangle','cycle','four','replay','duty','use','policy','diagnostic-runs']:
 a=json.load(open(f+'.json'))
 if type(a)==dict:a=[a]
 res[f]=[len(a),sum(add(r)for r in a)]
for k,p in json.load(open('packages.json')).items():
 a=p['records'];res[k]=[len(a),sum(add(r)for r in a)]
xs=[x for x in json.load(open('downloads/native.json'))if x['receipt']]
res['nested']=[len(xs),sum(add(x)for x in xs)]
out=dict(categories=res,total=list(map(sum,zip(*res.values()))),unique=[len(src),sum(t for _,t in src.values())])
print(out);P('totals.json').write_text(json.dumps(out,indent=1))

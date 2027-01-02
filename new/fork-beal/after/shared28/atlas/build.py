"""The offline explorer embeds only exact fields of the checked fixtures."""
import json,hashlib,sys
from pathlib import Path
def dump(f,s):
    if '--write'in sys.argv:Path(f).write_text(s)
    assert Path(f).read_text()==s
data={}
for key,file in zip(['panel','anchor','cnf','core'],['evidence.json','anchors.json','historical/data.json','core.json']):
    raw=Path('..',file).read_bytes()
    x=json.loads(raw)
    if key=='core':x=dict(actions=x['requests'][0]['actions'],keys=x['keys'],present=x['requests'][0]['records'])
    if key=='panel':
        for k in ('live','six'):del x[k]['native']
        del x['packet']
    if key=='anchor':del x['native']
    data[key]=dict(file=file,sha256=hashlib.sha256(raw).hexdigest(),data=x)
assert data['core']['data']['keys']==data['panel']['data']['live']['states']
s=json.dumps(data,separators=(',',':'),sort_keys=True)
dump('data.json',s+'\n')
dump('index.html',Path('template.html').read_text().replace('/*DATA*/',s))
print('embedded JSON',len(s),'bytes',hashlib.sha256(s.encode()).hexdigest())

"""Assemble the offline atlas from audited source records. No external libraries."""
from pathlib import Path
import sys,json,hashlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from search import save
def get(n):return json.loads(Path(n+'.json').read_text())
x=get('tape')
y=get('autonomy')
c=[json.loads(s) for s in Path('core/finite.jsonl').read_text().splitlines()]
a=dict(prefix={k:v for k,v in get('prefix').items() if k in ['words','grade','actions','signed','legal','packed']},requests=c[:2],five=get('search')['five'],seven=get('colors')['seven'],words=get('transfer/data')['rows'],
    orbit={k:y[k]for k in ['public','tag','step','variants','wide']},
    tape=dict(keys=x['keys'],ranks=x['ranks'],banks=[dict(mask=m,labels=g['labels'],
        load=g['load']['split']['cost'],update=g['update']['split']['cost'])for m,g in x['designs'].items()]))
save('atlas.json',a)
src=Path('template.html').read_text().replace('@@DATA@@',json.dumps(a,separators=(',',':')))
dst=Path('atlas.html')
if '--write' in sys.argv:dst.write_text(src)
assert dst.read_text()==src
print('Offline HTML',dst.stat().st_size,hashlib.sha256(dst.read_bytes()).hexdigest())

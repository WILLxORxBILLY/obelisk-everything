"""Bundle a local explorer with the exact checked fixtures."""
import json,sys
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'replace'))
from syntax import parse
from examples import sizes
def read(n):return json.loads((here/(n+'.json')).read_text())
d=read('control')
d['native']=read('native/fixtures')
d['history']=read('history')
d['parity']=read('parity')
s=read('shift')
d['cuts'],d['scale']=s['cuts'],s['scale']
for k in ['small','larger']:
    v=d[k]['source']
    n,ops,out=parse(v['raw'],False)
    V,clauses=parse(v['cnf'],True)
    assert (n,V,len(clauses))==(v['N'],v['V'],v['c'])
    v['ops']=ops
    v['out']=out
    if k=='small':v['clauses']=clauses
    if k=='larger':
        for x in ['raw','cnf','ops','cases']:v.pop(x)
d['chain']=[dict(p=p,h=h,**sizes(p+h+2,p+1,h+1)) for h in range(7) for p in range(11)]
data=json.dumps(d,separators=(',',':'),ensure_ascii=False)
assert '<' not in data
html=(here/'template.html').read_text().replace('@@DATA@@',data)
for p,v in [('atlas.json',data+'\n'),('atlas.html',html)]:
    if '--write' in sys.argv:(here/p).write_text(v)
    assert (here/p).read_text()==v
    print(p,len(v.encode()))

from pathlib import Path
import json
def read(n):return json.loads(Path('data',n+'.json').read_text())
c=read('cube')
D=dict(last=read('last'),rows=c['rows'],charge=read('hinge')['charge'],updates=read('hinge')['updates'],loops=read('coherence'))
D['budget']={k:[{j:t[j]for j in ('budget','best','forcedSize','forced')}for t in u['prices']]for k,u in c.items()if k!='rows'}
Path('Lab.html').write_text(Path('lab.template').read_text().replace('@@DATA@@',json.dumps(D,separators=(',',':'))))

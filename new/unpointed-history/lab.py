import json
from pathlib import Path
def read(key):return json.loads(Path('data',key+'.json').read_text())
D=read('input')
solutions=sorted(read('search')['solutions'])
maps=solutions+[read('margin')['maps'][k]['response']for k in ['Other','Partial']]
maps.append(read("sourcecost")["response"])
states={k:{a:v[a]for a in ['cycles','direct']}for k,v in read('hidden').items()if k!='odd'}
data=dict(rows=D['rows'],maps=maps,states=states)
Path('Lab.html').write_text(Path('lab.template').read_text().replace('@@DATA@@',json.dumps(data,separators=(',',':'))))

import collections
from check import *
import re
assert kernel.sha(kernel.EXE.read_bytes())==kernel.PIN
def inspect(p):
 d=json.load(open(out/(p.stem+'-'+p.parent.name+'.json')))
 assert d['path']==str(p) and d['source']==kernel.sha(p.read_bytes()),p
 val=json.loads(subprocess.check_output([kernel.EXE,'run',str(p.resolve())]))
 assert val['sha256']==d['receipt'] and val['payload']['input']['source_sha256']==d['source'],p
 x=val['payload']['result'];j=x['judgments']
 assert x['all_satisfied'] and all(z['satisfied']for z in j) and len(j)>0,p
 return [str(p),d['source'],d['receipt'],len(j),sum(z['mode']=='refute'for z in j)]
books=[]
for k in ['studies','repairs','decoders','traces','turns','composed']:
 f=sorted(Path(k).glob('*.obl'))
 if k!='composed':assert set(x.stem for x in f)=={str(i)for i in range(1,63)}
 a=[inspect(p)for p in f]
 print(k,len(a),sum(z[3] for z in a),sum(z[4]for z in a),flush=True)
 books.extend(a)
print('all',len(books),sum(x[3]for x in books),sum(x[4]for x in books))
Path('audit.json').write_text(json.dumps(dict(engine=kernel.PIN,columns=['file','source','receipt','judgments','refutations'],programs=books),indent=1))

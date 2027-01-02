"""Offline exact data. Every outside-JS integer wider than 53 bits travels as text."""
from pathlib import Path
import json,sys,hashlib,struct
x={}
for short,f in zip('cases pairs pack cut core keys moments lines'.split(),['filters/sieve','filters/pairs','filters/packing','peer/cut','core/core','core/keys','history/evidence','lines']):
    src=Path('../'+f+'.json')
    v=json.loads(src.read_text())
    if short=="lines":v["n"]=len(set(a for a,_ in v["inputs"]))**5;assert v["n"]**2==60466176
    if short=='keys':v['masks']=[[hex(i)for i in m]for m in v['masks']]
    if short=='lines' or short=='keys' or short=='moments':del v['native']
    x[short]=dict(source=f+'.json',sha256=hashlib.sha256(src.read_bytes()).hexdigest(),data=v)
import re
p=Path('../peer/cut.log')
txt=p.read_text()
planes,ok=map(int,re.search(r'planes (\d+) ok (\d+)',txt).groups())
upper=int(re.search(r'monomial upper (\d+)',txt)[1])
assert (planes,ok,upper)==(786432,0,220) and 'planted (ab+e)cd accepted' in txt
x['test']=dict(source='peer/cut.log',sha256=hashlib.sha256(p.read_bytes()).hexdigest(),data=dict(planes=planes,ok=ok,upper=upper))
raw=Path('../peer/raw.bin').read_bytes()
words=struct.unpack('<8192Q',raw)
active=x['cut']['data']['active']
assert active==x['core']['data']['active']
for i,y in enumerate(x['keys']['data']['values']):
    assert [int(t,16)^(active[i]<<48)for t in y]==list(words[active[i]*8:active[i]*8+8])
for v in x['cases']['data']:
    for a in v['axes']:
        assert [int(m,16).bit_count()for m in a['layers']]==[r[0]for r in a['widths']]
def clean(a):
    if isinstance(a,dict):return {k:clean(v) for k,v in a.items()}
    if isinstance(a,list):return list(map(clean,a))
    if isinstance(a,int):assert abs(a)<2**53
    return a
s=json.dumps(clean(x),separators=(',',':'),sort_keys=True)
for name,val in [('data.json',s+'\n'),('index.html',Path('page.html').read_text().replace('/*DATA*/',s))]:
    p=Path(name)
    if '--write' in sys.argv:p.write_text(val)
    assert p.read_text()==val
print('PASS 9 datasets and hashes, every active delta against raw and every sieve population')

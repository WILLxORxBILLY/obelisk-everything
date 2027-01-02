from pathlib import Path
import json,sys,hashlib
def dump(f,s):
    if '--write'in sys.argv:Path(f).write_text(s)
    assert Path(f).read_text()==s
D={};meta={}
for k,f in zip('G P E K W L F C N R'.split(),['geometry/verified.json','geometry/plans.json','exception.json','inverse.json','wave.json','2.data','free.json','core.json','program.json','geometry/direct.json']):
    b=Path('..',f).read_bytes()
    meta[k]=[f,hashlib.sha256(b).hexdigest()]
    v=json.loads(b)
    if k in 'GKW':v.pop('native' if k=="G" else 'receipt')
    if k=='R':v.pop('native')
    if k=='C':v=v['cuts']
    if k=='N':
        for t in v:t.pop('receipt')
    if k=='E':
        for t in v['cases']:t.pop('receipt')
    D[k]=v
D['meta']=meta
D['C'].append({**D['E'],'a':2,'b':2,'c':1})
for i,q in enumerate(D['C'][:3]):q['cases']=D['N'][2*i:2*i+2]
del D['N'],D['E']
s=json.dumps(D,separators=(',',':'),sort_keys=True)
dump('data.json',s)
dump('index.html',Path('page.html').read_text().replace('__DATA__',s))
print('source bytes',len(s),'sha256',hashlib.sha256(s.encode()).hexdigest())

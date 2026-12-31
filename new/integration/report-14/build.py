from pathlib import Path
import sys,json
data={}
for m,key in [(4,'fourteen'),(6,'sixteen')]:
    def get(filename):return json.loads(Path(filename+'.json').read_text())
    d={k:get('certificates/'+k+str(i)) for k,i in [('stream',m),('law',m),('load',m+10),('game',m+10)]}
    d.update({k:get('../report-13/certificates/'+key+'-'+k) for k in ['matrix','contact','bounds']})
    data[str(m)]=d
data['clocks']=get('certificates/clocks')
body=Path('theme.html').read_text()+Path('atlas.in').read_text()
s=body.replace('__SCRIPT__',Path('atlas.js').read_text()).replace('__PAYLOAD__',json.dumps(data,separators=(',',':')))
if '--write' in sys.argv:Path('index.html').write_text(s)
assert s==Path('index.html').read_text()
print('Offline atlas matches source and embedded data')

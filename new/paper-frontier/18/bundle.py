import os,subprocess,json,sys
from pathlib import Path
def read(f):return Path(f).read_text()
def obj(f):return json.loads(read(f+'.json'))
ext=Path(os.environ['NODE_PATH'])
js=subprocess.check_output([ext/'.bin/esbuild','scene.js','--bundle','--minify','--legal-comments=none','--target=es2020']).decode()
from ledger import model
V=obj('native')['payload']['result']['values']
data=dict(cases=[model(i) for i in (4,8,12,16,20)],fixture=obj('fixture'),native={k:v for k,v in V.items() if isinstance(v,list)},old=[(a['d'],a['cost'])for a in obj('../17/tail')])
html=read('index.in').replace('__BUNDLE__',js).replace('__DATA__',json.dumps(data,separators=(',',':')).replace('</','<\\/'))
lic=read(ext/'three/LICENSE')
Path('atlas.html').write_text(html+'\n<!--\n'+lic+'-->\n')

import os,subprocess,json,sys
from pathlib import Path
def read(f):return Path(f).read_text()
def obj(f):return json.loads(read(f+'.json'))
ext=Path(os.environ['NODE_PATH'])
js=subprocess.check_output([ext/'.bin/esbuild','scene.js','--bundle','--minify','--legal-comments=none','--target=es2020']).decode()
from cad import bars
C=obj("data")
for c in C:c["bars"]=list(bars(c))
data=dict(cases=C,tail=obj("tail"))
html=read('index.in').replace('__BUNDLE__',js).replace('__DATA__',json.dumps(data,separators=(',',':')).replace('</','<\\/'))
lic=read(ext/'three/LICENSE')
Path('atlas.html').write_text(html+'\n<!--\n'+lic+'-->\n')

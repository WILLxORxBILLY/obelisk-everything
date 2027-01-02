import os,subprocess,json,sys
from pathlib import Path
def read(f):return Path(f).read_text()
def obj(f):return json.loads(read(f+'.json'))
ext=Path(os.environ['NODE_PATH'])
js=subprocess.check_output([ext/'.bin/esbuild','scene.js','--bundle','--minify','--legal-comments=none','--target=es2020']).decode()
data=dict(TB=obj("tower"),P=obj("panels"),M=obj("menus")["rank"],G=[22,41,73,134,97,146,148,104],
 W=[ord(c)-48 for c in next(l.split()[-1] for l in read('lift155.txt').splitlines() if l.startswith('witness'))],
 A=json.loads(read('delay.txt').split("graph ")[1]),
 H=[[list(map(int,l.split()[1:])) for l in read(f+".txt").splitlines() if l.startswith('layer ')] for f in ('layers','front131','front133','front135')])
html=read('index.in').replace('__BUNDLE__',js).replace('__DATA__',json.dumps(data,separators=(',',':')).replace('</','<\\/'))
lic=read(ext/'three/LICENSE')
Path('atlas.html').write_text(html+'\n<!--\n'+lic+'-->\n')
page=Path('atlas.html')
page.write_text('\n'.join(x.rstrip() for x in page.read_text().split('\n')))

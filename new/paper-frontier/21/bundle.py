import os,subprocess,json,sys
from pathlib import Path
def read(f):return Path(f).read_text()
def obj(f):return json.loads(read(f+'.json'))
ext=Path(os.environ['NODE_PATH'])
js=subprocess.check_output([ext/'.bin/esbuild','scene.js','--bundle','--minify','--legal-comments=none','--target=es2020']).decode()
from flux import audit,table
from rotate import W as hard,G,r
newword=[ord(x)-48 for x in read("../20/trees.txt").splitlines()[-1].split()[-1]]
cases=[]
for L,t,j,b in [(8,31,1,2),(4,0,1,2),(8,0,2,2),(12,87,1,2),(16,659,1,4)]:
    W=newword if L==4 else table(L)[2];W=W[t:]+W[:t]
    cases.append(dict(audit(L+1,W,j,True),W=W,start=t))
data=dict(sweep=[list(map(int,t.split("|")[0].split())) for t in read("sweep.txt").splitlines()[4:]],gather=obj("gather"),layers=[[list(map(int,t.split()))for t in read(f+'.txt').splitlines()[1:]] for f in ('gate','four')],hard=hard,G=G,r=r,cases=cases,scale=obj('scale'),rot=obj('rotations'))
html=read('index.in').replace('__BUNDLE__',js).replace('__DATA__',json.dumps(data,separators=(',',':')).replace('</','<\\/'))
lic=read(ext/'three/LICENSE')
Path('atlas.html').write_text(html+'\n<!--\n'+lic+'-->\n')
page=Path('atlas.html')
page.write_text('\n'.join(x.rstrip() for x in page.read_text().split('\n')))

import os,subprocess,json,sys
from pathlib import Path
def read(f):return Path(f).read_text()
def obj(f):return json.loads(read(f+'.json'))
ext=Path(os.environ['NODE_PATH'])
js=subprocess.check_output([ext/'.bin/esbuild','scene.js','--bundle','--minify','--legal-comments=none','--target=es2020']).decode()
def layers(name,cap=163):
 d={}
 for l in read(name+str(cap)+'.txt').splitlines():
  if l.startswith('pair'):continue
  a,h=l.split('|')
  k,*v=a.split()
  if k=='full':
   assert not int(h)
   d[v[0]][2]=list(map(int,v[1:]))
  else:d[k]=[[1]+list(map(int,v)),int(h),[]]
 return d
data=dict(stats=obj('geometry'),C=obj('cases'),M=obj('memory'),W=[ord(c)-48 for c in next(l.split()[-1] for l in read('full159.txt').splitlines() if l.startswith('witness 21'))],A=json.loads(read('../24/delay.txt').split("graph ")[1]),H=[layers('perfect'),layers('anchor'),layers('perfect',167),layers('enhanced',167)],live=obj('tree'),w169=[ord(c)-48 for c in read('../20/trees.txt').splitlines()[2].split()[-1]])
html=read('index.in').replace('__BUNDLE__',js).replace('__DATA__',json.dumps(data,separators=(',',':')).replace('</','<\\/'))
lic=read(ext/'three/LICENSE')
Path('atlas.html').write_text(html+'\n<!--\n'+lic+'-->\n')
page=Path('atlas.html')
page.write_text('\n'.join(x.rstrip() for x in page.read_text().split('\n')))

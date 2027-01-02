import os,subprocess,json,sys
from pathlib import Path
def read(f):return Path(f).read_text()
def obj(f):return json.loads(read(f+'.json'))
ext=Path(os.environ['NODE_PATH'])
js=subprocess.check_output([ext/'.bin/esbuild','scene.js','--bundle','--minify','--legal-comments=none','--target=es2020']).decode()
data={k:obj(k)for k in ('signs','scale','tour','stock')}
data['joins']=[list(map(int,line.split()[1:]))for line in read('corr.txt').splitlines()if line.startswith('complete ')]
html=read('index.in').replace('__BUNDLE__',js).replace('__DATA__',json.dumps(data,separators=(',',':')).replace('</','<\\/'))
lic=read(ext/'three/LICENSE')
Path('atlas.html').write_text(html+'\n<!--\n'+lic+'-->\n')
page=Path('atlas.html')
page.write_text('\n'.join(x.rstrip() for x in page.read_text().split('\n')))

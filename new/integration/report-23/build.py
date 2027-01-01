from pathlib import Path
from service import *
D={k:load('data/'+k+'.json')for k in ['service','clock','bills','price']}
D['runs']={}
for i,z,h,w,t in it.product(range(2),Z,W,[0,1],[0,1]):
 if B(z,128) and t:continue
 D['runs'][f"{i}-{z}-{h['w']}-{w}-{t}"]=play(i,z,h,w,t,'local')
s=Path('page.in').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))).replace('__JS__',Path('atlas.js').read_text())
p=Path('index.html')
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print('PASS · standalone atlas',len(D['runs']),'signed traces')

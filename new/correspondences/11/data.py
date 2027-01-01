from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from checks import *
Y,A,F,d,P=carrier()
E=[(i,j)for i in range(527)for j in range(i)if par(F[i]&A[j])]
table=[]
for k,y in enumerate(Y):
    x=Y[(k+1)%512]
    i,j,h=repair(y,x,A,F,E)
    mask=lambda f:2*par(f&y)+par(f&x)
    table.append([i,j,h,mask(F[j]),mask(F[h]),par(F[i]&A[j])])
rels=[[i for i in range(512) if x>>i&1] for x in sector_basis()]
data=json.dumps([table,rels,packet()[0]],separators=(',',':'))
p=Path('atlas.html')
if '--write' in sys.argv:p.write_text(p.read_text().split('const DATA=')[0]+'const DATA='+data+';\nconst [menus,'+p.read_text().split('const [menus,')[1])
assert 'const DATA='+data+';' in p.read_text()
print('PASS all 512 positive repairs and 247 relators agree with atlas')

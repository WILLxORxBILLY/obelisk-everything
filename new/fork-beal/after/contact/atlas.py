"""Static and interactive views share the replay data."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from contact import Frame,bit,test
D={k:json.loads(Path(v+'.json').read_text()) for k,v in [('grid','grid'),('native','native'),('fixture','fixtures/data')]}
C=Frame(8)
D['stars']=[]
for h in [[3,35,4,68],[3,35,39,103],[7,39,39,103],[3,35,36,100],[67,99,36,100],[7,39,39,7]]:
    a=[]
    for f in range(16):
        k,L,R=test(C,h,f)
        a.append(dict(words=[C.spell(C.stamp(t,bit(f,i)))for i,t in enumerate(h)],echo=C.spell(k),grade=k[0],
                      left=list(map(C.spell,L)),right=list(map(C.spell,R))))
    D['stars'].append(dict(h=h,m=C.cross(h),signs=a))
s=json.dumps(D,separators=(',',':')).replace('<',r'\u003c')
for name,v in [('atlas.json',s+'\n'),('atlas.html',Path('template.html').read_text().replace('@@DATA@@',s))]:
    if '--write' in sys.argv:Path(name).write_text(v)
    assert v==Path(name).read_text()
    print(name,len(v.encode()))

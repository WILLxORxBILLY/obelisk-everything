"""One self-contained HTML document. Use the released numerical data directly."""
from metric import *
from inplace.check import seed
import re
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
db={k:read(k)for k in ('ordered','metric','group','prefixes','native')}
db.update(banks=BANKS,rows=BASE,words=extra,rule=sorted(ALLOW))
db['seeds']={}
for n,w in words.items():
    x,y,c,u,v=seed(opening(n),*w[0]);m=gram(opening(n))
    db['seeds'][n]=dict(mats=[m,y,x],sizes=[u,v,len(c)],seq=fmt(c))
db['repairs']={}
for line in Path('repair/checks.log').read_text().splitlines():
    if 'faults' in line:
        n,k,count=line.split()[:3]
        a=dict((key,int(z))for key,z in re.findall(r"\('(\w+)', (\d+)\)",line))
        assert sum(a.values())==int(count)
        db['repairs'].setdefault(n,{})[k]=[a.get(t,0)for t in ('repair','ambiguous','undetected')]
db['live']={}
for line in Path('inplace/live.log').read_text().splitlines()[1:]:
    n,_,h,_,m,_,z,*_=line.split();db['live'][n]=[int(h),int(m),int(z)]
assert len(db['live'])==12
html=Path('lab.html').read_text().replace('__DATA__',json.dumps(db,separators=(',',':'))).replace('__CODE__',Path('lab.js').read_text())
out=Path('index.html')
if '--record' in sys.argv:out.write_text(html)
assert out.read_text()==html

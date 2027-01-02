"""Embed exact proof data in the offline laboratory and exercise all views."""
import sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from formal import *
out=Path(sys.argv[1]).resolve()
z,h,k=make0(dict(zip(U,map(int,Path('remaining.txt').read_text().splitlines()[28]))))
grades=sorted(set(t for a,t in X))
at={t:sorted(idx[a]for a in axis0 if (a,t)in X)for t in grades}
inc=[[j,t,u,sorted(idx[a]for a in m&axis0)]for (j,(t,u)),m in zip([(j,e)for j,e in enumerate(E)if j not in dead],bridges,strict=True)]
assert len(inc)==2513 and all(l for j,t,u,l in inc)
tet={}
for t,f,a in tetra0():
 if a in h and set(f)<=h:
    x,y,w=[(set(b)&set(c)).pop()for b,c in C(f,2)]
    tet.setdefault(t,[t,t^x,t^y,t^w])
assert len(tet)==135
cases=[*patterns(True),(1,)*10,*patterns(False),(1,)*10]
dist=[[0]*6 for _ in cases]
ranktable={int(u):int(v)for u,v in map(str.split,open('ranks.log'))}
for line in [*open('left.log'),*open('right.log')]:
 if line.startswith('test'):
    _,n,r=line.split()
    c=dict(zip(U,map(int,r),strict=True))
    d=sum((c[x]>>1)<<i for i,x in enumerate(act))
    dist[int(n)][ranktable.pop(d)-55]+=1
assert not ranktable and sum(map(sum,dist))==4009
payload=dict(grades=grades,at=at,inc=inc,tet=tet,axis=axis_ids,T=triangles,E=E,W=evidence(),cases=cases,dist=dist)
Path("Lab.html").write_text(Path("studio.html").read_text().replace("DATA21",json.dumps(payload,separators=(',',':'))).replace("SCRIPT21",Path("lab.js").read_text()))
with sync_playwright()as w:
 browser=w.chromium.launch(executable_path=shutil.which("chromium"),args=['--no-sandbox','--disable-webgl'])
 page=browser.new_page(viewport={'width':1320,'height':960})
 errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
 page.set_content(Path('Lab.html').read_text())
 assert not errors,errors
 assert page.evaluate('audit()')
 for j,name in enumerate(['Lift','Faces','Transport','Sums','Reuse']):
    page.locator("nav button").nth(j).click()
    plate=page.locator('svg')
    Path(name+'.svg').write_text(plate.evaluate('e=>e.outerHTML')+'\n')
    plate.screenshot(path=out/(name+'.png'))
    with page.expect_download() as e:page.locator('#export').click()
    assert e.value.path().read_text().strip()==Path(name+'.svg').read_text().strip()
    page.evaluate(['for(let n=0;n<21;n++){caseId=n;draw()}','for(let v of D.grades){grade=v;draw()}','for(let v of D.grades){grade=v;edgeId=0;draw()}','for(let n=0;n<8;n++){rec=n;removed=false;draw();removed=true;draw()}','for(let j=1;j<=64;j++){steps=j;draw()}'][j])
    assert not errors,errors
 page.set_viewport_size({'width':390,'height':820})
 for j in range(5):
    page.locator("nav button").nth(j).click()
    assert page.evaluate('document.body.scrollWidth<=innerWidth')
 assert not errors,errors
 browser.close()
print('Five vector plates, desktop and mobile, all grades, orientations and deletion checks passed.')

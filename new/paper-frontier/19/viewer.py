"""Static and interactive views generated from the checked schedules and selector."""
import sys,shutil,io,contextlib
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
with contextlib.redirect_stdout(io.StringIO()):
 from native import *
out=Path(sys.argv[1]).resolve()
data=[]
for b in json.loads(Path("loops.json").read_text()):
 for walk,seed in zip(b["walks"],b["seeds"],strict=True):
    assert sum(sorted(e)==b["edges"][seed] for e in zip(walk,walk[1:]))==1
for (x,y,k),(x0,y0,m,val)in zip(edges,cases,strict=True):
 assert (x,y)==(x0,y0)
 f=[f for f in F if {actor(i)for i,s in f}=={x,y}][k]
 u,v=[parity((m>>j)&1 for j in ans[h])for h in (x,y)]
 assert u^v==val
 data.append([x,y,k,u,v,val,[E[i][int(s<0)]for i,s in f]])
print('upward failures',sum(x[5]for x in data))
assert sum(x[5]for x in data)==400
html=Path('studio.html').read_text().replace('LOOPDATA',Path('loops.json').read_text()).replace('TIEDATA',json.dumps(data))
Path('Lab.html').write_text(html)
with sync_playwright()as w:
 browser=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--disable-webgl'])
 p=browser.new_page(viewport={'width':1200,'height':960});p.set_default_timeout(6000);err=[]
 p.on('pageerror',lambda e:err.append(str(e)));p.set_content(html)
 assert p.evaluate('check()')==0,err
 for i,name in enumerate(['Returns','Recovery','Ties']):
    p.locator('nav button').nth(i).click()
    Path(name+'.svg').write_text(p.locator('svg').evaluate('e=>e.outerHTML'))
    p.locator('svg').screenshot(path=out/(name+'.png'))
    for k in ['save','csv']:
        with p.expect_download()as z:p.locator('#'+k).click()
        v=z.value.path().read_text()
        if k=='save':assert v.startswith('<svg')
        else:assert len(v.splitlines())==[66,1961,601][i]
    if i!=2:
        p.select_option('#q','0')
        for j in [0,32,61]:p.select_option('#ix',str(j))
        if i==1:
            p.select_option('#mode','1');p.select_option('#wave','0')
            assert '196 of 2513' in p.text_content('svg')
            p.select_option('#wave','21')
        p.select_option('#q','1')
    else:
        p.select_option('#site','1')
        assert 'flips' in p.text_content('svg')
        p.select_option('#idx','599')
    p.set_viewport_size({'width':380,'height':820})
    assert p.evaluate('document.body.scrollWidth<=380')
    p.set_viewport_size({'width':1200,'height':960})
 assert not err,err
 browser.close()
print('Offline lab, parity, mobile layout and all six exports passed.')

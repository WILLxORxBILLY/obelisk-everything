import json,sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from arena import *
out=Path(sys.argv[1])
d=json.load(open('data.json'));d['colors']=json.load(open('colors.json'))
idx={a:i for i,a in enumerate(triangles)}
d['carry']=[[idx[a]for a in carried(t,u)]for t,u in E]
W=[]
for t,a,b,h in json.load(open('cubes.json')):
 v={t:0}
 for x in (a,b,h):
    for p,l in list(v.items()):v[p^x]=l^D[I[edge(p,p^x)]]
 faces=[sorted(square(u,y,z))for x,y,z in [(a,b,h),(b,h,a),(h,a,b)]for u in (t,t^x)]
 W.append([t,a,b,h,parity(v[f[0]]for f in faces),faces])
html=Path('studio.html').read_text().replace('DATASET',json.dumps(d,separators=(',',':'))).replace('CUBEDATA',json.dumps(W))
Path('Lab.html').write_text(html)
with sync_playwright()as w:
 b=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--disable-webgl'])
 p=b.new_page(viewport={'width':1160,'height':900});p.set_default_timeout(6000);err=[]
 p.on('pageerror',lambda e:err.append(str(e)));p.set_content(html)
 assert p.evaluate('test()')==0,err
 for i,name in enumerate(['Frames','Rotation','Cubes']):
    p.locator('nav button').nth(i).click()
    Path(name+'.svg').write_text(p.locator('svg').evaluate('e=>e.outerHTML'))
    p.locator('svg').screenshot(path=out/(name+'.png'))
    for k in ['save','csv']:
        with p.expect_download()as z:p.locator('#'+k).click()
        if k=='save':assert z.value.path().read_text().startswith('<svg')
        else:assert len(z.value.path().read_text().splitlines())==[125,6,461][i]
    if i==0:
        for j in [0,200,2519,min(J),min(J-dead)]:p.select_option('#pick',str(j))
    if i==1:p.select_option('#angle','0')
    if i==2:
        p.select_option('#off','1')
        assert '6 odd'in p.text_content('svg')
        p.select_option('#pick','459')
    p.set_viewport_size({'width':380,'height':820})
    assert p.evaluate('document.body.scrollWidth<=380')
    p.set_viewport_size({'width':1160,'height':900})
 assert not err,err
 b.close()
print('Offline viewer, full coloring checks, narrow viewport and exports passed.')

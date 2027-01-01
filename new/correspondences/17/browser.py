from playwright.sync_api import sync_playwright
import sys,shutil
from pathlib import Path
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1160,'height':1120})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(Path('atlas.html').read_text())
    for i,name in enumerate(['fixed','record','returns','extension']):
        pg.locator('nav button').nth(i).click()
        svg=pg.locator('svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/tmp/17-'+name+'.png')
        for width in [360,1160]:
            pg.set_viewport_size({'width':width,'height':1120})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
        if i==0:
            for k in range(16):
                pg.select_option('#pattern',str(k))
                assert ('Realizable' in svg.text_content())==(k==0)
        if i==1:
            assert pg.evaluate('seq(5).map(i=>{let {h,d,p,any}=check(i,511,0);return [sum(h),sum(d.map(sum)),sum(p),any]})')==[[0,0,0,True],[247,0,0,True],[1,7,0,False],[0,0,1,True],[0,2044,0,True]]
        if i==2:
            assert pg.evaluate('()=>seq(3).every(m=>{$("#delay").value=m;return seq(247).every(j=>{$("#row").value=j;render();return $("svg").textContent.includes("hit 1")})})')
        if i==3:
            for k in range(16):
                pg.select_option('#pattern',str(k))
                for fault in range(2):
                    pg.select_option('#fault',str(fault))
                    assert ('Inconsistent' in svg.text_content())==bool(fault)
    assert not errors,errors
    b.close()
print('PASS 16 twists / 5 histories / 741 schedules / 32 response scenarios / 4 SVG plates / 360 and 1160 px')
